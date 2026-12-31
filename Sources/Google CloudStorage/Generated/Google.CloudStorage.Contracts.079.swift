public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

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
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder {
        try await self.contract.buckets.managedFolders.get(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.GetQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch, fields: fields)
        )
    }

    public func update(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        fields: String? = nil,
        bucket: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        kind: String? = nil,
        metageneration: Coder::Coder.Text<Int64>? = nil,
        name: String? = nil,
        rapidCacheConfig: Google.CloudStorage.RapidCacheConfig? = nil,
        selfLink: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolder {
        try await self.contract.buckets.managedFolders.update(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.UpdateQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Update(
                bucket: bucket,
                createTime: createTime,
                id: id,
                kind: kind,
                metageneration: metageneration,
                name: name,
                rapidCacheConfig: rapidCacheConfig,
                selfLink: selfLink,
                updateTime: updateTime
            )
        )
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
