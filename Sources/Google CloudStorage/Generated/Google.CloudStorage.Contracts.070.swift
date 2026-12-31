public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceObject {
    public struct MoveTo: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceObject {
    public var moveTo: Google.CloudStorage.Path.Bucket.SourceObject.MoveTo { .init(contract: contract, bucket: bucket, sourceObject: sourceObject) }
}
