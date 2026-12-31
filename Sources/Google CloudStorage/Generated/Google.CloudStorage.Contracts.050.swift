public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct Acl: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var acl: Google.CloudStorage.Path.Bucket.Acl { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.Acl {
    public func list(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControls {
        try await self.contract.buckets.acl.list(bucket: self.bucket, GoogleCloudStorageContracts.API.Buckets.Acl.Request.ListQuery(userProject: userProject, fields: fields))
    }

    public func create(
        userProject: String? = nil,
        fields: String? = nil,
        bucket: String? = nil,
        domain: String? = nil,
        email: String? = nil,
        entity: String? = nil,
        entityId: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.CreateQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.Create(
                bucket: bucket,
                domain: domain,
                email: email,
                entity: entity,
                entityId: entityId,
                etag: etag,
                id: id,
                kind: kind,
                projectTeam: projectTeam,
                role: role,
                selfLink: selfLink
            )
        )
    }
}
