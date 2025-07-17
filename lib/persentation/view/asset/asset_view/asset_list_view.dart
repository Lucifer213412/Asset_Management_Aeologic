// import 'package:assest_managment/core/constants/dimensions_constant.dart';
// import 'package:assest_managment/core/constants/string_constant.dart';
// import 'package:assest_managment/core/utils/dialog_box_widget.dart';
// import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
// import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
// import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
// import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
// import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_slidable/flutter_slidable.dart';
// import 'package:get/get.dart';
// import 'package:assest_managment/core/utils/helper.dart';
//
//
// class AssetView extends GetView<AssetController> {
//   const AssetView({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(AppString.ucAssets),
//         centerTitle: true,
//       ),
//       drawer: const AppDrawer(),
//       body:
//       // Obx(() {
//       //   if (controller.isLoading.value) {
//       //     return  Center(child:  Helper.platformProgressWidget());
//       //   }
//       //   if (controller.assetData.value?.message == "No Assets found" ) {
//       //     return const Center(child: Text(AppString.noAssetsFound));
//       //   }
//       //   return SlidableAutoCloseBehavior(
//       //     child: ListView.separated(
//       //       padding:  EdgeInsets.all(Dimensions.px16.r),
//       //       itemCount: controller.assetData.value?.data?.assets?.length ?? 0,
//       //       //itemCount: controller.assetList.length + (controller.isPaginationLoading.value ? 1 : 0),
//       //       separatorBuilder: (_, __) =>  SizedBox(height: Dimensions.px10.h),
//       //       itemBuilder: (_, index) {
//       //         if (index == controller.assetList.length) {
//       //           return const Padding(
//       //             padding: EdgeInsets.all(16.0),
//       //             child: Center(child: CircularProgressIndicator()),
//       //           );
//       //         }
//       //       //  final dummyAsset = controller.assetList[index];
//       //         final asset = controller.assetData.value?.data?.assets?[index];
//       //         return Slidable(
//       //           key: ValueKey(asset?.id),
//       //           endActionPane: ActionPane(
//       //             motion: const ScrollMotion(),
//       //             children: [
//       //               _buildSlidableAction(
//       //                 color: Colors.blue.shade100,
//       //                 iconColor: Colors.blue.shade800,
//       //                 icon: Icons.edit,
//       //                 onPressed: (_) {
//       //                   Get.to(() => AddAssetPage(isEdit: true, asset: asset));
//       //                 },
//       //               ),
//       //               _buildSlidableAction(
//       //                 color: Colors.red.shade100,
//       //                 iconColor: Colors.red,
//       //                 icon: Icons.delete,
//       //                 onPressed: (_) => _confirmDelete(context, asset),
//       //               ),
//       //             ],
//       //           ),
//       //           child: _buildAssetCard(context, controller.assetData.value?.data?.assets?[index], index),
//       //         );
//       //       },
//       //     ),
//       //   );
//       // }),
//       Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: Helper.platformProgressWidget());
//         }
//
//         if (controller.assetList.isEmpty) {
//           return const Center(child: Text(AppString.noAssetsFound));
//         }
//
//         return Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//               child: TextField(
//                 controller: controller.assetSearchController,
//                 onSubmitted: (val) {
//                   controller.getAssetList(search:  val.trim());
//                 },
//                 decoration: InputDecoration(
//                   hintText: "Search asset name...",
//                   prefixIcon: const Icon(Icons.search),
//                   suffixIcon: controller.assetSearchController.text.isNotEmpty
//                       ? IconButton(
//                     icon: const Icon(Icons.clear),
//                     onPressed: () {
//                       controller.assetSearchController.clear();
//                       controller.getAssetList(search: '');
//                     },
//                   )
//                       : null,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10.r),
//                   ),
//                 ),
//               ),
//             ),
//             Expanded(
//               child: SlidableAutoCloseBehavior(
//                 child: ListView.separated(
//                   padding: EdgeInsets.all(Dimensions.px16.r),
//                   itemCount: controller.assetList.length,
//                   separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
//                   itemBuilder: (_, index) {
//                     final asset = controller.assetList[index];
//                     return Slidable(
//                       key: ValueKey(asset.id),
//                       endActionPane: ActionPane(
//                         motion: const ScrollMotion(),
//                         children: [
//                           _buildSlidableAction(
//                             color: Colors.blue.shade100,
//                             iconColor: Colors.blue.shade800,
//                             icon: Icons.edit,
//                             onPressed: (_) {
//                               Get.to(() => AddAssetPage(isEdit: true, asset: asset));
//                             },
//                           ),
//                           _buildSlidableAction(
//                             color: Colors.red.shade100,
//                             iconColor: Colors.red,
//                             icon: Icons.delete,
//                             onPressed: (_) => _confirmDelete(context, asset),
//                           ),
//                         ],
//                       ),
//                       child: _buildAssetCard(context, asset, index),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ],
//         );
//       }),
//         floatingActionButton: Obx(() => controller.isLoading.value
//     ?   const SizedBox.shrink()
//         :FloatingActionButton(
//         onPressed: () => Get.to(() => const AddAssetPage(isEdit: false,)),
//         child: const Icon(Icons.add),
//       )
//         ),
//     );
//   }
//
//   Widget _buildSlidableAction({required Color color, required Color iconColor, required IconData icon, required Function(BuildContext) onPressed}) {
//     return SlidableAction(
//       onPressed: onPressed,
//       backgroundColor: color,
//       foregroundColor: iconColor,
//       icon: icon,
//       borderRadius: BorderRadius.circular(Dimensions.px12.r),
//     );
//   }
//
//   Widget _buildAssetCard(BuildContext context, AssetListData? asset, int index) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
//       child: ListTile(
//         contentPadding: EdgeInsets.symmetric(horizontal: Dimensions.px16.h, vertical: Dimensions.px10.w),
//         leading: CircleAvatar(
//           backgroundColor: Colors.blue.shade50,
//           child: Text(
//             '${index + 1}',
//             style: TextStyle(
//               color: Colors.blue.shade800,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         title: Text(asset?.assetName  ??"", style: Theme.of(context).textTheme.titleMedium),
//         subtitle: Text("${AppString.id} ${asset?.company?.organizationName ?? ''}  •  ${asset?.status}"),
//       ),
//     );
//   }
//
//   // void _confirmDelete(BuildContext context, AssetListData? asset) {
//   //   DialogsBox.showDeleteSelectedDialog(
//   //     context: context,
//   //     name: asset?.assetName ?? "",
//   //     title: AppString.ucAsset,
//   //     subtitle: '',
//   //     onConfirm: () {
//   //       Get.back();
//   //       controller.deleteAsset(assetId, requestData)
//   //     },
//   //     onCancel: () => Get.back(),
//   //   );
//   // }
//
//   void _confirmDelete(BuildContext context, AssetListData? asset) {
//     if (asset == null) return;
//
//     final String assetId = asset.id ?? '';
//
//     final DeleteAssetRequest requestData = DeleteAssetRequest(
//       departmentName: asset.department?.departmentName ?? '',
//       branchId: asset.branch?.id ?? '',
//     );
//
//     DialogsBox.showDeleteSelectedDialog(
//       context: context,
//       name: asset.assetName ?? "",
//       title: AppString.ucAsset,
//       subtitle: '',
//       onConfirm: () {
//         Get.back();
//         controller.deleteAsset(assetId, requestData);
//       },
//       onCancel: () => Get.back(),
//     );
//   }
//
// }


