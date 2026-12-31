public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudStorageContracts.API.Buckets { get }
            var resumable: GoogleCloudStorageContracts.API.Resumable { get }
            var projects: GoogleCloudStorageContracts.API.Projects { get }
        }
    }
}

extension GoogleCloudStorageContracts.API: HTTP.Interface {}
