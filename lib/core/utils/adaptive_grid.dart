import 'package:flutter/material.dart';
import 'responsive.dart';

class AdaptiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int crossAxisCountMobile;
  final int crossAxisCountTablet;
  final int crossAxisCountDesktop;
  final double childAspectRatio;
  final double mainAxisSpacing;
  final double crossAxisSpacing;

  const AdaptiveGrid({
    super.key,
    required this.children,
    this.crossAxisCountMobile = 1,
    this.crossAxisCountTablet = 2,
    this.crossAxisCountDesktop = 3,
    this.childAspectRatio = 1.0,
    this.mainAxisSpacing = 16.0,
    this.crossAxisSpacing = 16.0,
  });

  @override
  Widget build(BuildContext context) {
    final deviceType = Responsive.getDeviceType(context);

    int crossAxisCount;
    switch (deviceType) {
      case DeviceType.mobile:
        crossAxisCount = crossAxisCountMobile;
        break;
      case DeviceType.tablet:
        crossAxisCount = crossAxisCountTablet;
        break;
      case DeviceType.desktop:
        crossAxisCount = crossAxisCountDesktop;
        break;
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        mainAxisSpacing: mainAxisSpacing,
        crossAxisSpacing: crossAxisSpacing,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}
