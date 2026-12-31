public import Google_CloudStorage_Types
public import IETF_RFC_4648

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
    public func get(optionsRequestedPolicyVersion: Int32? = nil, userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.iam.get(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Iam.Request.GetQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, userProject: userProject, fields: fields)
        )
    }

    public func replace(
        userProject: String? = nil,
        fields: String? = nil,
        bindings: [GoogleCloudStorageContracts.API.Buckets.Iam.Request.Replace.Bindings]? = nil,
        etag: IETF.RFC.`4648`.Base64.Bytes? = nil,
        kind: String? = nil,
        resourceId: String? = nil,
        version: Int32? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Policy {
        try await self.contract.buckets.iam.replace(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Iam.Request.ReplaceQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Iam.Request.Replace(bindings: bindings, etag: etag, kind: kind, resourceId: resourceId, version: version)
        )
    }
}
