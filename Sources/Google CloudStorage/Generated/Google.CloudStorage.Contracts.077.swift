public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo {
    public struct DestinationFolder: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let sourceFolder: String
        package let destinationFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo {
    public func destinationFolder(_ destinationFolder: String) -> Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.DestinationFolder {
        .init(contract: contract, bucket: bucket, sourceFolder: sourceFolder, destinationFolder: destinationFolder)
    }
}

extension Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.DestinationFolder {
    public func rename(
        ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.folders.renameTo.folders.rename(
            bucket: self.bucket,
            sourceFolder: self.sourceFolder,
            destinationFolder: self.destinationFolder,
            GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Request.RenameQuery(
                ifSourceMetagenerationMatch: ifSourceMetagenerationMatch,
                ifSourceMetagenerationNotMatch: ifSourceMetagenerationNotMatch,
                fields: fields
            )
        )
    }
}
