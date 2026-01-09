import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/common/util/extensions.dart';
import 'package:capturepro/app/modules/widgets/auth_title_widget.dart';
import 'package:flutter/widgets.dart';

class LogoTitleSubtitleWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;

  const LogoTitleSubtitleWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        icon.svg(),
        20.verticalSpace,

        AuthTitleWidget2(title: title, subtitle: subtitle),
      ],
    );
  }
}
