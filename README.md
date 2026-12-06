<div align="center">

# 🦁 Zoo Manager

### Object-Oriented Domain Modeling with Swift

A native macOS command-line application demonstrating class inheritance,
polymorphism, reference semantics and structured animal management
through a fictional zoological environment.

<br>

![Swift](https://img.shields.io/badge/Swift-FA7343?style=for-the-badge&logo=swift&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-181717?style=for-the-badge&logo=apple&logoColor=white)
![Xcode](https://img.shields.io/badge/Xcode-147EFB?style=for-the-badge&logo=xcode&logoColor=white)
![OOP](https://img.shields.io/badge/Object_Oriented_Programming-166534?style=for-the-badge)

![Language](https://img.shields.io/badge/Language_Mode-Swift_5-FA7343?style=flat-square)
![Platform](https://img.shields.io/badge/macOS-14.6+-181717?style=flat-square)
![Architecture](https://img.shields.io/badge/Architecture-Class_Hierarchy-D97706?style=flat-square)
![Version](https://img.shields.io/badge/Version-1.0-166534?style=flat-square)
![Dependencies](https://img.shields.io/badge/External_Dependencies-None-059669?style=flat-square)

<br>

[Overview](#overview) ·
[Features](#features) ·
[Architecture](#architecture) ·
[Inheritance](#inheritance) ·
[Polymorphism](#polymorphism) ·
[Getting Started](#getting-started)

</div>

---

## Overview

**Zoo Manager** is a native Swift command-line application developed
in January 2026 during my mobile application development training
at Syntax Institut.

The project models animals, species and zoological collections using
an object-oriented approach.

Its primary focus is understanding class hierarchies, inherited
behavior, method specialization, polymorphic collections and the
relationship between Swift value types and reference types.

Unlike my earlier struct-based projects, Zoo Manager introduces
class instances that can be shared across different parts of
an application.

<div align="center">

| Classes | Animal Subclasses | Species | External Dependencies |
|:---:|:---:|:---:|:---:|
| **5** | **3** | **6** | **0** |

</div>

---

## Features

<table>
<tr>
<td width="50%" valign="top">

### 🐾 Animal Modeling

- Custom animal base class
- Animal name and age
- Strongly typed species
- Endangered status attribute
- Reusable animal descriptions
- Configurable initialization

</td>
<td width="50%" valign="top">

### 🦁 Specialized Animals

- Mammal subclass
- Reptile subclass
- Specialized predatory cat subclass
- Multilevel inheritance
- Species-specific descriptions
- Conditional roaring behavior

</td>
</tr>
<tr>
<td valign="top">

### 🌳 Zoo Management

- Named zoo instances
- Animal collections
- Mixed animal subclasses
- Dynamic animal insertion
- Collection traversal
- Polymorphic descriptions

</td>
<td valign="top">

### ⚖️ Extended Animal Information

- Additional weight metadata
- Struct-based information wrapper
- References to animal objects
- Combined animal descriptions
- Value and reference type composition

</td>
</tr>
<tr>
<td valign="top">

### 🧬 Object-Oriented Programming

- Class inheritance
- Method overriding
- Superclass initialization
- Dynamic method dispatch
- Reference semantics
- Class specialization

</td>
<td valign="top">

### 💻 Console Presentation

- Sequential feature demonstrations
- Structured terminal output
- Unicode formatting
- Timed output transitions
- Human-readable descriptions

</td>
</tr>
</table>

---

## Architecture

Zoo Manager organizes its domain into a base animal class,
specialized subclasses, a zoo collection manager and a
supplementary information structure.

```mermaid
flowchart TD
    MAIN["main.swift<br/>Application Entry Point"]

    ZOO["Zoo<br/>Animal Collection"]
    ANIMAL["Tier<br/>Base Animal Class"]

    MAMMAL["Saeugetier<br/>Mammal"]
    REPTILE["Reptil<br/>Reptile"]
    CAT["Raubkatze<br/>Predatory Cat"]

    SPECIES["Spezies<br/>Species Enumeration"]
    INFO["TierInfo<br/>Weight & Animal Reference"]

    MAIN --> ZOO
    MAIN --> INFO
    MAIN --> ANIMAL

    ZOO --> ANIMAL
    INFO --> ANIMAL
    ANIMAL --> SPECIES

    ANIMAL --> MAMMAL
    ANIMAL --> REPTILE
    MAMMAL --> CAT
```

### Component Responsibilities

| Component | Responsibility |
|---|---|
| Tier | Shared animal attributes and base behavior |
| Saeugetier | Mammal-specific description behavior |
| Reptil | Reptile-specific description behavior |
| Raubkatze | Specialized mammal with roaring capability |
| Zoo | Collection of animal references |
| TierInfo | Additional animal metadata |
| Spezies | Strongly typed species definitions |
| Main | Sequential application demonstrations |

The project uses a lightweight object-oriented domain architecture.
It does not rely on external frameworks, databases or a graphical
presentation layer.

---

## Inheritance

The animal model demonstrates both single-level and multilevel
class inheritance.

```mermaid
classDiagram
    class Tier {
        +String name
        +Int alter
        +Bool istVomAussterbenBedroht
        +Spezies spezies
        +beschreibung()
    }

    class Saeugetier {
        +beschreibung()
    }

    class Reptil {
        +beschreibung()
    }

    class Raubkatze {
        +Bool kannBruellen
        +bruellen()
        +beschreibung()
    }

    class Zoo {
        +String name
        +Tier[] tiere
        +beschreibung()
    }

    class TierInfo {
        +Double gewicht
        +Tier tier
        +beschreibung()
    }

    class Spezies {
        <<enumeration>>
        loewe
        tiger
        schlange
        krokodil
        katze
        meeresschildkroete
    }

    Tier <|-- Saeugetier
    Tier <|-- Reptil
    Saeugetier <|-- Raubkatze

    Zoo o-- Tier : manages
    TierInfo --> Tier : references
    Tier --> Spezies
```

### Inheritance Hierarchy

```text
Tier (Animal)
│
├── Saeugetier (Mammal)
│   └── Raubkatze (Predatory Cat)
│
└── Reptil (Reptile)
```

All specialized animal classes inherit the properties and
behavior of the base animal class.

The predatory cat class demonstrates multilevel inheritance
by extending the mammal class, which itself extends the
base animal class.

---

## Base Animal Model

The `Tier` class defines the common attributes shared by
all animal subclasses.

| Property | Swift Type | Purpose |
|---|---|---|
| name | String | Animal identity |
| alter | Int | Animal age |
| spezies | Spezies | Species classification |
| istVomAussterbenBedroht | Bool | Example endangered status |

The base initializer supports a default value for the
endangered status attribute.

```swift
init(
    name: String,
    alter: Int,
    spezies: Spezies,
    istVomAussterbenBedroht: Bool = false
) {
    self.name = name
    self.alter = alter
    self.spezies = spezies
    self.istVomAussterbenBedroht = istVomAussterbenBedroht
}
```

The base description method combines these properties
into a human-readable console message.

---

## Method Overriding

Subclasses customize inherited behavior using Swift's
`override` keyword.

The mammal class extends the original description
by adding a classification message before calling
the superclass implementation.

```swift
class Saeugetier: Tier {

    override func beschreibung() {
        print("👉 Es handelt sich um ein Säugetier:")
        super.beschreibung()
    }
}
```

The reptile class follows the same pattern with
a reptile-specific classification message.

### Behavior Specialization

| Class | Description Behavior |
|---|---|
| Tier | Name, age, species and endangered status |
| Saeugetier | Mammal classification followed by base description |
| Reptil | Reptile classification followed by base description |
| Raubkatze | Name, age and roaring behavior |

The predatory cat subclass replaces the base description
rather than extending it through `super.beschreibung()`.

This demonstrates two different approaches to method
overriding: extending existing behavior and replacing it.

---

## Polymorphism

One of the central learning objectives is polymorphic
collection management.

The Zoo class stores animal references using the
common base class type:

```swift
var tiere: [Tier]
```

This allows instances of different animal subclasses
to coexist within the same collection.

```swift
let zoo = Zoo(
    name: "Syntax City Zoo",
    tiere: [reptil1, saugetier1]
)

zoo.tiere.append(raubkatze1)
```

When the zoo iterates over its animals, Swift dynamically
selects the appropriate description implementation.

```swift
func beschreibung() {
    print("Der Zoo \"\(name)\" hat folgende Tiere:")

    for tier in tiere {
        tier.beschreibung()
    }
}
```

### Dynamic Method Dispatch

```mermaid
flowchart TD
    A["Zoo Animal Collection"]
    B["Iterate over Tier References"]
    C["Call beschreibung()"]
    D{"Runtime Animal Type"}

    E["Base Animal Description"]
    F["Mammal Description"]
    G["Reptile Description"]
    H["Predatory Cat Description"]

    A --> B --> C --> D

    D -->|Tier| E
    D -->|Saeugetier| F
    D -->|Reptil| G
    D -->|Raubkatze| H
```

The collection manager does not need explicit type checks
or separate loops for each subclass.

The behavior is determined by the actual runtime type
of each animal instance.

---

## Specialized Predatory Cat Model

The `Raubkatze` class extends the mammal model with an
additional Boolean property.

```swift
class Raubkatze: Saeugetier {
    var kannBruellen: Bool
}
```

Its custom initializer initializes the subclass-specific
property and forwards inherited attributes to the superclass.

```swift
self.kannBruellen = kannBruellen

super.init(
    name: name,
    alter: alter,
    spezies: spezies,
    istVomAussterbenBedroht: istVomAussterbenBedroht
)
```

The specialized roaring method uses the additional property
to determine its output.

```swift
func bruellen() {
    if kannBruellen {
        print("🦁 Raubkatze \(name) brüllt!")
    } else {
        print("🐱 Raubkatze \(name) kann nicht brüllen.")
    }
}
```

This demonstrates how subclasses can introduce new state
and behavior while retaining inherited properties.

---

## Value Types & Reference Types

Zoo Manager combines Swift classes and structs within
the same domain model.

The `TierInfo` structure adds weight metadata to an
existing animal reference.

```swift
struct TierInfo {
    var gewicht: Double
    var tier: Tier
}
```

### Composition

```mermaid
flowchart LR
    INFO["TierInfo Struct"]
    WEIGHT["Weight: Double"]
    ANIMAL["Tier Class Instance"]
    ZOO["Zoo Animal Collection"]

    INFO --> WEIGHT
    INFO --> ANIMAL
    ZOO --> ANIMAL
```

An animal can be referenced by both a zoo collection
and an information structure.

Copying a `TierInfo` value copies its stored weight value
and its animal reference, rather than automatically
creating a separate animal object.

### Type Semantics

| Characteristic | Struct | Class |
|---|---|---|
| Swift semantics | Value type | Reference type |
| Project example | TierInfo | Tier, Zoo |
| Assignment | Copies the value | Shares an object reference |
| Inheritance | Not supported | Supported |
| Identity | Value-based | Object identity |

This project introduces reference semantics after the
value-oriented models explored in my previous Swift projects.

---

## Species Enumeration

The `Spezies` enumeration defines six supported
species values.

| Enumeration Case | English Description |
|---|---|
| loewe | Lion |
| tiger | Tiger |
| schlange | Snake |
| krokodil | Crocodile |
| katze | Cat |
| meeresschildkroete | Sea turtle |

Using an enumeration restricts species values to the
defined cases instead of accepting arbitrary strings.

The species enumeration and animal class hierarchy are
independent in the current implementation.

---

## Sample Animal Data

The application creates several example animal instances
across its educational demonstrations.

| Name | Age | Species | Model |
|---|---:|---|---|
| Simba | 3 | Lion | Tier |
| Luna | 2 | Cat | Tier |
| Kekoa | 15 | Sea turtle | Tier |
| Simba | 5 | Lion | Saeugetier |
| Kaa | 12 | Snake | Reptil |
| Nala | 4 | Lion | Raubkatze |

Some examples are instantiated more than once in separate
demonstrations.

The animal information example assigns a weight of
190.5 kg to the initial Simba instance.

All attributes and endangered status values are educational
sample data rather than verified zoological records.

---

## Application Flow

The program executes a sequence of demonstrations covering
different object-oriented programming concepts.

```mermaid
flowchart TD
    A["Create Base Animal Instances"]
    B["Initialize Zoo Collection"]
    C["Display Animal Descriptions"]
    D["Create TierInfo Structure"]
    E["Initialize Animal Subclasses"]
    F["Demonstrate Inherited Properties"]
    G["Create Polymorphic Zoo Collection"]
    H["Initialize Predatory Cat"]
    I["Append Specialized Animal"]
    J["Display Updated Zoo"]

    A --> B --> C --> D --> E
    E --> F --> G --> H --> I --> J
```

The application runs automatically without requiring
interactive console input.

---

## Console Presentation

The original application uses German-language output,
Unicode formatting, emojis and short timed transitions.

Illustrative excerpt:

```text
──────[ RAUBKATZE ]──────

Die Raubkatze Nala ist 4 Jahre alt.
🦁 Raubkatze Nala brüllt!

──────[ ZOO MIT RAUBKATZE ]──────

Der Zoo "Syntax City Zoo" hat folgende Tiere:

👉 Es handelt sich um ein Reptil:
Das Tier Kaa ist 12 Jahre alt ...

👉 Es handelt sich um ein Säugetier:
Das Tier Simba ist 5 Jahre alt ...

Die Raubkatze Nala ist 4 Jahre alt.
🦁 Raubkatze Nala brüllt!
```

---

## Swift Concepts

| Concept | Application |
|---|---|
| Classes | Animal and zoo models |
| Reference semantics | Shared animal object references |
| Single inheritance | Mammal and reptile specialization |
| Multilevel inheritance | Predatory cat specialization |
| Method overriding | Subclass-specific descriptions |
| Superclass methods | Extending inherited behavior |
| Superclass initialization | Initializing inherited properties |
| Polymorphism | Mixed animal collections |
| Dynamic dispatch | Runtime description selection |
| Composition | Zoo collections and TierInfo |
| Structs | Supplementary animal metadata |
| Enumerations | Strongly typed species |
| Default parameters | Optional endangered status argument |
| Custom initializers | Domain object construction |
| Mutable properties | Animal attributes and zoo collections |
| Arrays | Collection of animal references |
| Conditional statements | Roaring behavior and status messages |
| String interpolation | Dynamic console descriptions |

---

## Technology Stack

| Technology | Purpose |
|---|---|
| Swift | Object-oriented domain modeling |
| Foundation | Standard application utilities |
| Xcode | Development and build environment |
| macOS SDK | Native command-line execution |
| Git | Version control |

### Build Configuration

| Setting | Value |
|---|---|
| Platform | macOS |
| Deployment target | macOS 14.6 |
| Swift language mode | 5.0 |
| Application type | Command-line executable |
| Source version label | 1.0 |
| Data storage | In-memory objects |
| External dependencies | None |

---

## Project Structure

```text
ZooManager/
│
├── 02-05-ZooManager/
│   ├── Tier.swift
│   ├── Saeugetier.swift
│   ├── Reptil.swift
│   ├── Raubkatze.swift
│   ├── Zoo.swift
│   ├── TierInfo.swift
│   ├── Spezies.swift
│   └── main.swift
│
├── 02-05-ZooManager.xcodeproj/
│   ├── project.pbxproj
│   └── project.xcworkspace/
│
├── arj4ng dev tag.txt
├── .gitignore
└── README.md
```

### Source Responsibilities

| File | Description |
|---|---|
| Tier.swift | Base animal class and shared attributes |
| Saeugetier.swift | Mammal subclass |
| Reptil.swift | Reptile subclass |
| Raubkatze.swift | Specialized predatory cat subclass |
| Zoo.swift | Polymorphic animal collection management |
| TierInfo.swift | Additional animal information structure |
| Spezies.swift | Species enumeration |
| main.swift | Application entry point and demonstrations |

---

## Getting Started

### Requirements

- macOS 14.6 or newer
- Xcode or Swift command-line tools
- Compatible Swift compiler

### Clone the Repository

```bash
git clone https://github.com/arj4ng/ZooManager.git
cd ZooManager
```

### Run with Xcode

```bash
open 02-05-ZooManager.xcodeproj
```

Select the command-line target and press **Command + R**.

The application executes its demonstrations automatically
and displays the results in the Xcode debug console.

### Run from Terminal

```bash
swiftc 02-05-ZooManager/*.swift -o ZooManager
./ZooManager
```

No external packages, API keys, database configuration
or network services are required.

---

## Development Progression

This project represents the fifth stage of my foundational
Swift development exercises.

| Project | Primary Learning Focus |
|---|---|
| [Bank Security](https://github.com/arj4ng/Bank-Security) | Data types, arithmetic and string processing |
| [Syntax Theme Park](https://github.com/arj4ng/SyntaxThemePark) | Functions, control flow and simulations |
| [Boxing Simulation](https://github.com/arj4ng/BoxingSimulation) | Structs, enumerations and value semantics |
| [SwiftStore](https://github.com/arj4ng/SwiftStore) | Collections and identifier-based data management |
| **Zoo Manager** | Classes, inheritance, polymorphism and reference semantics |

The original Git history is preserved to document
the incremental development process.

---

## Potential Improvements

- Introduce unique animal identifiers.
- Add animal registration and removal operations.
- Validate animal age and weight values.
- Enforce consistency between species and animal subclasses.
- Replace Boolean conservation status with a dedicated enumeration.
- Introduce protocol-based behavior for animal capabilities.
- Separate domain logic from console presentation.
- Return structured descriptions instead of printing directly.
- Introduce persistent storage.
- Add automated unit tests.
- Develop a graphical SwiftUI interface.

---

## Project Scope

Zoo Manager is an educational Swift project developed during
my mobile application development training at Syntax Institut.

Its primary purpose is demonstrating object-oriented programming,
class hierarchies, polymorphism and reference semantics.

It is not a production-ready zoological management system.
The application does not implement animal care scheduling,
enclosure management, veterinary records, authentication,
persistent storage or external zoological data integration.

---

<div align="center">

## Author

**Arjang Khademi**

Software Developer · UI/UX Design · Creative Technology

[![GitHub](https://img.shields.io/badge/GitHub-arj4ng-181717?style=for-the-badge&logo=github)](https://github.com/arj4ng)

<br>

*Built with Swift. Exploring inheritance, polymorphism and reference types.*

</div>
