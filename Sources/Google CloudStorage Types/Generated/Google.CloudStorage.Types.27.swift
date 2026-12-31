public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bucket: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.BucketAccessControl]?
        public var autoclass: Google.CloudStorage.Bucket.Autoclass?
        public var billing: Google.CloudStorage.Bucket.Billing?
        public var cors: [Google.CloudStorage.Bucket.Cors]?
        @Named("customPlacementConfig")
        public var customPlacementConfig: Google.CloudStorage.Bucket.CustomPlacementConfig?
        @Named("defaultEventBasedHold")
        public var defaultEventBasedHold: Bool?
        @Named("defaultObjectAcl")
        public var defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]?
        public var encryption: Google.CloudStorage.Bucket.Encryption?
        public var etag: String?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hierarchicalNamespace")
        public var hierarchicalNamespace: Google.CloudStorage.Bucket.HierarchicalNamespace?
        @Named("iamConfiguration")
        public var iamConfiguration: Google.CloudStorage.Bucket.IamConfiguration?
        public var id: String?
        @Named("ipFilter")
        public var ipFilter: Google.CloudStorage.Bucket.IpFilter?
        public var kind: String?
        public var labels: [String: String]?
        public var lifecycle: Google.CloudStorage.Bucket.Lifecycle?
        public var location: String?
        @Named("locationType")
        public var locationType: String?
        public var logging: Google.CloudStorage.Bucket.Logging?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("objectRetention")
        public var objectRetention: Google.CloudStorage.Bucket.ObjectRetention?
        public var owner: Google.CloudStorage.Bucket.Owner?
        @Named("projectNumber")
        public var projectNumber: Coder::Coder.Text<UInt64>?
        @Named("retentionPolicy")
        public var retentionPolicy: Google.CloudStorage.Bucket.RetentionPolicy?
        public var rpo: String?
        @Named("satisfiesPZI")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPZS")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("softDeletePolicy")
        public var softDeletePolicy: Google.CloudStorage.Bucket.SoftDeletePolicy?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var versioning: Google.CloudStorage.Bucket.Versioning?
        public var website: Google.CloudStorage.Bucket.Website?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.BucketAccessControl]? = nil,
            autoclass: Google.CloudStorage.Bucket.Autoclass? = nil,
            billing: Google.CloudStorage.Bucket.Billing? = nil,
            cors: [Google.CloudStorage.Bucket.Cors]? = nil,
            customPlacementConfig: Google.CloudStorage.Bucket.CustomPlacementConfig? = nil,
            defaultEventBasedHold: Bool? = nil,
            defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            encryption: Google.CloudStorage.Bucket.Encryption? = nil,
            etag: String? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hierarchicalNamespace: Google.CloudStorage.Bucket.HierarchicalNamespace? = nil,
            iamConfiguration: Google.CloudStorage.Bucket.IamConfiguration? = nil,
            id: String? = nil,
            ipFilter: Google.CloudStorage.Bucket.IpFilter? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lifecycle: Google.CloudStorage.Bucket.Lifecycle? = nil,
            location: String? = nil,
            locationType: String? = nil,
            logging: Google.CloudStorage.Bucket.Logging? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            objectRetention: Google.CloudStorage.Bucket.ObjectRetention? = nil,
            owner: Google.CloudStorage.Bucket.Owner? = nil,
            projectNumber: Coder::Coder.Text<UInt64>? = nil,
            retentionPolicy: Google.CloudStorage.Bucket.RetentionPolicy? = nil,
            rpo: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            softDeletePolicy: Google.CloudStorage.Bucket.SoftDeletePolicy? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versioning: Google.CloudStorage.Bucket.Versioning? = nil,
            website: Google.CloudStorage.Bucket.Website? = nil
        ) {
            self.acl = acl
            self.autoclass = autoclass
            self.billing = billing
            self.cors = cors
            self.customPlacementConfig = customPlacementConfig
            self.defaultEventBasedHold = defaultEventBasedHold
            self.defaultObjectAcl = defaultObjectAcl
            self.encryption = encryption
            self.etag = etag
            self.generation = generation
            self.hardDeleteTime = hardDeleteTime
            self.hierarchicalNamespace = hierarchicalNamespace
            self.iamConfiguration = iamConfiguration
            self.id = id
            self.ipFilter = ipFilter
            self.kind = kind
            self.labels = labels
            self.lifecycle = lifecycle
            self.location = location
            self.locationType = locationType
            self.logging = logging
            self.metageneration = metageneration
            self.name = name
            self.objectRetention = objectRetention
            self.owner = owner
            self.projectNumber = projectNumber
            self.retentionPolicy = retentionPolicy
            self.rpo = rpo
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.selfLink = selfLink
            self.softDeletePolicy = softDeletePolicy
            self.softDeleteTime = softDeleteTime
            self.storageClass = storageClass
            self.timeCreated = timeCreated
            self.updated = updated
            self.versioning = versioning
            self.website = website
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NotRestricted": .notRestricted
            case "FullyRestricted": .fullyRestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRestricted: "NotRestricted"
        case .fullyRestricted: "FullyRestricted"
        case .other(let value): value
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NotRestricted": .notRestricted
            case "FullyRestricted": .fullyRestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRestricted: "NotRestricted"
        case .fullyRestricted: "FullyRestricted"
        case .other(let value): value
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NotRestricted": .notRestricted
            case "FullyRestricted": .fullyRestricted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notRestricted: "NotRestricted"
        case .fullyRestricted: "FullyRestricted"
        case .other(let value): value
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension Google.CloudStorage.Bucket.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSuppliedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension Google.CloudStorage.Bucket.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension Google.CloudStorage.Bucket.IamConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketPolicyOnly: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("lockedTime")
        public var lockedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(enabled: Bool? = nil, lockedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.enabled = enabled
            self.lockedTime = lockedTime
        }
    }
}

