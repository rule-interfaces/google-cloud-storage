public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Object {
    public struct ViewFullContext: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public var viewFullContext: Google.CloudStorage.Path.Bucket.Object.ViewFullContext { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object.ViewFullContext {
    public func get(
        contextKey: String,
        generation: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectFullContext {
        try await self.contract.buckets.objects.viewFullContext.get(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Request.GetQuery(contextKey: contextKey, generation: generation, userProject: userProject, fields: fields)
        )
    }
}
