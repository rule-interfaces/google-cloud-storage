public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path {
    public func bucket(_ bucket: String) -> Google.CloudStorage.Path.Bucket { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket {
    public func get(
        generation: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.Projection? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.get(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.GetQuery(
                generation: generation,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                softDeleted: softDeleted,
                userProject: userProject,
                fields: fields
            )
        )
    }

    public func replace(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedAcl? = nil,
        predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.PredefinedDefaultObjectAcl? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery.Projection? = nil,
        userProject: String? = nil,
        fields: String? = nil,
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
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.replace(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                predefinedAcl: predefinedAcl,
                predefinedDefaultObjectAcl: predefinedDefaultObjectAcl,
                projection: projection,
                userProject: userProject,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.Request.Replace(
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

    public func update(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedAcl? = nil,
        predefinedDefaultObjectAcl: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.PredefinedDefaultObjectAcl? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery.Projection? = nil,
        userProject: String? = nil,
        fields: String? = nil,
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
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.update(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                predefinedAcl: predefinedAcl,
                predefinedDefaultObjectAcl: predefinedDefaultObjectAcl,
                projection: projection,
                userProject: userProject,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.Request.Update(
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

    public func delete(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.delete(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.DeleteQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch, userProject: userProject)
        )
    }

    public func lockRetentionPolicy(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.lockRetentionPolicy(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.LockRetentionPolicyQuery(ifMetagenerationMatch: ifMetagenerationMatch, userProject: userProject, fields: fields)
        )
    }

    public func relocate(
        fields: String? = nil,
        destinationCustomPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Relocate.DestinationCustomPlacementConfig? = nil,
        destinationKmsKeyName: String? = nil,
        destinationLocation: String? = nil,
        validateOnly: Bool? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.relocate(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.RelocateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Request.Relocate(
                destinationCustomPlacementConfig: destinationCustomPlacementConfig,
                destinationKmsKeyName: destinationKmsKeyName,
                destinationLocation: destinationLocation,
                validateOnly: validateOnly
            )
        )
    }

    public func restore(
        generation: Coder::Coder.Text<Int64>,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.Projection? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.restore(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery(generation: generation, projection: projection, userProject: userProject, fields: fields)
        )
    }
}
