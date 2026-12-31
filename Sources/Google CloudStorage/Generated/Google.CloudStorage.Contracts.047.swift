public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket.Objects {
    public struct BulkRestore: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket.Objects {
    public var bulkRestore: Google.CloudStorage.Path.Bucket.Objects.BulkRestore { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Objects.BulkRestore {
    public func create(
        fields: String? = nil,
        allowOverwrite: Bool? = nil,
        copySourceAcl: Bool? = nil,
        createdAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        matchGlobs: [String]? = nil,
        softDeletedAfterTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        softDeletedBeforeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.objects.bulkRestore.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.CreateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Request.Create(
                allowOverwrite: allowOverwrite,
                copySourceAcl: copySourceAcl,
                createdAfterTime: createdAfterTime,
                createdBeforeTime: createdBeforeTime,
                matchGlobs: matchGlobs,
                softDeletedAfterTime: softDeletedAfterTime,
                softDeletedBeforeTime: softDeletedBeforeTime
            )
        )
    }
}
