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

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkRestore: BulkRestore.Interface, Sendable {
        public protocol Interface {
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "o/bulkRestore"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowOverwrite")
        public var allowOverwrite: Bool?
        @Named("copySourceAcl")
        public var copySourceAcl: Bool?
        @Named("createdAfterTime")
        public var createdAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createdBeforeTime")
        public var createdBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("matchGlobs")
        public var matchGlobs: [String]?
        @Named("softDeletedAfterTime")
        public var softDeletedAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("softDeletedBeforeTime")
        public var softDeletedBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            allowOverwrite: Bool? = nil,
            copySourceAcl: Bool? = nil,
            createdAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            matchGlobs: [String]? = nil,
            softDeletedAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            softDeletedBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.allowOverwrite = allowOverwrite
            self.copySourceAcl = copySourceAcl
            self.createdAfterTime = createdAfterTime
            self.createdBeforeTime = createdBeforeTime
            self.matchGlobs = matchGlobs
            self.softDeletedAfterTime = softDeletedAfterTime
            self.softDeletedBeforeTime = softDeletedBeforeTime
        }
    }
}
