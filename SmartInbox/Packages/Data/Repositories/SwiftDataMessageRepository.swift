//
//  SwiftDataMessageRepository.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation
import SwiftData

public final class SwiftDataMessageRepository: MessageRepository {
    private let modelContext: ModelContext

    public init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    public func insert(messages: [NewMessage]) async throws {
        try await MainActor.run {
            for m in messages {
                let model = MessageModel(
                    createdAt: .now,
                    source: m.source,
                    rawText: m.rawText
                )
                modelContext.insert(model)
            }
            try modelContext.save()
        }
    }

    public func fetchAllMessageIDs() async throws -> [UUID] {
        try await MainActor.run {
            let descriptor = FetchDescriptor<MessageModel>(
                sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
            )
            return try modelContext.fetch(descriptor).map(\.id)
        }
    }

    public func fetchMessages(ids: [UUID]) async throws -> [Message] {
        try await MainActor.run {
            let descriptor = FetchDescriptor<MessageModel>(
                predicate: #Predicate { ids.contains($0.id) }
            )
            let models = try modelContext.fetch(descriptor)
            return models.map { model in
                Message(
                    id: model.id,
                    createdAt: model.createdAt,
                    source: model.source,
                    rawText: model.rawText
                )
            }
        }
    }
}
