public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct ProjectId: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let projectId: String
    }
}

extension Google.CloudStorage.Path {
    public func projectId(_ projectId: String) -> Google.CloudStorage.Path.ProjectId { .init(contract: contract, projectId: projectId) }
}
