// Syntax/ Zoo Manager/ Saeugetier.swift
// Saeugetier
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
// MARK: |          Saeugetier.swift        |
// MARK: +----------------------------------+

class Saeugetier: Tier {
    
    override func beschreibung() {
        print("👉 Es handelt sich um ein Säugetier:")
        // ruft die „normale“ Tier-Beschreibung aus der Superklasse auf
        super.beschreibung()
    }
}
