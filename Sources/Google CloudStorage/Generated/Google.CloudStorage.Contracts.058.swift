public import Google_CloudStorage_Types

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
        startOffset: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folders {
        try await self.contract.buckets.folders.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Folders.Request.ListQuery(
                delimiter: delimiter,
                endOffset: endOffset,
                pageSize: pageSize,
                pageToken: pageToken,
                prefix: prefix,
                startOffset: startOffset
            )
        )
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Folders.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Folders.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Folder {
        try await self.contract.buckets.folders.create(bucket: self.bucket, query, request)
    }
}
