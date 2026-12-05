import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_dash_board/utils/app_images.dart';
import 'package:responsive_dash_board/utils/app_styles.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My Card', style: AppStyles.styleSemiBold20),
        SizedBox(height: 20),
        AspectRatio(
          aspectRatio: 420 / 215,
          child: Container(
            decoration: ShapeDecoration(
              color: Color(0xff4DB7F2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(12),
              ),
            ),
            child: Stack(
              children: [
                SvgPicture.asset(
                  width: double.infinity,
                  height: double.infinity,
                  Assets.imagesMyCard,
                ),
                ListTile(
                  contentPadding: EdgeInsets.only(left: 32, right: 42, top: 16),
                  title: Text(
                    'name card',
                    style: AppStyles.styleRegular16.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  subtitle: Text(
                    'Sylive sddfsd',
                    style: AppStyles.styleMedium20.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  trailing: SvgPicture.asset(Assets.imagesGallery),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '0918 8124 0042 8129',
                          style: AppStyles.styleSemiBold24.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 12),
                        Text(
                          '12/20 - 124',
                          style: AppStyles.styleRegular16.copyWith(
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 27),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
