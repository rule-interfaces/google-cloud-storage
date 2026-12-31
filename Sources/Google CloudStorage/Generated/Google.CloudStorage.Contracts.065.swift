public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_4648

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
    public func get(generation: Coder::Coder.Text<Int64>? = nil, userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.objects.iam.get(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.GetQuery(generation: generation, userProject: userProject, fields: fields)
        )
    }

    public func replace(
        generation: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil,
        bindings: [GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace.Bindings]? = nil,
        etag: IETF.RFC.`4648`.Base64.Bytes? = nil,
        kind: String? = nil,
        resourceId: String? = nil,
        version: Int32? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.objects.iam.replace(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.ReplaceQuery(generation: generation, userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Request.Replace(bindings: bindings, etag: etag, kind: kind, resourceId: resourceId, version: version)
        )
    }
}
