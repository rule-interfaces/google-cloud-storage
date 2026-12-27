public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketAccessControls: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.BucketAccessControl]?
        public var kind: String?

        public init(items: [Google.CloudStorage.BucketAccessControl]? = nil, kind: String? = nil) {
            self.items = items
            self.kind = kind
        }
    }
}
