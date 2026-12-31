public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
        package let destinationBucket: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket {
    public var objects: Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.Objects {
        .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject, destinationBucket: destinationBucket)
    }
}
