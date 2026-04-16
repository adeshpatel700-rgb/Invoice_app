import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../domain/entities/business_settings_entity.dart';
import '../../domain/use_cases/settings_use_cases.dart';
import '../../routes/app_routes.dart';
import 'nav_controller.dart';

class SettingsController extends GetxController {
  SettingsController(this._settingsUseCases);

  final SettingsUseCases _settingsUseCases;
  final ImagePicker _picker = ImagePicker();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController gstinController = TextEditingController();
  final TextEditingController currencyController = TextEditingController();
  final TextEditingController taxPercentController = TextEditingController();
  final TextEditingController paymentTermsController = TextEditingController();
  final TextEditingController bankDetailsController = TextEditingController();

  final RxString logoPath = ''.obs;
  final RxBool isLoading = true.obs;
  final RxBool isSaving = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSettings();
  }

  @override
  void onReady() {
    super.onReady();
    Get.find<NavController>().syncWithRoute(AppRoutes.settings);
  }

  Future<void> loadSettings() async {
    try {
      isLoading.value = true;
      final BusinessSettingsEntity settings = await _settingsUseCases
          .getSettings();
      businessNameController.text = settings.businessName;
      taglineController.text = settings.tagline;
      addressController.text = settings.address;
      phoneController.text = settings.phone;
      emailController.text = settings.email;
      gstinController.text = settings.gstin;
      currencyController.text = settings.defaultCurrency;
      taxPercentController.text = settings.defaultTaxPercent.toStringAsFixed(0);
      paymentTermsController.text = settings.defaultPaymentTerms;
      bankDetailsController.text = settings.bankDetails;
      logoPath.value = settings.logoPath;
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickLogo() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      logoPath.value = image.path;
    }
  }

  Future<void> saveSettings() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      isSaving.value = true;
      final BusinessSettingsEntity settings = BusinessSettingsEntity(
        businessName: businessNameController.text.trim(),
        tagline: taglineController.text.trim(),
        logoPath: logoPath.value,
        address: addressController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        gstin: gstinController.text.trim(),
        defaultCurrency: currencyController.text.trim(),
        defaultTaxPercent:
            double.tryParse(taxPercentController.text.trim()) ?? 0,
        defaultPaymentTerms: paymentTermsController.text.trim(),
        bankDetails: bankDetailsController.text.trim(),
      );
      await _settingsUseCases.saveSettings(settings);
      Get.snackbar('Saved', 'Settings updated successfully');
    } catch (error) {
      Get.snackbar('Error', error.toString());
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    businessNameController.dispose();
    taglineController.dispose();
    addressController.dispose();
    phoneController.dispose();
    emailController.dispose();
    gstinController.dispose();
    currencyController.dispose();
    taxPercentController.dispose();
    paymentTermsController.dispose();
    bankDetailsController.dispose();
    super.onClose();
  }
}
