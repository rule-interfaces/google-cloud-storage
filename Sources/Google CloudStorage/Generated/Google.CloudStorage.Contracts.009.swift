public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery,
                _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> HTTP.Reply.Message<GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "resumable/upload/storage/v1/b"
        \.bucket
        "o"
        HTTP.Query.Pair("uploadType", "resumable")
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.self)
        HTTP.Header.record(GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders>, HTTP.Reply.Nothing>,
            Google.CloudStorage.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders.self), HTTP.Reply.Nothing()), or: Google.CloudStorage.Failure.refusal)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request {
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
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.Projection?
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
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.Projection? = nil,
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var xUploadContentType: String?
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request {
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
        public var contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.CustomerEncryption?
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
        public var owner: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Retention?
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
        public var zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.ZonalAvailabilityInfo?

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
            contexts: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.CustomerEncryption? = nil,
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
            owner: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Owner? = nil,
            restoreToken: String? = nil,
            retention: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.Retention? = nil,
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
            zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create.ZonalAvailabilityInfo? = nil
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable {
    public enum Reply {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders {
    public static var names: [String] { ["X-Upload-Content-Type", "X-Upload-Content-Length"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xUploadContentType: values.xUploadContentType, xUploadContentLength: values.xUploadContentLength)
    }

    public var values: Values { .init(xUploadContentType: xUploadContentType, xUploadContentLength: xUploadContentLength) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Upload-Content-Type")
        public var xUploadContentType: String?
        @Named("X-Upload-Content-Length")
        public var xUploadContentLength: Int64?

        public init(xUploadContentType: String? = nil, xUploadContentLength: Int64? = nil) {
            self.xUploadContentType = xUploadContentType
            self.xUploadContentLength = xUploadContentLength
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
