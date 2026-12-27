public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo {
    public var buckets: Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.Buckets { .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject) }
}
