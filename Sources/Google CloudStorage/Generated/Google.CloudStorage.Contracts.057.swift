public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public struct Item: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let entity: String
    }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public func callAsFunction(_ entity: String) -> Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item { .init(contract: contract, bucket: bucket, entity: entity) }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item {
    public func get(userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.get(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.GetQuery(userProject: userProject)
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.replace(bucket: self.bucket, entity: self.entity, query, request)
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.update(bucket: self.bucket, entity: self.entity, query, request)
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.defaultObjectAcl.delete(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.DeleteQuery(userProject: userProject)
        )
    }
}
