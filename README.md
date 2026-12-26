<h1 align="center">iOS Object Oriented Programming</h1>

<p align="center">
  Hands-on, test-covered Swift examples of classic OOP and modern Swift language
  features for iOS developers.
</p>

<p align="center">
  <a href="https://swift.org"><img alt="Swift" src="https://img.shields.io/badge/Swift-6-FA7343?logo=swift&logoColor=white"></a>
  <a href="https://developer.apple.com/xcode/"><img alt="Xcode" src="https://img.shields.io/badge/Xcode-16%2B-147EFB?logo=xcode&logoColor=white"></a>
  <img alt="Platforms" src="https://img.shields.io/badge/platforms-iOS%20%7C%20macOS%20%7C%20tvOS%20%7C%20watchOS%20%7C%20visionOS-lightgrey">
  <a href="https://www.swift.org/package-manager/"><img alt="SPM" src="https://img.shields.io/badge/SPM-compatible-brightgreen"></a>
  <a href="https://github.com/halilozel1903/iOSObjectOrientedProgramming/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/halilozel1903/iOSObjectOrientedProgramming/actions/workflows/ci.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-MIT-blue.svg"></a>
</p>

<img src="docs/screenshots/output.png" width="562" alt="Terminal with the output of swift Playgrounds/Polymorphism.playground/Contents.swift">

## About

This repository teaches object oriented programming **and** modern Swift through
small, focused and **executable** examples. Every concept exists twice:

- as a **Swift package source** under `Sources/ObjectOrientedProgramming` that
  compiles in the Swift 6 language mode and is verified by unit tests, and
- as an **Xcode playground** under `Playgrounds/` that you can run line by line
  and watch in the results sidebar.

The code is deliberately small, documented and free of deprecated APIs, so it
works as a reference, interview prep material or course companion.

## Covered Topics

### Classic OOP

| Topic | Source | Playground |
| --- | --- | --- |
| Classes, stored properties, methods, encapsulation | [`Classes.swift`](Sources/ObjectOrientedProgramming/Classes.swift) | [`Classes.playground`](Playgrounds/Classes.playground) |
| Value vs. reference semantics (struct vs. class) | [`Classes.swift`](Sources/ObjectOrientedProgramming/Classes.swift) | [`Classes.playground`](Playgrounds/Classes.playground) |
| Enumerations, raw values, `CaseIterable`, computed properties | [`Enumerations.swift`](Sources/ObjectOrientedProgramming/Enumerations.swift) | [`Enumerations.playground`](Playgrounds/Enumerations.playground) |
| Designated and convenience initializers | [`Enumerations.swift`](Sources/ObjectOrientedProgramming/Enumerations.swift) | [`Enumerations.playground`](Playgrounds/Enumerations.playground) |
| Inheritance, `override`, multi-level hierarchies, dynamic dispatch | [`Inheritance.swift`](Sources/ObjectOrientedProgramming/Inheritance.swift) | [`Inheritance.playground`](Playgrounds/Inheritance.playground) |
| Subclassing with shared state and overridden behaviour | [`VehicleInheritance.swift`](Sources/ObjectOrientedProgramming/VehicleInheritance.swift) | [`VehicleInheritance.playground`](Playgrounds/VehicleInheritance.playground) |
| Polymorphism with protocols and `any` existentials | [`Polymorphism.swift`](Sources/ObjectOrientedProgramming/Polymorphism.swift) | [`Polymorphism.playground`](Playgrounds/Polymorphism.playground) |
| Actors: reference types with compiler-checked isolation | [`VehicleFleet.swift`](Sources/ObjectOrientedProgramming/VehicleFleet.swift) | [`VehicleFleet.playground`](Playgrounds/VehicleFleet.playground) |

### Modern Swift

