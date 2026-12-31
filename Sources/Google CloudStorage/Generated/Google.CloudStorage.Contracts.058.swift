public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct ManagedFolders: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var managedFolders: Google.CloudStorage.Path.Bucket.ManagedFolders { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolders {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, prefix: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ManagedFolders {
        try await self.contract.buckets.managedFolders.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, prefix: prefix, fields: fields)
        )
    }

    public func create(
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
        try await self.contract.buckets.managedFolders.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.CreateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Request.Create(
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
}
