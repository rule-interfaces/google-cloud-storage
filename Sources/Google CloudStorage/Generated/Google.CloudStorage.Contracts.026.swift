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

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestPermissions: TestPermissions.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                managedFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.TestIamPermissionsResponse
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        "iam/testPermissions"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var permissions: [String]
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(permissions: [String], userProject: String? = nil, fields: String? = nil) {
            self.permissions = permissions
            self.userProject = userProject
            self.fields = fields
        }
    }
}
