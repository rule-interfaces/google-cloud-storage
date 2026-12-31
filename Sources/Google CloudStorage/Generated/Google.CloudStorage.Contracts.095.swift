public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo {
    public struct DestinationBucket: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
        package let destinationBucket: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo {
    public func destinationBucket(_ destinationBucket: String) -> Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket {
        .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject, destinationBucket: destinationBucket)
    }
}
