//
//  MessageModel.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation
import SwiftData

@Model
public final class MessageModel {
    @Attribute(.unique) public var id: UUID
    public var createdAt: Date
    public var source: String?
    public var rawText: String

    // Results (recalculate when you are indexing)
    public var suggestedCategory: String?
    public var score: Double

    public init(
        id: UUID = UUID(),
        createdAt: Date = .now,
        source: String? = nil,
        rawText: String,
        suggestedCategory: String? = nil,
        score: Double = 0
    ) {
        self.id = id
        self.createdAt = createdAt
        self.source = source
        self.rawText = rawText
        self.suggestedCategory = suggestedCategory
        self.score = score
    }
}
