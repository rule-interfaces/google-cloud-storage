public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Objects.Upload {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Objects.Upload.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Objects.Upload.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Objects.Upload.router)
    }
}
