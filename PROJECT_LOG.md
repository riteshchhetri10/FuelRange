# FuelConfidence – Dev Log

## Current Version
GPS tracking + persistent fuel cycle + mileage learning (smoothed)

## What Works
- Live GPS tracking using CoreLocation
- Distance persists across restarts
- Refuel resets fuel cycle
- Mileage auto-learns from full refuel
- Weighted smoothing applied (70/30)

## Architecture
- LocationManager handles GPS + persistence
- ContentView handles UI + refuel flow
- FuelState handles estimation logic
- UserDefaults for lightweight storage

## Next Improvements
- Confidence score indicator
- Tank percentage estimator
- Multi-refuel learning model
- UI polish
- App icon & branding

## Known Limitations
- No background tracking
- No partial refuel handling
- No validation for unrealistic inputs
