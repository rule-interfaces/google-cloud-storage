public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.SourceBucket.SourceObject {
    public struct CopyTo: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let sourceBucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.SourceBucket.SourceObject {
    public var copyTo: Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo { .init(contract: contract, sourceBucket: sourceBucket, sourceObject: sourceObject) }
}
