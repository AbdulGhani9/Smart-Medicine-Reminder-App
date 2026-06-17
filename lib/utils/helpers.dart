import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';
import 'package:smart_medicine_reminder/utils/validators.dart';
import 'package:smart_medicine_reminder/views/auth/signup_screen.dart';



class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;

  const AppTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: const TextStyle(
        fontSize: 15,
        color: Color(0xFF1A1A2E),
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          color: Color(0xFF9999BB),
          fontSize: 15,
        ),
        filled: true,
        fillColor: const Color(0xFFF2F2F8),
        prefixIcon: Icon(
          prefixIcon,
          color: const Color(0xFF9999BB),
          size: 20,
        ),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF4A3FD4),
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),
      ),
    );
  }
}



class MedicineCard extends StatelessWidget {
   final dynamic med;
    final String status;
  final int? historyId;
   final String formattedTime;
   final VoidCallback onMarkTaken;
   final VoidCallback onDelete;
   final VoidCallback onTap;

  const MedicineCard({
    required this.med,
    required this.status,
    required this.historyId,
    required this.formattedTime,
    required this.onMarkTaken,
    required this.onDelete,
    required this.onTap,
  });

  Color get _statusBgColor {
    switch (status) {
      case 'TAKEN':
        return const Color(0xFFD6F5E3);
      case 'MISSED':
        return const Color(0xFFFFDEDE);
      default:
        return const Color(0xFFFFEDD5);
    }
  }

  Color get _statusTextColor {
    switch (status) {
      case 'TAKEN':
        return const Color(0xFF27AE60);
      case 'MISSED':
        return const Color(0xFFE53935);
      default:
        return const Color(0xFFE67E22);
    }
  }

  String get _statusLabel {
    switch (status) {
      case 'TAKEN':
        return 'Taken';
      case 'MISSED':
        return 'Missed';
      default:
        return 'Pending';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.fromLTRB(16, 16, 12, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 20,
                  color: Color(0xFF4A3FD4),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    med.patientName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                ),
                
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: _statusBgColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _statusLabel,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _statusTextColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            
            Text(
              'CNIC: ${med.cnic}  |  Age: ${med.age}',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF8888AA),
              ),
            ),

            const SizedBox(height: 10),

            
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        med.medicineName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1A1A2E),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        formattedTime,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF555577),
                        ),
                      ),
                    ],
                  ),
                ),
                
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    child: const Icon(
                      Icons.delete_outline_rounded,
                      color: Color(0xFF9999BB),
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),

            
            if (status == 'PENDING') ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: historyId != null ? onMarkTaken : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A3FD4),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Mark as Taken',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


 Widget buildField({
    required TextEditingController ctrl,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? formatters,
  }) {
    return TextFormField(
      controller: ctrl,
      validator: validator,
      keyboardType: keyboardType,
      inputFormatters: formatters,
      style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A2E)),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF9999BB), fontSize: 15),
        filled: true,
        fillColor: const Color(0xFFF2F2F8),
        prefixIcon: Icon(icon, color: const Color(0xFF9999BB), size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF4A3FD4), width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      ),
    );
  }





class LoginCard extends StatelessWidget {
  const LoginCard({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.passwordVisible,
    required this.onTogglePassword,
    required this.onLogin,
    required this.authController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool passwordVisible;
  final VoidCallback onTogglePassword;
  final VoidCallback onLogin;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIconBadge(),
            const SizedBox(height: 24),
            const _HeaderText(),
            const SizedBox(height: 32),
            AppTextField(
              controller: emailController,
              hintText: AppStrings.emailHint,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: AppValidator.validateEmail,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: passwordController,
              hintText: AppStrings.passwordHint,
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: !passwordVisible,
              validator: AppValidator.validatePassword,
              suffixIcon: _PasswordToggleIcon(
                isVisible: passwordVisible,
                onTap: onTogglePassword,
              ),
            ),
            const SizedBox(height: 28),
            LoginButton(
              authController: authController,
              onPressed: onLogin,
            ),
            const SizedBox(height: 20),
            SignUpLink(),
          ],
        ),
      ),
    );
  }
}


