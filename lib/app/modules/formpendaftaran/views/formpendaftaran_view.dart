import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/formpendaftaran_controller.dart';

class FormpendaftaranView extends GetView<FormpendaftaranController> {
  const FormpendaftaranView({super.key});
  @override
  Widget build(BuildContext context) {
    final FormpendaftaranController controller = Get.put(FormpendaftaranController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('FormpendaftaranView'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(
              () => TextField(
                onChanged: (value) {
                controller.name.value  = value;
                controller.validateName(name: value);
                },
                decoration: InputDecoration(
                  labelText: 'Nama Lengkap',
                  errorText: controller.nameError.value.isNotEmpty 
                  ? controller.nameError.value : null,
                ),
              ),
            ),
            SizedBox(height: 20),
            // jenis kelamin
            Obx(
              () => DropdownButtonFormField<String>(
                value: controller.gender.value.isEmpty ? null : controller.gender.value,
                hint: Text('Pilih Jenis Kelamin'),
                items: ['laki-laki','perempuan']
                     .map((gender) => DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                     ))
                     .toList(),
                        onChanged: (value) {
                        controller.gender.value = value ?? '';
                        controller.validateGender(gender: value);
                      },
                      decoration: InputDecoration(
                        labelText: 'jenis Kelamin',
                        errorText: controller.genderError.value.isNotEmpty
                        ? controller.genderError.value : null,
                      ),
                  ) 
                ),
                SizedBox(height: 20),
               // tanggal lahir
                Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        title: Text(
                          controller.dateOfBirth.value == null
                              ? 'Pilih Tanggal Lahir'
                              : DateFormat('dd-MM-yyyy').format(controller.dateOfBirth.value!),
                        ),
                        trailing: const Icon(Icons.calendar_today),
                        onTap: () async {
                          final selectedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (selectedDate != null) {
                            controller.dateOfBirth.value = selectedDate;
                            controller.validateDateOfBirth(TanggalLahir: selectedDate);
                          }
                        },
                      ),
                      if (controller.dateOfBirthError.value.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Text(
                            controller.dateOfBirthError.value,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                //nomor hp
                Obx(
                () => TextField(
                  onChanged: (value) {
                  controller.phone.value = value;
                  controller.validateName(name: value);
                  },
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Nomor Telepon',
                    errorText: controller.phoneError.value.isNotEmpty 
                    ? controller.phoneError.value : null,
                  ),
                ),
              ),
              SizedBox(height: 20),
              //tombol submit
              ElevatedButton(
                onPressed: () {
                  controller.submitForm();
                },
                 child: Text('Submit')
              )
            ],
          ),
        )
      ),
    );
  }
}
