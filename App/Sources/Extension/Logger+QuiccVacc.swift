//
//  Logger+QuiccVacc.swift
//  QuiccVacc (iOS)
//
//  Created by Kale Satta-Hutton on 8/13/21.


import Foundation
import OSLog


/**
    Creates a shared static on Logger that can be used for general logging purposes.
*/
extension Logger {
    //From Charles Augustine's Summer 2021 LumberCart application
    static let shared = Logger(subsystem: subsystem, category: "shared")

    private static let subsystem = Bundle.main.bundleIdentifier!
}
