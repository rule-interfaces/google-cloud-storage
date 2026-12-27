import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudStorageContracts.API.Resumable {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func send(
                url: IETF.RFC.`3986`.URI,
                _ headers: GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders,
                _ request: HTTP.Body.Media
            ) async throws(Google.CloudStorage.Failure)
                -> HTTP.Reply.Message<GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders, GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply>
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Target.Address()
        HTTP.Header.record(GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders.self)
        HTTP.Body.Media.Coder()
    }

    public static var isAddressed: Bool { true }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders>,
                HTTP.Reply.Cases<GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply>
            >,
            Google.CloudStorage.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders.self),
                GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply.coder,
                redirects: true
            ),
            or: Google.CloudStorage.Failure.refusal
        )
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Request {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects {
    public enum Reply {}
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Reply {
    public struct SendHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Reply {
    public enum SendReply: Hashable, Sendable {
        case ok(Google.CloudStorage.Object)
        case created(Google.CloudStorage.Object)
        case status308
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders {
    public static var names: [String] { ["Content-Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(contentRange: values.contentRange)
    }

    public var values: Values { .init(contentRange: contentRange) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Content-Range")
        public var contentRange: String?

        public init(contentRange: String? = nil) {
            self.contentRange = contentRange
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply {
    static var coder: HTTP.Reply.Cases<GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Google.CloudStorage.Object.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Google.CloudStorage.Object.coder).parse(&reply))
                case 308: .status308
                default: throw .malformed
                }
            },
            writing: { (value: GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Google.CloudStorage.Object.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Google.CloudStorage.Object.coder).serialize(value, into: &reply)
                case (.status308, 308): break
                default: throw .unprintable
                }
            }
        )
    }
}
