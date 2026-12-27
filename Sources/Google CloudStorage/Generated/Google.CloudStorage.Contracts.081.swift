public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.ManagedFolder {
    public struct Iam: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let managedFolder: String
    }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolder {
    public var iam: Google.CloudStorage.Path.Bucket.ManagedFolder.Iam { .init(contract: contract, bucket: bucket, managedFolder: managedFolder) }
}

extension Google.CloudStorage.Path.Bucket.ManagedFolder.Iam {
    public func get(optionsRequestedPolicyVersion: Int32? = nil, userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.managedFolders.iam.get(
            bucket: self.bucket,
            managedFolder: self.managedFolder,
            GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.GetQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, userProject: userProject)
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.managedFolders.iam.replace(bucket: self.bucket, managedFolder: self.managedFolder, query, request)
    }
}
