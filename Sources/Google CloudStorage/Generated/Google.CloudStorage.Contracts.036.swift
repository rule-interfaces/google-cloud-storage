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

extension GoogleCloudStorageContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceAccount: ServiceAccount.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                _ query: GoogleCloudStorageContracts.API.Projects.ServiceAccount.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ServiceAccount
        }
    }
}

extension GoogleCloudStorageContracts.API.Projects.ServiceAccount: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Projects.ServiceAccount.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/projects"
        \.projectId
        "serviceAccount"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Projects.ServiceAccount.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Projects.ServiceAccount {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Projects.ServiceAccount.Request {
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
