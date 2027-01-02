public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.Iam.TestPermissions {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.Iam.TestPermissions.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.Iam.TestPermissions.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.Iam.TestPermissions.router)
    }
}
