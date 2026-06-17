class AppValidator {
  
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 3) {
      return 'Name must be at least 3 characters';
    }
    if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value.trim())) {
      return 'Name must contain only letters';
    }
    return null;
  }

  
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  
  static String? validatePassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    if (!RegExp(r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*?&]{6,}$')
        .hasMatch(value)) {
      return 'Password must contain letters and numbers';
    }
    return null;
  }

  
  static String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Age is required';
    }
    final age = int.tryParse(value.trim());
    if (age == null) {
      return 'Enter a valid age';
    }
    if (age < 1 || age > 120) {
      return 'Age must be between 1 and 120';
    }
    return null;
  }

  
 static String? validatePhoneNumber(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Phone number is required';
  }

  final cleaned = value.trim().replaceAll(RegExp(r'[\s\-]'), '');

  // Pakistani formats: 03XXXXXXXXX (11 digits) or +923XXXXXXXXX (13 with +92)
  final localFormat = RegExp(r'^03[0-9]{9}$');
  final intlFormat  = RegExp(r'^\+923[0-9]{9}$');

  if (!localFormat.hasMatch(cleaned) && !intlFormat.hasMatch(cleaned)) {
    return 'Enter a valid Pakistani phone number (e.g. 03001234567)';
  }

  return null;
}

  
  static String? validateMedicineName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Medicine name is required';
    }
    if (value.trim().length < 2) {
      return 'Medicine name must be at least 2 characters';
    }
    return null;
  }
}