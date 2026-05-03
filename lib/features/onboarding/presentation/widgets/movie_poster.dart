import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/global/app_global.dart';
import '../../../../core/utils/app_colors.dart';

class MoviePoster extends StatelessWidget {
  final ColorScheme colorScheme;
  const MoviePoster({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppGlobal.screenHeight * 0.3,
      width: AppGlobal.screenWidth * 0.7,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            top: 0,
            right: AppGlobal.screenWidth * 0.05,
            child: Transform.rotate(
              angle: 0.15,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.asset(
                      'assets/images/movie_poster_2.webp',
                      fit: BoxFit.cover,
                      height: AppGlobal.screenHeight * 0.25,
                      width: AppGlobal.screenWidth * 0.35,
                    ),
                  ),

                  Positioned(
                    top: -AppGlobal.screenHeight * 0.01,
                    left: -AppGlobal.screenWidth * 0.03,
                    child: Container(
                      width: AppGlobal.screenWidth * 0.09,
                      height: AppGlobal.screenWidth * 0.09,
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/svgs/heart.svg',
                          colorFilter: ColorFilter.mode(
                            AppColors.appColor,
                            BlendMode.srcIn,
                          ),
                          width: AppGlobal.screenWidth * 0.05,
                          height: AppGlobal.screenWidth * 0.05,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: AppGlobal.screenWidth * 0.05,
            child: Transform.rotate(
              angle: -0.15,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image.asset(
                      'assets/images/movie_poster_1.webp',
                      fit: BoxFit.cover,
                      height: AppGlobal.screenHeight * 0.25,
                      width: AppGlobal.screenWidth * 0.35,
                    ),
                  ),

                  Positioned(
                    bottom: -AppGlobal.screenHeight * 0.01,
                    left: -AppGlobal.screenWidth * 0.03,
                    child: Container(
                      width: AppGlobal.screenWidth * 0.09,
                      height: AppGlobal.screenWidth * 0.09,
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/svgs/heart.svg',
                          colorFilter: ColorFilter.mode(
                            AppColors.appColor,
                            BlendMode.srcIn,
                          ),
                          width: AppGlobal.screenWidth * 0.05,
                          height: AppGlobal.screenWidth * 0.05,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
