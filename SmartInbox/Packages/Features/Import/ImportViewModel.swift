//
//  ImportViewModel.swift
//  SmartInbox
//
//  Created by Kevin M. on 20/1/26.
//

import SwiftUI
import Combine

@MainActor
final class ImportViewModel: ObservableObject {
    @Published private(set) var progress: Double = 0
    @Published private(set) var status: String = ""
    @Published private(set) var isRunning = false

    private var task: Task<Void, Never>?

    func startImport() {
        task?.cancel()
        task = Task { [weak self] in
            guard let self else { return }
            self.isRunning = true
            defer { self.isRunning = false }

            do {
                self.status = "Importing…"
                // await useCase.import(...)
                self.status = "Indexing…"
                // await useCase.index(progress: { ... })
                self.status = "Done"
            } catch {
                self.status = "Error: \(error.localizedDescription)"
            }
        }
    }

    func cancel() {
        task?.cancel()
        status = "Cancelled"
        isRunning = false
    }
}
