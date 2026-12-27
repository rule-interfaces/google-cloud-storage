public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CopyTo: CopyTo.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo: HTTP.Interface {}
