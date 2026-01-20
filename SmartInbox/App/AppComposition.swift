//
//  AppComposition.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation
import Combine
import SwiftData

@MainActor
final class AppComposition: ObservableObject {
    let container: ModelContainer

    let messageRepository: MessageRepository
    let searchIndex: SearchIndexActor

    init(isInMemoryOnly: Bool = false) throws {
        let schema = Schema([
            MessageModel.self,
            RuleModel.self
        ])

        let config = ModelConfiguration(schema: schema,
                                        isStoredInMemoryOnly: isInMemoryOnly)
        self.container = try ModelContainer(for: schema,
                                            configurations: [config])

        let context = ModelContext(container)
        self.messageRepository = SwiftDataMessageRepository(modelContext: context)
        self.searchIndex = SearchIndexActor()
    }
}
