import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var bindings: [Google.CloudStorage.Policy.Bindings]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var kind: String?
        @Named("resourceId")
        public var resourceId: String?
        public var version: Int32?

        public init(bindings: [Google.CloudStorage.Policy.Bindings]? = nil, etag: IETF.RFC.`4648`.Base64.Bytes? = nil, kind: String? = nil, resourceId: String? = nil, version: Int32? = nil) {
            self.bindings = bindings
            self.etag = etag
            self.kind = kind
            self.resourceId = resourceId
            self.version = version
        }
    }
}

extension Google.CloudStorage.Policy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var condition: Google.CloudStorage.Expr?
        public var members: [String]?
        public var role: String?

        public init(condition: Google.CloudStorage.Expr? = nil, members: [String]? = nil, role: String? = nil) {
            self.condition = condition
            self.members = members
            self.role = role
        }
    }
}
