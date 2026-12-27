public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudStorageContracts.API
    }
}

extension Google.CloudStorage.Path {
    public var buckets: Google.CloudStorage.Path.Buckets { .init(contract: contract) }
}

extension Google.CloudStorage.Path.Buckets {
    public func list(
        project: String,
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        prefix: String? = nil,
        projection: GoogleCloudStorageContracts.API.Buckets.Request.ListQuery.Projection? = nil,
        returnPartialSuccess: Bool? = nil,
        softDeleted: Bool? = nil,
        userProject: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Buckets {
        try await self.contract.buckets.list(
            GoogleCloudStorageContracts.API.Buckets.Request.ListQuery(
                project: project,
                maxResults: maxResults,
                pageToken: pageToken,
                prefix: prefix,
                projection: projection,
                returnPartialSuccess: returnPartialSuccess,
                softDeleted: softDeleted,
                userProject: userProject
            )
        )
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Bucket {
        try await self.contract.buckets.create(query, request)
    }
}
