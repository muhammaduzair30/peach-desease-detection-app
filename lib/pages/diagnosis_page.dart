// import 'dart:io';

// import 'package:flutter/material.dart';

// import 'package:peachdetectionapp/utils/app_color.dart';
// import 'package:peachdetectionapp/utils/size_config.dart';

// class DiagnosisPage extends StatelessWidget {
//    final File imageFile;
//   const DiagnosisPage({super.key,required this.imageFile});

//   @override
//   Widget build(BuildContext context) {
//     MySize().init(context);
//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(title: Text('Diagnosis',
//         style: TextStyle(fontWeight: FontWeight.bold,color: primaryTextColor),),backgroundColor: Colors.transparent,
//         centerTitle: true,
//       ),
//       body: SizedBox(
//         width: double.infinity,
//         child: Padding(
//           padding: EdgeInsets.all(MySize.size20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:peachdetectionapp/model/responseModel.dart';
// import 'package:peachdetectionapp/repos/viewmodel.dart';
// import 'package:peachdetectionapp/utils/app_color.dart';
// import 'package:peachdetectionapp/utils/size_config.dart';

// class DiagnosisPage extends ConsumerStatefulWidget {
//   final File imageFile;

//   const DiagnosisPage({super.key, required this.imageFile});

//   @override
//   ConsumerState<DiagnosisPage> createState() => _DiagnosisPageState();
// }

// class _DiagnosisPageState extends ConsumerState<DiagnosisPage> {

//    @override
//   void initState() {
//     super.initState();
//     Future.microtask(() async {
//       _loadData();
//     });
//   }

//   Future<void> _loadData() async {
//     await ref.read(detectionProviderProvider.notifier).detectImage(widget.imageFile);
//   }

