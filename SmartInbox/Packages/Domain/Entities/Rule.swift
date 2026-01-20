//
//  Rule.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation

public struct Rule: Identifiable, Equatable, Sendable {
    public let id: UUID
    public let enabled: Bool
    public let name: String
    public let pattern: String
    public let targetCategory: String
    public let scoreBoost: Double

    public init(
        id: UUID,
        enabled: Bool,
        name: String,
        pattern: String,
        targetCategory: String,
        scoreBoost: Double
    ) {
        self.id = id
        self.enabled = enabled
        self.name = name
        self.pattern = pattern
        self.targetCategory = targetCategory
        self.scoreBoost = scoreBoost
    }
}
