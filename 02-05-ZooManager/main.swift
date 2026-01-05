// Syntax/ Zoo Manager/ main.swift
// Main
//
/*
  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗
 ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝
 ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗
 ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║
 ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝
 ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝
*/


import Foundation

// MARK: TASK #158 - Tier-Instanzen testen

        // Erstes Tier
        var tier1 = Tier(name: "Simba",
                            alter: 3,
                            istVomAussterbenBedroht: false,
                            spezies: "Löwe")

        // Zweites Tier
        var tier2 = Tier(name: "Luna",
                            alter: 2,
                            istVomAussterbenBedroht: false,
                            spezies: "Katze")

        // Drittes Tier
        var tier3 = Tier(name: "Kekoa",
                            alter: 15,
                            istVomAussterbenBedroht: true,
                            spezies: "Meeresschildkröte")

print("──────[ TIER-OBJEKTE ]──────")
print("🐾 \(tier1.name), \(tier1.alter) Jahre, Spezies: \(tier1.spezies)")
print("🐾 \(tier2.name), \(tier2.alter) Jahre, Spezies: \(tier2.spezies)")
print("🐾 \(tier3.name), \(tier3.alter) Jahre, Spezies: \(tier3.spezies)")
print("────────────────────────────")


// MARK: TASK #159 & #160 - Zoo modellieren & beschreiben

// Zoo mit den vorhandenen Tieren erstellen
        let meinZoo = Zoo(name: "Syntax City Zoo",
                            tiere: [tier1, tier2, tier3])

print("──────[ ZOO-BESCHREIBUNG ]──────")
        meinZoo.beschreibung()          // WICHTIG für Task 160
print("────────────────────────────\n")

// Einzelne Tier-Beschreibungen testen
print("──────[ TIER-BESCHREIBUNGEN ]──────")
        tier1.beschreibung()
        tier2.beschreibung()
        tier3.beschreibung()
print("────────────────────────────────────\n")


// MARK: TASK #161 - TierInfo modellieren

// TierInfo für eines der vorhandenen Tiere erstellen
        let tierInfo1 = TierInfo(gewicht: 190.5, tier: tier1)

// TierInfo-Beschreibung testen
print("──────[ TIERINFO INSTANZ ]──────")
        tierInfo1.beschreibung()
print("────────────────────────────────\n")
