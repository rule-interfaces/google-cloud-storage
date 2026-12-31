public import Byte
public import Coder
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
        generation: Coder::Coder.Text<Int64>? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.Projection? = nil,
        restoreToken: String? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil,
        range: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> [Byte] {
        try await self.contract.buckets.objects.download.media(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery(
                generation: generation,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                restoreToken: restoreToken,
                softDeleted: softDeleted,
                userProject: userProject
            ),
            GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders(range: range)
        ).body
    }

    public func mediaReply(
        generation: Coder::Coder.Text<Int64>? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.Projection? = nil,
        restoreToken: String? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil,
        range: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]> {
        try await self.contract.buckets.objects.download.media(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery(
                generation: generation,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                restoreToken: restoreToken,
                softDeleted: softDeleted,
                userProject: userProject
            ),
            GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders(range: range)
        )
    }
}
