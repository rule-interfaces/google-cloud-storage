public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Folders {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Folders.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Folders.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Folders.router)
    }
}
