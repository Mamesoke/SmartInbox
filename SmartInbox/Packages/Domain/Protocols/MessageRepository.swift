//
//  MessageRepository.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation

public protocol MessageRepository: Sendable {
    func insert(messages: [NewMessage]) async throws
    func fetchAllMessageIDs() async throws -> [UUID]
    func fetchMessages(ids: [UUID]) async throws -> [Message]
}

public struct NewMessage: Sendable, Equatable {
    public let rawText: String
    public let source: String?

    public init(rawText: String, source: String?) {
        self.rawText = rawText
        self.source = source
    }
}
