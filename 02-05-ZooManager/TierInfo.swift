// Syntax/ Zoo Manager/ TierInfo.swift
// TierInfo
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
// MARK: |           TierInfo.swift         |
// MARK: +----------------------------------+

import Foundation

struct TierInfo {

    // Gewicht des Tiers in Kilogramm
    var gewicht: Double

    // Referenz auf das eigentliche Tier-Objekt (Klasse Tier)
    var tier: Tier

    // MARK: – TierInfo Beschreibung

    func beschreibung() {

        print("──────[ TIER-INFO ]──────")

        // Erst die normale Tierbeschreibung ausgeben (Name, Alter, Spezies, etc.)
        tier.beschreibung()

        // Danach das zusätzliche Gewicht anzeigen
        print("⚖️ Gewicht: \(gewicht) kg")

        print("─────────────────────────\n")
    }
}
