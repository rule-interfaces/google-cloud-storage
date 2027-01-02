public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.ManagedFolders.Iam.TestPermissions {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.ManagedFolders.Iam.TestPermissions.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.ManagedFolders.Iam.TestPermissions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.ManagedFolders.Iam.TestPermissions.router)
    }
}
