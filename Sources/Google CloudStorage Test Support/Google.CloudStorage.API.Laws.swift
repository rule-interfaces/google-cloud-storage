public import Google_CloudStorage

extension Google.CloudStorage.API {
    public enum Laws {}
}

extension Google.CloudStorage.API.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.router)
    }
}
