public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resumable: Resumable.Interface, Sendable {
        public protocol Interface {
            var objects: GoogleCloudStorageContracts.API.Resumable.Objects { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Resumable: HTTP.Interface {}
