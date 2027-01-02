public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.RewriteTo {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.RewriteTo.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.RewriteTo.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.RewriteTo.router)
    }
}
