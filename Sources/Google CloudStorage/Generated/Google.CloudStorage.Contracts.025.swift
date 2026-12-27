public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RenameTo: RenameTo.Interface, Sendable {
        public protocol Interface {
            var folders: GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo: HTTP.Interface {}
