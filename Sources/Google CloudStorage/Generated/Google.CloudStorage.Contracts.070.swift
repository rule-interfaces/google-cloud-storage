public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct SourceObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceObject: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func sourceObject(_ sourceObject: String) -> Google.CloudStorage.Path.Bucket.SourceObject { .init(contract: contract, bucket: bucket, sourceObject: sourceObject) }
}
