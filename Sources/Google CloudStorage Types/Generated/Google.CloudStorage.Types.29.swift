import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HmacKeysMetadata: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.HmacKeyMetadata]?
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(items: [Google.CloudStorage.HmacKeyMetadata]? = nil, kind: String? = nil, nextPageToken: String? = nil) {
            self.items = items
            self.kind = kind
            self.nextPageToken = nextPageToken
        }
    }
}
