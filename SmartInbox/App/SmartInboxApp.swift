//
//  SmartInboxApp.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import SwiftUI
import SwiftData

@main
struct SmartInboxApp: App {
    @StateObject private var composition = AppComposition()

    var body: some Scene {
        WindowGroup {
            ContentView(composition: composition)
        }
        .modelContainer(composition.container)
    }
}
