public import Google_CloudStorage_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3986

extension Google.CloudStorage.Path.Resumable {
    public struct Objects: Sendable {
        package let contract: GoogleCloudStorageContracts.API
    }
}

extension Google.CloudStorage.Path.Resumable {
    public var objects: Google.CloudStorage.Path.Resumable.Objects { .init(contract: contract) }
}

extension Google.CloudStorage.Path.Resumable.Objects {
    public func send(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.CloudStorage.Failure) -> GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply {
        try await self.contract.resumable.objects.send(url: url, headers, request).body
    }

    public func sendReply(
        url: IETF.RFC.`3986`.URI,
        _ headers: GoogleCloudStorageContracts.API.Resumable.Objects.Request.SendHeaders,
        _ request: HTTP.Body.Media
    ) async throws(Google.CloudStorage.Failure)
        -> HTTP.Reply.Message<GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendHeaders, GoogleCloudStorageContracts.API.Resumable.Objects.Reply.SendReply>
    {
        try await self.contract.resumable.objects.send(url: url, headers, request)
    }
}
