public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceObject.MoveTo {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceObject.MoveTo {
    public var objects: Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.Objects { .init(contract: contract, bucket: bucket, sourceObject: sourceObject) }
}