class _HeaderText extends StatelessWidget {
  const _HeaderText();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          AppStrings.welcomeTitle,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          AppStrings.welcomeSubtitle,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}



class _PasswordToggleIcon extends StatelessWidget {
  const _PasswordToggleIcon({
    required this.isVisible,
    required this.onTap,
  });

  final bool isVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        color: AppColors.iconMuted,
        size: 20,
      ),
      onPressed: onTap,
    );
  }
}



class LoginButton extends StatelessWidget {
  const LoginButton({
    required this.authController,
    required this.onPressed,
  });

  final AuthController authController;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 54,
      child: authController.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                AppStrings.loginButton,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
    ));
  }
}

class SignUpLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => const SignupScreen()),
      child: RichText(
        text: const TextSpan(
          text: AppStrings.noAccount,
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
          ),
          children: [
            TextSpan(
              text: AppStrings.signUp,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




class AppIconBadge extends StatelessWidget {
  const AppIconBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Center(
        child: FaIcon(
          FontAwesomeIcons.pills,
          size: 36,
          color: AppColors.primary,
        ),
      ),
    );
  }
}



class LoginLink extends StatelessWidget {
  const LoginLink();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.back(),
      child: RichText(
        text: TextSpan(
          text: AppStrings.hasAccount,
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
          ),
          children: [
            TextSpan(
              text: AppStrings.login,
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}




class PasswordToggleIcon extends StatelessWidget {
  const PasswordToggleIcon({
    required this.isVisible,
    required this.onTap,
  });

  final bool isVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        isVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        color: AppColors.iconMuted,
        size: 20,
      ),
      onPressed: onTap,
    );
  }
}




class SignUpButton extends StatelessWidget {
  const SignUpButton({
    required this.authController,
    required this.onPressed,
  });

  final AuthController authController;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
      width: double.infinity,
      height: 54,
      child: authController.isLoading.value
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                AppStrings.signUpButton,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ),
    ));
  }
}


class SignupCard extends StatelessWidget {
  const SignupCard({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.passwordVisible,
    required this.onTogglePassword,
    required this.onSignUp,
    required this.authController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool passwordVisible;
  final VoidCallback onTogglePassword;
  final VoidCallback onSignUp;
  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIconBadge(),
            const SizedBox(height: 24),
            const _HeaderText(),
            const SizedBox(height: 32),
            AppTextField(
              controller: nameController,
              hintText: AppStrings.nameHint,
              prefixIcon: Icons.person_outline_rounded,
              keyboardType: TextInputType.name,
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? AppStrings.nameRequired
                  : null,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: emailController,
              hintText: AppStrings.emailHint,
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: AppValidator.validateEmail,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: passwordController,
              hintText: AppStrings.passwordHint,
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: !passwordVisible,
              validator: AppValidator.validatePassword,
              suffixIcon: _PasswordToggleIcon(
                isVisible: passwordVisible,
                onTap: onTogglePassword,
              ),
            ),
            const SizedBox(height: 28),
            SignUpButton(
              authController: authController,
              onPressed: onSignUp,
            ),
            const SizedBox(height: 20),
            const LoginLink(),
          ],
        ),
      ),
    );
  }
}


class HomeHeader extends StatelessWidget {
  const HomeHeader({required this.onRefresh});

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 24,
        right: 24,
        bottom: 28,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(
            child: Text(
              AppStrings.addMedicineTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
          ),
          GestureDetector(
            onTap: onRefresh,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha:  0.25),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}




class EmptyState extends StatelessWidget {
  const EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.medication_outlined, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            AppStrings.noMedicines,
            style: TextStyle(fontSize: 16, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}



class ProfileCard extends StatelessWidget {
  const ProfileCard({
    required this.userName,
    required this.userEmail,
    required this.imagePath,
    required this.initials,
    required this.notificationsEnabled,
    required this.onPickImage,
    required this.onToggleNotifications,
    required this.onLogout,
  });

