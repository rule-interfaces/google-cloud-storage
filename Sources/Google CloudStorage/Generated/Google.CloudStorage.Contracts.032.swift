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
    public struct RapidCaches: RapidCaches.Interface, Sendable {
        public protocol Interface {
            func disable(bucket: String, rapidCacheId: String) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func get(bucket: String, rapidCacheId: String) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RapidCache
            func update(
                bucket: String,
                rapidCacheId: String,
                _ request: GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RapidCaches
            func create(
                bucket: String,
                _ request: GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "rapidCaches"
        \.rapidCacheId
        "disable"
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "rapidCaches"
        \.rapidCacheId
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "rapidCaches"
        \.rapidCacheId
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "rapidCaches"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "rapidCaches"
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("admissionPolicy")
        public var admissionPolicy: String?
        public var bucket: String?
        @Named("cacheType")
        public var cacheType: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("ingestOnWrite")
        public var ingestOnWrite: Bool?
        public var kind: String?
        @Named("pendingUpdate")
        public var pendingUpdate: Bool?
        @Named("rapidCacheId")
        public var rapidCacheId: String?
        @Named("selfLink")
        public var selfLink: String?
        public var state: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zone: String?

        public init(
            admissionPolicy: String? = nil,
            bucket: String? = nil,
            cacheType: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            ingestOnWrite: Bool? = nil,
            kind: String? = nil,
            pendingUpdate: Bool? = nil,
            rapidCacheId: String? = nil,
            selfLink: String? = nil,
            state: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zone: String? = nil
        ) {
            self.admissionPolicy = admissionPolicy
            self.bucket = bucket
            self.cacheType = cacheType
            self.createTime = createTime
            self.id = id
            self.ingestOnWrite = ingestOnWrite
            self.kind = kind
            self.pendingUpdate = pendingUpdate
            self.rapidCacheId = rapidCacheId
            self.selfLink = selfLink
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
            self.zone = zone
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("admissionPolicy")
        public var admissionPolicy: String?
        public var bucket: String?
        @Named("cacheType")
        public var cacheType: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("ingestOnWrite")
        public var ingestOnWrite: Bool?
        public var kind: String?
        @Named("pendingUpdate")
        public var pendingUpdate: Bool?
        @Named("rapidCacheId")
        public var rapidCacheId: String?
        @Named("selfLink")
        public var selfLink: String?
        public var state: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zone: String?

        public init(
            admissionPolicy: String? = nil,
            bucket: String? = nil,
            cacheType: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            ingestOnWrite: Bool? = nil,
            kind: String? = nil,
            pendingUpdate: Bool? = nil,
            rapidCacheId: String? = nil,
            selfLink: String? = nil,
            state: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zone: String? = nil
        ) {
            self.admissionPolicy = admissionPolicy
            self.bucket = bucket
            self.cacheType = cacheType
            self.createTime = createTime
            self.id = id
            self.ingestOnWrite = ingestOnWrite
            self.kind = kind
            self.pendingUpdate = pendingUpdate
            self.rapidCacheId = rapidCacheId
            self.selfLink = selfLink
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
            self.zone = zone
        }
    }
}
