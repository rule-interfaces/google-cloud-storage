# google-cloud-storage

An unofficial interface for the Google API. Not affiliated with Google.

The Google Cloud Storage JSON API in Swift, generated from Google's discovery file

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-cloud-storage", branch: "main")`
- `.product(name: "Google CloudStorage", package: "google-cloud-storage")`
- `.product(name: "Google CloudStorage HTTP Client", package: "google-cloud-storage")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google CloudStorage Test Support", package: "google-cloud-storage")`

## Start

Uploads and downloads of an object, with the whole chain from `Google.CloudStorage.Path(api)`:

- at once: `.bucket("b").objects.upload.create(.init(name: "a.txt"), .init(bytes, as: type))`;
- at once with its metadata: `.bucket("b").objects.upload.multipart(query, .init(root: metadata, media: .init(type: type, content: bytes)))`;
- resumable: `.bucket("b").objects.resumable.createReply(query, headers, metadata)` gives the session's address in `headers.location`, and `.resumable.objects.send(url:_:_:)` sends a part with `Content-Range`. The reply is the object once the upload is whole, and before that status 308 with the header `Range`, which says what Google has. A request with no bytes and `Content-Range: bytes */<total>` asks how far an upload got;
- download: `.bucket("b").object("a.txt").download.media(query, .init(range: "bytes=0-1023"))`.

Nothing is written by hand for these: each is generated, from the reading of the description's `mediaUpload` and `supportsMediaDownload`.

`swift run --traits Generator "Google CloudStorage Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

## Products

- `Google CloudStorage` (library)
- `Google CloudStorage HTTP Client` (library)
- `Google CloudStorage Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleCloudStorageContracts.API.Buckets`

- `get(bucket:_:)`: `GET /storage/v1/b/{bucket}`
- `replace(bucket:_:_:)`: `PUT /storage/v1/b/{bucket}`
- `update(bucket:_:_:)`: `PATCH /storage/v1/b/{bucket}`
- `delete(bucket:_:)`: `DELETE /storage/v1/b/{bucket}`
- `list(_:)`: `GET /storage/v1/b`
- `create(_:_:)`: `POST /storage/v1/b`
- `lockRetentionPolicy(bucket:_:)`: `POST /storage/v1/b/{bucket}/lockRetentionPolicy`
- `relocate(bucket:_:)`: `POST /storage/v1/b/{bucket}/relocate`
- `restore(bucket:_:)`: `POST /storage/v1/b/{bucket}/restore`

### `GoogleCloudStorageContracts.API.Buckets.Acl`

- `get(bucket:entity:_:)`: `GET /storage/v1/b/{bucket}/acl/{entity}`
- `replace(bucket:entity:_:_:)`: `PUT /storage/v1/b/{bucket}/acl/{entity}`
- `update(bucket:entity:_:_:)`: `PATCH /storage/v1/b/{bucket}/acl/{entity}`
- `delete(bucket:entity:_:)`: `DELETE /storage/v1/b/{bucket}/acl/{entity}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/acl`
- `create(bucket:_:_:)`: `POST /storage/v1/b/{bucket}/acl`

### `GoogleCloudStorageContracts.API.Buckets.AnywhereCaches`

- `disable(bucket:anywhereCacheId:)`: `POST /storage/v1/b/{bucket}/anywhereCaches/{anywhereCacheId}/disable`
- `get(bucket:anywhereCacheId:)`: `GET /storage/v1/b/{bucket}/anywhereCaches/{anywhereCacheId}`
- `update(bucket:anywhereCacheId:_:)`: `PATCH /storage/v1/b/{bucket}/anywhereCaches/{anywhereCacheId}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/anywhereCaches`
- `create(bucket:_:)`: `POST /storage/v1/b/{bucket}/anywhereCaches`
- `resume(bucket:anywhereCacheId:)`: `POST /storage/v1/b/{bucket}/anywhereCaches/{anywhereCacheId}/resume`

### `GoogleCloudStorageContracts.API.Buckets.DefaultObjectAcl`

- `get(bucket:entity:_:)`: `GET /storage/v1/b/{bucket}/defaultObjectAcl/{entity}`
- `replace(bucket:entity:_:_:)`: `PUT /storage/v1/b/{bucket}/defaultObjectAcl/{entity}`
- `update(bucket:entity:_:_:)`: `PATCH /storage/v1/b/{bucket}/defaultObjectAcl/{entity}`
- `delete(bucket:entity:_:)`: `DELETE /storage/v1/b/{bucket}/defaultObjectAcl/{entity}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/defaultObjectAcl`
- `create(bucket:_:_:)`: `POST /storage/v1/b/{bucket}/defaultObjectAcl`

### `GoogleCloudStorageContracts.API.Buckets.Folders`

- `get(bucket:folder:_:)`: `GET /storage/v1/b/{bucket}/folders/{folder}`
- `delete(bucket:folder:_:)`: `DELETE /storage/v1/b/{bucket}/folders/{folder}`
- `deleteRecursive(bucket:folder:_:)`: `POST /storage/v1/b/{bucket}/folders/{folder}/deleteRecursive`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/folders`
- `create(bucket:_:_:)`: `POST /storage/v1/b/{bucket}/folders`

