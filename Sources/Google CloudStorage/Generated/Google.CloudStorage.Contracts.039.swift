public import Google_CloudStorage_Types

extension Google.CloudStorage {
    public struct Path: Sendable {
        package let contract: GoogleCloudStorageContracts.API

        public init(_ api: GoogleCloudStorageContracts.API) { contract = api }
    }
}
