public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notifications: Hashable, Sendable, JSON.Coded {
        public var items: [Google.CloudStorage.Notification]?
        public var kind: String?

        public init(items: [Google.CloudStorage.Notification]? = nil, kind: String? = nil) {
            self.items = items
            self.kind = kind
        }
    }
}
