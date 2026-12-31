public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceObject.MoveTo {
    public struct DestinationObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceObject: String
        package let destinationObject: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceObject.MoveTo {
    public func destinationObject(_ destinationObject: String) -> Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.DestinationObject {
        .init(contract: contract, bucket: bucket, sourceObject: sourceObject, destinationObject: destinationObject)
    }
}

extension Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.DestinationObject {
    public func move(
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifSourceGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifSourceGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery.Projection? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.moveTo.objects.move(
            bucket: self.bucket,
            sourceObject: self.sourceObject,
            destinationObject: self.destinationObject,
            GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery(
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                ifSourceGenerationMatch: ifSourceGenerationMatch,
                ifSourceGenerationNotMatch: ifSourceGenerationNotMatch,
                ifSourceMetagenerationMatch: ifSourceMetagenerationMatch,
                ifSourceMetagenerationNotMatch: ifSourceMetagenerationNotMatch,
                projection: projection,
                userProject: userProject,
                fields: fields
            )
        )
    }
}
