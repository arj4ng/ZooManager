// Syntax/ Zoo Manager/ Tier.swift
// Tier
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
// MARK: |             Tier.swift           |
// MARK: +----------------------------------+

class Tier {
        // Name des Tiers
        var name: String
        
        // Alter des Tiers
        var alter: Int

        // Ob das Tier vom Aussterben bedroht ist (Standard: false)
        var istVomAussterbenBedroht: Bool = false

    // Spezies des Tiers als Enum (z.B. .loewe, .tiger, ...)
    var spezies: Spezies

    // Memberwise-Initializer
    init(name: String, alter: Int, spezies: Spezies, istVomAussterbenBedroht: Bool = false) {
            self.name = name
            self.alter = alter
            self.spezies = spezies
            self.istVomAussterbenBedroht = istVomAussterbenBedroht
        }
    
// MARK: Task #160 - Beschreibung

        func beschreibung() {
            let statusText = istVomAussterbenBedroht
            ? "Es ist vom Aussterben bedroht."
            : "Es ist nicht vom Aussterben bedroht."

            print("Das Tier \(name) ist \(alter) Jahre alt und von der Art \(spezies). \(statusText)")
        }
}
