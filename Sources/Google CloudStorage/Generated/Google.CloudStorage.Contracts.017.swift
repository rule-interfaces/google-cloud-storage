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
    public struct AnywhereCaches: AnywhereCaches.Interface, Sendable {
        public protocol Interface {
            func disable(
                bucket: String,
                anywhereCacheId: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.DisableQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache
            func get(
                bucket: String,
                anywhereCacheId: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache
            func update(
                bucket: String,
                anywhereCacheId: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCaches
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func resume(
                bucket: String,
                anywhereCacheId: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.ResumeQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        \.anywhereCacheId
        "disable"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.DisableQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        \.anywhereCacheId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        \.anywhereCacheId
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "anywhereCaches"
        \.anywhereCacheId
        "resume"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.ResumeQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DisableQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("admissionPolicy")
        public var admissionPolicy: String?
        @Named("anywhereCacheId")
        public var anywhereCacheId: String?
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("ingestOnWrite")
        public var ingestOnWrite: Bool?
        public var kind: String?
        @Named("pendingUpdate")
        public var pendingUpdate: Bool?
        @Named("selfLink")
        public var selfLink: String?
        public var state: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zone: String?

        public init(
            admissionPolicy: String? = nil,
            anywhereCacheId: String? = nil,
            bucket: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            ingestOnWrite: Bool? = nil,
            kind: String? = nil,
            pendingUpdate: Bool? = nil,
            selfLink: String? = nil,
            state: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zone: String? = nil
        ) {
            self.admissionPolicy = admissionPolicy
            self.anywhereCacheId = anywhereCacheId
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.ingestOnWrite = ingestOnWrite
            self.kind = kind
            self.pendingUpdate = pendingUpdate
            self.selfLink = selfLink
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
            self.zone = zone
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("admissionPolicy")
        public var admissionPolicy: String?
        @Named("anywhereCacheId")
        public var anywhereCacheId: String?
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("ingestOnWrite")
        public var ingestOnWrite: Bool?
        public var kind: String?
        @Named("pendingUpdate")
        public var pendingUpdate: Bool?
        @Named("selfLink")
        public var selfLink: String?
        public var state: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var zone: String?

        public init(
            admissionPolicy: String? = nil,
            anywhereCacheId: String? = nil,
            bucket: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            ingestOnWrite: Bool? = nil,
            kind: String? = nil,
            pendingUpdate: Bool? = nil,
            selfLink: String? = nil,
            state: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zone: String? = nil
        ) {
            self.admissionPolicy = admissionPolicy
            self.anywhereCacheId = anywhereCacheId
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.ingestOnWrite = ingestOnWrite
            self.kind = kind
            self.pendingUpdate = pendingUpdate
            self.selfLink = selfLink
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
            self.zone = zone
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResumeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
