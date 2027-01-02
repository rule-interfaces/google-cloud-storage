public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.Download {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.Download.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.Download.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.Download.router)
    }
}
