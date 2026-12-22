# flatmap

Use this package when the next step of a computation has to be chosen from a value that an earlier step produced: wrap that choice in a FlatMap<Source, Continuation>, which consumes the produced value and returns the continuation to run next, and which may be noncopyable.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/flatmap", branch: "main")`
- `.product(name: "FlatMap", package: "flatmap")`
- `.product(name: "FlatMap Test Support", package: "flatmap")`

## Products

- `FlatMap` (library)
- `FlatMap Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### FlatMap

- `FlatMap` (struct)

### FlatMap_Test_Support

- `FlatMap.Laws` (enum)

## Laws

- `FlatMap.Laws.application(_:source:)`
- `FlatMap.Laws.once(_:source:)`
- `FlatMap.Laws.storage(_:source:)`
