public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.DefaultObjectAcl {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.DefaultObjectAcl.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.DefaultObjectAcl.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.DefaultObjectAcl.router)
    }
}
