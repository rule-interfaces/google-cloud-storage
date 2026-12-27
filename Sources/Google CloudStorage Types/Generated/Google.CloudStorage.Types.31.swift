public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HmacKeyMetadata: Hashable, Sendable, JSON.Coded {
        @Named("accessId")
        public var accessId: String?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("projectId")
        public var projectId: String?
        @Named("selfLink")
        public var selfLink: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        public var state: String?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessId: String? = nil,
            etag: String? = nil,
            id: String? = nil,
            kind: String? = nil,
            projectId: String? = nil,
            selfLink: String? = nil,
            serviceAccountEmail: String? = nil,
            state: String? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessId = accessId
            self.etag = etag
            self.id = id
            self.kind = kind
            self.projectId = projectId
            self.selfLink = selfLink
            self.serviceAccountEmail = serviceAccountEmail
            self.state = state
            self.timeCreated = timeCreated
            self.updated = updated
        }
    }
}
