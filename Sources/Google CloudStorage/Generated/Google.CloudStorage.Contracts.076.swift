public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo {
    public struct Folders: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo {
    public var folders: Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.Folders { .init(contract: contract, bucket: bucket, sourceFolder: sourceFolder) }
}
