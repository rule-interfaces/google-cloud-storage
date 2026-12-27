import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Objects: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.Object]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var prefixes: [String]?

        public init(items: [Google.CloudStorage.Object]? = nil, kind: String? = nil, nextPageToken: String? = nil, prefixes: [String]? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.prefixes = prefixes
        }
    }
}
