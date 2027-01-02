public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.ManagedFolders.Iam {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.ManagedFolders.Iam.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.ManagedFolders.Iam.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.ManagedFolders.Iam.router)
    }
}
