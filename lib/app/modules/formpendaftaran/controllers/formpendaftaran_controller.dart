import 'package:belajargetx/app/modules/formpendaftaran/views/results_screen_view.dart';
import 'package:get/get.dart';

class FormpendaftaranController extends GetxController {
  //TODO: Implement For
  
  RxString name = ''.obs;
  RxString gender = ''.obs;
  Rxn<DateTime> dateOfBirth = Rxn<DateTime>();
  RxString phone = ''.obs;

  //variable untuk error validasi
  RxString nameError = ''.obs;
  RxString genderError = ''.obs;
  RxString dateOfBirthError = ''.obs;
  RxString phoneError = ''.obs;

  //fungsi validasi name
  void validateName({required String name}) {
    if (name.length < 3) {
      nameError.value = 'Nama Minimal 3 karakter';
    } else {
      nameError.value = '';
    }
  }

  //fungsi validasi gender
  void validateGender({required String? gender}) {
    if (gender == null || gender.isEmpty) {
      genderError.value = 'Pilih Jenis kelamin';
    } else {
      genderError.value = '';
      
    }
  }

  // fungsi validasi tanggal
  void validateDateOfBirth({required DateTime? TanggalLahir}) {
    if (TanggalLahir == null) {
      dateOfBirthError.value = 'Pilih Tanggal Lahir';
    } else {
      final now = DateTime.now();
      final age = now.year - TanggalLahir.year;
      if (age < 2) {
        dateOfBirthError.value = 'Umur harus diatas 2 tahun';
    }else {
      dateOfBirthError.value = '';
    }
    }
  }

  //fungsi validasi notelpon
  void validatePhone({required String phone}) {
    if (!GetUtils.isPhoneNumber(phone)) {
      phoneError.value = 'Nomor Telepon tidak valid';
    } else {
      phoneError.value = '';
    }
  }

  //logika submit
  void submitForm() {
    validateName(name: name.value);
    validateGender(gender: gender.value);
    validateDateOfBirth(TanggalLahir: dateOfBirth.value);
    validatePhone(phone: phone.value);

    if (nameError.value.isEmpty && genderError.value.isEmpty && dateOfBirthError.value.isEmpty && phoneError.value.isEmpty) {
      Get.to(
        () => ResultsScreenView(
          name: name.value,
          gender: gender.value,
          dateOfBirth: dateOfBirth.value!,
          phone: phone.value,
        ),
      );
    } else {
      
    }
  } 

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

}

