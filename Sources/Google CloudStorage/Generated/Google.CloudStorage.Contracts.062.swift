public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Object: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let object: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func object(_ object: String) -> Google.CloudStorage.Path.Bucket.Object { .init(contract: contract, bucket: bucket, object: object) }
}

extension Google.CloudStorage.Path.Bucket.Object {
    public func get(
        generation: Coder::Coder.Text<Int64>? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery.Projection? = nil,
        restoreToken: String? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.get(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.GetQuery(
                generation: generation,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                restoreToken: restoreToken,
                softDeleted: softDeleted,
                userProject: userProject,
                fields: fields
            )
        )
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.replace(bucket: self.bucket, object: self.object, query, request)
    }

    public func update(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.UpdateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Update
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.update(bucket: self.bucket, object: self.object, query, request)
    }

    public func delete(
        generation: Coder::Coder.Text<Int64>? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.objects.delete(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.DeleteQuery(
                generation: generation,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                userProject: userProject
            )
        )
    }

    public func restore(
        generation: Coder::Coder.Text<Int64>,
        copySourceAcl: Bool? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery.Projection? = nil,
        restoreToken: String? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.restore(
            bucket: self.bucket,
            object: self.object,
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.RestoreQuery(
                generation: generation,
                copySourceAcl: copySourceAcl,
                ifGenerationMatch: ifGenerationMatch,
                ifGenerationNotMatch: ifGenerationNotMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                projection: projection,
                restoreToken: restoreToken,
                userProject: userProject,
                fields: fields
            )
        )
    }
}
