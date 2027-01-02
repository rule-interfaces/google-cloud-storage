public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.RewriteTo.Buckets.router)
    }
}
