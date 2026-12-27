import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLongrunningListOperationsResponse: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var operations: [Google.CloudStorage.GoogleLongrunningOperation]?

        public init(kind: String? = nil, nextPageToken: String? = nil, operations: [Google.CloudStorage.GoogleLongrunningOperation]? = nil) {
            self.kind = kind
            self.nextPageToken = nextPageToken
            self.operations = operations
        }
    }
}
