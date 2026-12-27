public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Object {
    public struct Iam: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public var iam: Google.CloudStorage.Path.Bucket.Object.Iam { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object.Iam {
    public func get(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.objects.iam.get(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.GetQuery(generation: generation, userProject: userProject)
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.objects.iam.replace(bucket: self.bucket, object: self.object, query, request)
    }
}
