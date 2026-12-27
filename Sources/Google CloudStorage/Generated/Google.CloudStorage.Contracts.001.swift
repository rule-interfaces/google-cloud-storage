public import Byte
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func media(
                bucket: String,
                object: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery,
                _ headers: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders
            ) async throws(Google.CloudStorage.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]>
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Media: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "o"
        \.object
        HTTP.Query.Pair("alt", "media")
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.self)
        HTTP.Header.record(GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Octets>, Google.CloudStorage.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Octets()), or: Google.CloudStorage.Failure.refusal)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MediaQuery: Hashable, Sendable, Form.Coded {
        public var generation: Coder::Coder.Text<Int64>?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.Projection?
        @Named("restoreToken")
        public var restoreToken: String?
        @Named("softDeleted")
        public var softDeleted: Bool?
        @Named("userProject")
        public var userProject: String?

        public init(
            generation: Coder::Coder.Text<Int64>? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.Projection? = nil,
            restoreToken: String? = nil,
            softDeleted: Bool? = nil,
            userProject: String? = nil
        ) {
            self.generation = generation
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.projection = projection
            self.restoreToken = restoreToken
            self.softDeleted = softDeleted
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request {
    public struct MediaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders {
    public static var names: [String] { ["Range"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(range: values.range)
    }

    public var values: Values { .init(range: range) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Download.Request.MediaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Range")
        public var range: String?

        public init(range: String? = nil) {
            self.range = range
        }
    }
}