### `GoogleCloudStorageContracts.API.Buckets.Folders.RenameTo.Folders`

- `rename(bucket:sourceFolder:destinationFolder:_:)`: `POST /storage/v1/b/{bucket}/folders/{sourceFolder}/renameTo/folders/{destinationFolder}`

### `GoogleCloudStorageContracts.API.Buckets.Iam`

- `get(bucket:_:)`: `GET /storage/v1/b/{bucket}/iam`
- `replace(bucket:_:_:)`: `PUT /storage/v1/b/{bucket}/iam`

### `GoogleCloudStorageContracts.API.Buckets.Iam.TestPermissions`

- `get(bucket:_:)`: `GET /storage/v1/b/{bucket}/iam/testPermissions`

### `GoogleCloudStorageContracts.API.Buckets.ManagedFolders`

- `get(bucket:managedFolder:_:)`: `GET /storage/v1/b/{bucket}/managedFolders/{managedFolder}`
- `update(bucket:managedFolder:_:_:)`: `PATCH /storage/v1/b/{bucket}/managedFolders/{managedFolder}`
- `delete(bucket:managedFolder:_:)`: `DELETE /storage/v1/b/{bucket}/managedFolders/{managedFolder}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/managedFolders`
- `create(bucket:_:)`: `POST /storage/v1/b/{bucket}/managedFolders`

### `GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam`

- `get(bucket:managedFolder:_:)`: `GET /storage/v1/b/{bucket}/managedFolders/{managedFolder}/iam`
- `replace(bucket:managedFolder:_:_:)`: `PUT /storage/v1/b/{bucket}/managedFolders/{managedFolder}/iam`

### `GoogleCloudStorageContracts.API.Buckets.ManagedFolders.Iam.TestPermissions`

- `get(bucket:managedFolder:_:)`: `GET /storage/v1/b/{bucket}/managedFolders/{managedFolder}/iam/testPermissions`

### `GoogleCloudStorageContracts.API.Buckets.NotificationConfigs`

- `get(bucket:notification:_:)`: `GET /storage/v1/b/{bucket}/notificationConfigs/{notification}`
- `delete(bucket:notification:_:)`: `DELETE /storage/v1/b/{bucket}/notificationConfigs/{notification}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/notificationConfigs`
- `create(bucket:_:_:)`: `POST /storage/v1/b/{bucket}/notificationConfigs`

### `GoogleCloudStorageContracts.API.Buckets.Objects`

- `compose(destinationBucket:destinationObject:_:_:)`: `POST /storage/v1/b/{destinationBucket}/o/{destinationObject}/compose`
- `get(bucket:object:_:)`: `GET /storage/v1/b/{bucket}/o/{object}`
- `replace(bucket:object:_:_:)`: `PUT /storage/v1/b/{bucket}/o/{object}`
- `update(bucket:object:_:_:)`: `PATCH /storage/v1/b/{bucket}/o/{object}`
- `delete(bucket:object:_:)`: `DELETE /storage/v1/b/{bucket}/o/{object}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/o`
- `create(bucket:_:_:)`: `POST /storage/v1/b/{bucket}/o`
- `restore(bucket:object:_:)`: `POST /storage/v1/b/{bucket}/o/{object}/restore`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Acl`

- `get(bucket:object:entity:_:)`: `GET /storage/v1/b/{bucket}/o/{object}/acl/{entity}`
- `replace(bucket:object:entity:_:_:)`: `PUT /storage/v1/b/{bucket}/o/{object}/acl/{entity}`
- `update(bucket:object:entity:_:_:)`: `PATCH /storage/v1/b/{bucket}/o/{object}/acl/{entity}`
- `delete(bucket:object:entity:_:)`: `DELETE /storage/v1/b/{bucket}/o/{object}/acl/{entity}`
- `list(bucket:object:_:)`: `GET /storage/v1/b/{bucket}/o/{object}/acl`
- `create(bucket:object:_:_:)`: `POST /storage/v1/b/{bucket}/o/{object}/acl`

### `GoogleCloudStorageContracts.API.Buckets.Objects.BulkRestore`

- `create(bucket:_:)`: `POST /storage/v1/b/{bucket}/o/bulkRestore`

### `GoogleCloudStorageContracts.API.Buckets.Objects.CopyTo.Buckets.Objects`

- `copy(sourceBucket:sourceObject:destinationBucket:destinationObject:_:_:)`: `POST /storage/v1/b/{sourceBucket}/o/{sourceObject}/copyTo/b/{destinationBucket}/o/{destinationObject}`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Download`

