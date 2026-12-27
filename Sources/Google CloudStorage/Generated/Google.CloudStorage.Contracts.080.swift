public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct ManagedFolder: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let managedFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func managedFolder(_ managedFolder: String) -> Google.CloudStorage.Path.Bucket.ManagedFolder { .init(contract: contract, bucket: bucket, managedFolder: managedFolder) }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolder {
    public func get(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder {
        try await self.contract.buckets.managedFolders.get(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.GetQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch)
        )
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder {
        try await self.contract.buckets.managedFolders.update(bucket: self.bucket, managedFolder: self.managedFolder, query, request)
    }

    public func delete(
        allowNonEmpty: Bool? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil
    ) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.managedFolders.delete(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.DeleteQuery(
                allowNonEmpty: allowNonEmpty,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch
            )
        )
    }
}
