public import Google_CloudStorage_Types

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
    public func get(userProject: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata {
        try await self.contract.projects.hmacKeys.get(projectId: self.projectId, accessId: self.accessId, GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.GetQuery(userProject: userProject))
    }

    public func replace(
        _ query: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ReplaceQuery,
        _ request: GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.Replace
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeyMetadata {
        try await self.contract.projects.hmacKeys.replace(projectId: self.projectId, accessId: self.accessId, query, request)
    }

    public func delete(userProject: String? = nil) async throws(Google.CloudStorage.Failure) {
        try await self.contract.projects.hmacKeys.delete(
            projectId: self.projectId,
            accessId: self.accessId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.DeleteQuery(userProject: userProject)
        )
    }
}
