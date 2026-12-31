import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudStorageContracts.API.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acl: Acl.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl
            func replace(
                bucket: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl
            func update(
                bucket: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl
            func delete(bucket: String, entity: String, _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControls
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "acl"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "acl"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Acl.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?

        public init(userProject: String? = nil) {
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create {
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
