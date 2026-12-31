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
public import JSON
public import JSON_Macros

extension GoogleCloudStorageContracts.API.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationConfigs: NotificationConfigs.Interface, Sendable {
        public protocol Interface {
            func get(
                bucket: String,
                notification: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.GetQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notification
            func delete(bucket: String, notification: String, _ query: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.DeleteQuery) async throws(Google.CloudStorage.Failure)
            func list(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.ListQuery
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notifications
            func create(
                bucket: String,
                _ query: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.CreateQuery,
                _ request: GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.Create
            ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Notification
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs: HTTP.Interface {}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "notificationConfigs"
        \.notification
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.GetQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "storage/v1/b"
        \.bucket
        "notificationConfigs"
        \.notification
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.DeleteQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "storage/v1/b"
        \.bucket
        "notificationConfigs"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.ListQuery.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "storage/v1/b"
        \.bucket
        "notificationConfigs"
        HTTP.Query.form(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request.Create.self)
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs {
    public enum Request {}
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?

        public init(userProject: String? = nil) {
            self.userProject = userProject
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("userProject")
        public var userProject: String?
        public var fields: String?

        public init(userProject: String? = nil, fields: String? = nil) {
            self.userProject = userProject
            self.fields = fields
        }
    }
}

extension GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customAttributes: [String: String]?
        public var etag: String?
        public var eventTypes: [String]?
        public var id: String?
        public var kind: String?
        public var objectNamePrefix: String?
        public var payloadFormat: String?
        @Named("selfLink")
        public var selfLink: String?
        public var topic: String?

        public init(
            customAttributes: [String: String]? = nil,
            etag: String? = nil,
            eventTypes: [String]? = nil,
            id: String? = nil,
            kind: String? = nil,
            objectNamePrefix: String? = nil,
            payloadFormat: String? = nil,
            selfLink: String? = nil,
            topic: String? = nil
        ) {
            self.customAttributes = customAttributes
            self.etag = etag
            self.eventTypes = eventTypes
            self.id = id
            self.kind = kind
            self.objectNamePrefix = objectNamePrefix
            self.payloadFormat = payloadFormat
            self.selfLink = selfLink
            self.topic = topic
        }
    }
}
