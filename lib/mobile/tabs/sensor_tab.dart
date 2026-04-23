import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class SensorTab extends StatefulWidget {
  const SensorTab({super.key});

  @override
  State<SensorTab> createState() => _SensorTabState();
}

class _SensorTabState extends State<SensorTab> {
  double _waveRadius = 0;
  double _waveOpacity = 0;

  // Handle Location Permission Request
  Future<void> _handleLocationPermission() async {
    final status = await Geolocator.requestPermission();
    // ignore: avoid_print
    print('Location Permission Status: $status');
    if (status == LocationPermission.denied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location permission is required to find local anomalies.')),
      );
    }
  }

  void _triggerPulse() {
    _handleLocationPermission();

    // Prevent animation from re-triggering if already running
    if (_waveOpacity > 0) return;

    setState(() {
      _waveRadius = 300.0; // The final radius of the wave
      _waveOpacity = 1.0; // Start fully opaque
    });

    // After a short delay, start fading out the wave
    Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      setState(() {
        _waveOpacity = 0.0; // Fade to transparent
      });
    });

    // After the animation is complete, reset the radius for the next tap
    Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _waveRadius = 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF0F1419),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Animated Resonance Wave
              AnimatedContainer(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutExpo,
                width: _waveRadius,
                height: _waveRadius,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF00D9FF).withOpacity(_waveOpacity),
                    width: 2.5,
                  ),
                ),
              ),

              // The Engage Button
              GestureDetector(
                onTap: _triggerPulse,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1A2B4D), Color(0xFF0F1419)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00D9FF).withOpacity(0.3),
                        blurRadius: 30.0,
                        spreadRadius: 2.0,
                      ),
                      const BoxShadow(
                        color: Colors.black54,
                        offset: Offset(10, 10),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.radar, color: Color(0xFFE0E0E0), size: 60),
                      SizedBox(height: 10),
                      Text(
                        'ENGAGE SENSORS', // Text Updated
                        style: TextStyle(
                          color: Color(0xFFE0E0E0),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          // Telemetry Data (Unchanged)
          const Column(
            children: [
              Text(
                'Vibration: 1.02G',
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: Color(0xFFE0E0E0),
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Freq: 12.4 Hz',
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: Color(0xFFE0E0E0),
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Syncing to GCP Server...',
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