  final String userName;
  final String userEmail;
  final String? imagePath;
  final String initials;
  final bool notificationsEnabled;
  final VoidCallback onPickImage;
  final ValueChanged<bool> onToggleNotifications;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          AvatarSection(
            imagePath: imagePath,
            initials: initials,
            onTap: onPickImage,
          ),
          const SizedBox(height: 16),
          UserInfo(userName: userName, userEmail: userEmail),
          const SizedBox(height: 28),
          _divider(),
          ProfileMenuItem(
            icon: Icons.edit_outlined,
            label: AppStrings.editProfile,
            onTap: () {},
          ),
          _divider(),
          NotificationsRow(
            enabled: notificationsEnabled,
            onChanged: onToggleNotifications,
          ),
          _divider(),
          ProfileMenuItem(
            icon: Icons.logout_outlined,
            label: AppStrings.logout,
            labelColor: AppColors.primary,
            iconColor: AppColors.primary,
            fontWeight: FontWeight.bold,
            onTap: onLogout,
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(color: Colors.grey.shade200, height: 1);
}



class AvatarSection extends StatelessWidget {
  const AvatarSection({
    required this.imagePath,
    required this.initials,
    required this.onTap,
  });

  final String? imagePath;
  final String initials;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 52,
        backgroundColor: AppColors.avatarBg,
        backgroundImage: imagePath != null ? FileImage(File(imagePath!)) : null,
        child: imagePath == null
            ? Text(
                initials,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              )
            : null,
      ),
    );
  }
}



class UserInfo extends StatelessWidget {
  const UserInfo({required this.userName, required this.userEmail});

  final String userName;
  final String userEmail;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          userName,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          userEmail,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
        ),
      ],
    );
  }
}



class NotificationsRow extends StatelessWidget {
  const NotificationsRow({required this.enabled, required this.onChanged});

  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_outlined,
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              AppStrings.notifications,
              style: TextStyle(fontSize: 16, color: AppColors.textDark),
            ),
          ),
          Switch(
            value: enabled,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: AppColors.primary,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }
}


class ProfileMenuItem extends StatelessWidget {
  const ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor = AppColors.primary,
    this.labelColor = AppColors.textDark,
    this.fontWeight = FontWeight.normal,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color iconColor;
  final Color labelColor;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(width: 14),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: labelColor,
                fontWeight: fontWeight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



class AddMedicineHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 20,
        right: 20,
        bottom: 28,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: const Icon(Icons.arrow_back, color: Colors.white, size: 24),
          ),
          const Spacer(),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:  0.25),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              color: Colors.white,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}




class FormCard extends StatelessWidget {
  const FormCard({
    required this.formKey,
    required this.cnicController,
    required this.patientNameController,
    required this.ageController,
    required this.medicineNameController,
    required this.selectedTime,
    required this.onIncrementHour,
    required this.onDecrementHour,
    required this.onPickTime,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController cnicController;
  final TextEditingController patientNameController;
  final TextEditingController ageController;
  final TextEditingController medicineNameController;
  final TimeOfDay selectedTime;
  final VoidCallback onIncrementHour;
  final VoidCallback onDecrementHour;
  final VoidCallback onPickTime;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      transform: Matrix4.translationValues(0, -20, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),
              const Text(
                AppStrings.signupTitle,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 24),
              buildField(
                ctrl: cnicController,
                hint: AppStrings.phoneHint,
                icon: Icons.badge_outlined,
                validator: AppValidator.validatePhoneNumber,
                keyboardType: TextInputType.number,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(13),
                ],
              ),
              const SizedBox(height: 14),
              buildField(
                ctrl: patientNameController,
                hint: AppStrings.patientHint,
                icon: Icons.person_outline_rounded,
                validator: AppValidator.validateName,
                keyboardType: TextInputType.name,
              ),
              const SizedBox(height: 14),
              buildField(
                ctrl: ageController,
                hint: AppStrings.ageHint,
                icon: Icons.swap_vert_rounded,
                validator: AppValidator.validateAge,
                keyboardType: TextInputType.number,
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
              ),
              const SizedBox(height: 14),
              buildField(
                ctrl: medicineNameController,
                hint: AppStrings.medicineHint,
                icon: Icons.medication_outlined,
                validator: AppValidator.validateMedicineName,
              ),
              const SizedBox(height: 14),
              TimePickerRow(
                selectedTime: selectedTime,
                onIncrement: onIncrementHour,
                onDecrement: onDecrementHour,
                onTap: onPickTime,
              ),
              const SizedBox(height: 28),
              SaveButton(onPressed: onSave),
              const SizedBox(height: 16),
              BackLink(),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}




class BackLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => Get.back(),
        child: const Text(
          AppStrings.backToMeds,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textMuted,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}



class SaveButton extends StatelessWidget {
  const SaveButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          AppStrings.save,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}





class TimePickerRow extends StatelessWidget {
  const TimePickerRow({
    required this.selectedTime,
    required this.onIncrement,
    required this.onDecrement,
    required this.onTap,
  });

