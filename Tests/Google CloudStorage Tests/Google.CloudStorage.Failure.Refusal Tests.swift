import Byte
import Google_CloudStorage
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.CloudStorage.Failure.Refusal Tests` {}

extension `Google.CloudStorage.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.CloudStorage.Path {
        Google.CloudStorage.Path(
            Google.CloudStorage.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, words and reasons`() async {
        let storage = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "No such object: b/o",
                       "errors": [{"domain": "global", "reason": "notFound", "message": "No such object: b/o"}]}}
            """
        )
        await #expect {
            _ = try await storage.bucket("b").object("o").get()
        } throws: { error in
            guard case Google.CloudStorage.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.errors?.first?.reason == "notFound"
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.CloudStorage.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").bucket("b").object("o").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.CloudStorage.Failure.Refusal()
        let failure = Google.CloudStorage.Failure.refused(.conflict, .init(code: 409, message: "Exists."))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}
