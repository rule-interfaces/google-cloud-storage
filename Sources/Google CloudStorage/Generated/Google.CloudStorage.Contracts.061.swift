public import Coder
public import Google_CloudStorage_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct RapidCaches: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var rapidCaches: Google.CloudStorage.Path.Bucket.RapidCaches { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.RapidCaches {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.RapidCaches {
        try await self.contract.buckets.rapidCaches.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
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
        try await self.contract.buckets.rapidCaches.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.CreateQuery(fields: fields),
            GoogleCloudStorageContracts.API.Buckets.RapidCaches.Request.Create(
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
