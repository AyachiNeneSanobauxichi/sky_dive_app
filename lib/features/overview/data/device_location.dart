import "dart:ui";

import "package:geocoding/geocoding.dart";
import "package:geolocator/geolocator.dart";
import "package:sky_dive/features/overview/domain/index.dart";

/// 一次定位的结果。
class DevicePosition {
  const DevicePosition({required this.latitude, required this.longitude});

  final double latitude;
  final double longitude;
}

/// 设备定位 + 反向地理编码。只在前台、只取一次、只要公里级精度——
/// 看天气用不着精确位置，低精度也更省电、更快出结果。
class DeviceLocation {
  const DeviceLocation();

  /// 定位超时：室内信号差时宁可提示失败让员工重试，也不要无限转。
  static const Duration _timeout = Duration(seconds: 15);

  /// 取当前位置；权限 / 服务 / 定位失败分别抛对应的 [WeatherException]。
  Future<DevicePosition> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const WeatherException(WeatherError.locationServiceDisabled);
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever ||
        permission == LocationPermission.unableToDetermine) {
      throw const WeatherException(WeatherError.locationDenied);
    }
    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: _timeout,
        ),
      );
      return DevicePosition(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } on Object {
      throw const WeatherException(WeatherError.locationFailed);
    }
  }

  /// 坐标 → 地名（市 > 区县 > 都道府县）。失败返回 null，由调用方用经纬度兜底——
  /// 地名只是锦上添花，不能因为它拖垮整张天气卡。
  Future<String?> placeName(DevicePosition position, Locale locale) async {
    try {
      final marks = await Geocoding(
        locale: locale,
      ).placemarkFromCoordinates(position.latitude, position.longitude);
      if (marks.isEmpty) return null;
      final mark = marks.first;
      for (final name in <String?>[
        mark.locality,
        mark.subAdministrativeArea,
        mark.administrativeArea,
      ]) {
        if (name != null && name.isNotEmpty) return name;
      }
      return null;
    } on Object {
      return null;
    }
  }

  Future<bool> openAppSettings() => Geolocator.openAppSettings();

  Future<bool> openLocationSettings() => Geolocator.openLocationSettings();
}
