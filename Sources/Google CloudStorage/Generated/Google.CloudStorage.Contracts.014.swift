public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RewriteTo: RewriteTo.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo: HTTP.Interface {}
