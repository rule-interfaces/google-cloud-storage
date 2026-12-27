import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLongrunningOperation: Hashable, Sendable, JSON.Coded {
        public var done: Bool?
        public var error: Google.CloudStorage.GoogleRpcStatus?
        public var kind: String?
        public var metadata: [String: JSON]?
        public var name: String?
        public var response: [String: JSON]?
        @Named("selfLink")
        public var selfLink: String?

        public init(
            done: Bool? = nil,
            error: Google.CloudStorage.GoogleRpcStatus? = nil,
            kind: String? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            response: [String: JSON]? = nil,
            selfLink: String? = nil
        ) {
            self.done = done
            self.error = error
            self.kind = kind
            self.metadata = metadata
            self.name = name
            self.response = response
            self.selfLink = selfLink
        }
    }
}
