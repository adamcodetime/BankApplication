//
//  BankApplicationApp.swift
//  BankApplication
//
//  Created by Adam Towfek on 05/06/2026.
//

import SwiftUI

@main
struct BankApplicationApp: App {
    
    #if os(macOS)
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    #endif
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
