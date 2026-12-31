public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Object.Iam {
    public struct TestPermissions: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object.Iam {
    public var testPermissions: Google.CloudStorage.Path.Bucket.Object.Iam.TestPermissions { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object.Iam.TestPermissions {
    public func get(
        permissions: [String],
        generation: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.TestIamPermissionsResponse {
        try await self.contract.buckets.objects.iam.testPermissions.get(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Iam.TestPermissions.Request.GetQuery(permissions: permissions, generation: generation, userProject: userProject, fields: fields)
        )
    }
}
