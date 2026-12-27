public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct SourceFolder: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func sourceFolder(_ sourceFolder: String) -> Google.CloudStorage.Path.Bucket.SourceFolder { .init(contract: contract, bucket: bucket, sourceFolder: sourceFolder) }
}
