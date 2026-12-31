public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Folder: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let folder: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func folder(_ folder: String) -> Google.CloudStorage.Path.Bucket.Folder { .init(contract: contract, bucket: bucket, folder: folder) }
}

extension Google.CloudStorage.Path.Bucket.Folder {
    public func get(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folder {
        try await self.contract.buckets.folders.get(
            bucket: self.bucket,
            folder: self.folder,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.GetQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch, fields: fields)
        )
    }

    public func delete(ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil, ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.folders.delete(
            bucket: self.bucket,
            folder: self.folder,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch)
        )
    }

    public func deleteRecursive(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.folders.deleteRecursive(
            bucket: self.bucket,
            folder: self.folder,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.DeleteRecursiveQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                fields: fields
            )
        )
    }
}
