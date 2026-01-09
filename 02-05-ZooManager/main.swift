// Syntax/ Zoo Manager/ main.swift
// main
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
// MARK: |             main.swift           |
// MARK: +----------------------------------+

// Hilfsfunktion für Pausen zwischen Ausgaben
func pause(_ sekunden: Double) {
    usleep(useconds_t(sekunden * 1_000_000))
}

import Foundation

// MARK: +---[ TASK #158 – Tier-Instanzen testen ]-----------------+
// MARK: | Erstellen von drei Tier-Instanzen und Ausgabe der Werte |
// MARK: +---------------------------------------------------------+

print("\n+---[ TASK #158 - Tier-Instanzen testen ]-------------------+\n")
pause(0.5)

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

print("\n+---[ Ende TASK #158 ]----------------------+\n")
pause(0.5)


// MARK: +---[ TASK #159 & #160 - Zoo modellieren & beschreiben ]---+
// MARK: | Erstellen einer Zoo-Instanz und Ausgabe der Beschreibung |
// MARK: +----------------------------------------------------------+

print("\n+---[ TASK #159 & #160 - Zoo modellieren & beschreiben ]-------------------" +
"\n")
pause(0.5)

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

print("\n+---[ Ende TASK #159 & #160 ]----------------------+\n")
pause(0.5)


// MARK: +---[ TASK #161 - TierInfo modellieren ]-----------------+
// MARK: | Erstellen einer TierInfo-Instanz und Ausgabe der Werte |
// MARK: +--------------------------------------------------------+

print("\n+---[ TASK #161 - TierInfo modellieren ]-------------------" +
"\n")
pause(0.5)

	// TierInfo für eines der vorhandenen Tiere erstellen
	let tierInfo1 = TierInfo(gewicht: 190.5, tier: tier1)

	// TierInfo-Beschreibung testen
	print("──────[ TIERINFO INSTANZ ]──────")
	tierInfo1.beschreibung()
	print("────────────────────────────────\n")

print("\n+---[ Ende TASK #161 ]----------------------+\n")
pause(0.5)


// MARK: +---[ TASK #167 – Vererbung testen ]------------+
// MARK: | Erstellen von Subklassen-Instanzen und Testen |
// MARK: +-----------------------------------------------+

print("\n+---[ TASK #167 - Vererbung testen ]-------------------" +
"\n")
pause(0.5)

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

print("\n+---[ Ende TASK #167 ]----------------------+\n")
pause(0.5)


// MARK: +---[ Task #168 - Spezialisierung ]-----------------+
// MARK: | Erstellen von Subklassen-Instanzen und Zoo-Test   |
// MARK: +---------------------------------------------------+ 

print("\n+---[ Task #168 - Spezialisierung ]-------------------" +
"\n")
pause(0.5)

	let reptil1 = Reptil(name: "Kaa", alter: 12, spezies: .schlange, istVomAussterbenBedroht: false)
	let saugetier1 = Saeugetier(name: "Simba", alter: 5, spezies: .loewe, istVomAussterbenBedroht: true)

	let zoo = Zoo(name: "Syntax City Zoo", tiere: [reptil1, saugetier1])

	reptil1.beschreibung()
	saugetier1.beschreibung()
	zoo.beschreibung()

print("\n+---[ Ende TASK #168 ]----------------------+\n")
pause(0.5)


// MARK: +---[ Task #169 – Raubkatze ]----------------+
// MARK: | Erstellen einer Raubkatze-Instanz und Test |
// MARK: +--------------------------------------------+

print("\n+---[ Task #169 - Raubkatze ]-------------------" +
"\n")
pause(0.5)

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

print("\n+---[ Ende TASK #169 ]----------------------+\n")
pause(0.5)
