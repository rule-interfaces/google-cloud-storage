#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_CloudStorage
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Download.Media.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Download.Media.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Multipart.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Multipart.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Upload.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Get.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Replace.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Update.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Delete.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.List.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Create.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Acl.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore.Create.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets.Objects.Copy.route", expected: 5) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets.Objects.Copy.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Iam.TestPermissions.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.TestPermissions.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Get.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Replace.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Iam.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Resumable.Create.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Move.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects.Move.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Rewrite.route", expected: 5) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects.Rewrite.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Compose.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Compose.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Update.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Objects.Restore.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Objects.Restore.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Disable.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Disable.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Update.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Resume.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.AnywhereCaches.Resume.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.Update.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Acl.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Acl.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Iam.TestPermissions.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Iam.TestPermissions.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Iam.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Iam.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Iam.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Iam.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.StorageLayout.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.StorageLayout.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Replace.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Replace.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Update.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Update.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Delete.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl.Create.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Rename.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders.Rename.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.DeleteRecursive.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.DeleteRecursive.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Folders.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Folders.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Get.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Replace.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.Replace.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Update.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Get.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Get.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Delete.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Delete.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.List.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.List.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Create.route", expected: 3) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.NotificationConfigs.Create.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Operations.AdvanceRelocateBucket.route", expected: 4) {
                Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Operations.AdvanceRelocateBucket.route)
            }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Operations.Cancel.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Operations.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Operations.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Operations.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.RapidCaches.Disable.route", expected: 4) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Disable.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.RapidCaches.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.RapidCaches.Update.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.RapidCaches.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.RapidCaches.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.RapidCaches.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.RapidCaches.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Get.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Replace.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Update.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Update.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Delete.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.List.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Create.route", expected: 2) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.LockRetentionPolicy.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.LockRetentionPolicy.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Relocate.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Relocate.route) }
            Self.record("GoogleCloudStorageContracts.API.Buckets.Restore.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Buckets.Restore.route) }
            Self.record("GoogleCloudStorageContracts.API.Resumable.Objects.Send.route", expected: 1) { Benchmark.consume(GoogleCloudStorageContracts.API.Resumable.Objects.Send.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.HmacKeys.List.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.HmacKeys.List.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.HmacKeys.Create.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.HmacKeys.Create.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.HmacKeys.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.HmacKeys.Get.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.HmacKeys.Replace.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.HmacKeys.Replace.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.HmacKeys.Delete.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.HmacKeys.Delete.route) }
            Self.record("GoogleCloudStorageContracts.API.Projects.ServiceAccount.Get.route", expected: 3) { Benchmark.consume(GoogleCloudStorageContracts.API.Projects.ServiceAccount.Get.route) }
        }
    }
#endif
