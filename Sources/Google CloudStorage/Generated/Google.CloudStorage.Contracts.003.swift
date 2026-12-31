public import Coder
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

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acl: Acl.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                object: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl
            func replace(
                bucket: String,
                object: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl
            func update(
                bucket: String,
                object: String,
                entity: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl
            func delete(bucket: String, object: String, entity: String, _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ListQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControls
            func create(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        \.entity
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "acl"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil) {
            self.generation = generation
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create.ProjectTeam?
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
            projectTeam: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create.ProjectTeam? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create {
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
