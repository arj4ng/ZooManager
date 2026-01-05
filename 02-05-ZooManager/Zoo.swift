// Syntax/ Zoo Manager/ Zoo.swift
// Zoo
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/


// MARK: TASK #159 - Zoo-Klasse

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
