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
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var renameTo: GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo { get }
            func get(bucket: String, folder: String, _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.GetQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folder
            func delete(bucket: String, folder: String, _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func deleteRecursive(
                bucket: String,
                folder: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteRecursiveQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folders
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folder
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "folders"
        \.folder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "folders"
        \.folder
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.DeleteRecursive: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "folders"
        \.folder
        "deleteRecursive"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteRecursiveQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "folders"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "folders"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Folders.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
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

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?

        public init(ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteRecursiveQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("endOffset")
        public var endOffset: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var prefix: String?
        @Named("startOffset")
        public var startOffset: String?
        public var fields: String?

        public init(delimiter: String? = nil, endOffset: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, prefix: String? = nil, startOffset: String? = nil, fields: String? = nil) {
            self.delimiter = delimiter
            self.endOffset = endOffset
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.prefix = prefix
            self.startOffset = startOffset
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var recursive: Bool?
        public var fields: String?

        public init(recursive: Bool? = nil, fields: String? = nil) {
            self.recursive = recursive
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("pendingRenameInfo")
        public var pendingRenameInfo: GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create.PendingRenameInfo?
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
            pendingRenameInfo: GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create.PendingRenameInfo? = nil,
            selfLink: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.kind = kind
            self.metageneration = metageneration
            self.name = name
            self.pendingRenameInfo = pendingRenameInfo
            self.selfLink = selfLink
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingRenameInfo: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
