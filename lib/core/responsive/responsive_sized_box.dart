import 'package:flutter/widgets.dart';

import 'responsive_value.dart';


class ResponsiveSizedBox extends StatelessWidget {
  const ResponsiveSizedBox({super.key, this.width, this.height});

  factory ResponsiveSizedBox.vertical(double base) =>
      ResponsiveSizedBox(height: base);

  factory ResponsiveSizedBox.horizontal(double base) =>
      ResponsiveSizedBox(width: base);

  
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    double? scale(double? base) {
      if (base == null) return null;
      return responsiveValue<double>(
        context,
        xs: base * 0.75,
        sm: base,
        md: base * 1.1,
        lg: base * 1.25,
        xl: base * 1.4,
      );
    }

    return SizedBox(width: scale(width), height: scale(height));
  }
}
