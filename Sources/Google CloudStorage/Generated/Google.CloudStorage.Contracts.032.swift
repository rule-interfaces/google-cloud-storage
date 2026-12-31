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

extension GoogleCloudStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            var objects: GoogleCloudStorageContracts.API.Buckets.Objects { get }
            var anywhereCaches: GoogleCloudStorageContracts.API.Buckets.AnywhereCaches { get }
            var acl: GoogleCloudStorageContracts.API.Buckets.Acl { get }
            var iam: GoogleCloudStorageContracts.API.Buckets.Iam { get }
            var storageLayout: GoogleCloudStorageContracts.API.Buckets.StorageLayout { get }
            var defaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl { get }
            var folders: GoogleCloudStorageContracts.API.Buckets.Folders { get }
            var managedFolders: GoogleCloudStorageContracts.API.Buckets.ManagedFolders { get }
            var notificationConfigs: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs { get }
            var operations: GoogleCloudStorageContracts.API.Buckets.Operations { get }
            var rapidCaches: GoogleCloudStorageContracts.API.Buckets.RapidCaches { get }
            func get(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Request.GetQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
            func replace(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Request.Replace
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
            func update(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Request.Update
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
            func delete(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(_ query: GoogleCloudStorageContracts.API.Buckets.Request.ListQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Buckets
            func create(
                _ query: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
            func lockRetentionPolicy(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Request.LockRetentionPolicyQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
            func relocate(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Request.RelocateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.Request.Relocate
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation
            func restore(bucket: String, _ query: GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "storage/v1/b"
        \.bucket
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Request.Replace.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "storage/v1/b"
        \.bucket
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Request.Update.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.LockRetentionPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "lockRetentionPolicy"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.LockRetentionPolicyQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Relocate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "relocate"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.RelocateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.Request.Relocate.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "restore"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.Projection?
        @Named("softDeleted")
        public var softDeleted: Bool?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.Projection? = nil,
            softDeleted: Bool? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.projection = projection
            self.softDeleted = softDeleted
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedAcl?
        @Named("predefinedDefaultObjectAcl")
        public var predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedDefaultObjectAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedAcl? = nil,
            predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedDefaultObjectAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.predefinedAcl = predefinedAcl
            self.predefinedDefaultObjectAcl = predefinedDefaultObjectAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.BucketAccessControl]?
        public var autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Autoclass?
        public var billing: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Billing?
        public var cors: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.Cors]?
        @Named("customPlacementConfig")
        public var customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.CustomPlacementConfig?
        @Named("defaultEventBasedHold")
        public var defaultEventBasedHold: Bool?
        @Named("defaultObjectAcl")
        public var defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]?
        public var encryption: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption?
        public var etag: String?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hierarchicalNamespace")
        public var hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Replace.HierarchicalNamespace?
        @Named("iamConfiguration")
        public var iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration?
        public var id: String?
        @Named("ipFilter")
        public var ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter?
        public var kind: String?
        public var labels: [String: String]?
        public var lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle?
        public var location: String?
        @Named("locationType")
        public var locationType: String?
        public var logging: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Logging?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("objectRetention")
        public var objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Replace.ObjectRetention?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Owner?
        @Named("projectNumber")
        public var projectNumber: Coder::Coder.Text<UInt64>?
        @Named("retentionPolicy")
        public var retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Replace.RetentionPolicy?
        public var rpo: String?
        @Named("satisfiesPZI")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPZS")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("softDeletePolicy")
        public var softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Replace.SoftDeletePolicy?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var versioning: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Versioning?
        public var website: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Website?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.BucketAccessControl]? = nil,
            autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Autoclass? = nil,
            billing: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Billing? = nil,
            cors: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.Cors]? = nil,
            customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.CustomPlacementConfig? = nil,
            defaultEventBasedHold: Bool? = nil,
            defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            encryption: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption? = nil,
            etag: String? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Replace.HierarchicalNamespace? = nil,
            iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration? = nil,
            id: String? = nil,
            ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle? = nil,
            location: String? = nil,
            locationType: String? = nil,
            logging: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Logging? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Replace.ObjectRetention? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Owner? = nil,
            projectNumber: Coder::Coder.Text<UInt64>? = nil,
            retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Replace.RetentionPolicy? = nil,
            rpo: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Replace.SoftDeletePolicy? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versioning: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Versioning? = nil,
            website: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Website? = nil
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

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedAcl?
        @Named("predefinedDefaultObjectAcl")
        public var predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedDefaultObjectAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedAcl? = nil,
            predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedDefaultObjectAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.predefinedAcl = predefinedAcl
            self.predefinedDefaultObjectAcl = predefinedDefaultObjectAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.BucketAccessControl]?
        public var autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Update.Autoclass?
        public var billing: GoogleCloudStorageContracts.API.Buckets.Request.Update.Billing?
        public var cors: [GoogleCloudStorageContracts.API.Buckets.Request.Update.Cors]?
        @Named("customPlacementConfig")
        public var customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.CustomPlacementConfig?
        @Named("defaultEventBasedHold")
        public var defaultEventBasedHold: Bool?
        @Named("defaultObjectAcl")
        public var defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]?
        public var encryption: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption?
        public var etag: String?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hierarchicalNamespace")
        public var hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Update.HierarchicalNamespace?
        @Named("iamConfiguration")
        public var iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration?
        public var id: String?
        @Named("ipFilter")
        public var ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter?
        public var kind: String?
        public var labels: [String: String]?
        public var lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle?
        public var location: String?
        @Named("locationType")
        public var locationType: String?
        public var logging: GoogleCloudStorageContracts.API.Buckets.Request.Update.Logging?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("objectRetention")
        public var objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Update.ObjectRetention?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Request.Update.Owner?
        @Named("projectNumber")
        public var projectNumber: Coder::Coder.Text<UInt64>?
        @Named("retentionPolicy")
        public var retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Update.RetentionPolicy?
        public var rpo: String?
        @Named("satisfiesPZI")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPZS")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("softDeletePolicy")
        public var softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Update.SoftDeletePolicy?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var versioning: GoogleCloudStorageContracts.API.Buckets.Request.Update.Versioning?
        public var website: GoogleCloudStorageContracts.API.Buckets.Request.Update.Website?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.BucketAccessControl]? = nil,
            autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Update.Autoclass? = nil,
            billing: GoogleCloudStorageContracts.API.Buckets.Request.Update.Billing? = nil,
            cors: [GoogleCloudStorageContracts.API.Buckets.Request.Update.Cors]? = nil,
            customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.CustomPlacementConfig? = nil,
            defaultEventBasedHold: Bool? = nil,
            defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            encryption: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption? = nil,
            etag: String? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Update.HierarchicalNamespace? = nil,
            iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration? = nil,
            id: String? = nil,
            ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle? = nil,
            location: String? = nil,
            locationType: String? = nil,
            logging: GoogleCloudStorageContracts.API.Buckets.Request.Update.Logging? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Update.ObjectRetention? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Request.Update.Owner? = nil,
            projectNumber: Coder::Coder.Text<UInt64>? = nil,
            retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Update.RetentionPolicy? = nil,
            rpo: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Update.SoftDeletePolicy? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versioning: GoogleCloudStorageContracts.API.Buckets.Request.Update.Versioning? = nil,
            website: GoogleCloudStorageContracts.API.Buckets.Request.Update.Website? = nil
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

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("userProject")
        public var userProject: String?

        public init(ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var project: String
        @Named("maxResults")
        public var maxResults: UInt32?
        @Named("pageToken")
        public var pageToken: String?
        public var prefix: String?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.Projection?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?
        @Named("softDeleted")
        public var softDeleted: Bool?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            project: String,
            maxResults: UInt32? = nil,
            pageToken: String? = nil,
            prefix: String? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.Projection? = nil,
            returnPartialSuccess: Bool? = nil,
            softDeleted: Bool? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.project = project
            self.maxResults = maxResults
            self.pageToken = pageToken
            self.prefix = prefix
            self.projection = projection
            self.returnPartialSuccess = returnPartialSuccess
            self.softDeleted = softDeleted
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var project: String
        @Named("enableObjectRetention")
        public var enableObjectRetention: Bool?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedAcl?
        @Named("predefinedDefaultObjectAcl")
        public var predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedDefaultObjectAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            project: String,
            enableObjectRetention: Bool? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedAcl? = nil,
            predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedDefaultObjectAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.project = project
            self.enableObjectRetention = enableObjectRetention
            self.predefinedAcl = predefinedAcl
            self.predefinedDefaultObjectAcl = predefinedDefaultObjectAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var acl: [Google.CloudStorage.BucketAccessControl]?
        public var autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Create.Autoclass?
        public var billing: GoogleCloudStorageContracts.API.Buckets.Request.Create.Billing?
        public var cors: [GoogleCloudStorageContracts.API.Buckets.Request.Create.Cors]?
        @Named("customPlacementConfig")
        public var customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.CustomPlacementConfig?
        @Named("defaultEventBasedHold")
        public var defaultEventBasedHold: Bool?
        @Named("defaultObjectAcl")
        public var defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]?
        public var encryption: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption?
        public var etag: String?
        public var generation: Coder::Coder.Text<Int64>?
        @Named("hardDeleteTime")
        public var hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hierarchicalNamespace")
        public var hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Create.HierarchicalNamespace?
        @Named("iamConfiguration")
        public var iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration?
        public var id: String?
        @Named("ipFilter")
        public var ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter?
        public var kind: String?
        public var labels: [String: String]?
        public var lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle?
        public var location: String?
        @Named("locationType")
        public var locationType: String?
        public var logging: GoogleCloudStorageContracts.API.Buckets.Request.Create.Logging?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("objectRetention")
        public var objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Create.ObjectRetention?
        public var owner: GoogleCloudStorageContracts.API.Buckets.Request.Create.Owner?
        @Named("projectNumber")
        public var projectNumber: Coder::Coder.Text<UInt64>?
        @Named("retentionPolicy")
        public var retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Create.RetentionPolicy?
        public var rpo: String?
        @Named("satisfiesPZI")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPZS")
        public var satisfiesPzs: Bool?
        @Named("selfLink")
        public var selfLink: String?
        @Named("softDeletePolicy")
        public var softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Create.SoftDeletePolicy?
        @Named("softDeleteTime")
        public var softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("storageClass")
        public var storageClass: String?
        @Named("timeCreated")
        public var timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var versioning: GoogleCloudStorageContracts.API.Buckets.Request.Create.Versioning?
        public var website: GoogleCloudStorageContracts.API.Buckets.Request.Create.Website?

        @inline(never)
        public init(
            acl: [Google.CloudStorage.BucketAccessControl]? = nil,
            autoclass: GoogleCloudStorageContracts.API.Buckets.Request.Create.Autoclass? = nil,
            billing: GoogleCloudStorageContracts.API.Buckets.Request.Create.Billing? = nil,
            cors: [GoogleCloudStorageContracts.API.Buckets.Request.Create.Cors]? = nil,
            customPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.CustomPlacementConfig? = nil,
            defaultEventBasedHold: Bool? = nil,
            defaultObjectAcl: [Google.CloudStorage.ObjectAccessControl]? = nil,
            encryption: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption? = nil,
            etag: String? = nil,
            generation: Coder::Coder.Text<Int64>? = nil,
            hardDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hierarchicalNamespace: GoogleCloudStorageContracts.API.Buckets.Request.Create.HierarchicalNamespace? = nil,
            iamConfiguration: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration? = nil,
            id: String? = nil,
            ipFilter: GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter? = nil,
            kind: String? = nil,
            labels: [String: String]? = nil,
            lifecycle: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle? = nil,
            location: String? = nil,
            locationType: String? = nil,
            logging: GoogleCloudStorageContracts.API.Buckets.Request.Create.Logging? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            objectRetention: GoogleCloudStorageContracts.API.Buckets.Request.Create.ObjectRetention? = nil,
            owner: GoogleCloudStorageContracts.API.Buckets.Request.Create.Owner? = nil,
            projectNumber: Coder::Coder.Text<UInt64>? = nil,
            retentionPolicy: GoogleCloudStorageContracts.API.Buckets.Request.Create.RetentionPolicy? = nil,
            rpo: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            selfLink: String? = nil,
            softDeletePolicy: GoogleCloudStorageContracts.API.Buckets.Request.Create.SoftDeletePolicy? = nil,
            softDeleteTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            storageClass: String? = nil,
            timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            versioning: GoogleCloudStorageContracts.API.Buckets.Request.Create.Versioning? = nil,
            website: GoogleCloudStorageContracts.API.Buckets.Request.Create.Website? = nil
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

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LockRetentionPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(ifMetagenerationMatch: Coder::Coder.Text<Int64>, userProject: String? = nil, fields: String? = nil) {
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RelocateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Relocate: Hashable, Sendable, JSON.Coded {
        @Named("destinationCustomPlacementConfig")
        public var destinationCustomPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Relocate.DestinationCustomPlacementConfig?
        @Named("destinationKmsKeyName")
        public var destinationKmsKeyName: String?
        @Named("destinationLocation")
        public var destinationLocation: String?
        @Named("validateOnly")
        public var validateOnly: Bool?

        public init(
            destinationCustomPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Relocate.DestinationCustomPlacementConfig? = nil,
            destinationKmsKeyName: String? = nil,
            destinationLocation: String? = nil,
            validateOnly: Bool? = nil
        ) {
            self.destinationCustomPlacementConfig = destinationCustomPlacementConfig
            self.destinationKmsKeyName = destinationKmsKeyName
            self.destinationLocation = destinationLocation
            self.validateOnly = validateOnly
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>
        public var projection: GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            generation: Coder::Coder.Text<Int64>,
            projection: GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.generation = generation
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.GetQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedDefaultObjectAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case `private`
        case projectPrivate
        case publicRead
        case publicReadWrite
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery {
    public enum PredefinedDefaultObjectAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSuppliedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicNetworkSource: Hashable, Sendable, JSON.Coded {
        @Named("allowedIpCidrRanges")
        public var allowedIpCidrRanges: [String]?

        public init(allowedIpCidrRanges: [String]? = nil) {
            self.allowedIpCidrRanges = allowedIpCidrRanges
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var action: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule.Action?
        public var condition: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule.Condition?

        public init(
            action: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule.Action? = nil,
            condition: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule.Condition? = nil
        ) {
            self.action = action
            self.condition = condition
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace.SoftDeletePolicy {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        @Named("requesterPays")
        public var requesterPays: Bool?

        public init(requesterPays: Bool? = nil) {
            self.requesterPays = requesterPays
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encryption: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryptionEnforcementConfig")
        public var customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig?
        @Named("customerSuppliedEncryptionEnforcementConfig")
        public var customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig?
        @Named("defaultKmsKeyName")
        public var defaultKmsKeyName: String?
        @Named("googleManagedEncryptionEnforcementConfig")
        public var googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig?

        public init(
            customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerManagedEncryptionEnforcementConfig? = nil,
            customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.CustomerSuppliedEncryptionEnforcementConfig? = nil,
            defaultKmsKeyName: String? = nil,
            googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Replace.Encryption.GoogleManagedEncryptionEnforcementConfig? = nil
        ) {
            self.customerManagedEncryptionEnforcementConfig = customerManagedEncryptionEnforcementConfig
            self.customerSuppliedEncryptionEnforcementConfig = customerSuppliedEncryptionEnforcementConfig
            self.defaultKmsKeyName = defaultKmsKeyName
            self.googleManagedEncryptionEnforcementConfig = googleManagedEncryptionEnforcementConfig
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchicalNamespace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("bucketPolicyOnly")
        public var bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration.BucketPolicyOnly?
        @Named("publicAccessPrevention")
        public var publicAccessPrevention: String?
        @Named("uniformBucketLevelAccess")
        public var uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration.UniformBucketLevelAccess?

        public init(
            bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration.BucketPolicyOnly? = nil,
            publicAccessPrevention: String? = nil,
            uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IamConfiguration.UniformBucketLevelAccess? = nil
        ) {
            self.bucketPolicyOnly = bucketPolicyOnly
            self.publicAccessPrevention = publicAccessPrevention
            self.uniformBucketLevelAccess = uniformBucketLevelAccess
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpFilter: Hashable, Sendable, JSON.Coded {
        @Named("allowAllServiceAgentAccess")
        public var allowAllServiceAgentAccess: Bool?
        @Named("allowCrossOrgVpcs")
        public var allowCrossOrgVpcs: Bool?
        public var mode: String?
        @Named("publicNetworkSource")
        public var publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter.PublicNetworkSource?
        @Named("vpcNetworkSources")
        public var vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter.VpcNetworkSources]?

        public init(
            allowAllServiceAgentAccess: Bool? = nil,
            allowCrossOrgVpcs: Bool? = nil,
            mode: String? = nil,
            publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter.PublicNetworkSource? = nil,
            vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.IpFilter.VpcNetworkSources]? = nil
        ) {
            self.allowAllServiceAgentAccess = allowAllServiceAgentAccess
            self.allowCrossOrgVpcs = allowCrossOrgVpcs
            self.mode = mode
            self.publicNetworkSource = publicNetworkSource
            self.vpcNetworkSources = vpcNetworkSources
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifecycle: Hashable, Sendable, JSON.Coded {
        public var rule: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule]?

        public init(rule: [GoogleCloudStorageContracts.API.Buckets.Request.Replace.Lifecycle.Rule]? = nil) {
            self.rule = rule
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectRetention: Hashable, Sendable, JSON.Coded {
        public var mode: String?

        public init(mode: String? = nil) {
            self.mode = mode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftDeletePolicy: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hardDeletePause")
        public var hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Replace.SoftDeletePolicy.HardDeletePause?
        @Named("retentionDurationSeconds")
        public var retentionDurationSeconds: Coder::Coder.Text<Int64>?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Replace.SoftDeletePolicy.HardDeletePause? = nil,
            retentionDurationSeconds: Coder::Coder.Text<Int64>? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.hardDeletePause = hardDeletePause
            self.retentionDurationSeconds = retentionDurationSeconds
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versioning: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Replace {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedDefaultObjectAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case `private`
        case projectPrivate
        case publicRead
        case publicReadWrite
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery {
    public enum PredefinedDefaultObjectAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSuppliedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicNetworkSource: Hashable, Sendable, JSON.Coded {
        @Named("allowedIpCidrRanges")
        public var allowedIpCidrRanges: [String]?

        public init(allowedIpCidrRanges: [String]? = nil) {
            self.allowedIpCidrRanges = allowedIpCidrRanges
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var action: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule.Action?
        public var condition: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule.Condition?

        public init(
            action: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule.Action? = nil,
            condition: GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule.Condition? = nil
        ) {
            self.action = action
            self.condition = condition
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update.SoftDeletePolicy {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        @Named("requesterPays")
        public var requesterPays: Bool?

        public init(requesterPays: Bool? = nil) {
            self.requesterPays = requesterPays
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encryption: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryptionEnforcementConfig")
        public var customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig?
        @Named("customerSuppliedEncryptionEnforcementConfig")
        public var customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig?
        @Named("defaultKmsKeyName")
        public var defaultKmsKeyName: String?
        @Named("googleManagedEncryptionEnforcementConfig")
        public var googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig?

        public init(
            customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerManagedEncryptionEnforcementConfig? = nil,
            customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.CustomerSuppliedEncryptionEnforcementConfig? = nil,
            defaultKmsKeyName: String? = nil,
            googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Update.Encryption.GoogleManagedEncryptionEnforcementConfig? = nil
        ) {
            self.customerManagedEncryptionEnforcementConfig = customerManagedEncryptionEnforcementConfig
            self.customerSuppliedEncryptionEnforcementConfig = customerSuppliedEncryptionEnforcementConfig
            self.defaultKmsKeyName = defaultKmsKeyName
            self.googleManagedEncryptionEnforcementConfig = googleManagedEncryptionEnforcementConfig
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchicalNamespace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("bucketPolicyOnly")
        public var bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration.BucketPolicyOnly?
        @Named("publicAccessPrevention")
        public var publicAccessPrevention: String?
        @Named("uniformBucketLevelAccess")
        public var uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration.UniformBucketLevelAccess?

        public init(
            bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration.BucketPolicyOnly? = nil,
            publicAccessPrevention: String? = nil,
            uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Update.IamConfiguration.UniformBucketLevelAccess? = nil
        ) {
            self.bucketPolicyOnly = bucketPolicyOnly
            self.publicAccessPrevention = publicAccessPrevention
            self.uniformBucketLevelAccess = uniformBucketLevelAccess
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpFilter: Hashable, Sendable, JSON.Coded {
        @Named("allowAllServiceAgentAccess")
        public var allowAllServiceAgentAccess: Bool?
        @Named("allowCrossOrgVpcs")
        public var allowCrossOrgVpcs: Bool?
        public var mode: String?
        @Named("publicNetworkSource")
        public var publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter.PublicNetworkSource?
        @Named("vpcNetworkSources")
        public var vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter.VpcNetworkSources]?

        public init(
            allowAllServiceAgentAccess: Bool? = nil,
            allowCrossOrgVpcs: Bool? = nil,
            mode: String? = nil,
            publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter.PublicNetworkSource? = nil,
            vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Update.IpFilter.VpcNetworkSources]? = nil
        ) {
            self.allowAllServiceAgentAccess = allowAllServiceAgentAccess
            self.allowCrossOrgVpcs = allowCrossOrgVpcs
            self.mode = mode
            self.publicNetworkSource = publicNetworkSource
            self.vpcNetworkSources = vpcNetworkSources
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifecycle: Hashable, Sendable, JSON.Coded {
        public var rule: [GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule]?

        public init(rule: [GoogleCloudStorageContracts.API.Buckets.Request.Update.Lifecycle.Rule]? = nil) {
            self.rule = rule
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectRetention: Hashable, Sendable, JSON.Coded {
        public var mode: String?

        public init(mode: String? = nil) {
            self.mode = mode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftDeletePolicy: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hardDeletePause")
        public var hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Update.SoftDeletePolicy.HardDeletePause?
        @Named("retentionDurationSeconds")
        public var retentionDurationSeconds: Coder::Coder.Text<Int64>?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Update.SoftDeletePolicy.HardDeletePause? = nil,
            retentionDurationSeconds: Coder::Coder.Text<Int64>? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.hardDeletePause = hardDeletePause
            self.retentionDurationSeconds = retentionDurationSeconds
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versioning: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Update {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.ListQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedDefaultObjectAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case `private`
        case projectPrivate
        case publicRead
        case publicReadWrite
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery {
    public enum PredefinedDefaultObjectAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig {
    public enum RestrictionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notRestricted
        case fullyRestricted
        case other(String)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerSuppliedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleManagedEncryptionEnforcementConfig: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("restrictionMode")
        public var restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            restrictionMode: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig.RestrictionMode? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.restrictionMode = restrictionMode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicNetworkSource: Hashable, Sendable, JSON.Coded {
        @Named("allowedIpCidrRanges")
        public var allowedIpCidrRanges: [String]?

        public init(allowedIpCidrRanges: [String]? = nil) {
            self.allowedIpCidrRanges = allowedIpCidrRanges
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rule: Hashable, Sendable, JSON.Coded {
        public var action: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule.Action?
        public var condition: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule.Condition?

        public init(
            action: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule.Action? = nil,
            condition: GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule.Condition? = nil
        ) {
            self.action = action
            self.condition = condition
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create.SoftDeletePolicy {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Billing: Hashable, Sendable, JSON.Coded {
        @Named("requesterPays")
        public var requesterPays: Bool?

        public init(requesterPays: Bool? = nil) {
            self.requesterPays = requesterPays
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Encryption: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryptionEnforcementConfig")
        public var customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig?
        @Named("customerSuppliedEncryptionEnforcementConfig")
        public var customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig?
        @Named("defaultKmsKeyName")
        public var defaultKmsKeyName: String?
        @Named("googleManagedEncryptionEnforcementConfig")
        public var googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig?

        public init(
            customerManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerManagedEncryptionEnforcementConfig? = nil,
            customerSuppliedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.CustomerSuppliedEncryptionEnforcementConfig? = nil,
            defaultKmsKeyName: String? = nil,
            googleManagedEncryptionEnforcementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Create.Encryption.GoogleManagedEncryptionEnforcementConfig? = nil
        ) {
            self.customerManagedEncryptionEnforcementConfig = customerManagedEncryptionEnforcementConfig
            self.customerSuppliedEncryptionEnforcementConfig = customerSuppliedEncryptionEnforcementConfig
            self.defaultKmsKeyName = defaultKmsKeyName
            self.googleManagedEncryptionEnforcementConfig = googleManagedEncryptionEnforcementConfig
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchicalNamespace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("bucketPolicyOnly")
        public var bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration.BucketPolicyOnly?
        @Named("publicAccessPrevention")
        public var publicAccessPrevention: String?
        @Named("uniformBucketLevelAccess")
        public var uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration.UniformBucketLevelAccess?

        public init(
            bucketPolicyOnly: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration.BucketPolicyOnly? = nil,
            publicAccessPrevention: String? = nil,
            uniformBucketLevelAccess: GoogleCloudStorageContracts.API.Buckets.Request.Create.IamConfiguration.UniformBucketLevelAccess? = nil
        ) {
            self.bucketPolicyOnly = bucketPolicyOnly
            self.publicAccessPrevention = publicAccessPrevention
            self.uniformBucketLevelAccess = uniformBucketLevelAccess
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpFilter: Hashable, Sendable, JSON.Coded {
        @Named("allowAllServiceAgentAccess")
        public var allowAllServiceAgentAccess: Bool?
        @Named("allowCrossOrgVpcs")
        public var allowCrossOrgVpcs: Bool?
        public var mode: String?
        @Named("publicNetworkSource")
        public var publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter.PublicNetworkSource?
        @Named("vpcNetworkSources")
        public var vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter.VpcNetworkSources]?

        public init(
            allowAllServiceAgentAccess: Bool? = nil,
            allowCrossOrgVpcs: Bool? = nil,
            mode: String? = nil,
            publicNetworkSource: GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter.PublicNetworkSource? = nil,
            vpcNetworkSources: [GoogleCloudStorageContracts.API.Buckets.Request.Create.IpFilter.VpcNetworkSources]? = nil
        ) {
            self.allowAllServiceAgentAccess = allowAllServiceAgentAccess
            self.allowCrossOrgVpcs = allowCrossOrgVpcs
            self.mode = mode
            self.publicNetworkSource = publicNetworkSource
            self.vpcNetworkSources = vpcNetworkSources
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Lifecycle: Hashable, Sendable, JSON.Coded {
        public var rule: [GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule]?

        public init(rule: [GoogleCloudStorageContracts.API.Buckets.Request.Create.Lifecycle.Rule]? = nil) {
            self.rule = rule
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectRetention: Hashable, Sendable, JSON.Coded {
        public var mode: String?

        public init(mode: String? = nil) {
            self.mode = mode
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftDeletePolicy: Hashable, Sendable, JSON.Coded {
        @Named("effectiveTime")
        public var effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("hardDeletePause")
        public var hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Create.SoftDeletePolicy.HardDeletePause?
        @Named("retentionDurationSeconds")
        public var retentionDurationSeconds: Coder::Coder.Text<Int64>?

        public init(
            effectiveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hardDeletePause: GoogleCloudStorageContracts.API.Buckets.Request.Create.SoftDeletePolicy.HardDeletePause? = nil,
            retentionDurationSeconds: Coder::Coder.Text<Int64>? = nil
        ) {
            self.effectiveTime = effectiveTime
            self.hardDeletePause = hardDeletePause
            self.retentionDurationSeconds = retentionDurationSeconds
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versioning: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.Create {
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

extension GoogleCloudStorageContracts.API.Buckets.Request.Relocate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DestinationCustomPlacementConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataLocations")
        public var dataLocations: [String]?

        public init(dataLocations: [String]? = nil) {
            self.dataLocations = dataLocations
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}
