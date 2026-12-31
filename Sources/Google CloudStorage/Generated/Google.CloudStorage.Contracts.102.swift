public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.ProjectId {
    public struct HmacKeys: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let projectId: String
    }
}

extension Google.CloudStorage.Path.ProjectId {
    public var hmacKeys: Google.CloudStorage.Path.ProjectId.HmacKeys { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudStorage.Path.ProjectId.HmacKeys {
    public func list(
        maxResults: UInt32? = nil,
        pageToken: String? = nil,
        serviceAccountEmail: String? = nil,
        showDeletedKeys: Bool? = nil,
        userProject: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKeysMetadata {
        try await self.contract.projects.hmacKeys.list(
            projectId: self.projectId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.ListQuery(
                maxResults: maxResults,
                pageToken: pageToken,
                serviceAccountEmail: serviceAccountEmail,
                showDeletedKeys: showDeletedKeys,
                userProject: userProject,
                fields: fields
            )
        )
    }

    public func create(serviceAccountEmail: String, userProject: String? = nil, fields: String? = nil) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.HmacKey {
        try await self.contract.projects.hmacKeys.create(
            projectId: self.projectId,
            GoogleCloudStorageContracts.API.Projects.HmacKeys.Request.CreateQuery(serviceAccountEmail: serviceAccountEmail, userProject: userProject, fields: fields)
        )
    }
}
