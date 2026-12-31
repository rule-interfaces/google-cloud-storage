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

extension GoogleCloudStorageContracts.API.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StorageLayout: StorageLayout.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.StorageLayout.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketStorageLayout
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.StorageLayout: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.StorageLayout.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "storageLayout"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.StorageLayout.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.StorageLayout {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.StorageLayout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var prefix: String?
        public var fields: String?

        public init(prefix: String? = nil, fields: String? = nil) {
            self.prefix = prefix
            self.fields = fields
        }
    }
}
