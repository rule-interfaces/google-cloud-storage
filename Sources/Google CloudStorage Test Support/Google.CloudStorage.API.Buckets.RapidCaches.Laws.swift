public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.RapidCaches {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.RapidCaches.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.RapidCaches.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.RapidCaches.router)
    }
}
