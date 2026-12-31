public import Coder
public import Google_CloudStorage_Types
public import IETF_RFC_3339

extension Google.CloudStorage.Path.ProjectId {
    public struct AccessId: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let projectId: String
        package let accessId: String
    }
}

extension Google.CloudStorage.Path.ProjectId {
    public func accessId(_ accessId: String) -> Google.CloudStorage.Path.ProjectId.AccessId { .init(contract: contract, projectId: projectId, accessId: accessId) }
}

extension Google.CloudStorage.Path.ProjectId.AccessId {
    public func get(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata {
        try await self.contract.projects.hmacKeys.get(
            projectId: self.projectId,
            accessId: self.accessId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.GetQuery(userProject: userProject, fields: fields)
        )
    }

    public func replace(
        userProject: String? = nil,
        fields: String? = nil,
        accessId: String? = nil,
        etag: String? = nil,
        id: String? = nil,
        kind: String? = nil,
        projectId: String? = nil,
        selfLink: String? = nil,
        serviceAccountEmail: String? = nil,
        state: String? = nil,
        timeCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata {
        try await self.contract.projects.hmacKeys.replace(
            projectId: self.projectId,
            accessId: self.accessId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ReplaceQuery(userProject: userProject, fields: fields),
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.Replace(
                accessId: accessId,
                etag: etag,
                id: id,
                kind: kind,
                projectId: projectId,
                selfLink: selfLink,
                serviceAccountEmail: serviceAccountEmail,
                state: state,
                timeCreated: timeCreated,
                updated: updated
            )
        )
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.projects.hmacKeys.delete(
            projectId: self.projectId,
            accessId: self.accessId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.DeleteQuery(userProject: userProject)
        )
    }
}
