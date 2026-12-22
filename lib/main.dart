/// Mixin for reusable operational hooks without forcing a rigid parent class.
mixin Maintenance {
  /// Prints a standard inspection log so only fleets with maintenance support
  /// (e.g., modern units) expose this behavior.
  void checkEngine() {
    print('Routine maintenance check: Engine is running smoothly.');
  }
}

/// Contract for distance-based pricing so different vehicle tiers stay
/// interchangeable in billing code.
abstract class FareCalculator {
  double computeTotalFare(int distanceInKm);
}

/// Base transport entity encapsulating shared route metadata and fare rules.
class Vehicle {
  String route;
  int capacity;
  double _fare;

  /// Enforces core route, capacity, and base fare up front so instances start
  /// in a valid state.
  Vehicle(this.route, this.capacity, this._fare);

  double getFare() => _fare;

  /// Guards fare updates against non-positive values to prevent invalid billing.
  void setFare(double newFare) {
    if (newFare > 0) {
      _fare = newFare;
      print('Updated fare to: ₱$_fare');
    } else {
      print('Error: Invalid fare amount.');
    }
  }

  /// Validates passenger load before departure so over-capacity trips are flagged.
  void startTrip(int passengers) {
    if (passengers <= capacity) {
      print('Vehicle on route $route is now moving with $passengers passengers.');
    } else {
      print('Warning: Over capacity! Max capacity is $capacity.');
    }
  }
}

/// Traditional jeepney tier using standard per-km rate rules.
class TraditionalJeepney extends Vehicle implements FareCalculator {
  /// Delegates shared fields to [Vehicle] via `super`.
  TraditionalJeepney(super.route, super.capacity, super.fare);

  @override
  void startTrip(int passengers) {
    print('Traditional Jeepney rumbling down $route with $passengers passengers.');
  }

  @override
  double computeTotalFare(int distanceInKm) => _fare + (distanceInKm * 2.0);
}

/// Modern jeepney tier combining inheritance, a mixin, and fare contracts.
class ModernJeepney extends Vehicle with Maintenance implements FareCalculator {
  bool hasAircon;

  /// Initializes aircon metadata alongside base [Vehicle] invariants.
  ModernJeepney(
    String route,
    int capacity,
    double fare,
    this.hasAircon,
  ) : super(route, capacity, fare);

  @override
  void startTrip(int passengers) {
    print('Modern Aircon Jeepney smoothly cruising along $route with $passengers passengers.');
  }

  @override
  double computeTotalFare(int distanceInKm) => _fare + (distanceInKm * 2.5);
}

/// Parses and validates a numeric score string so bad input degrades safely.
double calculateGradeStatus(String studentName, String scoreInput) {
  try {
    final double score = double.parse(scoreInput);

    if (score < 0 || score > 100) {
      print('Error: Score must be between 0 and 100 for $studentName.');
      return 0.0;
    } else if (score >= 75) {
      print('Status: Passed! Great job, $studentName.');
    } else {
      print('Status: Needs Improvement. Keep practicing, $studentName.');
    }

    for (int i = 1; i <= 3; i++) {
      print(' - Review Session $i completed.');
    }
    return score;
  } catch (_) {
    print('Exception Caught: Invalid input format ("$scoreInput") is not a valid number.');
    return -1.0;
  }
}

/// Simulates persisting a dispatch summary asynchronously with latency.
Future<String> saveDispatchLog(String label) async {
  if (label.trim().isEmpty) {
    throw ArgumentError('Dispatch label cannot be empty.');
  }
  print('-> Connecting to cloud log service...');
  await Future.delayed(const Duration(seconds: 2));
  return '-> Saved log for "$label".';
}

/// Runs OOP checks, input-validation cases, and an async persistence step.
void main() async {
  final TraditionalJeepney tradJeep = TraditionalJeepney('Monumento - EDSA', 20, 13.0);
  final ModernJeepney modernJeep = ModernJeepney('PITX - Fairview', 24, 15.0, true);

  final List<Vehicle> fleet = [tradJeep, modernJeep];
  for (final vehicle in fleet) {
    vehicle.startTrip(15);
  }

  tradJeep.setFare(14.0);
  print('Traditional Fare (5km): ₱${tradJeep.computeTotalFare(5)}');
  modernJeep.checkEngine();
  print('Modern Fare (5km): ₱${modernJeep.computeTotalFare(5)}');

  print('\n--- Grade Validation Checks ---');
  calculateGradeStatus('Alice', '85.5');
  calculateGradeStatus('Bob', '60');
  calculateGradeStatus('Charlie', 'abc_not_a_number');

  print('\n--- Async Persistence Check ---');
  try {
    final String status = await saveDispatchLog('${modernJeep.route} dispatch');
    print(status);
  } catch (e) {
    print('Save failed: $e');
  }
}