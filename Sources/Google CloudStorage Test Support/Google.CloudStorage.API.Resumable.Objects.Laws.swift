public import Google_CloudStorage

extension Google.CloudStorage.API.Resumable.Objects {
    public enum Laws {}
}

extension Google.CloudStorage.API.Resumable.Objects.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Resumable.Objects.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Resumable.Objects.router)
    }
}
