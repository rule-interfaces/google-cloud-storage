public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Folders.RenameTo.Folders {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Folders.RenameTo.Folders.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Folders.RenameTo.Folders.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Folders.RenameTo.Folders.router)
    }
}
