public import Coder
public import Google_CloudStorage_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct AnywhereCacheId: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let anywhereCacheId: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func anywhereCacheId(_ anywhereCacheId: String) -> Google.CloudStorage.Path.Bucket.AnywhereCacheId { .init(contract: contract, bucket: bucket, anywhereCacheId: anywhereCacheId) }
}

extension Google.CloudStorage.Path.Bucket.AnywhereCacheId {
    public func disable(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache {
        try await self.contract.buckets.anywhereCaches.disable(
            bucket: self.bucket,
            anywhereCacheId: self.anywhereCacheId,
            GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.DisableQuery(fields: fields)
        )
    }

    public func get(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache {
        try await self.contract.buckets.anywhereCaches.get(
            bucket: self.bucket,
            anywhereCacheId: self.anywhereCacheId,
            GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        fields: String? = nil,
        admissionPolicy: String? = nil,
        anywhereCacheId: String? = nil,
        bucket: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        ingestOnWrite: Bool? = nil,
        kind: String? = nil,
        pendingUpdate: Bool? = nil,
        selfLink: String? = nil,
        state: String? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        zone: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.anywhereCaches.update(
            bucket: self.bucket,
            anywhereCacheId: self.anywhereCacheId,
            GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.UpdateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.Update(
                admissionPolicy: admissionPolicy,
                anywhereCacheId: anywhereCacheId,
                bucket: bucket,
                createTime: createTime,
                id: id,
                ingestOnWrite: ingestOnWrite,
                kind: kind,
                pendingUpdate: pendingUpdate,
                selfLink: selfLink,
                state: state,
                ttl: ttl,
                updateTime: updateTime,
                zone: zone
            )
        )
    }

    public func resume(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.AnywhereCache {
        try await self.contract.buckets.anywhereCaches.resume(
            bucket: self.bucket,
            anywhereCacheId: self.anywhereCacheId,
            GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Request.ResumeQuery(fields: fields)
        )
    }
}
