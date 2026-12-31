import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iam: Iam.Interface, Sendable {
        public protocol Interface {
            var testPermissions: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions { get }
            func get(
                bucket: String,
                managedFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy
            func replace(
                bucket: String,
                managedFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        "iam"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        "iam"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("optionsRequestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, userProject: String? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request {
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

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var bindings: [GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace.Bindings]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var kind: String?
        @Named("resourceId")
        public var resourceId: String?
        public var version: Int32?

        public init(
            bindings: [GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace.Bindings]? = nil,
            etag: IETF.RFC.`4648`.Base64.Bytes? = nil,
            kind: String? = nil,
            resourceId: String? = nil,
            version: Int32? = nil
        ) {
            self.bindings = bindings
            self.etag = etag
            self.kind = kind
            self.resourceId = resourceId
            self.version = version
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var condition: Google.CloudStorage.Expr?
        public var members: [String]?
        public var role: String?

        public init(condition: Google.CloudStorage.Expr? = nil, members: [String]? = nil, role: String? = nil) {
            self.condition = condition
            self.members = members
            self.role = role
        }
    }
}
