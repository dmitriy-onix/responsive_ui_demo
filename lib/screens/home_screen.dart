import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive UI Approaches'),
        backgroundColor: Colors.blue.shade100,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Icon(Icons.devices, size: 80, color: Colors.blue.shade400),
              SizedBox(height: 24),
              Text(
                'Responsive UI Comparison',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'Compare different approaches to building responsive Flutter UIs',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 48),

              // Navigation Buttons
              _buildNavigationButton(
                context,
                title: 'MediaQuery & LayoutBuilder',
                description:
                    'Built-in Flutter responsive widgets with maximum flexibility',
                icon: Icons.phone_android,
                color: Colors.green,
                route: '/mediaquery',
              ),
              SizedBox(height: 20),

              _buildNavigationButton(
                context,
                title: 'flutter_screenutil',
                description: 'Proportional scaling based on design dimensions',
                icon: Icons.straighten,
                color: Colors.orange,
                route: '/screenutil',
              ),
              SizedBox(height: 20),

              _buildNavigationButton(
                context,
                title: 'responsive_framework',
                description:
                    'Breakpoint-based responsive design for web and mobile',
                icon: Icons.web,
                color: Colors.purple,
                route: '/framework',
              ),

              SizedBox(height: 40),

              // Info card
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue.shade600),
                        SizedBox(width: 8),
                        Text(
                          'How to Test',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      '• Resize your browser window to see responsive behavior\n'
                      '• Try different device sizes in Flutter Inspector\n'
                      '• Compare how each approach handles screen size changes\n'
                      '• Notice differences in breakpoints and scaling',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required MaterialColor color,
    required String route,
  }) {
    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, route),
      style: ElevatedButton.styleFrom(
        backgroundColor: color.shade50,
        foregroundColor: color.shade800,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: color.shade200, width: 1),
        ),
        padding: EdgeInsets.all(20),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 32, color: color.shade600),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 14, color: color.shade600),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 20, color: color.shade400),
        ],
      ),
    );
  }
}
