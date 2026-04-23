import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:async';

class MobileTracker extends StatefulWidget {
  const MobileTracker({super.key});

  @override
  State<MobileTracker> createState() => _MobileTrackerState();
}

class _MobileTrackerState extends State<MobileTracker> {
  bool isTracking = false;
  List<double> zAxisBuffer = [];
  StreamSubscription<UserAccelerometerEvent>? _accelSubscription;

  void toggleTracking() {
    setState(() {
      isTracking = !isTracking;
    });

    if (isTracking) {
      // Start listening to hardware sensors
      _accelSubscription = userAccelerometerEventStream().listen((event) {
        zAxisBuffer.add(event.z); // Capturing vertical vibrations
        
        // Jab 100 data points jama ho jayein, Cloud pe bhejo
        if (zAxisBuffer.length >= 100) {
          sendDataToCloud(List.from(zAxisBuffer));
          zAxisBuffer.clear(); // Reset buffer
        }
      });
    } else {
      _accelSubscription?.cancel();
    }
  }

  void sendDataToCloud(List<double> data) {
    // TODO: Firestore integration here + Geolocator for GPS
    print("Cloud pe 100 data points gaye: ${data.take(5).toList()}...");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: toggleTracking,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFE0E5EC),
              shape: BoxShape.circle,
              // NEUMORPHIC MAGIC HERE
              boxShadow: isTracking
                  ? [
                      // Inner Shadow feel (Pressed state)
                      const BoxShadow(color: Colors.white, offset: Offset(-2, -2), blurRadius: 5),
                      const BoxShadow(color: Color(0xFFA2B1C6), offset: Offset(2, 2), blurRadius: 5),
                    ]
                  : [
                      // Outer Shadow feel (Elevated state)
                      const BoxShadow(color: Colors.white, offset: Offset(-10, -10), blurRadius: 20),
                      const BoxShadow(color: Color(0xFFA2B1C6), offset: Offset(10, 10), blurRadius: 20),
                    ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isTracking ? Icons.stop_circle_outlined : Icons.play_arrow_rounded,
                  size: 60,
                  color: isTracking ? Colors.redAccent : Colors.blueGrey,
                ),
                const SizedBox(height: 10),
                Text(
                  isTracking ? "RECORDING..." : "START DRIVE",
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}