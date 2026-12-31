public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudStorageContracts.API
    }
}

extension Google.CloudStorage.Path {
    public var buckets: Google.CloudStorage.Path.Buckets { .init(contract: contract) }
}

extension Google.CloudStorage.Path.Buckets {
    public func list(
        project: String,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        prefix: String? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.Projection? = nil,
        returnPartialSuccess: Bool? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Buckets {
        try await self.contract.buckets.list(
            GoogleCloudStorageContracts.API.Buckets.Request.ListQuery(
                project: project,
                maxResults: maxResults,
                pageToken: pageToken,
                prefix: prefix,
                projection: projection,
                returnPartialSuccess: returnPartialSuccess,
                softDeleted: softDeleted,
                userProject: userProject,
                fields: fields
            )
        )
    }

    public func create(
        project: String,
        enableObjectRetention: Bool? = nil,
        predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedAcl? = nil,
        predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.PredefinedDefaultObjectAcl? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery.Projection? = nil,
        userProject: String? = nil,
        fields: String? = nil,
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
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.create(
            GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery(
                project: project,
                enableObjectRetention: enableObjectRetention,
                predefinedAcl: predefinedAcl,
                predefinedDefaultObjectAcl: predefinedDefaultObjectAcl,
                projection: projection,
                userProject: userProject,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.Request.Create(
                acl: acl,
                autoclass: autoclass,
                billing: billing,
                cors: cors,
                customPlacementConfig: customPlacementConfig,
                defaultEventBasedHold: defaultEventBasedHold,
                defaultObjectAcl: defaultObjectAcl,
                encryption: encryption,
                etag: etag,
                generation: generation,
                hardDeleteTime: hardDeleteTime,
                hierarchicalNamespace: hierarchicalNamespace,
                iamConfiguration: iamConfiguration,
                id: id,
                ipFilter: ipFilter,
                kind: kind,
                labels: labels,
                lifecycle: lifecycle,
                location: location,
                locationType: locationType,
                logging: logging,
                metageneration: metageneration,
                name: name,
                objectRetention: objectRetention,
                owner: owner,
                projectNumber: projectNumber,
                retentionPolicy: retentionPolicy,
                rpo: rpo,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                selfLink: selfLink,
                softDeletePolicy: softDeletePolicy,
                softDeleteTime: softDeleteTime,
                storageClass: storageClass,
                timeCreated: timeCreated,
                updated: updated,
                versioning: versioning,
                website: website
            )
        )
    }
}
