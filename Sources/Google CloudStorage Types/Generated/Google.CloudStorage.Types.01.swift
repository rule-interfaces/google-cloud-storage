public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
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
        public var contexts: Google.CloudStorage.Object.Contexts?
        public var crc32c: String?
        @Named("customTime")
        public var customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("customerEncryption")
        public var customerEncryption: Google.CloudStorage.Object.CustomerEncryption?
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
        public var owner: Google.CloudStorage.Object.Owner?
        @Named("restoreToken")
        public var restoreToken: String?
        public var retention: Google.CloudStorage.Object.Retention?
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
        public var zonalAvailabilityInfo: Google.CloudStorage.Object.ZonalAvailabilityInfo?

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
            contexts: Google.CloudStorage.Object.Contexts? = nil,
            crc32c: String? = nil,
            customTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerEncryption: Google.CloudStorage.Object.CustomerEncryption? = nil,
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
            owner: Google.CloudStorage.Object.Owner? = nil,
            restoreToken: String? = nil,
            retention: Google.CloudStorage.Object.Retention? = nil,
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
            zonalAvailabilityInfo: Google.CloudStorage.Object.ZonalAvailabilityInfo? = nil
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

extension Google.CloudStorage.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contexts: Hashable, Sendable, JSON.Coded {
        public var custom: [String: Google.CloudStorage.ObjectCustomContextPayload]?

        public init(custom: [String: Google.CloudStorage.ObjectCustomContextPayload]? = nil) {
            self.custom = custom
        }
    }
}

extension Google.CloudStorage.Object {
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

extension Google.CloudStorage.Object {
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

extension Google.CloudStorage.Object {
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

extension Google.CloudStorage.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonalAvailabilityInfo: Hashable, Sendable, JSON.Coded {
        @Named("availableZones")
        public var availableZones: [String]?

        public init(availableZones: [String]? = nil) {
            self.availableZones = availableZones
        }
    }
}
