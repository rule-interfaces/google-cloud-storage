public import Google_CloudStorage

extension Google.CloudStorage.API.Projects.HmacKeys {
    public enum Laws {}
}

extension Google.CloudStorage.API.Projects.HmacKeys.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Projects.HmacKeys.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Projects.HmacKeys.router)
    }
}
