public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudStorageContracts.API.Buckets.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func multipart(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery,
                _ request: HTTP.Body.Multipart.Related<Google.CloudStorage.Object>
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery,
                _ request: HTTP.Body.Media
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Multipart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/storage/v1/b"
        \.bucket
        "o"
        HTTP.Query.Pair("uploadType", "multipart")
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.self)
        HTTP.Body.related(HTTP.Body.JSON(Google.CloudStorage.Object.coder))
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "upload/storage/v1/b"
        \.bucket
        "o"
        HTTP.Query.Pair("uploadType", "media")
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.self)
        HTTP.Body.Media.Coder()
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MultipartQuery: Hashable, Sendable, Form.Coded {
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        public var name: String?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            contentEncoding: String? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            kmsKeyName: String? = nil,
            name: String? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.contentEncoding = contentEncoding
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.kmsKeyName = kmsKeyName
            self.name = name
            self.predefinedAcl = predefinedAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("contentEncoding")
        public var contentEncoding: String?
        @Named("ifGenerationMatch")
        public var ifGenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifGenerationNotMatch")
        public var ifGenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationMatch")
        public var ifMetagenerationMatch: Coder::Coder.Text<Int64>?
        @Named("ifMetagenerationNotMatch")
        public var ifMetagenerationNotMatch: Coder::Coder.Text<Int64>?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        public var name: String?
        @Named("predefinedAcl")
        public var predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.PredefinedAcl?
        public var projection: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.Projection?
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(
            contentEncoding: String? = nil,
            ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifGenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
            ifMetagenerationNotMatch: Coder::Coder.Text<Int64>? = nil,
            kmsKeyName: String? = nil,
            name: String? = nil,
            predefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.PredefinedAcl? = nil,
            projection: GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.Projection? = nil,
            userProject: String? = nil,
            fields: String? = nil
        ) {
            self.contentEncoding = contentEncoding
            self.ifGenerationMatch = ifGenerationMatch
            self.ifGenerationNotMatch = ifGenerationNotMatch
            self.ifMetagenerationMatch = ifMetagenerationMatch
            self.ifMetagenerationNotMatch = ifMetagenerationNotMatch
            self.kmsKeyName = kmsKeyName
            self.name = name
            self.predefinedAcl = predefinedAcl
            self.projection = projection
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.MultipartQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.PredefinedAcl {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery.Projection {
    public var description: String { rawValue }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery {
    public enum PredefinedAcl: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authenticatedRead
        case bucketOwnerFullControl
        case bucketOwnerRead
        case `private`
        case projectPrivate
        case publicRead
    }
}

extension GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Request.CreateQuery {
    public enum Projection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case full
        case noAcl
    }
}