extension Google.CloudStorage.Bucket.IamConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniformBucketLevelAccess: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("lockedTime")
        public var lockedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(enabled: Bool? = nil, lockedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.enabled = enabled
            self.lockedTime = lockedTime
        }
    }
}

extension Google.CloudStorage.Bucket.IpFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicNetworkSource: Hashable, Sendable, JSON.Coded {
        @Named("allowedIpCidrRanges")
        public var allowedIpCidrRanges: [String]?

        public init(allowedIpCidrRanges: [String]? = nil) {
            self.allowedIpCidrRanges = allowedIpCidrRanges
        }
    }
}

extension Google.CloudStorage.Bucket.IpFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VpcNetworkSources: Hashable, Sendable, JSON.Coded {
        @Named("allowedIpCidrRanges")
        public var allowedIpCidrRanges: [String]?
        public var network: String?

        public init(allowedIpCidrRanges: [String]? = nil, network: String? = nil) {
            self.allowedIpCidrRanges = allowedIpCidrRanges
            self.network = network
        }
    }
}

extension Google.CloudStorage.Bucket.Lifecycle.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        @Named("storageClass")
        public var storageClass: String?
        public var type: String?

        public init(storageClass: String? = nil, type: String? = nil) {
            self.storageClass = storageClass
            self.type = type
        }
    }
}

extension Google.CloudStorage.Bucket.Lifecycle.Rule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Condition: Hashable, Sendable, JSON.Coded {
        public var age: Int32?
        @Named("createdBefore")
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("customTimeBefore")
        public var customTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("daysSinceCustomTime")
        public var daysSinceCustomTime: Int32?
        @Named("daysSinceNoncurrentTime")
        public var daysSinceNoncurrentTime: Int32?
        @Named("isLive")
        public var isLive: Bool?
        @Named("matchesPattern")
        public var matchesPattern: String?
        @Named("matchesPrefix")
        public var matchesPrefix: [String]?
        @Named("matchesStorageClass")
        public var matchesStorageClass: [String]?
        @Named("matchesSuffix")
        public var matchesSuffix: [String]?
        @Named("noncurrentTimeBefore")
        public var noncurrentTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("numNewerVersions")
        public var numNewerVersions: Int32?
        @Named("sizeAboveBytes")
        public var sizeAboveBytes: Coder::Coder.Text<Int64>?
        @Named("sizeBelowBytes")
        public var sizeBelowBytes: Coder::Coder.Text<Int64>?

