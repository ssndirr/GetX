import 'package:get/get.dart';
import 'package:belajargetx/app/data/models/alquran.dart';
import 'package:belajargetx/app/services/alquran_servis.dart';

class AlquranController extends GetxController {
  final AlquranServis _alquranServis = Get.put(AlquranServis());

  RxList<Alquran> listSurah = <Alquran>[].obs;
  RxBool isLoading = true.obs;
  RxString errorMessage = ''.obs;

  // getter biar di View tetap bisa pakai "controller.alquran"
  List<Alquran> get alquran => listSurah;

  @override
  void onInit() {
    super.onInit();
    fetchAlquran();
  }

  void fetchAlquran() async {
    try {
      isLoading(true);
      errorMessage('');

      final response = await _alquranServis.fetchAlquran();

      if (response.statusCode == 200) {
        var data = (response.body as List)
            .map((surahJson) => Alquran.fromJson(surahJson))
            .toList();
        listSurah.assignAll(data);
      } else {
        errorMessage('Error: ${response.statusText}');
      }
    } catch (e) {
      errorMessage('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}
