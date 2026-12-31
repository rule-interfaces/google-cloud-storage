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

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func rename(
                bucket: String,
                sourceFolder: String,
                destinationFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Request.RenameQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Rename: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "folders"
        \.sourceFolder
        "renameTo/folders"
        \.destinationFolder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Request.RenameQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RenameQuery: Hashable, Sendable, Form.Coded {
        @Named("ifSourceMetagenerationMatch")
        public var ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceMetagenerationNotMatch")
        public var ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var fields: String?

        public init(ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil, fields: String? = nil) {
            self.ifSourceMetagenerationMatch = ifSourceMetagenerationMatch
            self.ifSourceMetagenerationNotMatch = ifSourceMetagenerationNotMatch
            self.fields = fields
        }
    }
}
