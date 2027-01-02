public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Acl {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Acl.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Acl.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Acl.router)
    }
}
