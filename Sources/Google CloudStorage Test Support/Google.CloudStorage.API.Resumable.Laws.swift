public import Google_CloudStorage

extension Google.CloudStorage.API.Resumable {
    public enum Laws {}
}

extension Google.CloudStorage.API.Resumable.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Resumable.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Resumable.router)
    }
}
