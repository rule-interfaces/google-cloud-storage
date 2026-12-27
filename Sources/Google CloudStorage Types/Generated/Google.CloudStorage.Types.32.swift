public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccount: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String?
        public var kind: String?

        public init(emailAddress: String? = nil, kind: String? = nil) {
            self.emailAddress = emailAddress
            self.kind = kind
        }
    }
}
