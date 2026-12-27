#if HTTPClient
    import Byte
    import Google_CloudStorage
    import Google_CloudStorage_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.CloudStorage Client Tests` {}

    extension `Google.CloudStorage Client Tests` {
        final class Record: Sendable {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
        }

        static func storage(
            answering record: Record,
            _ answer: @escaping @Sendable (HTTP.Router.Request) -> HTTP.Router.Response
        ) throws -> Google.CloudStorage.Path {
            let network = HTTP.Client.answered { request in
                record.asked.withLock { $0.append(request) }
                return answer(request)
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            return Google.CloudStorage.Path(Google.CloudStorage.API(over: try Google.CloudStorage.client(access: access, over: network)))
        }

        static func bytes(_ text: String) -> [Byte] { text.utf8.map(Byte.init(bitPattern:)) }

        static func text(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `an upload at once is one request with the object's name, type and bytes`() async throws {
            let record = Record()
            let storage = try Self.storage(answering: record) { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"name":"a.txt","size":"5"}"#))
            }
            let object = try await storage.bucket("b").objects.upload.create(
                .init(name: "a.txt"),
                .init(Self.bytes("Hello"), as: try HTTP.MediaType("text/plain"))
            )
            #expect(object.name == "a.txt")
            #expect(object.size?.value == 5)
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://storage.googleapis.com/upload/storage/v1/b/b/o?uploadType=media&name=a.txt")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["text/plain"])
            #expect(Self.text(request) == "Hello")
        }

        @Test
        func `a resumable upload starts a session, sends a part, asks how far it got and finishes`() async throws {
            let record = Record()
            let session = "https://storage.googleapis.com/upload/storage/v1/b/b/o?uploadType=resumable&upload_id=1"
            let storage = try Self.storage(answering: record) { request in
                switch request.method {
                case .post:
                    return HTTP.Router.Response(
                        status: .ok,
                        headers: [.init(name: .location, value: .init(unchecked: session))],
                        content: []
                    )

                default:
                    if request.headers[.contentRange].first?.text == "bytes 5-9/10" {
                        return HTTP.Router.Response(status: .ok, headers: [], content: Self.bytes(#"{"name":"a.txt","size":"10"}"#))
                    }
                    return HTTP.Router.Response(
                        status: .permanentRedirect,
                        headers: [.init(name: .range, value: .init(unchecked: "bytes=0-4"))],
                        content: []
                    )
                }
            }
            let started = try await storage.bucket("b").objects.resumable.createReply(
                .init(name: "a.txt"),
                .init(xUploadContentType: "text/plain", xUploadContentLength: 10),
                .init(contentType: "text/plain")
            )
            #expect(started.headers.location == session)
            let address = try IETF.RFC.`3986`.URI(started.headers.location)

            let part = try await storage.resumable.objects.sendReply(
                url: address,
                .init(contentRange: "bytes 0-4/10"),
                .init(Self.bytes("Hello"))
            )
            #expect(part.status == .permanentRedirect)
            guard case .status308 = part.body else {
                Issue.record("a part that is not the last is answered with 308")
                return
            }
            #expect(part.headers.range == "bytes=0-4")

            let asked = try await storage.resumable.objects.sendReply(url: address, .init(contentRange: "bytes */10"), .init([]))
            #expect(asked.headers.range == "bytes=0-4")

            let finished = try await storage.resumable.objects.send(url: address, .init(contentRange: "bytes 5-9/10"), .init(Self.bytes("World")))
            guard case .ok(let object) = finished else {
                Issue.record("the last part gives the object")
                return
            }
            #expect(object.size?.value == 10)

            let requests = record.asked.withLock { $0 }
            #expect(requests.map(\.method) == [.post, .put, .put, .put])
            #expect(requests[0].target.reference == "https://storage.googleapis.com/resumable/upload/storage/v1/b/b/o?uploadType=resumable&name=a.txt")
            #expect(requests[0].headers[.contentType].map(\.text) == ["application/json"])
            #expect(Self.text(requests[0]) == #"{"contentType":"text/plain"}"#)
            #expect(requests[1].target.reference == session)
            #expect(requests[1].headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(Self.text(requests[1]) == "Hello")
        }

        @Test
        func `a download asks for the bytes of the object, whole or a range of them`() async throws {
            let record = Record()
            let storage = try Self.storage(answering: record) { _ in
                HTTP.Router.Response(status: .partialContent, headers: [], content: Self.bytes("Hell"))
            }
            let bytes = try await storage.bucket("b").object("folder/a.txt").download.media(.init(), .init(range: "bytes=0-3"))
            #expect(bytes == Self.bytes("Hell"))
            let request = try #require(record.asked.withLock { $0.first })
            #expect(request.method == .get)
            #expect(request.target.reference == "https://storage.googleapis.com/storage/v1/b/b/o/folder%2Fa.txt?alt=media")
            #expect(request.headers[.range].map(\.text) == ["bytes=0-3"])
        }
    }
#endif
