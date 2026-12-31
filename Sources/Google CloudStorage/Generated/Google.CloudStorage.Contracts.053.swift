public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Iam {
    public struct TestPermissions: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket.Iam {
    public var testPermissions: Google.CloudStorage.Path.Bucket.Iam.TestPermissions { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Iam.TestPermissions {
    public func get(permissions: [String], userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.TestIamPermissionsResponse {
        try await self.contract.buckets.iam.testPermissions.get(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Iam.TestPermissions.Request.GetQuery(permissions: permissions, userProject: userProject, fields: fields)
        )
    }
}
