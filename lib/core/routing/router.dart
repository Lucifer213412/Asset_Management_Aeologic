import 'package:assest_managment/core/routing/routes.dart';
import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
import 'package:assest_managment/persentation/view/asset/asset_view/asset_list_view.dart';
import 'package:assest_managment/persentation/view/branch/ui/branch_view.dart';
import 'package:assest_managment/persentation/view/department/ui/department_view.dart';
import 'package:assest_managment/persentation/view/home/binding/home_binding.dart';
import 'package:assest_managment/persentation/view/home/ui/home_view.dart';
import 'package:assest_managment/persentation/view/login/binding/login_binding.dart';
import 'package:assest_managment/persentation/view/login/ui/login_screen.dart';
import 'package:assest_managment/persentation/view/organization/ui/organization_view.dart';
import 'package:assest_managment/persentation/view/profle/ui/profile_view.dart';
import 'package:assest_managment/persentation/view/user_info/ui/create_user_view.dart';
import 'package:assest_managment/persentation/view/user_info/ui/user_info_view.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';



List<GetPage> getPages = [
  GetPage(
      name: Routes.loginViewRoute,
      page: () =>  LoginPage(),
      binding: LoginBinding()),

  GetPage(
      name: Routes.home,
      page: () =>  const HomeView(),
      binding: HomeBinding()),

  GetPage(
      name: Routes.department,
      page: () =>  const DepartmentView(),
      ),
  GetPage(
      name: Routes.branch,
      page: () =>  const BranchPage(),
      ),

  GetPage(
      name: Routes.organization,
      page: () =>   const OrganizationView(),
      ),
  GetPage(
      name: Routes.userInfo,
      page: () =>   UserInfoView(),
      ),
  GetPage(
      name: Routes.profile,
      page: () =>  const ProfileView(),
      ),
  GetPage(
      name: Routes.profile,
      page: () =>   CreateUserPage(),
      ),
  GetPage(
    name: Routes.assetView,
    page: () =>   AssetListPage(),
  ),
  GetPage(
    name: Routes.addAssets,
    page: () =>   AddAssetPage(),
  ),
 ];



