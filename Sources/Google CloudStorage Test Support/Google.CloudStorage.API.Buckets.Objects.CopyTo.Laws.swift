public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.CopyTo {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.CopyTo.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.CopyTo.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.CopyTo.router)
    }
}
