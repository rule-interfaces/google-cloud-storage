public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RapidCacheConfig: Hashable, Sendable, JSON.Coded {
        public var policies: [String: Google.CloudStorage.RapidCachePolicy]?

        public init(policies: [String: Google.CloudStorage.RapidCachePolicy]? = nil) {
            self.policies = policies
        }
    }
}
