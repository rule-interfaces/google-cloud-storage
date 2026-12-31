public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Notification: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let notification: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public func notification(_ notification: String) -> Google.CloudStorage.Path.Bucket.Notification { .init(contract: contract, bucket: bucket, notification: notification) }
}

extension Google.CloudStorage.Path.Bucket.Notification {
    public func get(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notification {
        try await self.contract.buckets.notificationConfigs.get(
            bucket: self.bucket,
            notification: self.notification,
            GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.GetQuery(userProject: userProject, fields: fields)
        )
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.notificationConfigs.delete(
            bucket: self.bucket,
            notification: self.notification,
            GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.DeleteQuery(userProject: userProject)
        )
    }
}
