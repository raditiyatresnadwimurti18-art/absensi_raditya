import 'package:geocoding/geocoding.dart';

Future<String> getAddressHelper(double lat, double lng) async {
  try {
    List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
    if (placemarks.isNotEmpty) {
      Placemark place = placemarks[0];
      return "${place.street}, ${place.locality}";
    }
  } catch (e) {
    return "Lokasi tidak diketahui ($lat, $lng)";
  }
  return "Lokasi tidak diketahui";
}
