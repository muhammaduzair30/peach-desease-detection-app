// // ignore_for_file: deprecated_member_use
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:peachdetectionapp/pages/diagnosis_page.dart';
// import 'package:peachdetectionapp/utils/app_color.dart';
// import 'package:peachdetectionapp/utils/size_config.dart';

// import 'info_page.dart';

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   final picker = ImagePicker();
//   File? _selectedImage;

//   Future<void> _pickImage(ImageSource source) async {
//     final pickedFile = await picker.pickImage(source: source);
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = File(pickedFile.path);
//       });
//     }
//   }

//   void _navigateToInfoPage(String type) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => InfoPage(
//           title: type
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     MySize().init(context);
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         title: Text(
//           'Peach Doctor',
//           style: TextStyle(
//             color: primaryTextColor,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(MySize.size20),
//           child: Center(
//             child: Column(
//               children: [
//                 if (_selectedImage != null)
//                   Image.file(_selectedImage!, height: MySize.size300)
//                 else
//                   Image.asset('assets/peach-logo.png', height: MySize.size300),

//                 const SizedBox(height: 20),
//                 buildButton(
//                   icon: Icons.camera_alt,
//                   label: 'Take a picture',
//                   onTap: () => _pickImage(ImageSource.camera),
//                 ),
//                 const SizedBox(height: 15),
//                 buildButton(
//                   icon: Icons.image,
//                   label: "Upload from Gallery",
//                   onTap: () => _pickImage(ImageSource.gallery),
//                 ),
//                 const SizedBox(height: 30),

//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     buildMiniActionButton(
//                       icon: Icons.search,
//                       label: 'Get Diagnosis',
//                       onPressed: (){
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => DiagnosisPage(imageFile: _selectedImage!),
//                           ),
//                         );
//                       }
//                     ),
//                     buildMiniActionButton(
//                       icon: Icons.yard_rounded,
//                       label: 'Get Symptoms',
//                       onPressed: () => _navigateToInfoPage("Symptoms"),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 15),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     buildMiniActionButton(
//                       icon: Icons.medical_information,
//                       label: 'Get Medicines',
//                       onPressed: () => _navigateToInfoPage("Medicines"),
//                     ),
//                     buildMiniActionButton(
//                       icon: Icons.health_and_safety,
//                       label: 'Get Treatment',
//                       onPressed: () => _navigateToInfoPage("Treatment"),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildButton({
//     required IconData icon,
//     required String label,
//     VoidCallback? onTap,
//   }) {
//     return ElevatedButton.icon(
//       onPressed: onTap,
//       icon: Icon(icon, size: MySize.size38),
//       label: Text(label, style: TextStyle(fontSize: MySize.size20)),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: buttonOrange,
//         foregroundColor: whiteColor,
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//         elevation: 4,
//       ),
//     );
//   }

//   Widget buildMiniActionButton({
//     required IconData icon,
//     required String label,
//     VoidCallback? onPressed,
//   }) {
//     return SizedBox(
//       width: MySize.size140 + MySize.size10,
//       height: MySize.size100,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: cardBackground,
//           padding: const EdgeInsets.symmetric(vertical: 10),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//           elevation: 5,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: MySize.size48, color: iconColor),
//             const SizedBox(height: 5),
//             Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: MySize.size16,
//                 color: primaryTextColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:peachdetectionapp/pages/diagnosis_page.dart';
import 'package:peachdetectionapp/utils/app_color.dart';
import 'package:peachdetectionapp/utils/size_config.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final picker = ImagePicker();
  File? _selectedImage;
  bool _showImageError = false;

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _showImageError = false; // Clear error when new image is picked
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    MySize().init(context);
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Peach Doctor',
          style: TextStyle(
            color: primaryTextColor,
            fontWeight: FontWeight.bold,
            fontSize: MySize.size24,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: MySize.size20, vertical: MySize.size10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image preview (like your original design)
            _selectedImage != null
                ? Image.file(
                    _selectedImage!,
                    height: MySize.size300,
                    fit: BoxFit.contain,
                  )
                : Image.asset(
                    'assets/peach-logo.png',
                    height: MySize.size300,
                    fit: BoxFit.contain,
                  ),

            SizedBox(height: MySize.size30),

            // Upload & Take Photo Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildImageOption(
                  icon: Icons.camera_alt,
                  label: "Camera",
                  onTap: () => _pickImage(ImageSource.camera),
                ),
                _buildImageOption(
                  icon: Icons.photo,
                  label: "Gallery",
                  onTap: () => _pickImage(ImageSource.gallery),
                ),
              ],
            ),

            SizedBox(height: MySize.size30),

            // Diagnose Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: Icon(Icons.search, size: MySize.size26),
                label: Text(
                  "Get Diagnosis",
                  style: TextStyle(fontSize: MySize.size20, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonOrange,
                  foregroundColor: whiteColor,
                  padding: EdgeInsets.symmetric(vertical: MySize.size14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                onPressed: () {
                  if (_selectedImage == null) {
                    setState(() {
                      _showImageError = true;
                    });
                  } else {
                    setState(() {
                      _showImageError = false;
                    });
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DiagnosisPage(imageFile: _selectedImage!),
                      ),
                    );
                  }
                },
              ),
            ),

            if (_showImageError)
              Padding(
                padding: EdgeInsets.only(top: MySize.size10),
                child: Text(
                  "* Please select an image to proceed.",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: MySize.size14,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: MySize.size140,
        height: MySize.size100,
        decoration: BoxDecoration(
          color: cardBackground,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: MySize.size38, color: iconColor),
            SizedBox(height: MySize.size8),
            Text(
              label,
              style: TextStyle(
                fontSize: MySize.size16,
                fontWeight: FontWeight.w600,
                color: primaryTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
