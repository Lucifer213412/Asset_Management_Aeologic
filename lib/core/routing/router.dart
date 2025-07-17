import 'package:assest_managment/core/routing/routes.dart';
import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
import 'package:assest_managment/persentation/view/asset/asset_view/asset_list_view.dart';
import 'package:assest_managment/persentation/view/asset/binding/asset_binding.dart';
import 'package:assest_managment/persentation/view/assign_asset/assign_asset_view/assign_asset_view.dart';
import 'package:assest_managment/persentation/view/assign_asset/binding/assign_asset_binding.dart';
import 'package:assest_managment/persentation/view/branch/binding/branch_binding.dart';
import 'package:assest_managment/persentation/view/branch/ui/branch_view.dart';
import 'package:assest_managment/persentation/view/department/binding/department_binding.dart';
import 'package:assest_managment/persentation/view/department/ui/department_view.dart';
import 'package:assest_managment/persentation/view/home/binding/home_binding.dart';
import 'package:assest_managment/persentation/view/home/ui/home_view.dart';
import 'package:assest_managment/persentation/view/login/binding/login_binding.dart';
import 'package:assest_managment/persentation/view/login/ui/login_screen.dart';
import 'package:assest_managment/persentation/view/organization/binding/organization_binding.dart';
import 'package:assest_managment/persentation/view/organization/ui/organization_view.dart';
import 'package:assest_managment/persentation/view/profle/ui/profile_view.dart';
import 'package:assest_managment/persentation/view/user_info/binding/user_info_binding.dart';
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
    binding: DepartmentBinding()
      ),
  GetPage(
      name: Routes.branch,
      page: () =>  const BranchPage(),
    binding: BranchBinding()
      ),

  GetPage(
      name: Routes.organization,
      page: () =>   const OrganizationView(),
    binding: OrganizationBinding()
      ),
  GetPage(
      name: Routes.userInfo,
      page: () =>   const UserInfoView(),
    binding: UserInfoBinding()
      ),
  GetPage(
      name: Routes.profile,
      page: () =>  const ProfilePage(),
      ),
  GetPage(
      name: Routes.createUser,
      page: () =>   const CreateUserPage(),
    binding: UserInfoBinding()
      ),
  GetPage(
    name: Routes.assetView,
    page: () =>   const AssetView(),
    binding: AssetBinding()
  ),
  GetPage(
    name: Routes.addAssets,
    page: () =>   const AddAssetPage(),
    binding: AssetBinding()
  ),

  GetPage(
    name: Routes.assignAsset,
    page: () =>   const AssignAssetView(),
    binding: AssignAssetBinding()
  ),
 ];



