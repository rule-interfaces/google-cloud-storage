public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Object {
    public struct Entity: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
        package let entity: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public func entity(_ entity: String) -> Google.CloudStorage.Path.Bucket.Object.Entity { .init(contract: contract, bucket: bucket, object: object, entity: entity) }
}

extension Google.CloudStorage.Path.Bucket.Object.Entity {
    public func get(
        generation: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.objects.acl.get(
            bucket: self.bucket,
            object: self.object,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.GetQuery(generation: generation, userProject: userProject, fields: fields)
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.objects.acl.replace(bucket: self.bucket, object: self.object, entity: self.entity, query, request)
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.objects.acl.update(bucket: self.bucket, object: self.object, entity: self.entity, query, request)
    }

    public func delete(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.objects.acl.delete(
            bucket: self.bucket,
            object: self.object,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.DeleteQuery(generation: generation, userProject: userProject)
        )
    }
}
