public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.ManagedFolder.Iam {
    public struct TestPermissions: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let managedFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolder.Iam {
    public var testPermissions: Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.TestPermissions { .init(contract: contract, bucket: bucket, managedFolder: managedFolder) }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.TestPermissions {
    public func get(permissions: [String], userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.TestIamPermissionsResponse {
        try await self.contract.buckets.managedFolders.iam.testPermissions.get(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Request.GetQuery(permissions: permissions, userProject: userProject, fields: fields)
        )
    }
}
