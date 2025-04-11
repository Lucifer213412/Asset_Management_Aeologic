
abstract class Authentication {
  createCustomToken({required String userId});

  verifyDeviceCode({required String deviceCode});

  registerDevice({required String deviceId, required int deviceEnrollmentCode});

  updateDevicePermission(
      {required String deviceId,
      required bool enableMicrophone,
      required bool enableBluetooth,
      required bool enableLocalNetworkAccess,
      required bool enableLocationService,
      required bool enablePushNotifications});

  letUserClockIn({required int clockInPin});

}
