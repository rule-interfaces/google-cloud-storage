public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RewriteResponse: Hashable, Sendable, JSON.Coded {
        public var done: Bool?
        public var kind: String?
        @Named("objectSize")
        public var objectSize: Coder::Coder.Text<Int64>?
        public var resource: Google.CloudStorage.Object?
        @Named("rewriteToken")
        public var rewriteToken: String?
        @Named("totalBytesRewritten")
        public var totalBytesRewritten: Coder::Coder.Text<Int64>?

        @inline(never)
        public init(
            done: Bool? = nil,
            kind: String? = nil,
            objectSize: Coder::Coder.Text<Int64>? = nil,
            resource: Google.CloudStorage.Object? = nil,
            rewriteToken: String? = nil,
            totalBytesRewritten: Coder::Coder.Text<Int64>? = nil
        ) {
            self.done = done
            self.kind = kind
            self.objectSize = objectSize
            self.resource = resource
            self.rewriteToken = rewriteToken
            self.totalBytesRewritten = totalBytesRewritten
        }
    }
}
