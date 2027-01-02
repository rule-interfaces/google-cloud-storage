public import Google_CloudStorage

extension Google.CloudStorage.API.Buckets.NotificationConfigs {
    public enum Laws {}
}

extension Google.CloudStorage.API.Buckets.NotificationConfigs.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Buckets.NotificationConfigs.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Buckets.NotificationConfigs.router)
    }
}
