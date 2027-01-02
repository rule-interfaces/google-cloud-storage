public import Google_CloudStorage

extension Google.CloudStorage.API.Projects.ServiceAccount {
    public enum Laws {}
}

extension Google.CloudStorage.API.Projects.ServiceAccount.Laws {
    public static func reads(_ call: Google.CloudStorage.API.Projects.ServiceAccount.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudStorage.API.Projects.ServiceAccount.router)
    }
}
