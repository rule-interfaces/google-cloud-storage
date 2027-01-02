public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.MoveTo {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.MoveTo.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.MoveTo.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.MoveTo.router)
    }
}
