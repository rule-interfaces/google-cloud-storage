public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.Bucket {
    public struct DefaultObjectAcl: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let bucket: String
    }
}

extension Google.CloudStorage.Path.Bucket {
    public var defaultObjectAcl: Google.CloudStorage.Path.Bucket.DefaultObjectAcl { .init(contract: contract, bucket: bucket) }
}

extension Google.CloudStorage.Path.Bucket.DefaultObjectAcl {
    public func list(
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControls {
        try await self.contract.buckets.defaultObjectAcl.list(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.ListQuery(
                ifMetagenerationMatch: ifMetagenerationMatch,
                ifMetagenerationNotMatch: ifMetagenerationNotMatch,
                userProject: userProject,
                fields: fields
            )
        )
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
        generation: Coder::Coder.Text<Int64>? = nil,
        id: String? = nil,
        kind: String? = nil,
        object: String? = nil,
        projectTeam: GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Create.ProjectTeam? = nil,
        role: String? = nil,
        selfLink: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ObjectAccessControl {
        try await self.contract.buckets.defaultObjectAcl.create(
            bucket: self.bucket,
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.CreateQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Request.Create(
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
}
