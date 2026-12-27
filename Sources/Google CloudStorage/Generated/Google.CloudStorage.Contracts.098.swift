public import Google_CloudStorage_Types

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
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.RewriteQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Request.Rewrite
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RewriteResponse {
        try await self.contract.buckets.objects.rewriteTo.buckets.objects.rewrite(
            sourceBucket: self.sourceBucket,
            sourceObject: self.sourceObject,
            destinationBucket: self.destinationBucket,
            destinationObject: self.destinationObject,
            query,
            request
        )
    }
}
