public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MoveTo: MoveTo.Interface, Sendable {
        public protocol Interface {
            var objects: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo: HTTP.Interface {}
