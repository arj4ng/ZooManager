// Syntax/ Zoo Manager/ Saeugetier.swift
// Saeugetier
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/

// MARK: TASK #167 & #168 - Vererbung: Tier als Superklasse

class Saeugetier: Tier {
    
    override func beschreibung() {
        print("👉 Es handelt sich um ein Säugetier:")
        // ruft die „normale“ Tier-Beschreibung aus der Superklasse auf
        super.beschreibung()
    }
}
