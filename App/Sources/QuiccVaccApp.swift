//
//  QuicVaccApp.swift
//
//  Created by Kale Satta-Hutton
//

import SwiftUI

@main
struct QuicVaccApp: App {
    var body: some Scene {
        WindowGroup {
            Injector.shared.viewFactory.rootView()
        }
    }
}
