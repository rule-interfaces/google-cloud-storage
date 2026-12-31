public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudStorageContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HmacKeys: HmacKeys.Interface, Sendable {
        public protocol Interface {
            func list(projectId: String, _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeysMetadata
            func create(projectId: String, _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.CreateQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKey
            func get(
                projectId: String,
                accessId: String,
                _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata
            func replace(
                projectId: String,
                accessId: String,
                _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata
            func delete(projectId: String, accessId: String, _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
        }
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/projects"
        \.projectId
        "hmacKeys"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/projects"
        \.projectId
        "hmacKeys"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.CreateQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/projects"
        \.projectId
        "hmacKeys"
        \.accessId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/projects"
        \.projectId
        "hmacKeys"
        \.accessId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/projects"
        \.projectId
        "hmacKeys"
        \.accessId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("showDeletedKeys")
        public var showDeletedKeys: Bool?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(maxResults: UInt32? = nil, pageToken: String? = nil, serviceAccountEmail: String? = nil, showDeletedKeys: Bool? = nil, userProject: String? = nil, fields: String? = nil) {
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.serviceAccountEmail = serviceAccountEmail
            self.showDeletedKeys = showDeletedKeys
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(serviceAccountEmail: String, userProject: String? = nil, fields: String? = nil) {
            self.serviceAccountEmail = serviceAccountEmail
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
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

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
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

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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

extension GoogleCloudStorageContracts.API.Projects.HmacKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?

        public init(userProject: String? = nil) {
            self.userProject = userProject
        }
    }
}
