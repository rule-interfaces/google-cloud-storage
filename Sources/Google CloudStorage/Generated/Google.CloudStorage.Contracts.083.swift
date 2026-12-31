public import Coder
public import Google_CloudStorage_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct OperationId: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let operationId: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func operationId(_ operationId: String) -> Google.CloudStorage.Path.Bucket.OperationId { .init(contract: contract, bucket: bucket, operationId: operationId) }
}

extension Google.CloudStorage.Path.Bucket.OperationId {
    public func advanceRelocateBucket(
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.operations.advanceRelocateBucket(
            bucket: self.bucket,
            operationId: self.operationId,
            GoogleCloudStorageContracts.API.Buckets.Operations.Request.AdvanceRelocateBucket(expireTime: expireTime, ttl: ttl)
        )
    }

    public func cancel() async throws(Google.CloudStorage.Failure) { try await self.contract.buckets.operations.cancel(bucket: self.bucket, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.operations.get(bucket: self.bucket, operationId: self.operationId, GoogleCloudStorageContracts.API.Buckets.Operations.Request.GetQuery(fields: fields))
    }
}
