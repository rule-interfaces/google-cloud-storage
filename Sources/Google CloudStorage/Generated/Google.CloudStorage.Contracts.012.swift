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

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func rewrite(
                sourceBucket: String,
                sourceObject: String,
                destinationBucket: String,
                destinationObject: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RewriteResponse
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Rewrite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.sourceBucket
        "o"
        \.sourceObject
        "rewriteTo/b"
        \.destinationBucket
        "o"
        \.destinationObject
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RewriteQuery: Hashable, Sendable, Form.Coded {
        @Named("destinationKmsKeyName")
        public var destinationKmsKeyName: String?
        @Named("destinationPredefinedAcl")
        public var destinationPredefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.DestinationPredefinedAcl?
        @Named("dropContextGroups")
        public var dropContextGroups: [String]?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceGenerationMatch")
        public var ifSourceGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceGenerationNotMatch")
        public var ifSourceGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceMetagenerationMatch")
        public var ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceMetagenerationNotMatch")
        public var ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("maxBytesRewrittenPerCall")
        public var maxBytesRewrittenPerCall: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.Projection?
        @Named("rewriteToken")
        public var rewriteToken: String?
        @Named("sourceGeneration")
        public var sourceGeneration: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            destinationKmsKeyName: String? = nil,
            destinationPredefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.DestinationPredefinedAcl? = nil,
            dropContextGroups: [String]? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            maxBytesRewrittenPerCall: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.Projection? = nil,
            rewriteToken: String? = nil,
            sourceGeneration: Coder::Coder.Text<Int64>? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.destinationKmsKeyName = destinationKmsKeyName
            self.destinationPredefinedAcl = destinationPredefinedAcl
            self.dropContextGroups = dropContextGroups
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.ifSourceGenerationMatch = ifSourceGenerationMatch
            self.ifSourceGenerationNotMatch = ifSourceGenerationNotMatch
            self.ifSourceMetagenerationMatch = ifSourceMetagenerationMatch
            self.ifSourceMetagenerationNotMatch = ifSourceMetagenerationNotMatch
            self.maxBytesRewrittenPerCall = maxBytesRewrittenPerCall
            self.projection = projection
            self.rewriteToken = rewriteToken
            self.sourceGeneration = sourceGeneration
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rewrite: Hashable, Sendable, JSON.Coded {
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
        public var contexts: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.CustomerEncryption?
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
        public var owner: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Retention?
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
        public var zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.ZonalAvailabilityInfo?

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
            contexts: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.CustomerEncryption? = nil,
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
            owner: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Owner? = nil,
            restoreToken: String? = nil,
            retention: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.Retention? = nil,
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
            zonalAvailabilityInfo: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite.ZonalAvailabilityInfo? = nil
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.DestinationPredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery {
    public enum DestinationPredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite {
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

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}
