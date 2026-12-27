public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectFullContext: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("extendedData")
        public var extendedData: [String: JSON]?
        public var key: String?
        public var kind: String?
        public var type: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            extendedData: [String: JSON]? = nil,
            key: String? = nil,
            kind: String? = nil,
            type: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: String? = nil
        ) {
            self.createTime = createTime
            self.extendedData = extendedData
            self.key = key
            self.kind = kind
            self.type = type
            self.updateTime = updateTime
            self.value = value
        }
    }
}
