import 'package:easy_localization/easy_localization.dart';

mixin AppValidations {

  static String? email(String? value) {
    RegExp regExp = RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
    if (value!.isEmpty) {
      return tr("empty");
    } else if (!regExp.hasMatch(value.trim())) {
      return 'EX: example@mail.com';
    } else {
      return null;
    }
  }

  static String? empty(String? value) {
    if (value == null || value.isEmpty) {
      return tr("empty");
    } else if (RegExp(r'\s{2,}').hasMatch(value.replaceAll(RegExp(r'\s+'), ' ').trim())) {
      return tr("VNameAvoidSpace");
    } else {
      return null;
    }
  }

  static String? any(dynamic value, {String? message}) {
    if (value == null) {
      return message ?? tr("empty");
    }
    if (value is String && value.trim().isEmpty) {
      return message ?? tr("empty");
    }
    return null;
  }

  static String? city(String? value) {
    if (value!.isEmpty) {
      return tr("VCity");
    } else {
      return null;
    }
  }

  static String? usernameOrEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return tr("empty");
    }

    final trimmedValue = value.trim();

    if (trimmedValue.contains('@')) {
      RegExp emailRegExp = RegExp(r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
      if (!emailRegExp.hasMatch(trimmedValue)) {
        return 'EX: example@mail.com';
      }
    } else {
      RegExp usernameRegExp = RegExp(r'^[a-zA-Z0-9_]{3,}$');
      if (!usernameRegExp.hasMatch(trimmedValue)) {
        return tr("VUsername");
      }
    }
    return null;
  }

  static String? name(String? value) {
    final regex = RegExp(r'^[a-zA-Z\s]+$');
    if (value!.isEmpty) {
      return tr("empty");
    } else if (value.length < 3) {
      return tr("VName");
    } else if (RegExp(r'\s{2,}').hasMatch(value.replaceAll(RegExp(r'\s+'), ' ').trim())) {
      return tr("VNameAvoidSpace");
    } else if (!regex.hasMatch(value)) {
      return tr("enterNameLikePassport");
    } else {
      return null;
    }
  }

  static String? phone(String? value) {
    final RegExp regex = RegExp(r'^[0-9]+$');
    if (value!.isEmpty) {
      return tr("empty");
    } else if (value.length < 8 || value.length > 10) {
      return tr("VPhoneLength");
    } else if (!regex.hasMatch(value)) {
      return tr("VPhone");
    } else {
      return null;
    }
  }

  static String? password(String? value) {
    final RegExp regExp = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~])\S{8,}$');
    if (value == null || value.isEmpty) {
      return tr("empty");
    }

    if (!regExp.hasMatch(value)) {
      return tr("password requirements not met");
    } else {
      return null;
    }
  }

  static String? validateNewPassword(String? newPassword, String? oldPassword) {
    String? basicValidation = password(newPassword);
    if (basicValidation != null) {
      return basicValidation;
    }

    if (oldPassword != null && oldPassword.isNotEmpty && newPassword == oldPassword) {
      return tr("new password cannot be same as old");
    }
    return null;
  }

  static String? code(String? value) {
    if (value!.isEmpty) {
      return tr("empty");
    } else if (value.length < 4) {
      return tr("invalidCode");
    } else {
      return null;
    }
  }

  static String? nationality(String? value) {
    if (value!.isEmpty) {
      return tr("VNationality");
    } else {
      return null;
    }
  }

  static String? birthday(String? value) {
    if (value!.isEmpty) {
      return tr("VBirthdate");
    } else {
      return null;
    }
  }

  static String? gender(int? value) {
    if (value == null || value == -1) {
      return tr("VGender");
    } else {
      return null;
    }
  }

  static String? confirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword!.isEmpty) {
      return tr("empty");
    } else if (password != confirmPassword) {
      return tr("passwordDoesNotMatch");
    } else {
      return null;
    }
  }

  /// Shift Request Validations
  static String? shiftType(String? value) {
    if (value == null || value.isEmpty) {
      return tr("Please select a shift type");
    } else {
      return null;
    }
  }

  static String? approver(String? value) {
    if (value == null || value.isEmpty) {
      return tr("Please select an approver");
    } else {
      return null;
    }
  }

  static String? dateRange(String? fromDate, String? toDate) {
    if (fromDate == null || fromDate.isEmpty) {
      return tr("Please select from date");
    }
    if (toDate == null || toDate.isEmpty) {
      return tr("Please select to date");
    }

    try {
      final from = DateTime.parse(fromDate);
      final to = DateTime.parse(toDate);

      if (to.isBefore(from)) {
        return tr("To date must be after from date");
      }

      final difference = to.difference(from).inDays;
      if (difference > 30) {
        return tr("Date range cannot exceed 30 days");
      }
    } catch (e) {
      return tr("Invalid date format");
    }

    return null;
  }

  static String? reason(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? tr("Please provide a reason");
    } else if (value.trim().length < 3) {
      return tr("Reason must be at least 3 characters");
    } else if (value.trim().length > 500) {
      return tr("Reason cannot exceed 500 characters");
    } else {
      return null;
    }
  }
}