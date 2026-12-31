public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.DestinationBucket {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let destinationBucket: String
    }
}

extension Google.CloudStorage.Path.DestinationBucket {
    public var objects: Google.CloudStorage.Path.DestinationBucket.Objects { .init(contract: contract, destinationBucket: destinationBucket) }
}
