Uploads and downloads of an object, with the whole chain from `Google.CloudStorage.Path(api)`:

- at once: `.bucket("b").objects.upload.create(.init(name: "a.txt"), .init(bytes, as: type))`;
- at once with its metadata: `.bucket("b").objects.upload.multipart(query, .init(root: metadata, media: .init(type: type, content: bytes)))`;
- resumable: `.bucket("b").objects.resumable.createReply(query, headers, metadata)` gives the session's address in `headers.location`, and `.resumable.objects.send(url:_:_:)` sends a part with `Content-Range`. The reply is the object once the upload is whole, and before that status 308 with the header `Range`, which says what Google has. A request with no bytes and `Content-Range: bytes */<total>` asks how far an upload got;
- download: `.bucket("b").object("a.txt").download.media(query, .init(range: "bytes=0-1023"))`.

Nothing is written by hand for these: each is generated, from the reading of the description's `mediaUpload` and `supportsMediaDownload`.

`swift run --traits Generator "Google CloudStorage Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
