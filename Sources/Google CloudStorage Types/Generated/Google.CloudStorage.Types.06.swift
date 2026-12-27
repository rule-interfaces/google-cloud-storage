public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var permissions: [String]?

        public init(kind: String? = nil, permissions: [String]? = nil) {
            self.kind = kind
            self.permissions = permissions
        }
    }
}
