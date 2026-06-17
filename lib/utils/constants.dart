import 'dart:ui';

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const primary = Color(0xFF4A3FD4);
  static const primaryLight = Color(0xFFEEECFB);
  static const primaryDark = Color(0xFF3D2FA0);

  static const background = Color(0xFFEEEEF4);
  static const avatarBg = Color(0xFFD6D3F5);
  static const fieldBg = Color(0xFFF2F2F8);
  static const fieldChip = Color(0xFFE2E2EE);

  static const textDark = Color(0xFF1A1A2E);
  static const textMuted = Color(0xFF8888AA);
  static const textBody = Color(0xFF2D2D2D);

  static const historyBg = Color(0xFFF5F5F5);
  static const takenGreen = Color(0xFF4CAF50);
  static const missedRed = Color(0xFFEF5350);
  static const pendingOrange = Color(0xFFFF9800);
  static const textSecondary = Color(0xFF555555);

  static const iconMuted = Color(0xFF9999BB);

  static const editPrimary = Color(0xFF5B4FCF);
}



class AppStrings {
  AppStrings._();
  static const historyTitle = 'History';
  static const noRecord = 'No record found';
  static const tabAll = 'All';
  static const tabTaken = 'Taken';
  static const tabMissed = 'Missed';
  static const statusTaken = 'Taken';
  static const statusMissed = 'Missed';
  static const statusPending = 'Pending';

  static const welcomeTitle = 'Welcome Back';
  static const welcomeSubtitle = 'Login to continue your health journey';
  static const loginButton = 'Login';
  static const noAccount = "Don't have an account? ";

  static const signupTitle = 'Create Account';
  static const signupSubtitle = 'Start managing your medicines';
  static const signUpButton = 'Sign Up';
  static const hasAccount = 'Already have an account? ';
  static const nameRequired = 'Name is required';

  static const emailHint = 'Email';
  static const passwordHint = 'Password';
  static const nameHint = 'Name';
  static const login = 'Login';
  static const signUp = 'Sign Up';

  static const homeTitle = 'Patient Medicines';
  static const noMedicines = 'No medicines added';

  static const profileTitle = 'Profile';
  static const editProfile = 'Edit Profile';
  static const notifications = 'Notifications';
  static const logout = 'Logout';
  static const logoutTitle = 'Logout';
  static const logoutMsg = 'Are you sure you want to logout?';
  static const defaultName = 'User';

  static const addMedicineTitle = 'Add Medicine';
  static const save = 'Save';
  static const backToMeds = 'Back to Medicines';
  static const timeLabel = 'Time';

  static const editMedicineTitle = 'Edit Medicine';
  static const update = 'Update';
  static const deleteMedicine = 'Delete Medicine';
  static const deleteTitle = 'Delete Medicine';
  static const deleteMsg = 'Are you sure you want to delete this medicine?';
  static const deleteConfirm = 'Delete';
  static const selectTime = 'Select Time';
  static const timeRequired = 'Please select a time';

  static const phoneHint = '03001234567';
  static const patientHint = 'Patient Full Name';
  static const ageHint = 'Enter Age';
  static const medicineHint = 'Enter Medicine Name';

  static const yes = 'Yes';
  static const no = 'No';
  static const cancel = 'Cancel';
}

class AppDimens {
  AppDimens._();

  static const radiusSm = 8.0;
  static const radiusMd = 14.0;
  static const radiusLg = 24.0;
  static const radiusFab = 30.0;

  static const iconSm = 20.0;
  static const iconMd = 22.0;
  static const iconLg = 26.0;
  static const iconXl = 36.0;

  static const buttonHeight = 54.0;
  static const buttonHeightSm = 52.0;

  static const avatarRadius = 52.0;
  static const avatarIconSize = 80.0;
  static const avatarIconRadius = 24.0;

  static const paddingHorizScreen = 24.0;
  static const paddingVertScreen = 40.0;
  static const paddingCard = 32.0;
}

class AppButtonStyles {
  AppButtonStyles._();

  static ButtonStyle primaryFull = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimens.radiusFab),
    ),
  );

  static ButtonStyle primarySquare = ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryDark,
    foregroundColor: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimens.radiusMd),
    ),
  );

  static ButtonStyle dangerOutlined = OutlinedButton.styleFrom(
    foregroundColor: Colors.red,
    backgroundColor: Colors.white,
    side: const BorderSide(color: Colors.red, width: 1.2),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppDimens.radiusMd),
    ),
  );
}

class AppTextStyles {
  AppTextStyles._();

  static const screenTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    letterSpacing: -0.3,
  );

  static const cardTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.textDark,
    letterSpacing: -0.3,
  );

  static const sectionTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const subtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textMuted,
    fontWeight: FontWeight.w400,
  );

  static const body = TextStyle(fontSize: 16, color: AppColors.textDark);

  static const bodyMuted = TextStyle(fontSize: 14, color: AppColors.textMuted);

  static const buttonLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: Colors.white,
  );

  static const appBarTitle = TextStyle(
    color: Colors.white,
    fontSize: 26,
    fontWeight: FontWeight.bold,
  );

  static const initials = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.bold,
    color: AppColors.primary,
  );

  static const fieldText = TextStyle(fontSize: 15, color: AppColors.textBody);

  static const errorText = TextStyle(color: Colors.red, fontSize: 12);
}



class AppDecorations {
  AppDecorations._();

  static BoxDecoration card = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(AppDimens.radiusLg),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha:  0.08),
        blurRadius: 30,
        offset: const Offset(0, 10),
      ),
    ],
  );

  static BoxDecoration cardSubtle = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(AppDimens.radiusLg),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha:  0.06),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration iconBadge = BoxDecoration(
    color: AppColors.primaryLight,
    borderRadius: BorderRadius.circular(AppDimens.avatarIconRadius),
  );

  static BoxDecoration fieldContainer = BoxDecoration(
    color: AppColors.fieldBg,
    borderRadius: BorderRadius.circular(AppDimens.radiusMd),
  );

  static BoxDecoration timeChip = BoxDecoration(
    color: AppColors.fieldChip,
    borderRadius: BorderRadius.circular(AppDimens.radiusSm),
  );

  static BoxDecoration headerAvatar = BoxDecoration(
    color: Colors.white.withOpacity(0.25),
    shape: BoxShape.circle,
  );
}