public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var objects: Google.CloudStorage.Path.Bucket.Objects { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Objects {
    public func list(
        delimiter: String? = nil,
        endOffset: String? = nil,
        filter: String? = nil,
        includeFoldersAsPrefixes: Bool? = nil,
        includeTrailingDelimiter: Bool? = nil,
        matchGlob: String? = nil,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        prefix: String? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery.Projection? = nil,
        softDeleted: Bool? = nil,
        startOffset: String? = nil,
        userProject: String? = nil,
        versions: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Objects {
        try await self.contract.buckets.objects.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.ListQuery(
                delimiter: delimiter,
                endOffset: endOffset,
                filter: filter,
                includeFoldersAsPrefixes: includeFoldersAsPrefixes,
                includeTrailingDelimiter: includeTrailingDelimiter,
                matchGlob: matchGlob,
                maxResults: maxResults,
                pageToken: pageToken,
                prefix: prefix,
                projection: projection,
                softDeleted: softDeleted,
                startOffset: startOffset,
                userProject: userProject,
                versions: versions,
                fields: fields
            )
        )
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Objects.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.create(bucket: self.bucket, query, request)
    }
}
