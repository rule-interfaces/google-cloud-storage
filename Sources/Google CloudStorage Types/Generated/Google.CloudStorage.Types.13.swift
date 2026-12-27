import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnywhereCaches: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.AnywhereCache]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(items: [Google.CloudStorage.AnywhereCache]? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
