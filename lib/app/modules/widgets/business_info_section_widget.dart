import 'package:capturepro/app/common/util/exports.dart';
import 'package:capturepro/app/constants/app_assets.dart';
import 'package:capturepro/app/modules/widgets/icon_title_widget.dart';
import 'package:capturepro/app/modules/widgets/section_container.dart';
import 'package:flutter/material.dart';

class BusinessInfoSectionWidget extends StatelessWidget {
  final String businessName;
  final String address;
  final String cleaning;
  final String rateType;

  final VoidCallback onEdit;

  const BusinessInfoSectionWidget({
    super.key,
    required this.businessName,
    required this.address,
    required this.cleaning,
    required this.rateType,

    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SectionContainer(
      title: AppStrings.businessInformation,
      onEdit: onEdit,
      child: Column(
        children: [
          IconTitleWidget(icon: AppAssets.iconsBuilding2, title: businessName),
          // 10.verticalSpace,
          // IconTitleWidget(icon: AppAssets.iconsHouse, title: home),
          10.verticalSpace,
          IconTitleWidget(icon: AppAssets.iconsBrushCleaning, title: cleaning),
          10.verticalSpace,
          IconTitleWidget(icon: AppAssets.iconsMapPinHouse, title: address),

          10.verticalSpace,
          IconTitleWidget(icon: AppAssets.iconsClock3, title: rateType),
          // IconTitleWidget(icon: AppAssets.iconsFileUser, title: description),
        ],
      ),
    );
  }
}
