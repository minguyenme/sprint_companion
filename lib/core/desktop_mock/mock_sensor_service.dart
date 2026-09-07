import 'dart:async';
import 'package:rxdart/rxdart.dart';
import '../sensor_capture/aggregate_sensor_data.dart';
import '../sensor_capture/sensor_service.dart';

class MockSensorService implements SensorService {
  final _statusController = BehaviorSubject<SensorStatus>.seeded(
    SensorStatus.inactive,
  );
  final _sensorController = PublishSubject<AggregateSensorData>();

  StreamSubscription<AggregateSensorData>? _mockSensorSubscription;

  @override
  Stream<SensorStatus> get statusStream => _statusController.stream;

  @override
  Stream<AggregateSensorData> get sensorStream => _sensorController.stream;

  @override
  Future<void> initialiseSensor() async {
    _statusController.add(SensorStatus.initialising);
    await Future.delayed(const Duration(seconds: 2));

    Stream<TimestampedVector3D> timestampedRawAccel = Stream.periodic(
      Duration(milliseconds: 10),
      (i) => i,
    ).map((i) => (timestamp: i, x: 999, y: 999, z: 999));

    Stream<TimestampedVector3D> timestampedCleanAccel = Stream.periodic(
      Duration(milliseconds: 10),
      (i) => i + 1,
    ).map((i) => (timestamp: i, x: 999, y: 999, z: 999));

    Stream<TimestampedVector3D> timestampedGyro = Stream.periodic(
      Duration(milliseconds: 10),
      (i) => i + 2,
    ).map((i) => (timestamp: i, x: 999, y: 999, z: 999));

    Stream<TimestampedGpsSpeed> timestampedSpeed = Stream.periodic(
      Duration(milliseconds: 1000),
      (i) => i + 3,
    ).map((i) => (timestamp: i, speed: 99, accuracy: 9));

    _mockSensorSubscription = CombineLatestStream.combine4(
      timestampedRawAccel,
      timestampedCleanAccel,
      timestampedGyro,
      timestampedSpeed,
      (raw, clean, gyro, gps) => AggregateSensorData(
        rawAccel: raw,
        cleanAccel: clean,
        gyro: gyro,
        gps: gps,
      ),
    ).listen((aggregateData) => _sensorController.add(aggregateData));
    _statusController.add(SensorStatus.active);
  }

  @override
  Future<void> dispose() async {
    _statusController.add(SensorStatus.inactive);
    _mockSensorSubscription?.cancel();
    _mockSensorSubscription = null;
  }
}
