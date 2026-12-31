public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func move(
                bucket: String,
                sourceObject: String,
                destinationObject: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "o"
        \.sourceObject
        "moveTo/o"
        \.destinationObject
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MoveQuery: Hashable, Sendable, Form.Coded {
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceGenerationMatch")
        public var ifSourceGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceGenerationNotMatch")
        public var ifSourceGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceMetagenerationMatch")
        public var ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifSourceMetagenerationNotMatch")
        public var ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifSourceMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.ifSourceGenerationMatch = ifSourceGenerationMatch
            self.ifSourceGenerationNotMatch = ifSourceGenerationNotMatch
            self.ifSourceMetagenerationMatch = ifSourceMetagenerationMatch
            self.ifSourceMetagenerationNotMatch = ifSourceMetagenerationNotMatch
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Request.MoveQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}
