import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveWithScreenUtil extends StatelessWidget {
  const ResponsiveWithScreenUtil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter ScreenUtil'),
        toolbarHeight: 56.h,
        backgroundColor: Colors.orange.shade100,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            Text(
              'ScreenUtil Approach',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.orange.shade700,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Uses flutter_screenutil for proportional scaling based on design size',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade600),
            ),
            SizedBox(height: 24.h),

            // Hero container
            Container(
              width: double.infinity,
              height: 150.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade200, Colors.orange.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.shade200.withAlpha((255.0 * 0.5).round()),
                    blurRadius: 10.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.straighten, size: 40.sp, color: Colors.white),
                    SizedBox(height: 8.h),
                    Text(
                      'Scaled View (${ScreenUtil().scaleText.toStringAsFixed(2)}x)',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Features grid
            Text(
              'Features',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12.h),

            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.1,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
              ),
              itemCount: 6,
              itemBuilder: (context, index) {
                final features = [
                  {'icon': Icons.speed, 'title': 'Fast', 'color': Colors.blue},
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
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: (feature['color'] as MaterialColor).shade200,
                      width: 1.w,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        feature['icon'] as IconData,
                        size: 24.sp,
                        color: feature['color'] as Color,
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        feature['title'] as String,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: 24.h),

            // Call to action button
            SizedBox(
              width: double.infinity,
              height: 48.h,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.rocket_launch),
                label: Text(
                  'Get Started',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade600,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Description cards
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    margin: EdgeInsets.only(right: 8.w),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.code, color: Colors.blue.shade600),
                        SizedBox(height: 8.h),
                        Text(
                          'Proportional Scaling',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Everything scales proportionally based on your design size.',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    margin: EdgeInsets.only(left: 8.w),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.tune, color: Colors.orange.shade600),
                        SizedBox(height: 8.h),
                        Text(
                          'Simple Implementation',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade700,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Easy to implement designs with .w, .h, .sp extensions.',
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.h),

            // Statistics section
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ScreenUtil Info',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Screen Width: ${1.sw}',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  Text(
                    'Screen Height: ${1.sh}',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  Text(
                    'Width Scale: ${ScreenUtil().scaleWidth.toStringAsFixed(3)}',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  Text(
                    'Height Scale: ${ScreenUtil().scaleHeight.toStringAsFixed(3)}',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  Text(
                    'Text Scale: ${ScreenUtil().scaleText.toStringAsFixed(3)}',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                  Text(
                    'Design Size: 375x812',
                    style: TextStyle(fontSize: 14.sp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
