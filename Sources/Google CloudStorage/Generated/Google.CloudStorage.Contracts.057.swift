public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path.Bucket {
    public struct Folders: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var folders: Google.CloudStorage.Path.Bucket.Folders { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Folders {
    public func list(
        delimiter: String? = nil,
        endOffset: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        prefix: String? = nil,
        startOffset: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folders {
        try await self.contract.buckets.folders.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.ListQuery(
                delimiter: delimiter,
                endOffset: endOffset,
                pageSize: pageSize,
                pageToken: pageToken,
                prefix: prefix,
                startOffset: startOffset,
                fields: fields
            )
        )
    }

    public func create(
        recursive: Bool? = nil,
        fields: String? = nil,
        bucket: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        kind: String? = nil,
        metageneration: Coder::Coder.Text<Int64>? = nil,
        name: String? = nil,
        pendingRenameInfo: GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create.PendingRenameInfo? = nil,
        selfLink: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folder {
        try await self.contract.buckets.folders.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.CreateQuery(recursive: recursive, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create(
                bucket: bucket,
                createTime: createTime,
                id: id,
                kind: kind,
                metageneration: metageneration,
                name: name,
                pendingRenameInfo: pendingRenameInfo,
                selfLink: selfLink,
                updateTime: updateTime
            )
        )
    }
}
