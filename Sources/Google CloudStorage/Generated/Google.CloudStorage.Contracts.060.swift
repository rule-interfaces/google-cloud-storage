public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct NotificationConfigs: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var notificationConfigs: Google.CloudStorage.Path.Bucket.NotificationConfigs { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.NotificationConfigs {
    public func list(userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notifications {
        try await self.contract.buckets.notificationConfigs.list(bucket: self.bucket, GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.ListQuery(userProject: userProject))
    }

    public func create(
        _ query: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.CreateQuery,
        _ request: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.Create
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notification {
        try await self.contract.buckets.notificationConfigs.create(bucket: self.bucket, query, request)
    }
}
