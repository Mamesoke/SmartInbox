//
//  Message.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation

public struct Message: Identifiable, Equatable, Sendable {
    public let id: UUID
    public let createdAt: Date
    public let source: String?
    public let rawText: String

    public init(
        id: UUID,
        createdAt: Date,
        source: String?,
        rawText: String
    ) {
        self.id = id
        self.createdAt = createdAt
        self.source = source
        self.rawText = rawText
    }
}
