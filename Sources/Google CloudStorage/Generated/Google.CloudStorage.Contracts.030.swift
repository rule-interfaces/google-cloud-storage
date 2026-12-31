public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudStorage_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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

extension GoogleCloudStorageContracts.API.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func advanceRelocateBucket(
                bucket: String,
                operationId: String,
                _ request: GoogleCloudStorageContracts.API.Buckets.Operations.Request.AdvanceRelocateBucket
            ) async throws(Google.CloudStorage.Failure)
            func cancel(bucket: String, operationId: String) async throws(Google.CloudStorage.Failure)
            func get(
                bucket: String,
                operationId: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Operations.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func list(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Operations.Request.ListQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Operations.AdvanceRelocateBucket: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "operations"
        \.operationId
        "advanceRelocateBucket"
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Operations.Request.AdvanceRelocateBucket.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "operations"
        \.operationId
        "cancel"
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "operations"
        \.operationId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Operations.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "operations"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Operations.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvanceRelocateBucket: Hashable, Sendable, JSON.Coded {
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.expireTime = expireTime
            self.ttl = ttl
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
