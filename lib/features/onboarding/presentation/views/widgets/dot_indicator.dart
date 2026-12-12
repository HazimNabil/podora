import 'package:material_ui/material_ui.dart';
import 'package:podora/core/utils/extensions.dart';

class DotIndicator extends StatelessWidget {
  final int _pageNumber;

  const DotIndicator({super.key, required this._pageNumber});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: 8,
      children: List.generate(
        3,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 8,
          width: index == _pageNumber ? 28 : 8,
          decoration: BoxDecoration(
            color: index == _pageNumber
                ? context.primaryColor
                : context.borderColor,
            borderRadius: .circular(48),
          ),
        ),
      ),
    );
  }
}
