public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject {
    public struct RewriteTo: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject {
    public var rewriteTo: Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo { .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject) }
}