  final TimeOfDay selectedTime;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final timeFormatted = selectedTime.format(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.fieldBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.access_time_rounded,
              color: AppColors.iconMuted, size: 20),
          const SizedBox(width: 10),
          const Text(
            AppStrings.timeLabel,
            style: TextStyle(fontSize: 15, color: AppColors.iconMuted),
          ),
          const Spacer(),
          Column(
            children: [
              GestureDetector(
                onTap: onIncrement,
                child: const Icon(Icons.keyboard_arrow_up,
                    color: AppColors.iconMuted, size: 22),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.fieldChip,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    timeFormatted,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onDecrement,
                child: const Icon(Icons.keyboard_arrow_down,
                    color: AppColors.iconMuted, size: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }
}




class EditMedicineAppBar extends StatelessWidget implements PreferredSizeWidget {
  const EditMedicineAppBar({super.key, required this.initials});

  final String initials;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.editPrimary,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Get.back(),
      ),
      title: const Text(
        AppStrings.editMedicineTitle,
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            backgroundColor: Colors.white24,
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }
}




class MedicineFormField extends StatelessWidget {
  const MedicineFormField({
    super.key,
    required this.ctrl,
    required this.hint,
    required this.icon,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputAction  = TextInputAction.next,
    this.formatters,
  });

  final TextEditingController ctrl;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final TextInputAction inputAction;
  final List<TextInputFormatter>? formatters;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: ctrl,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: inputAction,
      inputFormatters: formatters,
      style: AppTextStyles.fieldText,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        prefixIcon: Icon(icon, color: AppColors.editPrimary, size: AppDimens.iconSm),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          borderSide: const BorderSide(color: AppColors.editPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}





class TimePickerField extends StatelessWidget {
  const TimePickerField({
    super.key,
    required this.selectedTime,
    required this.onTap,
  });

  final TimeOfDay? selectedTime;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasTime   = selectedTime != null;
    final timeLabel = hasTime
        ? selectedTime!.format(context)
        : AppStrings.selectTime;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimens.radiusMd),
              border: Border.all(
                color: hasTime ? Colors.grey.shade200 : Colors.red,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.access_time,
                  color: AppColors.editPrimary,
                  size: AppDimens.iconSm,
                ),
                const SizedBox(width: 14),
                Text(
                  timeLabel,
                  style: TextStyle(
                    fontSize: 15,
                    color: hasTime ? AppColors.textBody : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (!hasTime)
          const Padding(
            padding: EdgeInsets.only(top: 6, left: 12),
            child: Text(
              AppStrings.timeRequired,
              style: AppTextStyles.errorText,
            ),
          ),
      ],
    );
  }
}




class UpdateButton extends StatelessWidget {
  const UpdateButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.buttonHeightSm,
      child: ElevatedButton(
        onPressed: onPressed,
        style: AppButtonStyles.primarySquare,
        child: const Text(
          AppStrings.update,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}




class DeleteButton extends StatelessWidget {
  const DeleteButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.buttonHeightSm,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.delete_outline, color: Colors.red, size: AppDimens.iconSm),
        label: const Text(
          AppStrings.deleteMedicine,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        style: AppButtonStyles.dangerOutlined,
      ),
    );
  }
}


