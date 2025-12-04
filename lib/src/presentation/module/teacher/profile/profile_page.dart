import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/user_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/profile/profile_bloc.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Create bloc directly, similar to other teacher pages
  final ProfileBloc _profileBloc = ProfileBloc(
    serviceLocator(), // FetchProfileUsecase
    serviceLocator(), // ChangePasswordUsecase
  );

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  void _fetchProfile() {
    _profileBloc.fetchProfile();
  }

  @override
  void dispose() {
    _profileBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          color: Colors.cyan[50], // ← Teacher background color
          margin: EdgeInsets.fromLTRB(
            15,
            15,
            15,
            15,
          ), // ← Teacher margin pattern
          child: Stack(
            children: [
              StreamBuilder<UserEntity?>(
                stream: _profileBloc.userStream,
                builder: (context, snapshot) {
                  final user = snapshot.data;

                  return Column(
                    children: [
                      TitlePageWidget(
                        nameTitle: "My Profile",
                        sizeWidth: constraints.maxWidth,
                      ),
                      SizedBox(height: 10),

                      // Main profile card with teacher styling
                      Expanded(
                        child: Card(
                          color: Colors.white, // ← Teacher card color
                          child: Container(
                            margin: EdgeInsets.all(
                              10,
                            ), // ← Teacher margin pattern
                            child: LayoutBuilder(
                              builder: (context, cardConstraints) {
                                // Determine if we should use vertical or horizontal layout
                                final isNarrow = cardConstraints.maxWidth < 800;

                                if (isNarrow) {
                                  // Vertical layout for narrow screens
                                  return SingleChildScrollView(
                                    child: Column(
                                      children: [
                                        _buildProfileSection(
                                          user,
                                          cardConstraints,
                                        ),
                                        SizedBox(height: 30),
                                        _buildProfileDetails(
                                          user,
                                          cardConstraints,
                                        ),
                                      ],
                                    ),
                                  );
                                } else {
                                  // Horizontal layout for wide screens
                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildProfileSection(
                                        user,
                                        cardConstraints,
                                      ),

                                      // Divider
                                      Container(
                                        height: 400,
                                        width: 1,
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        color: Colors.grey[300],
                                      ),

                                      Expanded(
                                        child: _buildProfileDetails(
                                          user,
                                          cardConstraints,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),

              // Notification listener
              NotificationListenerWidget(
                notificationStream: _profileBloc.notificationStream,
                onNotificationShown: _profileBloc.clearNotification,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileSection(UserEntity? user, BoxConstraints constraints) {
    final isNarrow = constraints.maxWidth < 800;
    final sectionWidth = isNarrow ? double.infinity : 280.0;

    return Container(
      width: sectionWidth,
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final pictureSize = constraints.maxWidth < 300 ? 120.0 : 150.0;

              return Container(
                width: pictureSize,
                height: pictureSize,
                decoration: BoxDecoration(
                  color: Colors.cyan[50], // ← Teacher primary color
                  borderRadius: BorderRadius.circular(pictureSize / 2),
                  border: Border.all(
                    color: Colors.cyan[50]!, // ← Teacher primary color
                    width: 3,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular((pictureSize / 2) - 3),
                  child: Icon(
                    Icons.person,
                    size: pictureSize * 0.5,
                    color:
                        Colors.white, // ← White icon on teacher blue background
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 16),

          // Flexible user name and email
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Text(
                  user?.fullName ?? 'N/A',
                  style: AppTextStyles.title.copyWith(
                    fontSize: 18,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),
                Text(
                  user?.email ?? 'N/A',
                  style: AppTextStyles.body.copyWith(color: Colors.black54),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Flexible change password button with teacher styling
          Padding(
            padding: EdgeInsets.symmetric(horizontal: isNarrow ? 10 : 20),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () => _showChangePasswordDialog(context),
                icon: const Icon(Icons.lock, color: Colors.black87),
                label: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: const Text(
                    "Change Password",
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan[50], // ← Teacher button color
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Flexible profile details section
  Widget _buildProfileDetails(UserEntity? user, BoxConstraints constraints) {
    return Container(
      padding: EdgeInsets.only(
        left: constraints.maxWidth < 800 ? 10 : 30,
        right: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Profile Overview',
            style: AppTextStyles.title.copyWith(
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 24),

          // Flexible profile details grid
          LayoutBuilder(
            builder: (context, boxConstraints) {
              // Calculate field width based on available space
              final availableWidth = boxConstraints.maxWidth;
              double fieldWidth;

              if (availableWidth < 400) {
                // Single column for very narrow screens
                fieldWidth = availableWidth;
              } else if (availableWidth < 600) {
                // Two columns for narrow screens
                fieldWidth = (availableWidth - 24) / 2;
              } else {
                // Three columns for wide screens (but max 280px per field)
                final threeColumnWidth = (availableWidth - 48) / 3;
                fieldWidth = threeColumnWidth > 280 ? 280 : threeColumnWidth;
              }

              return Wrap(
                spacing: 24,
                runSpacing: 20,
                children: [
                  _buildProfileField(
                    'First Name',
                    user?.firstName ?? 'N/A',
                    fieldWidth,
                  ),
                  _buildProfileField(
                    'Last Name',
                    user?.lastName ?? 'N/A',
                    fieldWidth,
                  ),
                  _buildProfileField(
                    'Gender',
                    user?.gender == 0 ? 'Male' : 'Female',
                    fieldWidth,
                  ),
                  _buildProfileField(
                    'Date of Birth',
                    user?.dateOfBirth != null
                        ? DateFormatter.formatStringDateTimeVN(
                          user!.dateOfBirth!,
                        )
                        : 'N/A',
                    fieldWidth,
                  ),
                  _buildProfileField(
                    'Phone Number',
                    user?.phoneNumber ?? 'N/A',
                    fieldWidth,
                  ),
                  _buildProfileField(
                    'Address',
                    user?.address ?? 'N/A',
                    fieldWidth,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // Updated profile field with teacher styling
  Widget _buildProfileField(String label, String value, double width) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.body.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100], // ← Teacher field background color
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Text(
              value,
              style: AppTextStyles.body.copyWith(color: Colors.black87),
              maxLines: 2, // Allow 2 lines for longer content
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    bool oldPasswordVisible = false;
    bool newPasswordVisible = false;
    bool confirmPasswordVisible = false;

    // Error messages
    String? oldPasswordError;
    String? newPasswordError;
    String? confirmPasswordError;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            // Validation function
            void validateInputs() {
              setState(() {
                // Reset errors
                oldPasswordError = null;
                newPasswordError = null;
                confirmPasswordError = null;

                // Validate old password
                if (oldPasswordController.text.isEmpty) {
                  oldPasswordError = 'Current password is required';
                }

                // Validate new password
                if (newPasswordController.text.isEmpty) {
                  newPasswordError = 'New password is required';
                }

                // Validate confirm password
                if (confirmPasswordController.text.isEmpty) {
                  confirmPasswordError = 'Please confirm your new password';
                } else if (newPasswordController.text !=
                    confirmPasswordController.text) {
                  confirmPasswordError = 'Passwords do not match';
                }
              });
            }

            return AlertDialog(
              title: Text(
                'Change Password',
                style: AppTextStyles.title.copyWith(color: Colors.black87),
              ),
              content: Container(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Current Password Field
                    TextField(
                      controller: oldPasswordController,
                      obscureText: !oldPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Current Password',
                        border: OutlineInputBorder(),
                        errorText: oldPasswordError,
                        suffixIcon: IconButton(
                          icon: Icon(
                            oldPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              oldPasswordVisible = !oldPasswordVisible;
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    // New Password Field
                    TextField(
                      controller: newPasswordController,
                      obscureText: !newPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'New Password',
                        border: OutlineInputBorder(),
                        errorText: newPasswordError,
                        suffixIcon: IconButton(
                          icon: Icon(
                            newPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              newPasswordVisible = !newPasswordVisible;
                            });
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 16),

                    // Confirm Password Field
                    TextField(
                      controller: confirmPasswordController,
                      obscureText: !confirmPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Confirm New Password',
                        border: OutlineInputBorder(),
                        errorText: confirmPasswordError,
                        suffixIcon: IconButton(
                          icon: Icon(
                            confirmPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              confirmPasswordVisible = !confirmPasswordVisible;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    // Validate inputs
                    validateInputs();

                    // If there are validation errors, don't proceed
                    if (oldPasswordError != null ||
                        newPasswordError != null ||
                        confirmPasswordError != null) {
                      return;
                    }

                    // Call API using the profile bloc
                    final result = await _profileBloc.changePassword(
                      oldPasswordController.text,
                      newPasswordController.text,
                      confirmPasswordController.text,
                    );

                    // Close dialog if successful, errors are handled by NotificationListenerWidget
                    if (result.success == true) {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Password changed successfully'),
                        ),
                      );
                    }
                    // No need to handle errors here - NotificationListenerWidget will show them
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.cyan[50], // ← Teacher button color
                  ),
                  child: Text(
                    'Change Password',
                    style: TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
