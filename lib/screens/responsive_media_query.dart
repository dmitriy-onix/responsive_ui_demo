import 'package:flutter/material.dart';

class ResponsiveWithMediaQuery extends StatelessWidget {
  const ResponsiveWithMediaQuery({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;

    bool isMobile = screenWidth < 600;
    bool isTablet = screenWidth >= 600 && screenWidth < 1024;

    return Scaffold(
      appBar: AppBar(
        title: Text('MediaQuery & LayoutBuilder'),
        toolbarHeight: isMobile ? 56 : 64,
        backgroundColor: Colors.green.shade100,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(screenWidth * 0.04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            Text(
              'MediaQuery Approach',
              style: TextStyle(
                fontSize: screenWidth * 0.06,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Uses built-in MediaQuery and LayoutBuilder for responsive design',
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 24),

            // Hero container
            Container(
              width: double.infinity,
              height: isMobile ? 150 : 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade200, Colors.green.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.shade200.withAlpha(
                      (255.0 * 0.5).round(),
                    ),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.phone_android,
                      size: isMobile ? 40 : 50,
                      color: Colors.white,
                    ),
                    SizedBox(height: 8),
                    Text(
                      isMobile
                          ? 'Mobile View'
                          : isTablet
                          ? 'Tablet View'
                          : 'Desktop View',
                      style: TextStyle(
                        fontSize: isMobile ? 18 : 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Features grid
            Text(
              'Features',
              style: TextStyle(
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 12),

            LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = isMobile
                    ? 2
                    : isTablet
                    ? 3
                    : 4;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    final features = [
                      {
                        'icon': Icons.speed,
                        'title': 'Fast',
                        'color': Colors.blue,
                      },
                      {
                        'icon': Icons.security,
                        'title': 'Secure',
                        'color': Colors.orange,
                      },
                      {
                        'icon': Icons.palette,
                        'title': 'Beautiful',
                        'color': Colors.purple,
                      },
                      {
                        'icon': Icons.devices,
                        'title': 'Responsive',
                        'color': Colors.green,
                      },
                      {
                        'icon': Icons.star,
                        'title': 'Premium',
                        'color': Colors.amber,
                      },
                      {
                        'icon': Icons.favorite,
                        'title': 'Loved',
                        'color': Colors.red,
                      },
                    ];
                    final feature = features[index];

                    return Container(
                      decoration: BoxDecoration(
                        color: (feature['color'] as MaterialColor).shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: (feature['color'] as MaterialColor).shade200,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            feature['icon'] as IconData,
                            size: isMobile ? 24 : 28,
                            color: feature['color'] as Color,
                          ),
                          SizedBox(height: 8),
                          Text(
                            feature['title'] as String,
                            style: TextStyle(
                              fontSize: isMobile ? 12 : 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

            SizedBox(height: 24),

            // Call to action button
            SizedBox(
              width: double.infinity,
              height: isMobile ? 48 : 56,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.rocket_launch),
                label: Text(
                  'Get Started',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(isMobile ? 8 : 12),
                  ),
                ),
              ),
            ),

            SizedBox(height: 24),

            // Description cards
            if (isMobile)
              Column(children: _buildDescriptionCards(isMobile: true))
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildDescriptionCards(
                  isMobile: false,
                ).map((widget) => Expanded(child: widget)).toList(),
              ),

            SizedBox(height: 24),

            // Statistics section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Current Screen Info',
                    style: TextStyle(
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text('Width: ${screenWidth.toInt()}px'),
                  Text('Height: ${screenHeight.toInt()}px'),
                  Text(
                    'Device Type: ${isMobile
                        ? 'Mobile'
                        : isTablet
                        ? 'Tablet'
                        : 'Desktop'}',
                  ),
                  Text(
                    'Breakpoint: ${isMobile
                        ? '<600px'
                        : isTablet
                        ? '600-1024px'
                        : '>1024px'}',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDescriptionCards({required bool isMobile}) {
    return [
      Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(
          bottom: isMobile ? 16 : 0,
          right: isMobile ? 0 : 8,
        ),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.code, color: Colors.blue.shade600),
            SizedBox(height: 8),
            Text(
              'Built-in Solution',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Uses MediaQuery and LayoutBuilder - no external dependencies required.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
      Container(
        padding: EdgeInsets.all(16),
        margin: EdgeInsets.only(left: isMobile ? 0 : 8),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.tune, color: Colors.orange.shade600),
            SizedBox(height: 8),
            Text(
              'Maximum Flexibility',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade700,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Complete control over responsive behavior and custom breakpoint logic.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    ];
  }
}
