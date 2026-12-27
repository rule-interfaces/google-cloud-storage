public import Google_CloudStorage_Types

extension Google.CloudStorage.Path {
    public struct Resumable: Sendable {
        package let contract: GoogleCloudStorageContracts.API
    }
}

extension Google.CloudStorage.Path {
    public var resumable: Google.CloudStorage.Path.Resumable { .init(contract: contract) }
}
