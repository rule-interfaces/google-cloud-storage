public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Iam {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Iam.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Iam.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Iam.router)
    }
}