        public init(
            age: Int32? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            customTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            daysSinceCustomTime: Int32? = nil,
            daysSinceNoncurrentTime: Int32? = nil,
            isLive: Bool? = nil,
            matchesPattern: String? = nil,
            matchesPrefix: [String]? = nil,
            matchesStorageClass: [String]? = nil,
            matchesSuffix: [String]? = nil,
            noncurrentTimeBefore: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            numNewerVersions: Int32? = nil,
            sizeAboveBytes: Coder::Coder.Text<Int64>? = nil,
            sizeBelowBytes: Coder::Coder.Text<Int64>? = nil
        ) {
            self.age = age
            self.createdBefore = createdBefore
            self.customTimeBefore = customTimeBefore
            self.daysSinceCustomTime = daysSinceCustomTime
            self.daysSinceNoncurrentTime = daysSinceNoncurrentTime
            self.isLive = isLive
            self.matchesPattern = matchesPattern
            self.matchesPrefix = matchesPrefix
            self.matchesStorageClass = matchesStorageClass
            self.matchesSuffix = matchesSuffix
            self.noncurrentTimeBefore = noncurrentTimeBefore
            self.numNewerVersions = numNewerVersions
            self.sizeAboveBytes = sizeAboveBytes
            self.sizeBelowBytes = sizeBelowBytes
        }
    }
}

extension Google.CloudStorage.Bucket.Lifecycle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var action: Google.CloudStorage.Bucket.Lifecycle.Rule.Action?
        public var condition: Google.CloudStorage.Bucket.Lifecycle.Rule.Condition?

        public init(action: Google.CloudStorage.Bucket.Lifecycle.Rule.Action? = nil, condition: Google.CloudStorage.Bucket.Lifecycle.Rule.Condition? = nil) {
            self.action = action
            self.condition = condition
        }
    }
}

