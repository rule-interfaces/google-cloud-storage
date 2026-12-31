public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket {
    public struct SourceObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket {
    public func sourceObject(_ sourceObject: String) -> Google.CloudStorage.Path.SourceBucket.SourceObject { .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject) }
}
