public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Operations: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var operations: Google.CloudStorage.Path.Bucket.Operations { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.GoogleLongrunningListOperationsResponse {
        try await self.contract.buckets.operations.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
