public import Coder
public import Google_CloudStorage_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct RapidCacheId: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let rapidCacheId: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func rapidCacheId(_ rapidCacheId: String) -> Google.CloudStorage.Path.Bucket.RapidCacheId { .init(contract: contract, bucket: bucket, rapidCacheId: rapidCacheId) }
}

extension Google.CloudStorage.Path.Bucket.RapidCacheId {
    public func disable(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.rapidCaches.disable(
            bucket: self.bucket,
            rapidCacheId: self.rapidCacheId,
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.DisableQuery(fields: fields)
        )
    }

    public func get(fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RapidCache {
        try await self.contract.buckets.rapidCaches.get(bucket: self.bucket, rapidCacheId: self.rapidCacheId, GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.GetQuery(fields: fields))
    }

    public func update(
        fields: String? = nil,
        admissionPolicy: String? = nil,
        bucket: String? = nil,
        cacheType: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        ingestOnWrite: Bool? = nil,
        kind: String? = nil,
        pendingUpdate: Bool? = nil,
        rapidCacheId: String? = nil,
        selfLink: String? = nil,
        state: String? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        zone: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningOperation {
        try await self.contract.buckets.rapidCaches.update(
            bucket: self.bucket,
            rapidCacheId: self.rapidCacheId,
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.UpdateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Update(
                admissionPolicy: admissionPolicy,
                bucket: bucket,
                cacheType: cacheType,
                createTime: createTime,
                id: id,
                ingestOnWrite: ingestOnWrite,
                kind: kind,
                pendingUpdate: pendingUpdate,
                rapidCacheId: rapidCacheId,
                selfLink: selfLink,
                state: state,
                ttl: ttl,
                updateTime: updateTime,
                zone: zone
            )
        )
    }
}
