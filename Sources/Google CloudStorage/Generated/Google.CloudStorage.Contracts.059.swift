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
    public func list(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notifications {
        try await self.contract.buckets.notificationConfigs.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.ListQuery(userProject: userProject, fields: fields)
        )
    }

    public func create(
        userProject: String? = nil,
        fields: String? = nil,
        customAttributes: [String: String]? = nil,
        etag: String? = nil,
        eventTypes: [String]? = nil,
        id: String? = nil,
        kind: String? = nil,
        objectNamePrefix: String? = nil,
        payloadFormat: String? = nil,
        selfLink: String? = nil,
        topic: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notification {
        try await self.contract.buckets.notificationConfigs.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.CreateQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.Create(
                customAttributes: customAttributes,
                etag: etag,
                eventTypes: eventTypes,
                id: id,
                kind: kind,
                objectNamePrefix: objectNamePrefix,
                payloadFormat: payloadFormat,
                selfLink: selfLink,
                topic: topic
            )
        )
    }
}
