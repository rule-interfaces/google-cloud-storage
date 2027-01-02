public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Folders.RenameTo {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Folders.RenameTo.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Folders.RenameTo.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Folders.RenameTo.router)
    }
}
