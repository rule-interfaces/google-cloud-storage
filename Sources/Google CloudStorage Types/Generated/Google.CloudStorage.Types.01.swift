public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectAccessControl: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var domain: String?
        public var email: String?
        public var entity: String?
        @Named("entityId")
        public var entityId: String?
        public var etag: String?
        public var generation: Coder::Coder.Text<Int64>?
        public var id: String?
        public var kind: String?
        public var object: String?
        @Named("projectTeam")
        public var projectTeam: Google.CloudStorage.ObjectAccessControl.ProjectTeam?
        public var role: String?
        @Named("selfLink")
        public var selfLink: String?

        public init(
            bucket: String? = nil,
            domain: String? = nil,
            email: String? = nil,
            entity: String? = nil,
            entityId: String? = nil,
            etag: String? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            id: String? = nil,
            kind: String? = nil,
            object: String? = nil,
            projectTeam: Google.CloudStorage.ObjectAccessControl.ProjectTeam? = nil,
            role: String? = nil,
            selfLink: String? = nil
        ) {
            self.bucket = bucket
            self.domain = domain
            self.email = email
            self.entity = entity
            self.entityId = entityId
            self.etag = etag
            self.generation = generation
            self.id = id
            self.kind = kind
            self.object = object
            self.projectTeam = projectTeam
            self.role = role
            self.selfLink = selfLink
        }
    }
}

extension Google.CloudStorage.ObjectAccessControl {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectTeam: Hashable, Sendable, JSON.Coded {
        @Named("projectNumber")
        public var projectNumber: String?
        public var team: String?

        public init(projectNumber: String? = nil, team: String? = nil) {
            self.projectNumber = projectNumber
            self.team = team
        }
    }
}
