public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            var objects: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets: HTTP.Interface {}
