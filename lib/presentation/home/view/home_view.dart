import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../app/utils/constants.dart';
import '../../../app/utils/custom_search.dart';
import '../../../di/di.dart';
import '../../../domain/models/quran/quran_model.dart';
import '../../components/mydrawer.dart';
import '../../../../../app/resources/resources.dart';

import '../cubit/home_cubit.dart';
import '../screens/quran/cubit/quran_cubit.dart';
import '../viewmodel/home_viewmodel.dart';

class HomeView extends StatelessWidget {
  final HomeViewModel _viewModel = instance<HomeViewModel>();

  HomeView({Key? key}) : super(key: key);

  final _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => instance<HomeCubit>()..isThereABookMarked(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          var cubit = HomeCubit.get(context);
          bool darkMode = cubit.darkModeOn(context);
          var quranCubit = QuranCubit.get(context);
          List<QuranModel> quranList = quranCubit.quranData;
          int currentIndex = cubit.currentIndex;
          return Scaffold(
            key: _scaffoldKey,
            floatingActionButton: isThereABookMarkedPage == true &&
                    currentIndex == Constants.quranIndex
                ? FloatingActionButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        Routes.quranRoute,
                        arguments: {
                          'quranList': quranList,
                          'pageNo': cubit.getBookMarkPage(),
                        },
                      );
                    },
                    backgroundColor: darkMode
                        ? ColorManager.darkSecondary
                        : ColorManager.lightPrimary,
                    child: const Icon(
                      Icons.bookmark,
                      color: ColorManager.gold,
                    ),
                  )
                : currentIndex == Constants.adhkarIndex
                    ? FloatingActionButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            Routes.customAdhkarRoute,
                          );
                        },
                        backgroundColor: darkMode
                            ? ColorManager.darkSecondary
                            : ColorManager.lightPrimary,
                        child: SvgPicture.asset(
                          ImageAsset.adhkarIcon,
                          width: AppSize.s50.h,
                          height: AppSize.s50.h,
                          colorFilter: const ColorFilter.mode(
                              ColorManager.gold, BlendMode.srcIn),
                        ),
                      )
                    : Container(),
            bottomNavigationBar: BottomNavigationBar(
              selectedItemColor: ColorManager.gold,
              selectedIconTheme:
                  IconThemeData(color: ColorManager.gold, size: AppSize.s20.r),
              selectedLabelStyle: getSemiBoldStyle(fontSize: FontSize.s14),
              unselectedLabelStyle: getRegularStyle(fontSize: FontSize.s12),
              unselectedItemColor: Theme.of(context).unselectedWidgetColor,
              unselectedIconTheme: IconThemeData(
                  color: Theme.of(context).unselectedWidgetColor,
                  size: AppSize.s20.r),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              enableFeedback: true,
              currentIndex: currentIndex,
              onTap: (int index) {
                cubit.changeBotNavIndex(index);
              },
              items: [


                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    ImageAsset.prayerIcon,
                    width: AppSize.s20.r,
                    height: AppSize.s20.r,
                    colorFilter: ColorFilter.mode(
                        currentIndex == Constants.prayerTimingsIndex
                            ? ColorManager.gold
                            : Theme.of(context).unselectedWidgetColor,
                        BlendMode.srcIn),
                  ),
                  label: AppStrings.prayerTimes.tr(),
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    ImageAsset.adhkarIcon,
                    width: AppSize.s20.r,
                    height: AppSize.s20.r,
                    colorFilter: ColorFilter.mode(
                        currentIndex == Constants.adhkarIndex
                            ? ColorManager.gold
                            : Theme.of(context).unselectedWidgetColor,
                        BlendMode.srcIn),
                  ),
                  label: AppStrings.adhkar.tr(),
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.settings_outlined),
                  label: AppStrings.settings.tr(),
                ),
              ],
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p8.w),
              child: SafeArea(child: _viewModel.screens[currentIndex]),
            ),
          );
        },
      ),
    );
  }
}
