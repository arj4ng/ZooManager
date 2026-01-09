// Syntax/ Zoo Manager/ main.swift
// main
//
// Created by Arjang Khademi
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

// MARK: ╔══ [ SYNTAX Zoo Manager v1.0 ] ═══╗
// MARK: ║             main.swift           ║
// MARK: ╚══════════════════════════════════╝

// Hilfsfunktion für Pausen zwischen Ausgaben
func pause(_ sekunden: Double) {
    usleep(useconds_t(sekunden * 1_000_000))
}

import Foundation

// MARK: TASK #158 - Tier-Instanzen testen

        // Erstes Tier
        var tier1 = Tier(
                name: "Simba",
                    alter: 3,
                    spezies: .loewe,
                    istVomAussterbenBedroht: false
            )

        // Zweites Tier
        var tier2 = Tier(
                name: "Luna",
                    alter: 2,
                    spezies: .katze,
                    istVomAussterbenBedroht: false
            )

        // Drittes Tier
        var tier3 = Tier(
                name: "Kekoa",
                    alter: 15,
                    spezies: .meeresschildkroete,
                    istVomAussterbenBedroht: true
            )

print("──────[ TIER-OBJEKTE ]──────")
print("🐾 \(tier1.name), \(tier1.alter) Jahre, Spezies: \(tier1.spezies)")
print("🐾 \(tier2.name), \(tier2.alter) Jahre, Spezies: \(tier2.spezies)")
print("🐾 \(tier3.name), \(tier3.alter) Jahre, Spezies: \(tier3.spezies)")
print("────────────────────────────")
print()
print()
print()


// MARK: TASK #159 & #160 - Zoo modellieren & beschreiben

// Zoo mit den vorhandenen Tieren erstellen
        let meinZoo = Zoo(name: "Syntax City Zoo",
                            tiere: [tier1, tier2, tier3])

print("──────[ ZOO-BESCHREIBUNG ]──────")
        meinZoo.beschreibung()          // WICHTIG für Task #160
print("────────────────────────────\n")

// Einzelne Tier-Beschreibungen testen
print("──────[ TIER-BESCHREIBUNGEN ]──────")
        tier1.beschreibung()
        tier2.beschreibung()
        tier3.beschreibung()
print("────────────────────────────────────\n")
print()
print()
print()


// MARK: TASK #161 - TierInfo modellieren

        // TierInfo für eines der vorhandenen Tiere erstellen
                let tierInfo1 = TierInfo(gewicht: 190.5, tier: tier1)

        // TierInfo-Beschreibung testen
print("──────[ TIERINFO INSTANZ ]──────")
        tierInfo1.beschreibung()
print("────────────────────────────────\n")
print()
print()
print()


// MARK: - TASK #167 – Vererbung testen

        // Ein Säugetier
        let simba = Saeugetier(
            name: "Simba",
            alter: 5,
            spezies: .loewe,
            istVomAussterbenBedroht: false
        )

        // Ein Reptil
        let kaa = Reptil(
                name: "Kaa",
                    alter: 12,
                    spezies: .schlange,
                    istVomAussterbenBedroht: false
            )

// Mit Punktnotation schauen, was sie alles haben:
print("Simba heißt: \(simba.name)")
print("Simba ist \(simba.alter) Jahre alt")
        simba.beschreibung()

print("Kaa heißt: \(kaa.name)")
print("Kaa ist \(kaa.alter) Jahre alt")
        kaa.beschreibung()
print()
print()
print()

// MARK: Task #168 - Spezialisierung

        let reptil1 = Reptil(name: "Kaa", alter: 12, spezies: .schlange, istVomAussterbenBedroht: false)
        let saugetier1 = Saeugetier(name: "Simba", alter: 5, spezies: .loewe, istVomAussterbenBedroht: true)

        let zoo = Zoo(name: "Syntax City Zoo", tiere: [reptil1, saugetier1])

        reptil1.beschreibung()
        saugetier1.beschreibung()
        zoo.beschreibung()
print()
print()
print()


// MARK: Task #169 – Raubkatze

        let raubkatze1 = Raubkatze(
                name: "Nala",
                    alter: 4,
                    spezies: .loewe,
                    istVomAussterbenBedroht: false,
                    kannBruellen: true
            )

        // Raubkatze zum Zoo hinzufügen
        zoo.tiere.append(raubkatze1)

        // Tests
        print("──────[ RAUBKATZE ]──────")
        raubkatze1.beschreibung()

        print("──────[ ZOO MIT RAUBKATZE ]──────")
        zoo.beschreibung()
print()
print()
print()
