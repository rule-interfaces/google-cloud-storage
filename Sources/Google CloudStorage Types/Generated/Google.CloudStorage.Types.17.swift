public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudStorage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var bucket: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var metageneration: Coder::Coder.Text<Int64>?
        public var name: String?
        @Named("pendingRenameInfo")
        public var pendingRenameInfo: Google.CloudStorage.Folder.PendingRenameInfo?
        @Named("selfLink")
        public var selfLink: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bucket: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            metageneration: Coder::Coder.Text<Int64>? = nil,
            name: String? = nil,
            pendingRenameInfo: Google.CloudStorage.Folder.PendingRenameInfo? = nil,
            selfLink: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bucket = bucket
            self.createTime = createTime
            self.id = id
            self.kind = kind
            self.metageneration = metageneration
            self.name = name
            self.pendingRenameInfo = pendingRenameInfo
            self.selfLink = selfLink
            self.updateTime = updateTime
        }
    }
}

extension Google.CloudStorage.Folder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingRenameInfo: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
