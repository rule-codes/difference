# difference

Use this package when you need a signed offset between two counts or positions, for example moving an index backwards or forwards, where a negative answer is valid and the full unsigned range must stay reachable in both directions.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/difference", branch: "main")`
- `.product(name: "Difference", package: "difference")`

SwiftPM knows a package by the last part of its address, so an app that takes this package, directly or through another, and also wants krzysztofzablocki/Difference must take krzysztofzablocki/Difference as a copy or fork under another name and give its `Difference` module an alias with `moduleAliases`.

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Difference` (library)

## Traits

- `Tagged`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Difference

- `Difference` (struct)
- `Difference.AtomicRepresentation` (typealias)
- `Difference.Change` (enum)
- `Difference.Error` (enum)
- `Difference.Magnitude` (typealias)
- `Difference.Underlying` (typealias)
