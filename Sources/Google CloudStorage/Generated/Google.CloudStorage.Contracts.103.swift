public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.ProjectId {
    public struct ServiceAccount: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let projectId: String
    }
}

extension Google.CloudStorage.Path.ProjectId {
    public var serviceAccount: Google.CloudStorage.Path.ProjectId.ServiceAccount { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudStorage.Path.ProjectId.ServiceAccount {
    public func get(userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.ServiceAccount {
        try await self.contract.projects.serviceAccount.get(
            projectId: self.projectId,
            GoogleCloudStorageContracts.API.Projects.ServiceAccount.Request.GetQuery(userProject: userProject, fields: fields)
        )
    }
}
