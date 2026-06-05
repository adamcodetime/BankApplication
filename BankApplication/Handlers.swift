//
//  Handlers.swift
//  Bankly
//
//  Created by Adam Towfek on 07/06/2026.
//

import Foundation

#if os(macOS)
import AppKit

class AppDelegate: NSObject, NSApplicationDelegate {
    // This tells macOS to close the whole app when the last window closes
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}
#endif
