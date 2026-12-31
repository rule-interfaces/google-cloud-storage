public import Coder
public import Google_CloudStorage_Types

extension Google.CloudStorage.Path.DestinationBucket {
    public struct DestinationObject: Sendable {
        package let contract: GoogleCloudStorageContracts.API
        package let destinationBucket: String
        package let destinationObject: String
    }
}

extension Google.CloudStorage.Path.DestinationBucket {
    public func destinationObject(_ destinationObject: String) -> Google.CloudStorage.Path.DestinationBucket.DestinationObject {
        .init(contract: contract, destinationBucket: destinationBucket, destinationObject: destinationObject)
    }
}

extension Google.CloudStorage.Path.DestinationBucket.DestinationObject {
    public func compose(
        destinationPredefinedAcl: GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery.DestinationPredefinedAcl? = nil,
        dropContextGroups: [String]? = nil,
        ifGenerationMatch: Coder::Coder.Text<Int64>? = nil,
        ifMetagenerationMatch: Coder::Coder.Text<Int64>? = nil,
        kmsKeyName: String? = nil,
        userProject: String? = nil,
        fields: String? = nil,
        deleteSourceObjects: Bool? = nil,
        destination: Google.CloudStorage.Object? = nil,
        kind: String? = nil,
        sourceObjects: [GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose.SourceObjects]? = nil
    ) async throws(Google.CloudStorage.Failure) -> Google.CloudStorage.Object {
        try await self.contract.buckets.objects.compose(
            destinationBucket: self.destinationBucket,
            destinationObject: self.destinationObject,
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.ComposeQuery(
                destinationPredefinedAcl: destinationPredefinedAcl,
                dropContextGroups: dropContextGroups,
                ifGenerationMatch: ifGenerationMatch,
                ifMetagenerationMatch: ifMetagenerationMatch,
                kmsKeyName: kmsKeyName,
                userProject: userProject,
                fields: fields
            ),
            GoogleCloudStorageContracts.API.Buckets.Objects.Request.Compose(deleteSourceObjects: deleteSourceObjects, destination: destination, kind: kind, sourceObjects: sourceObjects)
        )
    }
}
