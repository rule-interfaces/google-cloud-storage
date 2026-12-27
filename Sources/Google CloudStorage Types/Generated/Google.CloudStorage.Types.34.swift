import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RapidCachePolicy: Hashable, Sendable, JSON.Coded {
        @Named("ingestOnWrite")
        public var ingestOnWrite: Google.CloudStorage.RapidCachePolicy.IngestOnWrite?
        @Named("rapidCacheId")
        public var rapidCacheId: String?

        public init(ingestOnWrite: Google.CloudStorage.RapidCachePolicy.IngestOnWrite? = nil, rapidCacheId: String? = nil) {
            self.ingestOnWrite = ingestOnWrite
            self.rapidCacheId = rapidCacheId
        }
    }
}

extension Google.CloudStorage.RapidCachePolicy.IngestOnWrite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "unspecified": .unspecified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .unspecified: "unspecified"
        case .other(let value): value
        }
    }
}

extension Google.CloudStorage.RapidCachePolicy {
    public enum IngestOnWrite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case unspecified
        case other(String)
    }
}
