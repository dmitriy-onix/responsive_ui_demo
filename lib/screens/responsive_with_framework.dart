import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

class ResponsiveWithFramework extends StatelessWidget {
  const ResponsiveWithFramework({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive Framework'),
        toolbarHeight: ResponsiveBreakpoints.of(context).isMobile ? 56 : 64,
        backgroundColor: Colors.purple.shade100,
      ),
      body: ResponsiveScaledBox(
        width: ResponsiveBreakpoints.of(context).screenWidth,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(
            ResponsiveBreakpoints.of(context).isMobile ? 16 : 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header section
              Text(
                'Responsive Framework',
                style: TextStyle(
                  fontSize: ResponsiveValue(
                    context,
                    defaultValue: 24.0,
                    conditionalValues: [
                      Condition.smallerThan(name: TABLET, value: 20.0),
                      Condition.largerThan(name: TABLET, value: 28.0),
                    ],
                  ).value,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple.shade700,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Uses responsive_framework for breakpoint-based responsive design',
                style: TextStyle(
                  fontSize: ResponsiveValue(
                    context,
                    defaultValue: 14.0,
                    conditionalValues: [
                      Condition.smallerThan(name: TABLET, value: 12.0),
                      Condition.largerThan(name: TABLET, value: 16.0),
                    ],
                  ).value,
                  color: Colors.grey.shade600,
                ),
              ),
              SizedBox(height: 24),

              // Hero container
              Container(
                width: double.infinity,
                height: ResponsiveBreakpoints.of(context).isMobile ? 150 : 200,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.purple.shade200, Colors.purple.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(
                    ResponsiveBreakpoints.of(context).isMobile ? 12 : 16,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.shade200.withAlpha((255.0 * 0.5).round()),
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
                        Icons.web,
                        size: ResponsiveBreakpoints.of(context).isMobile ? 40 : 50,
                        color: Colors.white,
                      ),
                      SizedBox(height: 8),
                      Text(
                        ResponsiveBreakpoints.of(context).isDesktop
                            ? 'Desktop View'
                            : ResponsiveBreakpoints.of(context).isTablet
                            ? 'Tablet View'
                            : 'Mobile View',
                        style: TextStyle(
                          fontSize: ResponsiveValue(
                            context,
                            defaultValue: 18.0,
                            conditionalValues: [
                              Condition.smallerThan(name: TABLET, value: 16.0),
                              Condition.largerThan(name: TABLET, value: 22.0),
                            ],
                          ).value,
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
                  fontSize: ResponsiveValue(
                    context,
                    defaultValue: 18.0,
                    conditionalValues: [
                      Condition.smallerThan(name: TABLET, value: 16.0),
                      Condition.largerThan(name: TABLET, value: 20.0),
                    ],
                  ).value,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),

              ResponsiveGridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: ResponsiveGridDelegate(
                  crossAxisExtent: ResponsiveValue(
                    context,
                    defaultValue: 150.0,
                    conditionalValues: [
                      Condition.smallerThan(name: TABLET, value: 160.0),
                      Condition.between(start: 160, end: 130, value: 140.0),
                      Condition.largerThan(name: DESKTOP, value: 130.0),
                    ],
                  ).value,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                  final features = [
                    {'icon': Icons.speed, 'title': 'Fast', 'color': Colors.blue},
                    {'icon': Icons.security, 'title': 'Secure', 'color': Colors.orange},
                    {'icon': Icons.palette, 'title': 'Beautiful', 'color': Colors.purple},
                    {'icon': Icons.devices, 'title': 'Responsive', 'color': Colors.green},
                    {'icon': Icons.star, 'title': 'Premium', 'color': Colors.amber},
                    {'icon': Icons.favorite, 'title': 'Loved', 'color': Colors.red},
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
                          size: ResponsiveValue(
                            context,
                            defaultValue: 24.0,
                            conditionalValues: [
                              Condition.smallerThan(name: TABLET, value: 22.0),
                              Condition.largerThan(name: TABLET, value: 28.0),
                            ],
                          ).value,
                          color: feature['color'] as Color,
                        ),
                        SizedBox(height: 8),
                        Text(
                          feature['title'] as String,
                          style: TextStyle(
                            fontSize: ResponsiveValue(
                              context,
                              defaultValue: 12.0,
                              conditionalValues: [
                                Condition.smallerThan(name: TABLET, value: 11.0),
                                Condition.largerThan(name: TABLET, value: 14.0),
                              ],
                            ).value,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 24),

              // Call to action button
              SizedBox(
                width: double.infinity,
                height: ResponsiveBreakpoints.of(context).isMobile ? 48 : 56,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.rocket_launch),
                  label: Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: ResponsiveValue(
                        context,
                        defaultValue: 16.0,
                        conditionalValues: [
                          Condition.smallerThan(name: TABLET, value: 14.0),
                          Condition.largerThan(name: TABLET, value: 18.0),
                        ],
                      ).value,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade600,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        ResponsiveBreakpoints.of(context).isMobile ? 8 : 12,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Description cards using ResponsiveRowColumn
              ResponsiveRowColumn(
                layout: ResponsiveBreakpoints.of(context).isMobile
                    ? ResponsiveRowColumnType.COLUMN
                    : ResponsiveRowColumnType.ROW,
                rowMainAxisAlignment: MainAxisAlignment.spaceEvenly,
                columnCrossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.only(
                        bottom: ResponsiveBreakpoints.of(context).isMobile ? 16 : 0,
                        right: ResponsiveBreakpoints.of(context).isMobile ? 0 : 8,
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
                            'Breakpoint System',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Clear breakpoint-based responsive design with predefined conditions.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ResponsiveRowColumnItem(
                    rowFlex: 1,
                    child: Container(
                      padding: EdgeInsets.all(16),
                      margin: EdgeInsets.only(
                        left: ResponsiveBreakpoints.of(context).isMobile ? 0 : 8,
                      ),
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
                            'Web Optimized',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Perfect for Flutter web applications with responsive widgets.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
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
                      'Responsive Framework Info',
                      style: TextStyle(
                        fontSize: ResponsiveValue(
                          context,
                          defaultValue: 16.0,
                          conditionalValues: [
                            Condition.smallerThan(name: TABLET, value: 15.0),
                            Condition.largerThan(name: TABLET, value: 18.0),
                          ],
                        ).value,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text('Screen Width: ${MediaQuery.of(context).size.width.toInt()}px'),
                    Text('Current Device: ${_getCurrentDeviceType(context)}'),
                    Text('Is Mobile: ${ResponsiveBreakpoints.of(context).isMobile}'),
                    Text('Is Tablet: ${ResponsiveBreakpoints.of(context).isTablet}'),
                    Text('Is Desktop: ${ResponsiveBreakpoints.of(context).isDesktop}'),
                    Text('Active Breakpoint: ${ResponsiveBreakpoints.of(context).screenWidth}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getCurrentDeviceType(BuildContext context) {
    if (ResponsiveBreakpoints.of(context).isDesktop) return 'Desktop';
    if (ResponsiveBreakpoints.of(context).isTablet) return 'Tablet';
    return 'Mobile';
  }
}