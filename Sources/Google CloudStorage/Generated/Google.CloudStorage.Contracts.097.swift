public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket {
    public struct DestinationObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
        package let destinationBucket: String
        package let destinationObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket {
    public func destinationObject(_ destinationObject: String) -> Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket.DestinationObject {
        .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject, destinationBucket: destinationBucket, destinationObject: destinationObject)
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket.DestinationObject {
    public func rewrite(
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
        fields: String? = nil,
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
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RewriteResponse {
        try await self.contract.buckets.objects.rewriteTo.buckets.objects.rewrite(
            sourceBucket: self.sourceBucket,
            sourceObject: self.sourceObject,
            destinationBucket: self.destinationBucket,
            destinationObject: self.destinationObject,
            GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery(
                destinationKmsKeyName: destinationKmsKeyName,
                destinationPredefinedAcl: destinationPredefinedAcl,
                dropContextGroups: dropContextGroups,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                ifSourceGenerationMatch: ifSourceGenerationMatch,
                ifSourceGenerationNotMatch: ifSourceGenerationNotMatch,
                ifSourceMetagenerationMatch: ifSourceMetagenerationMatch,
                ifSourceMetagenerationNotMatch: ifSourceMetagenerationNotMatch,
                maxBytesRewrittenPerCall: maxBytesRewrittenPerCall,
                projection: projection,
                rewriteToken: rewriteToken,
                sourceGeneration: sourceGeneration,
                userProject: userProject,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite(
                acl: acl,
                bucket: bucket,
                cacheControl: cacheControl,
                componentCount: componentCount,
                contentDisposition: contentDisposition,
                contentEncoding: contentEncoding,
                contentLanguage: contentLanguage,
                contentType: contentType,
                contexts: contexts,
                crc32c: crc32c,
                customTime: customTime,
                customerEncryption: customerEncryption,
                etag: etag,
                eventBasedHold: eventBasedHold,
                generation: generation,
                hardDeleteTime: hardDeleteTime,
                id: id,
                kind: kind,
                kmsKeyName: kmsKeyName,
                md5Hash: md5Hash,
                mediaLink: mediaLink,
                metadata: metadata,
                metageneration: metageneration,
                name: name,
                owner: owner,
                restoreToken: restoreToken,
                retention: retention,
                retentionExpirationTime: retentionExpirationTime,
                selfLink: selfLink,
                size: size,
                softDeleteTime: softDeleteTime,
                storageClass: storageClass,
                temporaryHold: temporaryHold,
                timeCreated: timeCreated,
                timeDeleted: timeDeleted,
                timeFinalized: timeFinalized,
                timeStorageClassUpdated: timeStorageClassUpdated,
                updated: updated,
                zonalAvailabilityInfo: zonalAvailabilityInfo
            )
        )
    }
}
