import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

/// Placeholder rows shown while a list loads.
class CommonListShimmer extends StatelessWidget {
  const CommonListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white.withValues(alpha: 0.10),
      highlightColor: Colors.white.withValues(alpha: 0.25),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 12,
        separatorBuilder: (_, _) => SizedBox(height: 8.h),
        itemBuilder: (_, _) => Container(
          height: 104.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
      ),
    );
  }
}
