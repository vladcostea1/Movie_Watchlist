# Filme — iOS Watchlist

A small SwiftUI app for keeping a personal movie watchlist on iPhone.
Built by Vlad Bodescu while exploring iOS development.

## Features

- Movie list with watched / to-watch state
- Add movies (title, year, genre) from a sheet form
- Search by title
- Swipe to delete
- Local persistence with `UserDefaults` + `Codable`

## Tech

- Swift, SwiftUI, MVVM-ish structure (`WatchlistStore` as `ObservableObject`)
- `NavigationStack`, `List`, sheets and toolbar actions

## Run

Open the `FilmeWatchlist` sources in Xcode (iOS 17+), add them to a new
SwiftUI App project, and run on a simulator or device.

## About

I'm a Computer Science graduate and master's student in Sibiu, Romania.
My other projects (React/TypeScript, Android/Java) are on my GitHub profile:
https://github.com/vladcostea1
