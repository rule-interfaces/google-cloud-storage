import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketStorageLayout: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("customPlacementConfig")
        public var customPlacementConfig: Google.CloudStorage.BucketStorageLayout.CustomPlacementConfig?
        @Named("hierarchicalNamespace")
        public var hierarchicalNamespace: Google.CloudStorage.BucketStorageLayout.HierarchicalNamespace?
        public var kind: String?
        public var location: String?
        @Named("locationType")
        public var locationType: String?
        @Named("rapidCacheInfo")
        public var rapidCacheInfo: Google.CloudStorage.BucketStorageLayout.RapidCacheInfo?

        public init(
            bucket: String? = nil,
            customPlacementConfig: Google.CloudStorage.BucketStorageLayout.CustomPlacementConfig? = nil,
            hierarchicalNamespace: Google.CloudStorage.BucketStorageLayout.HierarchicalNamespace? = nil,
            kind: String? = nil,
            location: String? = nil,
            locationType: String? = nil,
            rapidCacheInfo: Google.CloudStorage.BucketStorageLayout.RapidCacheInfo? = nil
        ) {
            self.bucket = bucket
            self.customPlacementConfig = customPlacementConfig
            self.hierarchicalNamespace = hierarchicalNamespace
            self.kind = kind
            self.location = location
            self.locationType = locationType
            self.rapidCacheInfo = rapidCacheInfo
        }
    }
}

extension Google.CloudStorage.BucketStorageLayout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension Google.CloudStorage.BucketStorageLayout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchicalNamespace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Google.CloudStorage.BucketStorageLayout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RapidCacheInfo: Hashable, Sendable, JSON.Coded {
        @Named("cacheType")
        public var cacheType: String?

        public init(cacheType: String? = nil) {
            self.cacheType = cacheType
        }
    }
}
