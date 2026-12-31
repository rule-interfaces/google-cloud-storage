public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Object {
    public struct Acl: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public var acl: Google.CloudStorage.Path.Bucket.Object.Acl { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object.Acl {
    public func list(
        generation: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControls {
        try await self.contract.buckets.objects.acl.list(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.ListQuery(generation: generation, userProject: userProject, fields: fields)
        )
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.objects.acl.create(bucket: self.bucket, object: self.object, query, request)
    }
}