- `media(bucket:object:_:_:)`: `GET /storage/v1/b/{bucket}/o/{object}?alt=media`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Iam`

- `get(bucket:object:_:)`: `GET /storage/v1/b/{bucket}/o/{object}/iam`
- `replace(bucket:object:_:_:)`: `PUT /storage/v1/b/{bucket}/o/{object}/iam`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Iam.TestPermissions`

- `get(bucket:object:_:)`: `GET /storage/v1/b/{bucket}/o/{object}/iam/testPermissions`

### `GoogleCloudStorageContracts.API.Buckets.Objects.MoveTo.Objects`

- `move(bucket:sourceObject:destinationObject:_:)`: `POST /storage/v1/b/{bucket}/o/{sourceObject}/moveTo/o/{destinationObject}`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Resumable`

- `create(bucket:_:_:_:)`: `POST /resumable/upload/storage/v1/b/{bucket}/o?uploadType=resumable`

### `GoogleCloudStorageContracts.API.Buckets.Objects.RewriteTo.Buckets.Objects`

- `rewrite(sourceBucket:sourceObject:destinationBucket:destinationObject:_:_:)`: `POST /storage/v1/b/{sourceBucket}/o/{sourceObject}/rewriteTo/b/{destinationBucket}/o/{destinationObject}`

### `GoogleCloudStorageContracts.API.Buckets.Objects.Upload`

- `create(bucket:_:_:)`: `POST /upload/storage/v1/b/{bucket}/o?uploadType=media`
- `multipart(bucket:_:_:)`: `POST /upload/storage/v1/b/{bucket}/o?uploadType=multipart`

### `GoogleCloudStorageContracts.API.Buckets.Objects.ViewFullContext`

- `get(bucket:object:_:)`: `GET /storage/v1/b/{bucket}/o/{object}/viewFullContext`

### `GoogleCloudStorageContracts.API.Buckets.Operations`

- `advanceRelocateBucket(bucket:operationId:_:)`: `POST /storage/v1/b/{bucket}/operations/{operationId}/advanceRelocateBucket`
- `cancel(bucket:operationId:)`: `POST /storage/v1/b/{bucket}/operations/{operationId}/cancel`
- `get(bucket:operationId:)`: `GET /storage/v1/b/{bucket}/operations/{operationId}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/operations`

### `GoogleCloudStorageContracts.API.Buckets.RapidCaches`

- `disable(bucket:rapidCacheId:)`: `POST /storage/v1/b/{bucket}/rapidCaches/{rapidCacheId}/disable`
- `get(bucket:rapidCacheId:)`: `GET /storage/v1/b/{bucket}/rapidCaches/{rapidCacheId}`
- `update(bucket:rapidCacheId:_:)`: `PATCH /storage/v1/b/{bucket}/rapidCaches/{rapidCacheId}`
- `list(bucket:_:)`: `GET /storage/v1/b/{bucket}/rapidCaches`
- `create(bucket:_:)`: `POST /storage/v1/b/{bucket}/rapidCaches`

### `GoogleCloudStorageContracts.API.Buckets.StorageLayout`

- `get(bucket:_:)`: `GET /storage/v1/b/{bucket}/storageLayout`

### `GoogleCloudStorageContracts.API.Projects.HmacKeys`

- `list(projectId:_:)`: `GET /storage/v1/projects/{projectId}/hmacKeys`
- `create(projectId:_:)`: `POST /storage/v1/projects/{projectId}/hmacKeys`
- `get(projectId:accessId:_:)`: `GET /storage/v1/projects/{projectId}/hmacKeys/{accessId}`
- `replace(projectId:accessId:_:_:)`: `PUT /storage/v1/projects/{projectId}/hmacKeys/{accessId}`
- `delete(projectId:accessId:_:)`: `DELETE /storage/v1/projects/{projectId}/hmacKeys/{accessId}`

### `GoogleCloudStorageContracts.API.Projects.ServiceAccount`

- `get(projectId:_:)`: `GET /storage/v1/projects/{projectId}/serviceAccount`

### `GoogleCloudStorageContracts.API.Resumable.Objects`

- `send(url:_:_:)`: `PUT`, route not read

## Laws

- `Google.CloudStorage.API.Laws.reads(_:)`

## Left out

- Cancelling a resumable upload (`DELETE` on the session's address): Google drops an unfinished session after a week.
- Streaming: an upload takes the bytes of a part whole, and a download gives the bytes whole. A large object is sent and read in parts, with `Content-Range` and `Range`.
- The XML API, and signed URLs.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/storage.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/storage.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.
