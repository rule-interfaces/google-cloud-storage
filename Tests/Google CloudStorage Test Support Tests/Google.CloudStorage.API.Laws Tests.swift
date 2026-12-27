import Google_CloudStorage
import Google_CloudStorage_Test_Support
import Testing

@Suite struct `Google.CloudStorage.API.Laws Tests` {}

extension `Google.CloudStorage.API.Laws Tests` {
    static let calls: [(call: Google.CloudStorage.API.Call, method: HTTP.Method, target: String)] = [
        (.buckets(.get(.init(bucket: "b", .init()))), .get, "/storage/v1/b/b"),
        (.buckets(.objects(.list(.init(bucket: "b", .init(maxResults: 2))))), .get, "/storage/v1/b/b/o?maxResults=2"),
        (.buckets(.objects(.delete(.init(bucket: "b", object: "o", .init())))), .delete, "/storage/v1/b/b/o/o"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.CloudStorage.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.CloudStorage.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.CloudStorage.API.Laws.reads(call))
    }
}