extension Google.CloudStorage.Bucket.SoftDeletePolicy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HardDeletePause: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?

        public init(effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, enabled: Bool? = nil) {
            self.effectiveTime = effectiveTime
            self.enabled = enabled
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Autoclass: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("terminalStorageClass")
        public var terminalStorageClass: String?
        @Named("terminalStorageClassUpdateTime")
        public var terminalStorageClassUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("toggleTime")
        public var toggleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            enabled: Bool? = nil,
            terminalStorageClass: String? = nil,
            terminalStorageClassUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            toggleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.enabled = enabled
            self.terminalStorageClass = terminalStorageClass
            self.terminalStorageClassUpdateTime = terminalStorageClassUpdateTime
            self.toggleTime = toggleTime
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        @Named("requesterPays")
        public var requesterPays: Bool?

        public init(requesterPays: Bool? = nil) {
            self.requesterPays = requesterPays
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cors: Hashable, Sendable, JSON.Coded {
        @Named("maxAgeSeconds")
        public var maxAgeSeconds: Int32?
        public var method: [String]?
        public var origin: [String]?
        @Named("responseHeader")
        public var responseHeader: [String]?

        public init(maxAgeSeconds: Int32? = nil, method: [String]? = nil, origin: [String]? = nil, responseHeader: [String]? = nil) {
            self.maxAgeSeconds = maxAgeSeconds
            self.method = method
            self.origin = origin
            self.responseHeader = responseHeader
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encryption: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryptionEnforcementConfig")
        public var customerManagedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig?
        @Named("customerSuppliedEncryptionEnforcementConfig")
        public var customerSuppliedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig?
        @Named("defaultKmsKeyName")
        public var defaultKmsKeyName: String?
        @Named("googleManagedEncryptionEnforcementConfig")
        public var googleManagedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig?

        public init(
            customerManagedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.CustomerManagedEncryptionEnforcementConfig? = nil,
            customerSuppliedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.CustomerSuppliedEncryptionEnforcementConfig? = nil,
            defaultKmsKeyName: String? = nil,
            googleManagedEncryptionEnforcementConfig: Google.CloudStorage.Bucket.Encryption.GoogleManagedEncryptionEnforcementConfig? = nil
        ) {
            self.customerManagedEncryptionEnforcementConfig = customerManagedEncryptionEnforcementConfig
            self.customerSuppliedEncryptionEnforcementConfig = customerSuppliedEncryptionEnforcementConfig
            self.defaultKmsKeyName = defaultKmsKeyName
            self.googleManagedEncryptionEnforcementConfig = googleManagedEncryptionEnforcementConfig
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchicalNamespace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("bucketPolicyOnly")
        public var bucketPolicyOnly: Google.CloudStorage.Bucket.IamConfiguration.BucketPolicyOnly?
        @Named("publicAccessPrevention")
        public var publicAccessPrevention: String?
        @Named("uniformBucketLevelAccess")
        public var uniformBucketLevelAccess: Google.CloudStorage.Bucket.IamConfiguration.UniformBucketLevelAccess?

        public init(
            bucketPolicyOnly: Google.CloudStorage.Bucket.IamConfiguration.BucketPolicyOnly? = nil,
            publicAccessPrevention: String? = nil,
            uniformBucketLevelAccess: Google.CloudStorage.Bucket.IamConfiguration.UniformBucketLevelAccess? = nil
        ) {
            self.bucketPolicyOnly = bucketPolicyOnly
            self.publicAccessPrevention = publicAccessPrevention
            self.uniformBucketLevelAccess = uniformBucketLevelAccess
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpFilter: Hashable, Sendable, JSON.Coded {
        @Named("allowAllServiceAgentAccess")
        public var allowAllServiceAgentAccess: Bool?
        @Named("allowCrossOrgVpcs")
        public var allowCrossOrgVpcs: Bool?
        public var mode: String?
        @Named("publicNetworkSource")
        public var publicNetworkSource: Google.CloudStorage.Bucket.IpFilter.PublicNetworkSource?
        @Named("vpcNetworkSources")
        public var vpcNetworkSources: [Google.CloudStorage.Bucket.IpFilter.VpcNetworkSources]?

        public init(
            allowAllServiceAgentAccess: Bool? = nil,
            allowCrossOrgVpcs: Bool? = nil,
            mode: String? = nil,
            publicNetworkSource: Google.CloudStorage.Bucket.IpFilter.PublicNetworkSource? = nil,
            vpcNetworkSources: [Google.CloudStorage.Bucket.IpFilter.VpcNetworkSources]? = nil
        ) {
            self.allowAllServiceAgentAccess = allowAllServiceAgentAccess
            self.allowCrossOrgVpcs = allowCrossOrgVpcs
            self.mode = mode
            self.publicNetworkSource = publicNetworkSource
            self.vpcNetworkSources = vpcNetworkSources
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifecycle: Hashable, Sendable, JSON.Coded {
        public var rule: [Google.CloudStorage.Bucket.Lifecycle.Rule]?

        public init(rule: [Google.CloudStorage.Bucket.Lifecycle.Rule]? = nil) {
            self.rule = rule
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logging: Hashable, Sendable, JSON.Coded {
        @Named("logBucket")
        public var logBucket: String?
        @Named("logObjectPrefix")
        public var logObjectPrefix: String?

        public init(logBucket: String? = nil, logObjectPrefix: String? = nil) {
            self.logBucket = logBucket
            self.logObjectPrefix = logObjectPrefix
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectRetention: Hashable, Sendable, JSON.Coded {
        public var mode: String?

        public init(mode: String? = nil) {
            self.mode = mode
        }
    }
}

extension Google.CloudStorage.Bucket {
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

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("isLocked")
        public var isLocked: Bool?
        @Named("retentionPeriod")
        public var retentionPeriod: Coder::Coder.Text<Int64>?

        public init(effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, isLocked: Bool? = nil, retentionPeriod: Coder::Coder.Text<Int64>? = nil) {
            self.effectiveTime = effectiveTime
            self.isLocked = isLocked
            self.retentionPeriod = retentionPeriod
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftDeletePolicy: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hardDeletePause")
        public var hardDeletePause: Google.CloudStorage.Bucket.SoftDeletePolicy.HardDeletePause?
        @Named("retentionDurationSeconds")
        public var retentionDurationSeconds: Coder::Coder.Text<Int64>?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hardDeletePause: Google.CloudStorage.Bucket.SoftDeletePolicy.HardDeletePause? = nil,
            retentionDurationSeconds: Coder::Coder.Text<Int64>? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.hardDeletePause = hardDeletePause
            self.retentionDurationSeconds = retentionDurationSeconds
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versioning: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Google.CloudStorage.Bucket {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Website: Hashable, Sendable, JSON.Coded {
        @Named("mainPageSuffix")
        public var mainPageSuffix: String?
        @Named("notFoundPage")
        public var notFoundPage: String?

        public init(mainPageSuffix: String? = nil, notFoundPage: String? = nil) {
            self.mainPageSuffix = mainPageSuffix
            self.notFoundPage = notFoundPage
        }
    }
}
