public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct SourceBucket: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
    }
}

extension Google.CloudStorage.Path {
    public func sourceBucket(_ sourceBucket: String) -> Google.CloudStorage.Path.SourceBucket { .init(contract: contract, sourceBucket: sourceBucket) }
}
