public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
    }
}

extension Google.CloudStorage.Path.SourceBucket {
    public var objects: Google.CloudStorage.Path.SourceBucket.Objects { .init(contract: contract, sourceBucket: sourceBucket) }
}
