public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct DestinationBucket: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let destinationBucket: String
    }
}

extension Google.CloudStorage.Path {
    public func destinationBucket(_ destinationBucket: String) -> Google.CloudStorage.Path.DestinationBucket { .init(contract: contract, destinationBucket: destinationBucket) }
}
