import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class WebDashboard extends StatelessWidget {
  const WebDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("INFRA-PULSE COMMAND CENTER", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFE0E5EC),
        foregroundColor: Colors.blueGrey,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Row(
          children: [
            // Left Panel: Active Bridges List
            Expanded(
              flex: 1,
              child: NeumorphicContainer(
                child: ListView(
                  children: const [
                    ListTile(title: Text("Bridge #42 - Yamuna Expressway"), subtitle: Text("Status: Healthy (12.4 Hz)"), leading: Icon(Icons.check_circle, color: Colors.green)),
                    ListTile(title: Text("Bridge #17 - Ganga Bridge"), subtitle: Text("Status: Critical (11.1 Hz)"), leading: Icon(Icons.warning, color: Colors.red)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 30),
            // Right Panel: Data Visualization & AI Report
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  Expanded(
                    flex: 2,
                    child: NeumorphicContainer(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Live FFT Frequency Spectrum", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 20),
                            Expanded(child: _buildMockChart()),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Gemini AI Output Terminal
                  Expanded(
                    flex: 1,
                    child: NeumorphicContainer(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("VERTEX AI STRUCTURAL REPORT", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                            Divider(),
                            Text("Anomaly Detected at Bridge #17.\nResonant frequency dropped by 8% in the last 24 hours.\nAction Required: Dispatch structural engineering team immediately to GPS Coords [25.3176, 82.9739]. Pre-collapse probability high.",
                                style: TextStyle(fontFamily: 'monospace', fontSize: 16)),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Fl_chart widget for cool math visuals
  Widget _buildMockChart() {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [FlSpot(0, 1), FlSpot(1, 3), FlSpot(2, 2), FlSpot(3, 12), FlSpot(4, 2), FlSpot(5, 1)], // Mock FFT Peak at 12Hz
            isCurved: true,
            color: Colors.redAccent,
            barWidth: 4,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: true, color: Colors.redAccent.withOpacity(0.2)),
          ),
        ],
      ),
    );
  }
}

// Reusable Neumorphic UI Component
class NeumorphicContainer extends StatelessWidget {
  final Widget child;
  const NeumorphicContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE0E5EC),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.white, offset: Offset(-10, -10), blurRadius: 20),
          BoxShadow(color: Color(0xFFA2B1C6), offset: Offset(10, 10), blurRadius: 20),
        ],
      ),
      child: child,
    );
  }
}