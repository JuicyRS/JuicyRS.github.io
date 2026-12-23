# IMMORLY

Working title; trademark clearance pending (DPMA, EUIPO, WIPO).

## Development
- Windows client with locally packaged world assets; target 5 GB or more when justified by content.
- Preserve existing AFG world when source is available.
- Authoritative multiplayer server synchronizes players and dynamic items.
- Atomic item pickups remove items globally; durable inventory transactions save immediately.
- Optimize frame times and memory.
- Host large builds separately from GitHub Pages; publish versioned downloads with checksums.

## Acceptance tests
Two clients compete for one item; only one receives it. Inventory survives immediate reconnect. World loads locally. Test Windows build and performance before publishing.

## Blockers
Existing AFG source, game engine, server and binary hosting are not yet available in this repository. No playable build yet.