import 'package:assest_managment/core/constants/dimensions_constant.dart';
import 'package:assest_managment/core/constants/string_constant.dart';
import 'package:assest_managment/core/utils/dialog_box_widget.dart';
import 'package:assest_managment/core/utils/helper.dart';
import 'package:assest_managment/core/utils/shared_prefs.dart';
import 'package:assest_managment/domain/model/asset/delete_asset/delete_asset_by_id_request_model.dart';
import 'package:assest_managment/domain/model/asset/getAsset/asset_list_response_model.dart';
import 'package:assest_managment/persentation/view/asset/add_assest/add_assest_view.dart';
import 'package:assest_managment/persentation/view/asset/widget/asset_filter_bottom_sheet.dart';
import 'package:assest_managment/persentation/view/widget/drawer/app_drawer.dart';
import 'package:assest_managment/persentation/view_model/assest_controller/assest_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

class AssetView extends GetView<AssetController> {
  const AssetView({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSuperAdmin = SharedPreference.getUserRole() == 'SUPERADMIN';

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppString.ucAssets),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_alt),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                ),
                builder: (_) => AssetFilterBottomSheet(),
              );
            },
          ),
        ],
      ),

      // appBar: AppBar(
      //   title: const Text(AppString.ucAssets),
      //   centerTitle: true,
      // ),
      drawer: const AppDrawer(),
      body: Obx(() {
        return Column(
          children: [
            // 🔍 Always-visible search field
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              child: TextField(
                controller: controller.assetSearchController,
                onSubmitted: (val) => controller.getAssetList(search: val.trim()),
                decoration: InputDecoration(
                  hintText: "Search asset name...",
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.assetSearchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      controller.assetSearchController.clear();
                      controller.getAssetList(search: '');
                    },
                  )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                cursorColor: Colors.blue,
              ),
            ),

            // 🔄 Main Content
            Expanded(
              child: controller.isLoading.value && !controller.isFirstFetchDone.value
                  ? Center(child: Helper.platformProgressWidget())
                  : controller.assetList.isEmpty
                  ? const Center(child: Text(AppString.noAssetsFound))
                  : SlidableAutoCloseBehavior(
                child: ListView.separated(
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.all(Dimensions.px16.r),
                  itemCount: controller.assetList.length,
                  separatorBuilder: (_, __) => SizedBox(height: Dimensions.px10.h),
                  itemBuilder: (_, index) {
                    final asset = controller.assetList[index];
                    return Slidable(
                      key: ValueKey(asset.id),
                      endActionPane: isSuperAdmin
                          ? null
                          : ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          _buildSlidableAction(
                            color: Colors.blue.shade100,
                            iconColor: Colors.blue.shade800,
                            icon: Icons.edit,
                            onPressed: (_) {
                              Get.to(() => AddAssetPage(isEdit: true, asset: asset));
                            },
                          ),
                          _buildSlidableAction(
                            color: Colors.red.shade100,
                            iconColor: Colors.red,
                            icon: Icons.delete,
                            onPressed: (_) => _confirmDelete(context, asset),
                          ),
                        ],
                      ),
                      child: _buildAssetCard(context, asset, index),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
      floatingActionButton: Obx(() => controller.isLoading.value || isSuperAdmin
          ? const SizedBox.shrink()
          : FloatingActionButton(
        onPressed: () => Get.to(() => const AddAssetPage(isEdit: false)),
        child: const Icon(Icons.add),
      )),
    );
  }

  Widget _buildSlidableAction({
    required Color color,
    required Color iconColor,
    required IconData icon,
    required Function(BuildContext) onPressed,
  }) {
    return SlidableAction(
      onPressed: onPressed,
      backgroundColor: color,
      foregroundColor: iconColor,
      icon: icon,
      borderRadius: BorderRadius.circular(Dimensions.px12.r),
    );
  }

  Widget _buildAssetCard(BuildContext context, AssetListData? asset, int index) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.px12.r)),
      child: ListTile(
        contentPadding:
        EdgeInsets.symmetric(horizontal: Dimensions.px16.h, vertical: Dimensions.px10.w),
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          child: Text(
            '${index + 1}',
            style: TextStyle(
              color: Colors.blue.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(asset?.assetName ?? "", style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          "${AppString.id} ${asset?.company?.organizationName ?? ''}  •  ${asset?.status}",
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AssetListData? asset) {
    if (asset == null) return;

    final String assetId = asset.id ?? '';

    final DeleteAssetRequest requestData = DeleteAssetRequest(
      departmentName: asset.department?.departmentName ?? '',
      branchId: asset.branch?.id ?? '',
    );

    DialogsBox.showDeleteSelectedDialog(
      context: context,
      name: asset.assetName ?? "",
      title: AppString.ucAsset,
      subtitle: '',
      onConfirm: () {
        Get.back();
        controller.deleteAsset(assetId, requestData);
      },
      onCancel: () => Get.back(),
    );
  }
}
