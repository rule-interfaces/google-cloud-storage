public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HmacKey: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var metadata: Google.CloudStorage.HmacKeyMetadata?
        public var secret: String?

        public init(kind: String? = nil, metadata: Google.CloudStorage.HmacKeyMetadata? = nil, secret: String? = nil) {
            self.kind = kind
            self.metadata = metadata
            self.secret = secret
        }
    }
}
