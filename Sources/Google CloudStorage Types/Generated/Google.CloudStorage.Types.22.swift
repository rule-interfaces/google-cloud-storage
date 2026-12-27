import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notification: Hashable, Sendable, JSON.Coded {
        public var customAttributes: [String: String]?
        public var etag: String?
        public var eventTypes: [String]?
        public var id: String?
        public var kind: String?
        public var objectNamePrefix: String?
        public var payloadFormat: String?
        @Named("selfLink")
        public var selfLink: String?
        public var topic: String?

        public init(
            customAttributes: [String: String]? = nil,
            etag: String? = nil,
            eventTypes: [String]? = nil,
            id: String? = nil,
            kind: String? = nil,
            objectNamePrefix: String? = nil,
            payloadFormat: String? = nil,
            selfLink: String? = nil,
            topic: String? = nil
        ) {
            self.customAttributes = customAttributes
            self.etag = etag
            self.eventTypes = eventTypes
            self.id = id
            self.kind = kind
            self.objectNamePrefix = objectNamePrefix
            self.payloadFormat = payloadFormat
            self.selfLink = selfLink
            self.topic = topic
        }
    }
}
