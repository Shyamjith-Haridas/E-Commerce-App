class ValidatorHelper {
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validatePincode(String? pincode) {
    if (pincode == null || pincode.isEmpty) {
      return 'Pincode is required';
    }

    if (pincode.length < 6) {
      return 'Pincode must be 6 digits';
    }
    return null;
  }
}
