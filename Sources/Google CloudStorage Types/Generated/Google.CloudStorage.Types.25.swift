public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RapidCache: Hashable, Sendable, JSON.Coded {
        @Named("admissionPolicy")
        public var admissionPolicy: String?
        public var bucket: String?
        @Named("cacheType")
        public var cacheType: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("ingestOnWrite")
        public var ingestOnWrite: Bool?
        public var kind: String?
        @Named("pendingUpdate")
        public var pendingUpdate: Bool?
        @Named("rapidCacheId")
        public var rapidCacheId: String?
        @Named("selfLink")
        public var selfLink: String?
        public var state: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zone: String?

        public init(
            admissionPolicy: String? = nil,
            bucket: String? = nil,
            cacheType: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            ingestOnWrite: Bool? = nil,
            kind: String? = nil,
            pendingUpdate: Bool? = nil,
            rapidCacheId: String? = nil,
            selfLink: String? = nil,
            state: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zone: String? = nil
        ) {
            self.admissionPolicy = admissionPolicy
            self.bucket = bucket
            self.cacheType = cacheType
            self.createTime = createTime
            self.id = id
            self.ingestOnWrite = ingestOnWrite
            self.kind = kind
            self.pendingUpdate = pendingUpdate
            self.rapidCacheId = rapidCacheId
            self.selfLink = selfLink
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
            self.zone = zone
        }
    }
}
