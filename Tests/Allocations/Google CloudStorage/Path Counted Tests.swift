#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_CloudStorage
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        static func path(answering status: HTTP.Status = .ok, _ body: String = "{}") -> Google.CloudStorage.Path {
            let content = body.utf8.map(Byte.init(bitPattern:))
            let headers: HTTP.Message.Headers = [HTTP.Field(name: .location, value: .init(unchecked: "https://storage.googleapis.com/upload"))]
            let api = Google.CloudStorage.API(sending: { (_: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
                HTTP.Router.Response(status: status, headers: headers, content: content)
            })
            return Google.CloudStorage.Path(api)
        }

        @Test
        func `Steps of the chain of calls`() {
            let api = Google.CloudStorage.API(sending: { _ in HTTP.Router.Response(status: .ok) })
            let path = Google.CloudStorage.Path(api)
            Self.record("Google.CloudStorage.Path.init(_:)", expected: 0) {
                Benchmark.consume(Google.CloudStorage.Path(api))
            }
            Self.record("Google.CloudStorage.Path.buckets", expected: 0) {
                Benchmark.consume(path.buckets)
            }
            Self.record("Google.CloudStorage.Path.resumable", expected: 0) {
                Benchmark.consume(path.resumable)
            }
            Self.record("Google.CloudStorage.Path.Resumable.objects", expected: 0) {
                Benchmark.consume(path.resumable.objects)
            }
            Self.record("Google.CloudStorage.Path.projects", expected: 0) {
                Benchmark.consume(path.projects)
            }
            Self.record("Google.CloudStorage.Path.bucket(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.objects", expected: 0) {
                Benchmark.consume(path.bucket("x").objects)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Objects.bulkRestore", expected: 0) {
                Benchmark.consume(path.bucket("x").objects.bulkRestore)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Objects.upload", expected: 0) {
                Benchmark.consume(path.bucket("x").objects.upload)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Objects.resumable", expected: 0) {
                Benchmark.consume(path.bucket("x").objects.resumable)
            }
            Self.record("Google.CloudStorage.Path.Bucket.anywhereCaches", expected: 0) {
                Benchmark.consume(path.bucket("x").anywhereCaches)
            }
            Self.record("Google.CloudStorage.Path.Bucket.acl", expected: 0) {
                Benchmark.consume(path.bucket("x").acl)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Acl.callAsFunction(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").acl("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.iam", expected: 0) {
                Benchmark.consume(path.bucket("x").iam)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Iam.testPermissions", expected: 0) {
                Benchmark.consume(path.bucket("x").iam.testPermissions)
            }
            Self.record("Google.CloudStorage.Path.Bucket.storageLayout", expected: 0) {
                Benchmark.consume(path.bucket("x").storageLayout)
            }
            Self.record("Google.CloudStorage.Path.Bucket.defaultObjectAcl", expected: 0) {
                Benchmark.consume(path.bucket("x").defaultObjectAcl)
            }
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.callAsFunction(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").defaultObjectAcl("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.folders", expected: 0) {
                Benchmark.consume(path.bucket("x").folders)
            }
            Self.record("Google.CloudStorage.Path.Bucket.managedFolders", expected: 0) {
                Benchmark.consume(path.bucket("x").managedFolders)
            }
            Self.record("Google.CloudStorage.Path.Bucket.notificationConfigs", expected: 0) {
                Benchmark.consume(path.bucket("x").notificationConfigs)
            }
            Self.record("Google.CloudStorage.Path.Bucket.operations", expected: 0) {
                Benchmark.consume(path.bucket("x").operations)
            }
            Self.record("Google.CloudStorage.Path.Bucket.rapidCaches", expected: 0) {
                Benchmark.consume(path.bucket("x").rapidCaches)
            }
            Self.record("Google.CloudStorage.Path.Bucket.object(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.download", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").download)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.acl", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").acl)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.iam", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").iam)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.Iam.testPermissions", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").iam.testPermissions)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.viewFullContext", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").viewFullContext)
            }
            Self.record("Google.CloudStorage.Path.Bucket.Object.entity(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").object("x").entity("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.sourceObject(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceObject("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceObject.moveTo", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceObject("x").moveTo)
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.objects", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceObject("x").moveTo.objects)
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.destinationObject(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceObject("x").moveTo.destinationObject("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.anywhereCacheId(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").anywhereCacheId("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.sourceFolder(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceFolder("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceFolder.renameTo", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceFolder("x").renameTo)
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.folders", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceFolder("x").renameTo.folders)
            }
            Self.record("Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.destinationFolder(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").sourceFolder("x").renameTo.destinationFolder("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.folder(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").folder("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.managedFolder(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").managedFolder("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.iam", expected: 0) {
                Benchmark.consume(path.bucket("x").managedFolder("x").iam)
            }
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.testPermissions", expected: 0) {
                Benchmark.consume(path.bucket("x").managedFolder("x").iam.testPermissions)
            }
            Self.record("Google.CloudStorage.Path.Bucket.notification(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").notification("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.operationId(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").operationId("x"))
            }
            Self.record("Google.CloudStorage.Path.Bucket.rapidCacheId(_:)", expected: 0) {
                Benchmark.consume(path.bucket("x").rapidCacheId("x"))
            }
            Self.record("Google.CloudStorage.Path.sourceBucket(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x"))
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.objects", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").objects)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.sourceObject(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x"))
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.copyTo", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").copyTo)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.buckets", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").copyTo.buckets)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.destinationBucket(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").copyTo.destinationBucket("x"))
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.objects", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").copyTo.destinationBucket("x").objects)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.destinationObject(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").copyTo.destinationBucket("x").destinationObject("x"))
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.rewriteTo", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").rewriteTo)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.buckets", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").rewriteTo.buckets)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.destinationBucket(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").rewriteTo.destinationBucket("x"))
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket.objects", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").rewriteTo.destinationBucket("x").objects)
            }
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket.destinationObject(_:)", expected: 0) {
                Benchmark.consume(path.sourceBucket("x").sourceObject("x").rewriteTo.destinationBucket("x").destinationObject("x"))
            }
            Self.record("Google.CloudStorage.Path.destinationBucket(_:)", expected: 0) {
                Benchmark.consume(path.destinationBucket("x"))
            }
            Self.record("Google.CloudStorage.Path.DestinationBucket.objects", expected: 0) {
                Benchmark.consume(path.destinationBucket("x").objects)
            }
            Self.record("Google.CloudStorage.Path.DestinationBucket.destinationObject(_:)", expected: 0) {
                Benchmark.consume(path.destinationBucket("x").destinationObject("x"))
            }
            Self.record("Google.CloudStorage.Path.projectId(_:)", expected: 0) {
                Benchmark.consume(path.projectId("x"))
            }
            Self.record("Google.CloudStorage.Path.ProjectId.hmacKeys", expected: 0) {
                Benchmark.consume(path.projectId("x").hmacKeys)
            }
            Self.record("Google.CloudStorage.Path.ProjectId.serviceAccount", expected: 0) {
                Benchmark.consume(path.projectId("x").serviceAccount)
            }
            Self.record("Google.CloudStorage.Path.ProjectId.accessId(_:)", expected: 0) {
                Benchmark.consume(path.projectId("x").accessId("x"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Buckets.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Buckets.list(project:maxResults:pageToken:prefix:projection:returnPartialSuccess:softDeleted:userProject:)", expected: 10) {
                do { Benchmark.consume(try await path.buckets.list(project: "p")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Buckets.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Buckets.create(_:_:)", expected: 19) {
                do { Benchmark.consume(try await path.buckets.create(.init(project: "p"), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Resumable.Objects.send of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Resumable.Objects.send(url:_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.resumable.objects.send(url: IETF.RFC.`3986`.URI(unchecked: "https://storage.googleapis.com/upload"), .init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Resumable.Objects.sendReply with its reply of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Resumable.Objects.sendReply(url:_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.resumable.objects.sendReply(url: IETF.RFC.`3986`.URI(unchecked: "https://storage.googleapis.com/upload"), .init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.get(generation:ifMetagenerationMatch:ifMetagenerationNotMatch:projection:softDeleted:userProject:)", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.replace(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.update(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.delete(ifMetagenerationMatch:ifMetagenerationNotMatch:userProject:)", expected: 7) {
                do { _ = try await path.bucket("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.lockRetentionPolicy of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.lockRetentionPolicy(ifMetagenerationMatch:userProject:)", expected: 20) {
                do { Benchmark.consume(try await path.bucket("x").lockRetentionPolicy(ifMetagenerationMatch: .init(1))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.relocate of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.relocate(destinationCustomPlacementConfig:destinationKmsKeyName:destinationLocation:validateOnly:)", expected: 13) {
                do { Benchmark.consume(try await path.bucket("x").relocate()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.restore of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.restore(generation:projection:userProject:)", expected: 18) {
                do { Benchmark.consume(try await path.bucket("x").restore(generation: .init(1))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.list of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.Objects.list(delimiter:endOffset:filter:includeFoldersAsPrefixes:includeTrailingDelimiter:matchGlob:maxResults:pageToken:prefix:projection:softDeleted:startOffset:userProject:versions:)",
                expected: 10
            ) {
                do { Benchmark.consume(try await path.bucket("x").objects.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Objects.create(_:_:)", expected: 18) {
                do { Benchmark.consume(try await path.bucket("x").objects.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.BulkRestore.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.Objects.BulkRestore.create(allowOverwrite:copySourceAcl:createdAfterTime:createdBeforeTime:matchGlobs:softDeletedAfterTime:softDeletedBeforeTime:)",
                expected: 15
            ) {
                do { Benchmark.consume(try await path.bucket("x").objects.bulkRestore.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.Upload.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Objects.Upload.create(_:_:)", expected: 17) {
                do { Benchmark.consume(try await path.bucket("x").objects.upload.create(.init(), .init([]))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.Resumable.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Objects.Resumable.create(_:_:_:)", expected: 21) {
                do { Benchmark.consume(try await path.bucket("x").objects.resumable.create(.init(), .init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Objects.Resumable.createReply with its reply of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Objects.Resumable.createReply(_:_:_:)", expected: 21) {
                do { Benchmark.consume(try await path.bucket("x").objects.resumable.createReply(.init(), .init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCaches.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.AnywhereCaches.list(pageSize:pageToken:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCaches.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCaches.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.AnywhereCaches.create(admissionPolicy:anywhereCacheId:bucket:createTime:id:ingestOnWrite:kind:pendingUpdate:selfLink:state:ttl:updateTime:zone:)",
                expected: 15
            ) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCaches.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Acl.list(userProject:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").acl.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Acl.create(_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.bucket("x").acl.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.Item.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Acl.Item.get(userProject:)", expected: 9) {
                do { Benchmark.consume(try await path.bucket("x").acl("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.Item.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Acl.Item.replace(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").acl("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.Item.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Acl.Item.update(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").acl("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Acl.Item.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.Acl.Item.delete(userProject:)", expected: 8) {
                do { _ = try await path.bucket("x").acl("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Iam.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Iam.get(optionsRequestedPolicyVersion:userProject:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").iam.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Iam.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Iam.replace(_:_:)", expected: 13) {
                do { Benchmark.consume(try await path.bucket("x").iam.replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Iam.TestPermissions.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Iam.TestPermissions.get(permissions:userProject:)", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").iam.testPermissions.get(permissions: ["a"])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.StorageLayout.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.StorageLayout.get(prefix:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").storageLayout.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.list(ifMetagenerationMatch:ifMetagenerationNotMatch:userProject:)", expected: 9) {
                do { Benchmark.consume(try await path.bucket("x").defaultObjectAcl.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.create(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").defaultObjectAcl.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.Item.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item.get(userProject:)", expected: 9) {
                do { Benchmark.consume(try await path.bucket("x").defaultObjectAcl("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.Item.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item.replace(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").defaultObjectAcl("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.Item.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item.update(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").defaultObjectAcl("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.DefaultObjectAcl.Item.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.DefaultObjectAcl.Item.delete(userProject:)", expected: 8) {
                do { _ = try await path.bucket("x").defaultObjectAcl("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Folders.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Folders.list(delimiter:endOffset:pageSize:pageToken:prefix:startOffset:)", expected: 9) {
                do { Benchmark.consume(try await path.bucket("x").folders.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Folders.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Folders.create(_:_:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").folders.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolders.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolders.list(pageSize:pageToken:prefix:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").managedFolders.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolders.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolders.create(bucket:createTime:id:kind:metageneration:name:rapidCacheConfig:selfLink:updateTime:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").managedFolders.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.NotificationConfigs.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.NotificationConfigs.list(userProject:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").notificationConfigs.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.NotificationConfigs.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.NotificationConfigs.create(_:_:)", expected: 14) {
                do { Benchmark.consume(try await path.bucket("x").notificationConfigs.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Operations.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Operations.list(filter:pageSize:pageToken:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").operations.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.RapidCaches.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.RapidCaches.list(pageSize:pageToken:)", expected: 7) {
                do { Benchmark.consume(try await path.bucket("x").rapidCaches.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.RapidCaches.create of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.RapidCaches.create(admissionPolicy:bucket:cacheType:createTime:id:ingestOnWrite:kind:pendingUpdate:rapidCacheId:selfLink:state:ttl:updateTime:zone:)",
                expected: 15
            ) {
                do { Benchmark.consume(try await path.bucket("x").rapidCaches.create()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.get of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.Object.get(generation:ifGenerationMatch:ifGenerationNotMatch:ifMetagenerationMatch:ifMetagenerationNotMatch:projection:restoreToken:softDeleted:userProject:)",
                expected: 15
            ) {
                do { Benchmark.consume(try await path.bucket("x").object("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.replace(_:_:)", expected: 19) {
                do { Benchmark.consume(try await path.bucket("x").object("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.update(_:_:)", expected: 19) {
                do { Benchmark.consume(try await path.bucket("x").object("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.Object.delete(generation:ifGenerationMatch:ifGenerationNotMatch:ifMetagenerationMatch:ifMetagenerationNotMatch:userProject:)", expected: 11) {
                do { _ = try await path.bucket("x").object("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.restore of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.Object.restore(generation:copySourceAcl:ifGenerationMatch:ifGenerationNotMatch:ifMetagenerationMatch:ifMetagenerationNotMatch:projection:restoreToken:userProject:)",
                expected: 22
            ) {
                do { Benchmark.consume(try await path.bucket("x").object("x").restore(generation: .init(1))) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Download.media of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Download.media(_:_:)", expected: 11) {
                do { Benchmark.consume(try await path.bucket("x").object("x").download.media(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Download.mediaReply with its reply of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Download.mediaReply(_:_:)", expected: 11) {
                do { Benchmark.consume(try await path.bucket("x").object("x").download.mediaReply(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Acl.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Acl.list(generation:userProject:)", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").object("x").acl.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Acl.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Acl.create(_:_:)", expected: 18) {
                do { Benchmark.consume(try await path.bucket("x").object("x").acl.create(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Iam.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Iam.get(generation:userProject:)", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").object("x").iam.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Iam.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Iam.replace(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").object("x").iam.replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Iam.TestPermissions.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Iam.TestPermissions.get(permissions:generation:userProject:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").object("x").iam.testPermissions.get(permissions: ["a"])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.ViewFullContext.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.ViewFullContext.get(contextKey:generation:userProject:)", expected: 18) {
                do { Benchmark.consume(try await path.bucket("x").object("x").viewFullContext.get(contextKey: "k")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Entity.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Entity.get(generation:userProject:)", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").object("x").entity("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Entity.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Entity.replace(_:_:)", expected: 19) {
                do { Benchmark.consume(try await path.bucket("x").object("x").entity("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Entity.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Object.Entity.update(_:_:)", expected: 19) {
                do { Benchmark.consume(try await path.bucket("x").object("x").entity("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Object.Entity.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.Object.Entity.delete(generation:userProject:)", expected: 11) {
                do { _ = try await path.bucket("x").object("x").entity("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.SourceObject.MoveTo.DestinationObject.move of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.SourceObject.MoveTo.DestinationObject.move(ifGenerationMatch:ifGenerationNotMatch:ifMetagenerationMatch:ifMetagenerationNotMatch:ifSourceGenerationMatch:ifSourceGenerationNotMatch:ifSourceMetagenerationMatch:ifSourceMetagenerationNotMatch:projection:userProject:)",
                expected: 18
            ) {
                do { Benchmark.consume(try await path.bucket("x").sourceObject("x").moveTo.destinationObject("x").move()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCacheId.disable of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.AnywhereCacheId.disable()", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCacheId("x").disable()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCacheId.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.AnywhereCacheId.get()", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCacheId("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCacheId.update of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.AnywhereCacheId.update(admissionPolicy:anywhereCacheId:bucket:createTime:id:ingestOnWrite:kind:pendingUpdate:selfLink:state:ttl:updateTime:zone:)",
                expected: 16
            ) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCacheId("x").update()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.AnywhereCacheId.resume of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.AnywhereCacheId.resume()", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").anywhereCacheId("x").resume()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.SourceFolder.RenameTo.DestinationFolder.rename of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.SourceFolder.RenameTo.DestinationFolder.rename(ifSourceMetagenerationMatch:ifSourceMetagenerationNotMatch:)", expected: 12) {
                do { Benchmark.consume(try await path.bucket("x").sourceFolder("x").renameTo.destinationFolder("x").rename()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Folder.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Folder.get(ifMetagenerationMatch:ifMetagenerationNotMatch:)", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").folder("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Folder.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.Folder.delete(ifMetagenerationMatch:ifMetagenerationNotMatch:)", expected: 8) {
                do { _ = try await path.bucket("x").folder("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Folder.deleteRecursive of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Folder.deleteRecursive(ifMetagenerationMatch:ifMetagenerationNotMatch:)", expected: 11) {
                do { Benchmark.consume(try await path.bucket("x").folder("x").deleteRecursive()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.get(ifMetagenerationMatch:ifMetagenerationNotMatch:)", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").managedFolder("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.update of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.update(_:_:)", expected: 17) {
                do { Benchmark.consume(try await path.bucket("x").managedFolder("x").update(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.delete(allowNonEmpty:ifMetagenerationMatch:ifMetagenerationNotMatch:)", expected: 10) {
                do { _ = try await path.bucket("x").managedFolder("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.Iam.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.get(optionsRequestedPolicyVersion:userProject:)", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").managedFolder("x").iam.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.Iam.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.replace(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.bucket("x").managedFolder("x").iam.replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.ManagedFolder.Iam.TestPermissions.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.ManagedFolder.Iam.TestPermissions.get(permissions:userProject:)", expected: 15) {
                do { Benchmark.consume(try await path.bucket("x").managedFolder("x").iam.testPermissions.get(permissions: ["a"])) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Notification.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.Notification.get(userProject:)", expected: 9) {
                do { Benchmark.consume(try await path.bucket("x").notification("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.Notification.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.Notification.delete(userProject:)", expected: 8) {
                do { _ = try await path.bucket("x").notification("x").delete() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.OperationId.advanceRelocateBucket of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.OperationId.advanceRelocateBucket(expireTime:ttl:)", expected: 18) {
                do { Benchmark.consume(try await path.bucket("x").operationId("x").advanceRelocateBucket()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.OperationId.cancel of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.Bucket.OperationId.cancel()", expected: 10) {
                do { _ = try await path.bucket("x").operationId("x").cancel() } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.OperationId.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.OperationId.get()", expected: 8) {
                do { Benchmark.consume(try await path.bucket("x").operationId("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.RapidCacheId.disable of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.RapidCacheId.disable()", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").rapidCacheId("x").disable()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.RapidCacheId.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.Bucket.RapidCacheId.get()", expected: 10) {
                do { Benchmark.consume(try await path.bucket("x").rapidCacheId("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call Bucket.RapidCacheId.update of the chain`() async {
            let path = Self.path()
            Self.record(
                "Google.CloudStorage.Path.Bucket.RapidCacheId.update(admissionPolicy:bucket:cacheType:createTime:id:ingestOnWrite:kind:pendingUpdate:rapidCacheId:selfLink:state:ttl:updateTime:zone:)",
                expected: 16
            ) {
                do { Benchmark.consume(try await path.bucket("x").rapidCacheId("x").update()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call SourceBucket.SourceObject.CopyTo.DestinationBucket.DestinationObject.copy of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.CopyTo.DestinationBucket.DestinationObject.copy(_:_:)", expected: 25) {
                do { Benchmark.consume(try await path.sourceBucket("x").sourceObject("x").copyTo.destinationBucket("x").destinationObject("x").copy(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call SourceBucket.SourceObject.RewriteTo.DestinationBucket.DestinationObject.rewrite of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.SourceBucket.SourceObject.RewriteTo.DestinationBucket.DestinationObject.rewrite(_:_:)", expected: 25) {
                do { Benchmark.consume(try await path.sourceBucket("x").sourceObject("x").rewriteTo.destinationBucket("x").destinationObject("x").rewrite(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call DestinationBucket.DestinationObject.compose of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.DestinationBucket.DestinationObject.compose(_:_:)", expected: 21) {
                do { Benchmark.consume(try await path.destinationBucket("x").destinationObject("x").compose(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.HmacKeys.list of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.ProjectId.HmacKeys.list(maxResults:pageToken:serviceAccountEmail:showDeletedKeys:userProject:)", expected: 9) {
                do { Benchmark.consume(try await path.projectId("x").hmacKeys.list()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.HmacKeys.create of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.ProjectId.HmacKeys.create(serviceAccountEmail:userProject:)", expected: 15) {
                do { Benchmark.consume(try await path.projectId("x").hmacKeys.create(serviceAccountEmail: "a@example.com")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.ServiceAccount.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.ProjectId.ServiceAccount.get(userProject:)", expected: 7) {
                do { Benchmark.consume(try await path.projectId("x").serviceAccount.get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.AccessId.get of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.ProjectId.AccessId.get(userProject:)", expected: 10) {
                do { Benchmark.consume(try await path.projectId("x").accessId("x").get()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.AccessId.replace of the chain`() async {
            let path = Self.path()
            Self.record("Google.CloudStorage.Path.ProjectId.AccessId.replace(_:_:)", expected: 16) {
                do { Benchmark.consume(try await path.projectId("x").accessId("x").replace(.init(), .init())) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Call ProjectId.AccessId.delete of the chain`() async {
            let path = Self.path(answering: .noContent, "")
            Self.record("Google.CloudStorage.Path.ProjectId.AccessId.delete(userProject:)", expected: 8) {
                do { _ = try await path.projectId("x").accessId("x").delete() } catch {}
            }
        }
    }
#endif
