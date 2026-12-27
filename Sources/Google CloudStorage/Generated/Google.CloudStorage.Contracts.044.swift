public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct Projects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
    }
}

extension Google.CloudStorage.Path {
    public var projects: Google.CloudStorage.Path.Projects { .init(contract: contract) }
}
