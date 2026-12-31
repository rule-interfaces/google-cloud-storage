public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudStorageContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var hmacKeys: GoogleCloudStorageContracts.API.Projects.HmacKeys { get }
            var serviceAccount: GoogleCloudStorageContracts.API.Projects.ServiceAccount { get }
        }
    }
}

extension GoogleCloudStorageContracts.API.Projects: HTTP.Interface {}
