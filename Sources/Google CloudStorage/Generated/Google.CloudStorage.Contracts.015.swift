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
import JSON

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ViewFullContext: ViewFullContext.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectFullContext
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "viewFullContext"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("contextKey")
        public var contextKey: String
        public var generation: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(contextKey: String, generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) {
            self.contextKey = contextKey
            self.generation = generation
            self.userProject = userProject
            self.fields = fields
        }
    }
}
