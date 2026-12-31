public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Google.CloudStorage.Path.Bucket.Objects {
    public struct Upload: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket.Objects {
    public var upload: Google.CloudStorage.Path.Bucket.Objects.Upload { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Objects.Upload {
    public func multipart(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery,
        _ request: HTTP.Body.Multipart.Related<Google.CloudStorage.Object>
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.upload.multipart(bucket: self.bucket, query, request)
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.upload.create(bucket: self.bucket, query, request)
    }
}
