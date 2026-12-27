public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectAccessControls: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.ObjectAccessControl]?
        public var kind: String?

        public init(items: [Google.CloudStorage.ObjectAccessControl]? = nil, kind: String? = nil) {
            self.items = items
            self.kind = kind
        }
    }
}
