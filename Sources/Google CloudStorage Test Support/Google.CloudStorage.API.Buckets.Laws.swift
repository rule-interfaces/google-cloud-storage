public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.router)
    }
}
