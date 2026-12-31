public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.CloudStorage.Path.Bucket.Objects {
    public struct Resumable: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket.Objects {
    public var resumable: Google.CloudStorage.Path.Bucket.Objects.Resumable { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Objects.Resumable {
    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery,
        _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create
    ) async throws(Google.CloudStorage.Failure) {
        _ = try await self.contract.buckets.objects.resumable.create(bucket: self.bucket, query, headers, request)
    }

    public func createReply(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateQuery,
        _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.CreateHeaders,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> HTTP.Reply.Message<GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Reply.CreateHeaders, HTTP.Reply.Nothing> {
        try await self.contract.buckets.objects.resumable.create(bucket: self.bucket, query, headers, request)
    }
}
