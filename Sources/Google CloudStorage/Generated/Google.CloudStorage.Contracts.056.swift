public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct DefaultObjectAcl: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var defaultObjectAcl: Google.CloudStorage.Path.Bucket.DefaultObjectAcl { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public func list(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControls {
        try await self.contract.buckets.defaultObjectAcl.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.ListQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                userProject: userProject
            )
        )
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.create(bucket: self.bucket, query, request)
    }
}
