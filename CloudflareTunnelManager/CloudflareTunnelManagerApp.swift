//
//  CloudflareTunnelManagerApp.swift
//  CloudflareTunnelManager
//
//  Created by Tude Maha on 10/10/2026.
//

import SwiftUI
import SwiftData

@main
struct CloudflareTunnelManagerApp: App {
    static let sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Tunnel.self,
        ])
        
        let appSupportURL = FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        ).first!.appendingPathComponent("CFTManager", isDirectory: true)
        
        try? FileManager.default
            .createDirectory(at: appSupportURL, withIntermediateDirectories: true)
        
        let storeURL = appSupportURL.appendingPathComponent("CFTManager.store")
        
        let modelConfiguration = ModelConfiguration(
            schema: schema,
            url: storeURL,
            allowsSave: true
        )

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    init() {
        TunnelStorageManager.shared.context = Self.sharedModelContainer.mainContext
        TunnelStorageManager.shared.resetAllStatesToStopped()
    }

    var body: some Scene {
        WindowGroup {
            MainView()
        }
        .modelContainer(Self.sharedModelContainer)
    }
}
