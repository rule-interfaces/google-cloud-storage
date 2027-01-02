public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Operations {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Operations.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Operations.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Operations.router)
    }
}