| Topic | Source | Playground |
| --- | --- | --- |
| Protocol-oriented design with generics and associated types | [`ProtocolOrientedGenerics.swift`](Sources/ObjectOrientedProgramming/ProtocolOrientedGenerics.swift) | [`ProtocolOrientedGenerics.playground`](Playgrounds/ProtocolOrientedGenerics.playground) |
| Property wrappers (`wrappedValue` / `projectedValue`) | [`PropertyWrappers.swift`](Sources/ObjectOrientedProgramming/PropertyWrappers.swift) | [`PropertyWrappers.playground`](Playgrounds/PropertyWrappers.playground) |
| Result builders and declarative DSLs | [`ResultBuilders.swift`](Sources/ObjectOrientedProgramming/ResultBuilders.swift) | [`ResultBuilders.playground`](Playgrounds/ResultBuilders.playground) |
| Freestanding macros (`#fileID`, `#function`, `#line`, `#column`) | [`Macros.swift`](Sources/ObjectOrientedProgramming/Macros.swift) | [`Macros.playground`](Playgrounds/Macros.playground) |
| Generics constraints, `where` clauses, primary associated types | [`GenericsConstraints.swift`](Sources/ObjectOrientedProgramming/GenericsConstraints.swift) | [`GenericsConstraints.playground`](Playgrounds/GenericsConstraints.playground) |
| Typed throws, `Result` and domain errors | [`ErrorHandling.swift`](Sources/ObjectOrientedProgramming/ErrorHandling.swift) | [`ErrorHandling.playground`](Playgrounds/ErrorHandling.playground) |
| `Codable` with custom keys and nested types | [`CodableExamples.swift`](Sources/ObjectOrientedProgramming/CodableExamples.swift) | [`CodableExamples.playground`](Playgrounds/CodableExamples.playground) |
| Structured concurrency: task groups, `async let`, `AsyncStream` | [`StructuredConcurrency.swift`](Sources/ObjectOrientedProgramming/StructuredConcurrency.swift) | [`StructuredConcurrency.playground`](Playgrounds/StructuredConcurrency.playground) |
| `Sendable`, `@unchecked Sendable`, `nonisolated`, `isolated` | [`SendableIsolation.swift`](Sources/ObjectOrientedProgramming/SendableIsolation.swift) | [`SendableIsolation.playground`](Playgrounds/SendableIsolation.playground) |

## How the types relate

```mermaid
classDiagram
    direction LR
    Animal <|-- Dog
    Animal <|-- Cat
    Dog <|-- GuardDog
    MotorVehicle <|-- SportsCar
    MotorVehicle <|-- Truck
    class Shape { <<protocol>> }
    Shape <|.. Triangle
    Shape <|.. Rectangle
    Shape <|.. Circle
```

## Run it

You need Swift 6, which comes with Xcode 16 or later. The package and its tests also run on Linux.

```bash
git clone https://github.com/halilozel1903/iOSObjectOrientedProgramming.git
cd iOSObjectOrientedProgramming
swift test
```

The playgrounds need Xcode. Open one, choose **Editor → Run Playground** and watch the values in the sidebar:

```bash
open Playgrounds/Classes.playground
```

A good way to learn a topic: run the playground, change a value and predict the result, then read the test of the topic in [`Tests`](Tests/ObjectOrientedProgrammingTests).

## Repository

| Folder | What is in it |
| --- | --- |
| [`Sources`](Sources/ObjectOrientedProgramming) | One file per topic, in Swift 6 language mode |
| [`Playgrounds`](Playgrounds) | The same topics to run line by line |
| [`Tests`](Tests/ObjectOrientedProgrammingTests) | Tests of every topic, with Swift Testing |

CI runs the tests with Swift 6.0 and 6.4 on Linux and with Xcode 27 on macOS, and checks the style with SwiftLint and swift-format.

## Ideas for more topics

- Attached macros with SwiftSyntax
- `~Copyable` types and consuming functions
- Observation with `@Observable`
- Distributed actors

## Contributing

Contributions are welcome.

1. Fork the repository and create a branch: `git checkout -b feat/my-topic`.
2. Keep the educational style: small types, documented intent, no deprecated APIs.
3. Add a matching source file, playground and `swift-testing` suite for every new topic.
4. Make sure everything passes locally:

```bash
swift test
swiftlint lint --strict
swift format lint --recursive --strict Sources Tests Playgrounds Package.swift
```

5. Use conventional commit subjects (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`).
6. Open a pull request against `master` describing what you changed and why.

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

This project is released under the MIT License. See [LICENSE](LICENSE) for details.
