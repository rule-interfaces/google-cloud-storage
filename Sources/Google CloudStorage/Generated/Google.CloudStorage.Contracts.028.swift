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

extension GoogleCloudStorageContracts.API.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ManagedFolders: ManagedFolders.Interface, Sendable {
        public protocol Interface {
            var iam: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam { get }
            func get(
                bucket: String,
                managedFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder
            func update(
                bucket: String,
                managedFolder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder
            func delete(bucket: String, managedFolder: String, _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolders
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "managedFolders"
        \.managedFolder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "managedFolders"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "managedFolders"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var fields: String?

        public init(ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil, fields: String? = nil) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var fields: String?

        public init(ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil, fields: String? = nil) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("rapidCacheConfig")
        public var rapidCacheConfig: Google.CloudStorage.RapidCacheConfig?
        @Named("selfLink")
        public var selfLink: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bucket: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            rapidCacheConfig: Google.CloudStorage.RapidCacheConfig? = nil,
            selfLink: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.kind = kind
            self.metageneration = metageneration
            self.name = name
            self.rapidCacheConfig = rapidCacheConfig
            self.selfLink = selfLink
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("allowNonEmpty")
        public var allowNonEmpty: Bool?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?

        public init(allowNonEmpty: Bool? = nil, ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil) {
            self.allowNonEmpty = allowNonEmpty
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var prefix: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, prefix: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.prefix = prefix
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("rapidCacheConfig")
        public var rapidCacheConfig: Google.CloudStorage.RapidCacheConfig?
        @Named("selfLink")
        public var selfLink: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bucket: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            rapidCacheConfig: Google.CloudStorage.RapidCacheConfig? = nil,
            selfLink: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.kind = kind
            self.metageneration = metageneration
            self.name = name
            self.rapidCacheConfig = rapidCacheConfig
            self.selfLink = selfLink
            self.updateTime = updateTime
        }
    }
}
