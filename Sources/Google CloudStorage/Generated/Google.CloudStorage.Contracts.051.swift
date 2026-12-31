public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.Acl {
    public struct Item: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let entity: String
    }
}

extension Google.CloudStorage.Path.Bucket.Acl {
    public func callAsFunction(_ entity: String) -> Google.CloudStorage.Path.Bucket.Acl.Item { .init(contract: contract, bucket: bucket, entity: entity) }
}

extension Google.CloudStorage.Path.Bucket.Acl.Item {
    public func get(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.get(bucket: self.bucket, entity: self.entity, GoogleCloudStorageContracts.API.Buckets.Acl.Request.GetQuery(userProject: userProject, fields: fields))
    }

    public func replace(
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
        projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.replace(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.ReplaceQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.Replace(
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

    public func update(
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
        projectTeam: GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.BucketAccessControl {
        try await self.contract.buckets.acl.update(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.UpdateQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.Acl.Request.Update(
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

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.acl.delete(bucket: self.bucket, entity: self.entity, GoogleCloudStorageContracts.API.Buckets.Acl.Request.DeleteQuery(userProject: userProject))
    }
}
