import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketAccessControl: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        public var domain: String?
        public var email: String?
        public var entity: String?
        @Named("entityId")
        public var entityId: String?
        public var etag: String?
        public var id: String?
        public var kind: String?
        @Named("projectTeam")
        public var projectTeam: Google.CloudStorage.BucketAccessControl.ProjectTeam?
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
            id: String? = nil,
            kind: String? = nil,
            projectTeam: Google.CloudStorage.BucketAccessControl.ProjectTeam? = nil,
            role: String? = nil,
            selfLink: String? = nil
        ) {
            self.bucket = bucket
            self.domain = domain
            self.email = email
            self.entity = entity
            self.entityId = entityId
            self.etag = etag
            self.id = id
            self.kind = kind
            self.projectTeam = projectTeam
            self.role = role
            self.selfLink = selfLink
        }
    }
}

extension Google.CloudStorage.BucketAccessControl {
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
