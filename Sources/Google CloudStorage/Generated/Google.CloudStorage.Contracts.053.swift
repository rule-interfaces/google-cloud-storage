public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Iam: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var iam: Google.CloudStorage.Path.Bucket.Iam { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Iam {
    public func get(optionsRequestedPolicyVersion: Int32? = nil, userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.iam.get(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Iam.Request.GetQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, userProject: userProject)
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Iam.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Iam.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.iam.replace(bucket: self.bucket, query, request)
    }
}
