//
//  SearchIndexActor.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//
import Foundation

public actor SearchIndexActor {
    private var tokenToMessageIDs: [String: Set<UUID>] = [:]

    public init() {}

    public func reset() {
        tokenToMessageIDs.removeAll(keepingCapacity: true)
    }

    public func add(messageID: UUID, tokens: [String]) {
        for t in tokens {
            tokenToMessageIDs[t, default: []].insert(messageID)
        }
    }

    public func search(tokens: [String]) -> Set<UUID> {
        guard let first = tokens.first else { return [] }
        var result = tokenToMessageIDs[first] ?? []
        for t in tokens.dropFirst() {
            result.formIntersection(tokenToMessageIDs[t] ?? [])
            if result.isEmpty { break }
        }
        return result
    }
}
