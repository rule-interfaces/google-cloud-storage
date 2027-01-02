import Google_CloudStorage
import Google_CloudStorage_Test_Support
import IETF_RFC_3986
import Testing

@Suite struct `Google.CloudStorage.API.Laws Tests` {}

extension `Google.CloudStorage.API.Laws Tests` {
    static let calls: [(call: Google.CloudStorage.API.Call, method: HTTP.Method, target: String)] = [
        (.buckets(.get(.init(bucket: "b", .init()))), .get, "/storage/v1/b/b"),
        (.buckets(.objects(.list(.init(bucket: "b", .init(maxResults: 2))))), .get, "/storage/v1/b/b/o?maxResults=2"),
        (.buckets(.objects(.delete(.init(bucket: "b", object: "o", .init())))), .delete, "/storage/v1/b/b/o/o"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.CloudStorage.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.CloudStorage.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.CloudStorage.API.Laws.reads(call))
    }

    @Test
    func `each nested interface reads back a call through its own router`() throws {
        #expect(try Google.CloudStorage.API.Buckets.Laws.reads(.list(.init(.init(project: "x")))))
        #expect(try Google.CloudStorage.API.Buckets.Acl.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.AnywhereCaches.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.DefaultObjectAcl.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Folders.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Folders.RenameTo.Laws.reads(.folders(.rename(.init(bucket: "x", sourceFolder: "x", destinationFolder: "x", .init())))))
        #expect(try Google.CloudStorage.API.Buckets.Folders.RenameTo.Folders.Laws.reads(.rename(.init(bucket: "x", sourceFolder: "x", destinationFolder: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Iam.Laws.reads(.get(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Iam.TestPermissions.Laws.reads(.get(.init(bucket: "x", .init(permissions: ["x"])))))
        #expect(try Google.CloudStorage.API.Buckets.ManagedFolders.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.ManagedFolders.Iam.Laws.reads(.get(.init(bucket: "x", managedFolder: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.ManagedFolders.Iam.TestPermissions.Laws.reads(.get(.init(bucket: "x", managedFolder: "x", .init(permissions: ["x"])))))
        #expect(try Google.CloudStorage.API.Buckets.NotificationConfigs.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.Acl.Laws.reads(.list(.init(bucket: "x", object: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.BulkRestore.Laws.reads(.create(.init(bucket: "x", .init(), .init()))))
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.CopyTo.Laws.reads(
                .buckets(.objects(.copy(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init()))))
            )
        )
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Laws.reads(
                .objects(.copy(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init())))
            )
        )
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Objects.Laws.reads(
                .copy(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init()))
            )
        )
        #expect(try Google.CloudStorage.API.Buckets.Objects.Download.Laws.reads(.media(.init(bucket: "x", object: "x", .init(), .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.Iam.Laws.reads(.get(.init(bucket: "x", object: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.Iam.TestPermissions.Laws.reads(.get(.init(bucket: "x", object: "x", .init(permissions: ["x"])))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.MoveTo.Laws.reads(.objects(.move(.init(bucket: "x", sourceObject: "x", destinationObject: "x", .init())))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.MoveTo.Objects.Laws.reads(.move(.init(bucket: "x", sourceObject: "x", destinationObject: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.Resumable.Laws.reads(.create(.init(bucket: "x", .init(), .init(), .init()))))
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.RewriteTo.Laws.reads(
                .buckets(.objects(.rewrite(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init()))))
            )
        )
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets.Laws.reads(
                .objects(.rewrite(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init())))
            )
        )
        #expect(
            try Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets.Objects.Laws.reads(
                .rewrite(.init(sourceBucket: "x", sourceObject: "x", destinationBucket: "x", destinationObject: "x", .init(), .init()))
            )
        )
        #expect(try Google.CloudStorage.API.Buckets.Objects.Upload.Laws.reads(.multipart(.init(bucket: "x", .init(), .init(root: .init(), media: .init(content: []))))))
        #expect(try Google.CloudStorage.API.Buckets.Objects.ViewFullContext.Laws.reads(.get(.init(bucket: "x", object: "x", .init(contextKey: "x")))))
        #expect(try Google.CloudStorage.API.Buckets.Operations.Laws.reads(.cancel(.init(bucket: "x", operationId: "x"))))
        #expect(try Google.CloudStorage.API.Buckets.RapidCaches.Laws.reads(.list(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Buckets.StorageLayout.Laws.reads(.get(.init(bucket: "x", .init()))))
        #expect(try Google.CloudStorage.API.Projects.Laws.reads(.hmacKeys(.list(.init(projectId: "x", .init())))))
        #expect(try Google.CloudStorage.API.Projects.HmacKeys.Laws.reads(.list(.init(projectId: "x", .init()))))
        #expect(try Google.CloudStorage.API.Projects.ServiceAccount.Laws.reads(.get(.init(projectId: "x", .init()))))
        #expect(try Google.CloudStorage.API.Resumable.Laws.reads(.objects(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([]))))))
        #expect(try Google.CloudStorage.API.Resumable.Objects.Laws.reads(.send(.init(url: .init(unchecked: "https://example.com/upload"), .init(), .init([])))))
    }
}
