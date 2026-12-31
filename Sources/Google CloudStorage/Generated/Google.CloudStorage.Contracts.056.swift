public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public struct Item: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
        package let entity: String
    }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public func callAsFunction(_ entity: String) -> Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item { .init(contract: contract, bucket: bucket, entity: entity) }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item {
    public func get(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.get(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.GetQuery(userProject: userProject, fields: fields)
        )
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
        generation: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        object: String? = nil,
        projectTeam: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Replace.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.replace(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.ReplaceQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Replace(
                bucket: bucket,
                domain: domain,
                email: email,
                entity: entity,
                entityId: entityId,
                etag: etag,
                generation: generation,
                id: id,
                kind: kind,
                object: object,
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
        generation: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        object: String? = nil,
        projectTeam: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Update.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.update(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.UpdateQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Update(
                bucket: bucket,
                domain: domain,
                email: email,
                entity: entity,
                entityId: entityId,
                etag: etag,
                generation: generation,
                id: id,
                kind: kind,
                object: object,
                projectTeam: projectTeam,
                role: role,
                selfLink: selfLink
            )
        )
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.buckets.defaultObjectAcl.delete(
            bucket: self.bucket,
            entity: self.entity,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.DeleteQuery(userProject: userProject)
        )
    }
}
