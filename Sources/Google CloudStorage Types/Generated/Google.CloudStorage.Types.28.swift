import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buckets: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.Bucket]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var unreachable: [String]?

        public init(items: [Google.CloudStorage.Bucket]? = nil, kind: String? = nil, nextPageToken: String? = nil, unreachable: [String]? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.unreachable = unreachable
        }
    }
}
