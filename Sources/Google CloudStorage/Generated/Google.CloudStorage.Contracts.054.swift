public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct StorageLayout: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var storageLayout: Google.CloudStorage.Path.Bucket.StorageLayout { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.StorageLayout {
    public func get(prefix: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketStorageLayout {
        try await self.contract.buckets.storageLayout.get(bucket: self.bucket, GoogleCloudStorageContracts.API.Buckets.StorageLayout.Request.GetQuery(prefix: prefix, fields: fields))
    }
}
