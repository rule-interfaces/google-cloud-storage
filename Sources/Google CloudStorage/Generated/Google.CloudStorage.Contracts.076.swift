public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceFolder {
    public struct RenameTo: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceFolder {
    public var renameTo: Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo { .init(contract: contract, bucket: bucket, sourceFolder: sourceFolder) }
}
