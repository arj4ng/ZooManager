// Syntax/ Zoo Manager/ Raubkatze.swift
// Raubkatze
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
// MARK: |          Raubkatze.swift         |
// MARK: +----------------------------------+

class Raubkatze: Saeugetier {
    var kannBruellen: Bool

    init(
        name: String,
        alter: Int,
        spezies: Spezies,
        istVomAussterbenBedroht: Bool,
        kannBruellen: Bool
    ) {
        self.kannBruellen = kannBruellen
        // geerbte Properties an die Superklasse weitergeben
        super.init(
            name: name,
            alter: alter,
            spezies: spezies,
            istVomAussterbenBedroht: istVomAussterbenBedroht
        )
    }

    func bruellen() {
        if kannBruellen {
            print("🦁 Raubkatze \(name) brüllt!")
        } else {
            print("🐱 Raubkatze \(name) kann nicht brüllen.")
        }
    }

    override func beschreibung() {
        print("Die Raubkatze \(name) ist \(alter) Jahre alt.")
        bruellen()
    }
}
