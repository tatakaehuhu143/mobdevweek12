# Milestone 2: MIDTERM - WEEK 12
## Submitted by: SHENA CORPIN BSIT - 3.2 MOBILE DEVELOPMENT 

This repository contains the Milestone 2 practical Dart application integrating core concepts from Weeks 7–11: encapsulation, inheritance, polymorphism, mixins, interfaces, input validation (`try/catch`), and asynchronous persistence (`Future`/`async`/`await`).

## Project Structure

- `lib/main.dart` — Main runnable Dart file with inline comments explaining the classes, constructors, and methods.
- `README.md` — Run instructions and reflection paragraph.

## How to Run

```bash
dart run lib/main.dart
```

## Reflection

For this Milestone 2, I designed the Dart application to cleanly separate responsibilities while keeping the codebase easy to read and extend. Using an abstract interface (`FareCalculator`) alongside a base `Vehicle` class allowed `TraditionalJeepney` and `ModernJeepney` to share core route and capacity invariants while exposing tier-specific pricing through polymorphism. I also applied encapsulation via private `_fare` accessors and defensive validation in `setFare` and `startTrip` to prevent invalid states during runtime. Incorporating the `Maintenance` mixin only on `ModernJeepney` kept optional operational behaviors modular without forcing a rigid inheritance hierarchy. For robustness, I wrapped user-facing parsing in `calculateGradeStatus` with `try/catch` and boundary checks so malformed inputs degrade gracefully instead of crashing the program. Finally, simulating asynchronous persistence in `saveDispatchLog` with `Future`, `async`, and `await` reflects real-world mobile workflows where network latency and error handling must be managed explicitly. Overall, these design choices align with maintainable software engineering practices and directly integrate the fundamentals practiced from Weeks 7 to 11.

