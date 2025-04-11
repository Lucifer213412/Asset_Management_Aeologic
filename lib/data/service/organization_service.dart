import 'package:assest_managment/domain/model/organization/organization_model.dart';


class OrganizationService {
  static Future<List<Organization>> fetchOrganizations() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Organization(id: 1, name: "Google"),
      Organization(id: 2, name: "Amazon"),
      Organization(id: 3, name: "Microsoft"),
    ];
  }
}
