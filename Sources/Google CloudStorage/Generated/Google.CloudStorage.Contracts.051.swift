public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Acl: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var acl: Google.CloudStorage.Path.Bucket.Acl { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Acl {
    public func list(userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControls {
        try await self.contract.buckets.acl.list(bucket: self.bucket, GoogleCloudStorageContracts.API.Buckets.Acl.Request.ListQuery(userProject: userProject))
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Acl.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.create(bucket: self.bucket, query, request)
    }
}
