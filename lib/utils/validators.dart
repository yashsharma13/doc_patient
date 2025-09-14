class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    final nameRegex = RegExp(r'^[a-zA-Z ]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'Name should only contain letters';
    }
    return null;
  }

  static String? validateRequired(String label, String? value) {
    if (value == null || value.isEmpty) {
      return '$label is required';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'At least one uppercase letter required';
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return 'At least one lowercase letter required';
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'At least one number required';
    }

    if (!RegExp(r'[!@#\$&*~%^()_+=\-]').hasMatch(value)) {
      return 'At least one special character required';
    }

    return null; // ✅ All good
  }
}
