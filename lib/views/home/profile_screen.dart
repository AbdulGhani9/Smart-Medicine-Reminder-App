import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';
import 'package:smart_medicine_reminder/utils/widgets/profile/profile_header.dart';
import 'package:smart_medicine_reminder/utils/widgets/profile/profile_menu_item.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authController = Get.find<AuthController>();
  final _picker = ImagePicker();

  String _userName  = '';
  String _userEmail = '';
  File?  _profileImage;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs  = await SharedPreferences.getInstance();
    final userId = _authController.currentUserId;

    final savedImagePath = prefs.getString('profileImage_$userId');

    setState(() {
      _userName  = prefs.getString('userName_$userId') ?? AppStrings.defaultName;
      _userEmail = _authController.currentUserEmail ?? '';
      if (savedImagePath != null && File(savedImagePath).existsSync()) {
        _profileImage = File(savedImagePath);
      }
    });
  }

  Future<void> _pickImage() async {
    // Gallery ya Camera choose karne ka option
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
          ],
        ),
      ),
    );

    if (source == null) return;

    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );
    if (picked == null) return;

    // SharedPreferences mein path save karo
    final prefs  = await SharedPreferences.getInstance();
    final userId = _authController.currentUserId;
    await prefs.setString('profileImage_$userId', picked.path);

    setState(() {
      _profileImage = File(picked.path);
    });
  }

  void _onLogoutTapped() {
    Get.defaultDialog(
      title:            AppStrings.logoutTitle,
      middleText:       AppStrings.logoutMsg,
      textConfirm:      AppStrings.yes,
      textCancel:       AppStrings.no,
      confirmTextColor: Colors.white,
      buttonColor:      Colors.red,
      onConfirm: () {
        Get.back();
        _authController.logout();
      },
    );
  }

  String get _initials => _userName
      .trim()
      .split(' ')
      .where((w) => w.isNotEmpty)
      .take(2)
      .map((w) => w[0].toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: Column(
        children: [
          ProfileHeader(
            userName:     _userName,
            userEmail:    _userEmail,
            initials:     _initials,
            profileImage: _profileImage,
            onTap:        _pickImage,
          ),
          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ProfileMenuItem(
                label:     'Logout',
                onTap:     _onLogoutTapped,
                showArrow: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}