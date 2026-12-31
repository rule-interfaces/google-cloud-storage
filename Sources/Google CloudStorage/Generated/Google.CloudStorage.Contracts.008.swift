public import Coder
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

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iam: Iam.Interface, Sendable {
        public protocol Interface {
            var testPermissions: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.TestPermissions { get }
            func get(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy
            func replace(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "iam"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "iam"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var bindings: [GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace.Bindings]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var kind: String?
        @Named("resourceId")
        public var resourceId: String?
        public var version: Int32?

        public init(
            bindings: [GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace.Bindings]? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace {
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
