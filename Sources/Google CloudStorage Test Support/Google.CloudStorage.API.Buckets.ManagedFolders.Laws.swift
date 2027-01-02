public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.ManagedFolders {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.ManagedFolders.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.ManagedFolders.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.ManagedFolders.router)
    }
}
