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
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            var download: GoogleCloudStorageContracts.API.Buckets.Objects.Download { get }
            var upload: GoogleCloudStorageContracts.API.Buckets.Objects.Upload { get }
            var acl: GoogleCloudStorageContracts.API.Buckets.Objects.Acl { get }
            var bulkRestore: GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore { get }
            var copyTo: GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo { get }
            var iam: GoogleCloudStorageContracts.API.Buckets.Objects.Iam { get }
            var resumable: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable { get }
            var moveTo: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo { get }
            var rewriteTo: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo { get }
            var viewFullContext: GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext { get }
            func compose(
                destinationBucket: String,
                destinationObject: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func get(bucket: String, object: String, _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func replace(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func update(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func delete(bucket: String, object: String, _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Objects
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func restore(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Compose: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.destinationBucket
        "o"
        \.destinationObject
        "compose"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "o"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        "restore"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ComposeQuery: Hashable, Sendable, Form.Coded {
        @Named("destinationPredefinedAcl")
        public var destinationPredefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery.DestinationPredefinedAcl?
        @Named("dropContextGroups")
        public var dropContextGroups: [String]?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            destinationPredefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery.DestinationPredefinedAcl? = nil,
            dropContextGroups: [String]? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            kmsKeyName: String? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.destinationPredefinedAcl = destinationPredefinedAcl
            self.dropContextGroups = dropContextGroups
            self.ifGenerationMatch = ifGenerationMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.kmsKeyName = kmsKeyName
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Compose: Hashable, Sendable, JSON.Coded {
        @Named("deleteSourceObjects")
        public var deleteSourceObjects: Bool?
        public var destination: Google.CloudStorage.Object?
        public var kind: String?
        @Named("sourceObjects")
        public var sourceObjects: [GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects]?

        @inline(never)
        public init(
            deleteSourceObjects: Bool? = nil,
            destination: Google.CloudStorage.Object? = nil,
            kind: String? = nil,
            sourceObjects: [GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects]? = nil
        ) {
            self.deleteSourceObjects = deleteSourceObjects
            self.destination = destination
            self.kind = kind
            self.sourceObjects = sourceObjects
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery.Projection?
        @Named("restoreToken")
        public var restoreToken: String?
        @Named("softDeleted")
        public var softDeleted: Bool?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery.Projection? = nil,
            restoreToken: String? = nil,
            softDeleted: Bool? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.projection = projection
            self.restoreToken = restoreToken
            self.softDeleted = softDeleted
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("overrideUnlockedRetention")
        public var overrideUnlockedRetention: Bool?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            overrideUnlockedRetention: Bool? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.overrideUnlockedRetention = overrideUnlockedRetention
            self.predefinedAcl = predefinedAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.ObjectAccessControl]?
        public var bucket: String?
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("componentCount")
        public var componentCount: Int32?
        @Named("contentDisposition")
        public var contentDisposition: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("contentLanguage")
        public var contentLanguage: String?
        @Named("contentType")
        public var contentType: String?
        public var contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.CustomerEncryption?
        public var etag: String?
        @Named("eventBasedHold")
        public var eventBasedHold: Bool?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("md5Hash")
        public var md5Hash: String?
        @Named("mediaLink")
        public var mediaLink: String?
        public var metadata: [String: String]?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Retention?
        @Named("retentionExpirationTime")
        public var retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("selfLink")
        public var selfLink: String?
        public var size: Coder::Coder.Text<UInt64>?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("temporaryHold")
        public var temporaryHold: Bool?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeDeleted")
        public var timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeFinalized")
        public var timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeStorageClassUpdated")
        public var timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("zonalAvailabilityInfo")
        public var zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.ZonalAvailabilityInfo?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            bucket: String? = nil,
            cacheControl: String? = nil,
            componentCount: Int32? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentType: String? = nil,
            contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.CustomerEncryption? = nil,
            etag: String? = nil,
            eventBasedHold: Bool? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            kmsKeyName: String? = nil,
            md5Hash: String? = nil,
            mediaLink: String? = nil,
            metadata: [String: String]? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Owner? = nil,
            restoreToken: String? = nil,
            retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.Retention? = nil,
            retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            selfLink: String? = nil,
            size: Coder::Coder.Text<UInt64>? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            temporaryHold: Bool? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace.ZonalAvailabilityInfo? = nil
        ) {
            self.acl = acl
            self.bucket = bucket
            self.cacheControl = cacheControl
            self.componentCount = componentCount
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentType = contentType
            self.contexts = contexts
            self.crc32c = crc32c
            self.customTime = customTime
            self.customerEncryption = customerEncryption
            self.etag = etag
            self.eventBasedHold = eventBasedHold
            self.generation = generation
            self.hardDeleteTime = hardDeleteTime
            self.id = id
            self.kind = kind
            self.kmsKeyName = kmsKeyName
            self.md5Hash = md5Hash
            self.mediaLink = mediaLink
            self.metadata = metadata
            self.metageneration = metageneration
            self.name = name
            self.owner = owner
            self.restoreToken = restoreToken
            self.retention = retention
            self.retentionExpirationTime = retentionExpirationTime
            self.selfLink = selfLink
            self.size = size
            self.softDeleteTime = softDeleteTime
            self.storageClass = storageClass
            self.temporaryHold = temporaryHold
            self.timeCreated = timeCreated
            self.timeDeleted = timeDeleted
            self.timeFinalized = timeFinalized
            self.timeStorageClassUpdated = timeStorageClassUpdated
            self.updated = updated
            self.zonalAvailabilityInfo = zonalAvailabilityInfo
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("overrideUnlockedRetention")
        public var overrideUnlockedRetention: Bool?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            overrideUnlockedRetention: Bool? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.overrideUnlockedRetention = overrideUnlockedRetention
            self.predefinedAcl = predefinedAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.ObjectAccessControl]?
        public var bucket: String?
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("componentCount")
        public var componentCount: Int32?
        @Named("contentDisposition")
        public var contentDisposition: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("contentLanguage")
        public var contentLanguage: String?
        @Named("contentType")
        public var contentType: String?
        public var contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.CustomerEncryption?
        public var etag: String?
        @Named("eventBasedHold")
        public var eventBasedHold: Bool?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("md5Hash")
        public var md5Hash: String?
        @Named("mediaLink")
        public var mediaLink: String?
        public var metadata: [String: String]?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Retention?
        @Named("retentionExpirationTime")
        public var retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("selfLink")
        public var selfLink: String?
        public var size: Coder::Coder.Text<UInt64>?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("temporaryHold")
        public var temporaryHold: Bool?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeDeleted")
        public var timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeFinalized")
        public var timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeStorageClassUpdated")
        public var timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("zonalAvailabilityInfo")
        public var zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.ZonalAvailabilityInfo?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            bucket: String? = nil,
            cacheControl: String? = nil,
            componentCount: Int32? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentType: String? = nil,
            contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.CustomerEncryption? = nil,
            etag: String? = nil,
            eventBasedHold: Bool? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            kmsKeyName: String? = nil,
            md5Hash: String? = nil,
            mediaLink: String? = nil,
            metadata: [String: String]? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Owner? = nil,
            restoreToken: String? = nil,
            retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.Retention? = nil,
            retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            selfLink: String? = nil,
            size: Coder::Coder.Text<UInt64>? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            temporaryHold: Bool? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update.ZonalAvailabilityInfo? = nil
        ) {
            self.acl = acl
            self.bucket = bucket
            self.cacheControl = cacheControl
            self.componentCount = componentCount
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentType = contentType
            self.contexts = contexts
            self.crc32c = crc32c
            self.customTime = customTime
            self.customerEncryption = customerEncryption
            self.etag = etag
            self.eventBasedHold = eventBasedHold
            self.generation = generation
            self.hardDeleteTime = hardDeleteTime
            self.id = id
            self.kind = kind
            self.kmsKeyName = kmsKeyName
            self.md5Hash = md5Hash
            self.mediaLink = mediaLink
            self.metadata = metadata
            self.metageneration = metageneration
            self.name = name
            self.owner = owner
            self.restoreToken = restoreToken
            self.retention = retention
            self.retentionExpirationTime = retentionExpirationTime
            self.selfLink = selfLink
            self.size = size
            self.softDeleteTime = softDeleteTime
            self.storageClass = storageClass
            self.temporaryHold = temporaryHold
            self.timeCreated = timeCreated
            self.timeDeleted = timeDeleted
            self.timeFinalized = timeFinalized
            self.timeStorageClassUpdated = timeStorageClassUpdated
            self.updated = updated
            self.zonalAvailabilityInfo = zonalAvailabilityInfo
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            userProject: String? = nil
        ) {
            self.generation = generation
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var delimiter: String?
        @Named("endOffset")
        public var endOffset: String?
        public var filter: String?
        @Named("includeFoldersAsPrefixes")
        public var includeFoldersAsPrefixes: Bool?
        @Named("includeTrailingDelimiter")
        public var includeTrailingDelimiter: Bool?
        @Named("matchGlob")
        public var matchGlob: String?
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var prefix: String?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery.Projection?
        @Named("softDeleted")
        public var softDeleted: Bool?
        @Named("startOffset")
        public var startOffset: String?
        @Named("userProject")
        public var userProject: String?
        public var versions: Bool?
        public var fields: String?

        public init(
            delimiter: String? = nil,
            endOffset: String? = nil,
            filter: String? = nil,
            includeFoldersAsPrefixes: Bool? = nil,
            includeTrailingDelimiter: Bool? = nil,
            matchGlob: String? = nil,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            prefix: String? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery.Projection? = nil,
            softDeleted: Bool? = nil,
            startOffset: String? = nil,
            userProject: String? = nil,
            versions: Bool? = nil,
            fields: String? = nil
        ) {
            self.delimiter = delimiter
            self.endOffset = endOffset
            self.filter = filter
            self.includeFoldersAsPrefixes = includeFoldersAsPrefixes
            self.includeTrailingDelimiter = includeTrailingDelimiter
            self.matchGlob = matchGlob
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.prefix = prefix
            self.projection = projection
            self.softDeleted = softDeleted
            self.startOffset = startOffset
            self.userProject = userProject
            self.versions = versions
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        public var name: String?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            contentEncoding: String? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            kmsKeyName: String? = nil,
            name: String? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.contentEncoding = contentEncoding
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.kmsKeyName = kmsKeyName
            self.name = name
            self.predefinedAcl = predefinedAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.ObjectAccessControl]?
        public var bucket: String?
        @Named("cacheControl")
        public var cacheControl: String?
        @Named("componentCount")
        public var componentCount: Int32?
        @Named("contentDisposition")
        public var contentDisposition: String?
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("contentLanguage")
        public var contentLanguage: String?
        @Named("contentType")
        public var contentType: String?
        public var contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.CustomerEncryption?
        public var etag: String?
        @Named("eventBasedHold")
        public var eventBasedHold: Bool?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("md5Hash")
        public var md5Hash: String?
        @Named("mediaLink")
        public var mediaLink: String?
        public var metadata: [String: String]?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Retention?
        @Named("retentionExpirationTime")
        public var retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("selfLink")
        public var selfLink: String?
        public var size: Coder::Coder.Text<UInt64>?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("temporaryHold")
        public var temporaryHold: Bool?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeDeleted")
        public var timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeFinalized")
        public var timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("timeStorageClassUpdated")
        public var timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("zonalAvailabilityInfo")
        public var zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.ZonalAvailabilityInfo?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            bucket: String? = nil,
            cacheControl: String? = nil,
            componentCount: Int32? = nil,
            contentDisposition: String? = nil,
            contentEncoding: String? = nil,
            contentLanguage: String? = nil,
            contentType: String? = nil,
            contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.CustomerEncryption? = nil,
            etag: String? = nil,
            eventBasedHold: Bool? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            kmsKeyName: String? = nil,
            md5Hash: String? = nil,
            mediaLink: String? = nil,
            metadata: [String: String]? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Owner? = nil,
            restoreToken: String? = nil,
            retention: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.Retention? = nil,
            retentionExpirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            selfLink: String? = nil,
            size: Coder::Coder.Text<UInt64>? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            temporaryHold: Bool? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeFinalized: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeStorageClassUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create.ZonalAvailabilityInfo? = nil
        ) {
            self.acl = acl
            self.bucket = bucket
            self.cacheControl = cacheControl
            self.componentCount = componentCount
            self.contentDisposition = contentDisposition
            self.contentEncoding = contentEncoding
            self.contentLanguage = contentLanguage
            self.contentType = contentType
            self.contexts = contexts
            self.crc32c = crc32c
            self.customTime = customTime
            self.customerEncryption = customerEncryption
            self.etag = etag
            self.eventBasedHold = eventBasedHold
            self.generation = generation
            self.hardDeleteTime = hardDeleteTime
            self.id = id
            self.kind = kind
            self.kmsKeyName = kmsKeyName
            self.md5Hash = md5Hash
            self.mediaLink = mediaLink
            self.metadata = metadata
            self.metageneration = metageneration
            self.name = name
            self.owner = owner
            self.restoreToken = restoreToken
            self.retention = retention
            self.retentionExpirationTime = retentionExpirationTime
            self.selfLink = selfLink
            self.size = size
            self.softDeleteTime = softDeleteTime
            self.storageClass = storageClass
            self.temporaryHold = temporaryHold
            self.timeCreated = timeCreated
            self.timeDeleted = timeDeleted
            self.timeFinalized = timeFinalized
            self.timeStorageClassUpdated = timeStorageClassUpdated
            self.updated = updated
            self.zonalAvailabilityInfo = zonalAvailabilityInfo
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>
        @Named("copySourceAcl")
        public var copySourceAcl: Bool?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery.Projection?
        @Named("restoreToken")
        public var restoreToken: String?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>,
            copySourceAcl: Bool? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery.Projection? = nil,
            restoreToken: String? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.copySourceAcl = copySourceAcl
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.projection = projection
            self.restoreToken = restoreToken
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery.DestinationPredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery {
    public enum DestinationPredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectPreconditions: Hashable, Sendable, JSON.Coded {
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?

        public init(ifGenerationMatch: Coder::Coder.Text<Int64>? = nil) {
            self.ifGenerationMatch = ifGenerationMatch
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceObjects: Hashable, Sendable, JSON.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("objectPreconditions")
        public var objectPreconditions: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects.ObjectPreconditions?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            objectPreconditions: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects.ObjectPreconditions? = nil
        ) {
            self.generation = generation
            self.name = name
            self.objectPreconditions = objectPreconditions
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerEncryption: Hashable, Sendable, JSON.Coded {
        @Named("encryptionAlgorithm")
        public var encryptionAlgorithm: String?
        @Named("keySha256")
        public var keySha256: String?

        public init(encryptionAlgorithm: String? = nil, keySha256: String? = nil) {
            self.encryptionAlgorithm = encryptionAlgorithm
            self.keySha256 = keySha256
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        @Named("entityId")
        public var entityId: String?

        public init(entity: String? = nil, entityId: String? = nil) {
            self.entity = entity
            self.entityId = entityId
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retention: Hashable, Sendable, JSON.Coded {
        public var mode: String?
        @Named("retainUntilTime")
        public var retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(mode: String? = nil, retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.mode = mode
            self.retainUntilTime = retainUntilTime
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerEncryption: Hashable, Sendable, JSON.Coded {
        @Named("encryptionAlgorithm")
        public var encryptionAlgorithm: String?
        @Named("keySha256")
        public var keySha256: String?

        public init(encryptionAlgorithm: String? = nil, keySha256: String? = nil) {
            self.encryptionAlgorithm = encryptionAlgorithm
            self.keySha256 = keySha256
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        @Named("entityId")
        public var entityId: String?

        public init(entity: String? = nil, entityId: String? = nil) {
            self.entity = entity
            self.entityId = entityId
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retention: Hashable, Sendable, JSON.Coded {
        public var mode: String?
        @Named("retainUntilTime")
        public var retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(mode: String? = nil, retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.mode = mode
            self.retainUntilTime = retainUntilTime
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerEncryption: Hashable, Sendable, JSON.Coded {
        @Named("encryptionAlgorithm")
        public var encryptionAlgorithm: String?
        @Named("keySha256")
        public var keySha256: String?

        public init(encryptionAlgorithm: String? = nil, keySha256: String? = nil) {
            self.encryptionAlgorithm = encryptionAlgorithm
            self.keySha256 = keySha256
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var entity: String?
        @Named("entityId")
        public var entityId: String?

        public init(entity: String? = nil, entityId: String? = nil) {
            self.entity = entity
            self.entityId = entityId
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retention: Hashable, Sendable, JSON.Coded {
        public var mode: String?
        @Named("retainUntilTime")
        public var retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(mode: String? = nil, retainUntilTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.mode = mode
            self.retainUntilTime = retainUntilTime
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}
