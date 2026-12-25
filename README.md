# Istanbul Landmarks

[![CI](https://github.com/halilozel1903/IstanbulLandmarks/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/IstanbulLandmarks/actions/workflows/ci.yml)

Five landmarks of Istanbul with a photo, a short history, a map and directions. Written in Swift with UIKit and MapKit.

| Landmarks | A landmark |
| :---: | :---: |
| <img src="docs/screenshots/landmarks.png" width="220" alt="Landmarks"> | <img src="docs/screenshots/landmark.png" width="220" alt="A landmark"> |

## How it works

- [`Landmarks.plist`](IstanbulLandmarks/Landmarks.plist) has the landmarks. To add one, add an entry there and its photo to the asset catalog.
- [`Landmark.swift`](IstanbulLandmarks/Landmark.swift) decodes the list with `PropertyListDecoder`.
- [`DetailViewController.swift`](IstanbulLandmarks/DetailViewController.swift) puts the landmark on a map, and the Directions button opens Apple Maps.

## Build

Open `IstanbulLandmarks.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.
