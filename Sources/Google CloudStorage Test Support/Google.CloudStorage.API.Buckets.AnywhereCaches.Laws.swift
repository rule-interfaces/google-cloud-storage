public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.AnywhereCaches {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.AnywhereCaches.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.AnywhereCaches.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.AnywhereCaches.router)
    }
}