//   @override
//   Widget build(BuildContext context) {
//     MySize().init(context);
//     final state = ref.watch(detectionProviderProvider);

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       appBar: AppBar(
//         title: Text('Diagnosis',
//           style: TextStyle(fontWeight: FontWeight.bold, color: primaryTextColor),
//         ),
//         backgroundColor: Colors.transparent,
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: () => ref.read(detectionProviderProvider.notifier)
//               .detectImage(widget.imageFile),
//           ),
//         ],
//       ),
//       body: state.when(
//         loading: () => Center(child: CircularProgressIndicator()),
//         error: (error, stack) => Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text('Error: $error'),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () => ref.read(detectionProviderProvider.notifier)
//                   .detectImage(widget.imageFile),
//                 child: const Text('Retry'),
//               ),
//             ],
//           ),
//         ),
//         data: (response) => SingleChildScrollView(
//   padding: EdgeInsets.all(MySize.size20),
//   child: Column(
//     children: [
//       Image.memory(
//         base64Decode(response.imageBase64),
//         fit: BoxFit.contain,
//       ),
//       SizedBox(height: MySize.size20),

//       response.detections.isEmpty
//           ? Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(MySize.size16),
//                 child: Column(
//                   children: [
//                     Icon(Icons.info_outline, size: 48, color: Colors.orange),
//                     SizedBox(height: MySize.size10),
//                     Text(
//                       "No diseases were detected in the image.",
//                       style: TextStyle(
//                         fontSize: MySize.size16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                     SizedBox(height: MySize.size10),
//                     Text(
//                       "Please ensure the image is clear and shows the affected area properly. Try again with a different image if needed.",
//                       style: TextStyle(
//                         fontSize: MySize.size14,
//                         color: Colors.black54,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//             )
//           : Card(
//               elevation: 4,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(MySize.size16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Diagnosis Results',
//                       style: TextStyle(
//                         fontSize: MySize.size20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: MySize.size10),
//                     ...response.detections.map((detection) => ListTile(

//                           leading: Icon(Icons.medical_services),
//                           title: Text(detection.className),
//                           subtitle: Text(
//                               'Confidence: ${(detection.confidence * 100).toStringAsFixed(2)}%'),
//                           trailing: Text(
//                             '${(detection.confidence * 100).toStringAsFixed(2)}%',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: detection.confidence > 0.7
//                                   ? Colors.green
//                                   : Colors.orange,
//                             ),
//                           ),

//                         )

//                         ),
//                   ],
//                 ),
//               ),
//             ),
//     ],
//   ),
// ),

//       ),
//     );
//   }
// Future<File> _getAnnotatedImage(String base64Image) async {
//   try {
//     print("Decoding base64 image...");
//     final imageBytes = base64Decode(base64Image);
//     print("Base64 decoded successfully. Bytes length: ${imageBytes.length}");

//     final tempDir = await getTemporaryDirectory(); // CRITICAL LINE
//     print("Temporary directory: ${tempDir.path}");

//     final filePath = '${tempDir.path}/annotated_${DateTime.now().millisecondsSinceEpoch}.jpg';
//     final file = File(filePath);

//     await file.writeAsBytes(imageBytes);
//     print("File saved successfully!");
//     return file;
//   } catch (e, stack) {
//     print("Error in _getAnnotatedImage: $e");
//     print("StackTrace: $stack");
//     rethrow;
//   }
// }

// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:peachdetectionapp/model/responseModel.dart';
import 'package:peachdetectionapp/repos/viewmodel.dart';
import 'package:peachdetectionapp/utils/app_color.dart';
import 'package:peachdetectionapp/utils/size_config.dart';

class DiagnosisPage extends ConsumerStatefulWidget {
  final File imageFile;

  const DiagnosisPage({super.key, required this.imageFile});

  @override
  ConsumerState<DiagnosisPage> createState() => _DiagnosisPageState();
}

class _DiagnosisPageState extends ConsumerState<DiagnosisPage> {
  bool isUrdu = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      _loadData();
    });
  }

  Future<void> _loadData() async {
    await ref
        .read(detectionProviderProvider.notifier)
        .detectImage(widget.imageFile);
  }

  @override
  Widget build(BuildContext context) {
    MySize().init(context);
    final state = ref.watch(detectionProviderProvider);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          isUrdu ? 'تشخیص' : 'Diagnosis',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryTextColor,
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.language, color: primaryTextColor),
            onPressed: () => setState(() => isUrdu = !isUrdu),
            tooltip: isUrdu ? 'Switch to English' : 'اردو میں تبدیل کریں',
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref
                .read(detectionProviderProvider.notifier)
                .detectImage(widget.imageFile),
          ),
        ],
      ),
      body: state.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $error'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => ref
                    .read(detectionProviderProvider.notifier)
                    .detectImage(widget.imageFile),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (response) => SingleChildScrollView(
          padding: EdgeInsets.all(MySize.size20),
          child: Column(
            children: [
              Image.memory(
                base64Decode(response.imageBase64),
                fit: BoxFit.contain,
              ),
              SizedBox(height: MySize.size20),
              response.detections.isEmpty
                  ? _buildInfoCard()
                  : Column(
                      children: [
                        _buildDiagnosisResults(response),
                        SizedBox(height: MySize.size20),
                        // ...response.detections.map((detection) {
                        //   final details = _getDiseaseDetails(detection.className);
                        //   return _buildDiseaseDetails(details);
                        // }),
                        ...response.detections
                            .map(
                              (d) => d.className.toLowerCase(),
                            ) // get disease names
                            .toSet() // remove duplicates
                            .map((uniqueClassName) {
                              final details = _getDiseaseDetails(
                                uniqueClassName,
                              );
                              return _buildDiseaseDetails(details);
                            })
                            .toList(),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(MySize.size16),
        child: Column(
          children: [
            Icon(Icons.info_outline, size: 48, color: Colors.orange),
            SizedBox(height: MySize.size10),
            Text(
              "No diseases were detected in the image.",
              style: TextStyle(
                fontSize: MySize.size16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: MySize.size10),
            Text(
              "Please ensure the image is clear and shows the affected area properly. Try again with a different image if needed.",
              style: TextStyle(fontSize: MySize.size14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiagnosisResults(response) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(MySize.size16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isUrdu ? 'تشخیص کے نتائج' : 'Diagnosis Results',
              style: TextStyle(
                fontSize: MySize.size20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: MySize.size10),
            ...response.detections.map(
              (detection) => ListTile(
                leading: Icon(Icons.local_hospital),
                title: Text(detection.className),
                subtitle: Text(
                  'Confidence: ${(detection.confidence * 100).toStringAsFixed(2)}%',
                ),
                trailing: Icon(
                  detection.confidence > 0.7
                      ? Icons.check_circle
                      : Icons.warning_amber,
                  color: detection.confidence > 0.7
                      ? Colors.green
                      : Colors.orange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiseaseDetails(Map<String, String> details) {
    String content = isUrdu ? details['urdu'] ?? '' : details['eng'] ?? '';
    Map<String, String> parsed = _parseDiseaseSections(content);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(MySize.size12),
        child: Column(
          children: [
            _buildExpandableSection(
              isUrdu ? "علامات" : "Symptoms",
              parsed['symptoms'] ?? "",
              Icons.warning_amber_rounded,
              Colors.orangeAccent,
            ),
            _buildExpandableSection(
              isUrdu ? "علاج" : "Treatment",
              parsed['treatment'] ?? "",
              Icons.medical_services_rounded,
              Colors.redAccent,
            ),
            _buildExpandableSection(
              isUrdu ? "تجویز کردہ اسپرے" : "Recommended Sprays",
              parsed['sprays'] ?? "",
              Icons.science_rounded,
              Colors.blueAccent,
            ),
            _buildExpandableSection(
              isUrdu ? "علاقہ" : "Common Region",
              parsed['region'] ?? "",
              Icons.location_on_rounded,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Map<String, String> _parseDiseaseSections(String content) {
    final sectionRegex = RegExp(
      r'##[^\n]+\n(?:.*\n?)*?(?=(##|$))',
      multiLine: true,
    );
    final result = <String, String>{};

    for (final match in sectionRegex.allMatches(content)) {
      String section = match.group(0)!.trim();
      if (section.contains('Symptoms') || section.contains('علامات')) {
        result['symptoms'] = section.replaceAll(RegExp(r'##[^\n]+'), '').trim();
      } else if (section.contains('Treatment') || section.contains('علاج')) {
        result['treatment'] = section
            .replaceAll(RegExp(r'##[^\n]+'), '')
            .trim();
      } else if (section.contains('Sprays') || section.contains('اسپرے')) {
        result['sprays'] = section.replaceAll(RegExp(r'##[^\n]+'), '').trim();
      } else if (section.contains('Region') || section.contains('علاقہ')) {
        result['region'] = section.replaceAll(RegExp(r'##[^\n]+'), '').trim();
      }
    }

    return result;
  }

  Widget _buildExpandableSection(
    String title,
    String content,
    IconData icon,
    Color iconColor,
  ) {
    return ExpansionTile(
      leading: Icon(icon, color: iconColor),
      title: Text(title, style: _sectionTitleStyle()),
      children: [
        Padding(
          padding: _tilePadding(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: content.trim().split(RegExp(r'\n+')).map((line) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("🔹 ", style: TextStyle(fontSize: MySize.size14)),
                    Expanded(
                      child: Text(line.trim(), style: _sectionContentStyle()),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  TextStyle _sectionTitleStyle() => TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: MySize.size18,
    color: primaryTextColor,
  );

  TextStyle _sectionContentStyle() =>
      TextStyle(fontSize: MySize.size14, color: Colors.black87);

  EdgeInsets _tilePadding() =>
      EdgeInsets.symmetric(horizontal: MySize.size12, vertical: MySize.size4);
  Map<String, String> _getDiseaseDetails(String className) { 
    switch (className.toLowerCase()) {
      case "brown rot":
      case "fruit rot":
        return {
          'eng': '''## Symptoms
 Flowers dry up and turn brown
 Sticky gum comes out from twigs
 Soft brown spots appear on fruits
 A gray-brown mold grows on infected fruits
## Treatment
 Cut and throw away infected flowers, fruits, and branches
 Trim trees properly to let air pass through
 Pick up any fruits that fall to the ground
 Remove old, dried-up fruits hanging on the tree
##🧴 Recommended Sprays
 Thiophanate-methyl
 Propiconazole
 Difenoconazole
##📍 Common Region
Khyber Pakhtunkhwa: Chitral, Swat, Shangla, Buner, Dir''',
          'urdu': '''## علامات
 پھول سوکھ جاتے ہیں اور بھورے ہو جاتے ہیں
 شاخوں سے گاڑھی رطوبت نکلتی ہے
 پھلوں پر نرم بھورے دھبے بنتے ہیں
 متاثرہ پھلوں پر سرمئی-بھورا پھپھوندی اُگتی ہے
## علاج
 متاثرہ پھول، پھل اور شاخیں کاٹ کر پھینک دیں
 درختوں کی مناسب کانٹ چھانٹ کریں تاکہ ہوا گزر سکے
 گرے ہوئے پھل اٹھا لیں
 درختوں پر لٹکے ہوئے سوکھے پھل ہٹا دیں
## تجویز کردہ اسپرے
 تھیوفینیٹ-میتھائل
 پروپیکونازول
 ڈائیفینوکونازول
## علاقہ
خیبر پختونخواہ: چترال، سوات، شانگلہ، بونیر، دیر''',
        };

      case "powdery mildew":
      case "white powder disease":
        return {
          'eng': '''##🦠 Symptoms
 White powder appears on leaves, buds, and fruits
 Leaves may curl or twist
 Fruits lose shine and look dull
## Treatment
 Remove infected parts of the plant
 Keep enough space between trees for fresh air
 Don't splash water on leaves while watering
## Recommended Sprays
 Sulfur spray
 Copper-based spray
 Dithane M-45
## Common Region
Punjab regions''',
          'urdu': '''##🦠 علامات
 پتوں، کلیوں اور پھلوں پر سفید پاؤڈر آجاتا ہے
 پتے مڑ سکتے ہیں یا بل کھا سکتے ہیں
 پھلوں کی چمک ختم ہو جاتی ہے
## علاج
 متاثرہ حصے کو ہٹا دیں
 درختوں کے درمیان ہوا کا گزر یقینی بنائیں
 پانی دیتے وقت پتوں پر چھینٹے نہ ماریں
## تجویز کردہ اسپرے
 سلفر اسپرے
 تانبے پر مبنی اسپرے
 ڈائتھین M-45
## علاقہ
پنجاب کے علاقے''',
        };

      case "shot hole disease":
      case "leaf hole disease":
        return {
          'eng': '''## Symptoms
 Leaves get dark spots which fall out and make holes
 Fruits may get brown or purple spots
 Sticky gum may come out from buds or branches
## Treatment
 Spray Bordeaux mixture before rainy season
 Cut and remove infected branches
 Don't water plants from above (no overhead watering)
## Recommended Sprays
 Bordeaux mixture
 Copper sprays
## Common Region
Peach areas of Khyber Pakhtunkhwa''',
          'urdu': '''## علامات
 پتوں پر کالے دھبے بنتے ہیں جو گر کر سوراخ بناتے ہیں
 پھلوں پر بھورے یا جامنی دھبے بن سکتے ہیں
 کلیوں یا شاخوں سے چپچپا مادہ نکل سکتا ہے
## علاج
 بارش کے موسم سے پہلے بورڈو مکسچر کا چھڑکاؤ کریں
 متاثرہ شاخوں کو کاٹ کر ہٹا دیں
 اوپر سے پانی نہ ڈالیں
## تجویز کردہ اسپرے
 بورڈو مکسچر
 تانبے والے اسپرے
## علاقہ
خیبر پختونخواہ کے آڑو کے علاقے''',
        };

      case "healthy":
      case "no disease":
        return {
          'eng': '''## Symptoms
 Green, shiny leaves
 Clean, smooth, and healthy fruits
 No signs of spots, bugs, or damage
## Treatment
 Give proper water and fertilizer
 Trim branches on time
 Keep the area around trees clean
 Use protective spray to prevent disease
## Recommended Sprays
• Use general protective sprays (sulfur or copper-based)
## Common Region
In clean, well-managed orchards''',
          'urdu': '''## علامات
 سبز اور چمکدار پتے
 صاف، ہموار اور صحت مند پھل
 دھبے، کیڑے یا نقصان کی کوئی علامت نہیں
## علاج
 مناسب پانی اور کھاد دیں
 وقت پر شاخوں کی تراش خراش کریں
 درختوں کے آس پاس کا علاقہ صاف رکھیں
 بیماری سے بچاؤ کے لیے حفاظتی اسپرے کریں
## تجویز کردہ اسپرے
 عمومی حفاظتی اسپرے استعمال کریں (سلفر یا تانبے والے)
## علاقہ
صاف اور اچھی طرح سے دیکھ بھال کیے گئے باغات''',
        };

      default:
        return {
          'eng':
              '''## Symptoms\nNo data\n## Treatment\nNo data\n## Recommended Sprays\nNo data\n## Common Region\nUnknown''',
          'urdu':
              '''## علامات\nکوئی معلومات نہیں\n## علاج\nکوئی معلومات نہیں\n## تجویز کردہ اسپرے\nکوئی معلومات نہیں\n# علاقہ\nنامعلوم''',
        };
    }
  }
}

Map<String, String> _getDiseaseDetails(String className) {
  switch (className.toLowerCase()) {
    case "brown rot":
    case "fruit rot":
      return {
        'eng': '''## Symptoms
• Flowers dry up and turn brown
• Sticky gum comes out from twigs
• Soft brown spots appear on fruits
• A gray-brown mold grows on infected fruits
## Treatment
• Cut and throw away infected flowers, fruits, and branches
• Trim trees properly to let air pass through
• Pick up any fruits that fall to the ground
• Remove old, dried-up fruits hanging on the tree
## Recommended Sprays
• Thiophanate-methyl
• Propiconazole
• Difenoconazole
## Common Region
Khyber Pakhtunkhwa: Chitral, Swat, Shangla, Buner, Dir''',
        'urdu': '''## علامات
• پھول سوکھ جاتے ہیں اور بھورے ہو جاتے ہیں
• شاخوں سے گاڑھی رطوبت نکلتی ہے
• پھلوں پر نرم بھورے دھبے بنتے ہیں
• متاثرہ پھلوں پر سرمئی-بھورا پھپھوندی اُگتی ہے
## علاج
• متاثرہ پھول، پھل اور شاخیں کاٹ کر پھینک دیں
• درختوں کی مناسب کانٹ چھانٹ کریں تاکہ ہوا گزر سکے
• گرے ہوئے پھل اٹھا لیں
• درختوں پر لٹکے ہوئے سوکھے پھل ہٹا دیں
## تجویز کردہ اسپرے
• تھیوفینیٹ-میتھائل
• پروپیکونازول
• ڈائیفینوکونازول
## علاقہ
خیبر پختونخواہ: چترال، سوات، شانگلہ، بونیر، دیر''',
      };

    case "powdery mildew":
    case "white powder disease":
      return {
        'eng': '''## Symptoms
• White powder appears on leaves, buds, and fruits
• Leaves may curl or twist
• Fruits lose shine and look dull
## Treatment
• Remove infected parts of the plant
• Keep enough space between trees for fresh air
• Don't splash water on leaves while watering
## Recommended Sprays
• Sulfur spray
• Copper-based spray
• Dithane M-45
## Common Region
Punjab regions''',
        'urdu': '''## علامات
• پتوں، کلیوں اور پھلوں پر سفید پاؤڈر آجاتا ہے
• پتے مڑ سکتے ہیں یا بل کھا سکتے ہیں
• پھلوں کی چمک ختم ہو جاتی ہے
## علاج
• متاثرہ حصے کو ہٹا دیں
• درختوں کے درمیان ہوا کا گزر یقینی بنائیں
• پانی دیتے وقت پتوں پر چھینٹے نہ ماریں
## تجویز کردہ اسپرے
• سلفر اسپرے
• تانبے پر مبنی اسپرے
• ڈائتھین M-45
## علاقہ
پنجاب کے علاقے''',
      };

    case "shot hole disease":
    case "leaf hole disease":
      return {
        'eng': '''## Symptoms
• Leaves get dark spots which fall out and make holes
• Fruits may get brown or purple spots
• Sticky gum may come out from buds or branches
## Treatment
• Spray Bordeaux mixture before rainy season
• Cut and remove infected branches
• Don't water plants from above (no overhead watering)
## Recommended Sprays
• Bordeaux mixture
• Copper sprays
## Common Region
Peach areas of Khyber Pakhtunkhwa''',
        'urdu': '''## علامات
• پتوں پر کالے دھبے بنتے ہیں جو گر کر سوراخ بناتے ہیں
• پھلوں پر بھورے یا جامنی دھبے بن سکتے ہیں
• کلیوں یا شاخوں سے چپچپا مادہ نکل سکتا ہے
## علاج
• بارش کے موسم سے پہلے بورڈو مکسچر کا چھڑکاؤ کریں
• متاثرہ شاخوں کو کاٹ کر ہٹا دیں
• اوپر سے پانی نہ ڈالیں
## تجویز کردہ اسپرے
• بورڈو مکسچر
• تانبے والے اسپرے
## علاقہ
خیبر پختونخواہ کے آڑو کے علاقے''',
      };

    case "healthy":
    case "no disease":
      return {
        'eng': '''## Symptoms
• Green, shiny leaves
• Clean, smooth, and healthy fruits
• No signs of spots, bugs, or damage
## Treatment
• Give proper water and fertilizer
• Trim branches on time
• Keep the area around trees clean
• Use protective spray to prevent disease
## Recommended Sprays
• Use general protective sprays (sulfur or copper-based)
## Common Region
In clean, well-managed orchards''',
        'urdu': '''## علامات
• سبز اور چمکدار پتے
• صاف، ہموار اور صحت مند پھل
• دھبے، کیڑے یا نقصان کی کوئی علامت نہیں
## علاج
• مناسب پانی اور کھاد دیں
• وقت پر شاخوں کی تراش خراش کریں
• درختوں کے آس پاس کا علاقہ صاف رکھیں
• بیماری سے بچاؤ کے لیے حفاظتی اسپرے کریں
## تجویز کردہ اسپرے
• عمومی حفاظتی اسپرے استعمال کریں (سلفر یا تانبے والے)
## علاقہ
صاف اور اچھی طرح سے دیکھ بھال کیے گئے باغات''',
      };

    default:
      return {
        'eng':
            '''## Symptoms\nNo data\n## Treatment\nNo data\n## Recommended Sprays\nNo data\n## Common Region\nUnknown''',
        'urdu':
            '''## علامات\nکوئی معلومات نہیں\n## علاج\nکوئی معلومات نہیں\n## تجویز کردہ اسپرے\nکوئی معلومات نہیں\n# علاقہ\nنامعلوم''',
      };
  }
}
