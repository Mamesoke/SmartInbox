//
//  RuleModel.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import Foundation
import SwiftData

@Model
public final class RuleModel {
    @Attribute(.unique) public var id: UUID
    public var enabled: Bool
    public var name: String
    public var pattern: String
    public var targetCategory: String
    public var scoreBoost: Double

    public init(
        id: UUID = UUID(),
        enabled: Bool = true,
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
