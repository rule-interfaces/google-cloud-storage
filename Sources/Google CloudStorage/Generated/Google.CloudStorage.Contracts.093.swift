public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket {
    public struct DestinationObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
        package let destinationBucket: String
        package let destinationObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket {
    public func destinationObject(_ destinationObject: String) -> Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.DestinationObject {
        .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject, destinationBucket: destinationBucket, destinationObject: destinationObject)
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.DestinationObject {
    public func copy(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets.Objects.Request.CopyQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets.Objects.Request.Copy
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.copyTo.buckets.objects.copy(
            sourceBucket: self.sourceBucket,
            sourceObject: self.sourceObject,
            destinationBucket: self.destinationBucket,
            destinationObject: self.destinationObject,
            query,
            request
        )
    }
}
