public import Byte
public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router_Reply

extension Google.CloudStorage.Path.Bucket.Object {
    public struct Download: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public var download: Google.CloudStorage.Path.Bucket.Object.Download { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object.Download {
    public func media(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery,
        _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders
    ) async throws(Google.CloudStorage.Failure) -> [Byte] {
        try await self.contract.buckets.objects.download.media(bucket: self.bucket, object: self.object, query, headers).body
    }

    public func mediaReply(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery,
        _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders
    ) async throws(Google.CloudStorage.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.buckets.objects.download.media(bucket: self.bucket, object: self.object, query, headers)
    }
}
