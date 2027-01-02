public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Objects {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Objects.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Objects.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.CopyTo.Buckets.Objects.router)
    }
}
