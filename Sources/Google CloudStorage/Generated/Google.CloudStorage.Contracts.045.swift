public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path {
    public func bucket(_ bucket: String) -> Google.CloudStorage.Path.Bucket { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket {
    public func get(
        generation: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.GetQuery.Projection? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.get(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.GetQuery(
                generation: generation,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                softDeleted: softDeleted,
                userProject: userProject
            )
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.replace(bucket: self.bucket, query, request)
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.update(bucket: self.bucket, query, request)
    }

    public func delete(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.delete(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.DeleteQuery(ifMetagenerationMatch: ifMetagenerationMatch, ifMetagenerationNotMatch: ifMetagenerationNotMatch, userProject: userProject)
        )
    }

    public func lockRetentionPolicy(ifMetagenerationMatch: Coder::Coder.Text<Int64>, userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.lockRetentionPolicy(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.LockRetentionPolicyQuery(ifMetagenerationMatch: ifMetagenerationMatch, userProject: userProject)
        )
    }

    public func relocate(
        destinationCustomPlacementConfig: GoogleCloudStorageContracts.API.Buckets.Request.Relocate.DestinationCustomPlacementConfig? = nil,
        destinationKmsKeyName: String? = nil,
        destinationLocation: String? = nil,
        validateOnly: Bool? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.relocate(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.Relocate(
                destinationCustomPlacementConfig: destinationCustomPlacementConfig,
                destinationKmsKeyName: destinationKmsKeyName,
                destinationLocation: destinationLocation,
                validateOnly: validateOnly
            )
        )
    }

    public func restore(
        generation: Coder::Coder.Text<Int64>,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery.Projection? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.restore(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Request.RestoreQuery(generation: generation, projection: projection, userProject: userProject)
        )
    }
}
