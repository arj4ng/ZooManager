// Syntax/ Zoo Manager/ Raubkatze.swift
// Raubkatze
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/

// MARK: Task #169 - Raubkatze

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
