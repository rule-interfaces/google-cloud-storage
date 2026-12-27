public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.DestinationBucket {
    public struct DestinationObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let destinationBucket: String
        package let destinationObject: String
    }
}

extension Google.CloudStorage.Path.DestinationBucket {
    public func destinationObject(_ destinationObject: String) -> Google.CloudStorage.Path.DestinationBucket.DestinationObject {
        .init(contract: contract, destinationBucket: destinationBucket, destinationObject: destinationObject)
    }
}

extension Google.CloudStorage.Path.DestinationBucket.DestinationObject {
    public func compose(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.compose(destinationBucket: self.destinationBucket, destinationObject: self.destinationObject, query, request)
    }
}
