public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Acl {
    public struct Item: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let entity: String
    }
}

extension Google.CloudStorage.Path.Bucket.Acl {
    public func callAsFunction(_ entity: String) -> Google.CloudStorage.Path.Bucket.Acl.Item { .init(contract: contract, bucket: bucket, entity: entity) }
}

extension Google.CloudStorage.Path.Bucket.Acl.Item {
    public func get(userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.get(bucket: self.bucket, entity: self.entity, GoogleCloudStorageContracts.API.Buckets.Acl.Request.GetQuery(userProject: userProject))
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.replace(bucket: self.bucket, entity: self.entity, query, request)
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.update(bucket: self.bucket, entity: self.entity, query, request)
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.acl.delete(bucket: self.bucket, entity: self.entity, GoogleCloudStorageContracts.API.Buckets.Acl.Request.DeleteQuery(userProject: userProject))
    }
}
