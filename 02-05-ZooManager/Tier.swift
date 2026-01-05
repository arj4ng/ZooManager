// Syntax/ Zoo Manager/ Tier.swift
// Tier
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/

// MARK: TASK #158 - Tier-Klasse

        class Tier {
                // Name des Tiers
                var name: String
                
                // Alter des Tiers
                var alter: Int
    
                // Ob das Tier vom Aussterben bedroht ist (Standard: false)
                var istVomAussterbenBedroht: Bool = false
    
                // Spezies des Tiers, z.B. "Löwe", "Hund", ...
                var spezies: String
    
                // Memberwise-Initializer
                init(name: String, alter: Int, istVomAussterbenBedroht: Bool = false, spezies: String) {
                        self.name = name
                        self.alter = alter
                        self.istVomAussterbenBedroht = istVomAussterbenBedroht
                        self.spezies = spezies
                    }
            
// MARK: Task #160 - Beschreibung

                func beschreibung() {
                    let statusText = istVomAussterbenBedroht
                    ? "Es ist vom Aussterben bedroht."
                    : "Es ist nicht vom Aussterben bedroht."

                    print("Das Tier \(name) ist \(alter) Jahre alt und von der Art \(spezies). \(statusText)")
                }
}
