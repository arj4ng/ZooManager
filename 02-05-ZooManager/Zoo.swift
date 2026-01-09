// Syntax/ Zoo Manager/ Zoo.swift
// Zoo
//
// Created by Arjang Khademi
/*
  +--------------------------------------------------------+
  |  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  |
  | ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  |
  | ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ |
  | ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ |
  | ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ |
  | ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  |
  +--------------------------------------- [ DEV TAG ] ----+
*/

// MARK: +-- [ SYNTAX Zoo Manager v1.0 ] ---+
// MARK: |           Zoo.swift              |
// MARK: +----------------------------------+

class Zoo {
    let name: String
    var tiere: [Tier]

    init(name: String, tiere: [Tier]) {
        self.name = name
        self.tiere = tiere
    }

    // MARK: - Beschreibung

    func beschreibung() {
        print("Der Zoo \"\(name)\" hat folgende Tiere:")

        for tier in tiere {
            tier.beschreibung()  // nutzt die Tier-Beschreibung
        }
    }
}
