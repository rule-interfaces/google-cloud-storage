public import JSON
public import JSON_Macros

extension Google.CloudStorage.Failure.Explanation {
    @Coded(nulls: .omitted)
    @frozen public struct Cause: JSON.Coded, Hashable, Sendable {
        public var reason: String?
        public var message: String?

        public init(reason: String? = nil, message: String? = nil) {
            self.reason = reason
            self.message = message
        }
    }
}
