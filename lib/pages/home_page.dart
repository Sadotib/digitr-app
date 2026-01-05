import 'package:digitr/pages/info_screen.dart';
import 'package:digitr/utils/common/tflite_model_data.dart';
import 'package:digitr/utils/helper/helper.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:digitr/utils/theme/iconbutton_theme.dart';
import 'package:digitr/utils/theme/theme.dart';
import 'dart:io';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'package:digitr/widgets/image_card.dart';
import 'package:digitr/utils/api/api_call.dart';
import 'package:digitr/utils/helper/number_result.dart';
import 'package:digitr/utils/helper/crop_image.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<StatefulWidget> createState() {
    return HomePageState();
  }
}

class HomePageState extends State<HomePage> {
  File? filePath;
  int label = 0;
  // double conf = 0.0;
  bool isLoading = false;

  pickImageGallery() async {
    final ImagePicker picker = ImagePicker();
    // Pick an image.
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return;

    final File? cropped = await cropImage(image);
    if (cropped == null) return;

    // var imageMap = File(image.path);

    setState(() {
      filePath = cropped;
      imageFile = cropped;
    });
    // classifyImage(image.path);
    print(image.path);

    // imageFile = imageMap;
  }

  pickImageCamera() async {
    final ImagePicker picker = ImagePicker();
    // Pick an image.
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image == null) return;

    // var imageMap = File(image.path);

    final File? cropped = await cropImage(image);
    if (cropped == null) return;

    setState(() {
      filePath = cropped;
      imageFile = cropped;
    });

    // imageFile = imageMap;

    print("hello" + image.path);
  }

  void _clearCard() {
    setState(() {
      filePath = null;
      label = 0;
    });
  }

  Future<dynamic> _openInfo() {
    return showModalBottomSheet(
      context: context,
      builder: (ctx) => InfoScreen(),
      isScrollControlled: false,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      showDragHandle: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    // bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.05,
        title: GradientText(
          "DigitR",

          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w200,
            fontFamily: 'MyFont',
          ),

          colors:
              HelperFunction.isDark(context)
                  ? [
                    Color(0xFF1F4BEA),
                    Color.fromRGBO(81, 112, 224, 1),
                    Color.fromARGB(255, 255, 255, 255),
                  ]
                  : [
                    Color(0xFF1F4BEA),
                    Color.fromRGBO(81, 112, 224, 1),
                    Color.fromARGB(255, 0, 0, 0),
                  ],
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       _goToPage(0);
        //     },
        //     icon: Icon(Icons.home),
        //     color:
        //         HelperFunction.isDark(context) && _currentIndex == 0
        //             ? Color(0xFF1F4BEA)
        //             : Colors.white,
        //   ),
        // ],
        actions: [
          IconButton(
            onPressed: _openInfo,

            // Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => SettingsPage()),
            // );
            icon: Icon(
              Icons.info,
              size: 30,
              color:
                  HelperFunction.isDark(context) ? Colors.white : Colors.black,
            ),
            // color: HelperFunction.isDark(context) ? Colors.white : Colors.black,

            // ? Color(0xFF1F4BEA)
            // : Color(0xFF1F4BEA),
          ),
        ],
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor:
              HelperFunction.isDark(context)
                  ? Colors.black
                  : Colors.white, // Now this will actually work
          statusBarIconBrightness:
              HelperFunction.isDark(context)
                  ? Brightness.light
                  : Brightness.dark,
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 12),
              ImageCard(filePath: filePath),
              const SizedBox(height: 8),
              _uploadButtons(),
              const SizedBox(height: 8),
              if (filePath != null) _clearButton(),
              if (filePath != null && label != 0) _predictionBox(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _uploadButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: MediaQuery.of(context).size.width * 0.05),
        Container(
          width: MediaQuery.of(context).size.width * 0.13,
          height: MediaQuery.of(context).size.height * 0.06,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: HelperFunction.isDark(context) ? Colors.white : Colors.black,
          ),
          child: IconButtonTheme(
            // data:
            //     HelperFunction.isDark(context)
            //         ? AppTheme.darkTheme.filledButtonTheme
            //         : AppTheme.lightTheme.filledButtonTheme,
            data:
                HelperFunction.isDark(context)
                    ? AppIconButtonTheme.darkIconButtonTheme
                    : AppIconButtonTheme.lightIconButtonTheme,

            child: IconButton(
              icon: Icon(Icons.camera_alt),
              onPressed: () {
                setState(() {
                  filePath = null;
                  label = 0;
                });
                pickImageCamera();
              },
            ),
          ),
        ),
        SizedBox(width: MediaQuery.of(context).size.width * 0.03),
        Container(
          width: MediaQuery.of(context).size.width * 0.13,
          height: MediaQuery.of(context).size.height * 0.06,

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            border: Border.all(width: 2),
            color: HelperFunction.isDark(context) ? Colors.white : Colors.black,
          ),
          child: IconButtonTheme(
            // data:
            //     HelperFunction.isDark(context)
            //         ? AppTheme.darkTheme.filledButtonTheme
            //         : AppTheme.lightTheme.filledButtonTheme,
            data:
                HelperFunction.isDark(context)
                    ? AppIconButtonTheme.darkIconButtonTheme
                    : AppIconButtonTheme.lightIconButtonTheme,

            child: IconButton(
              icon: Icon(Icons.add_photo_alternate_rounded),
              onPressed: () {
                setState(() {
                  filePath = null;
                  label = 0;
                });
                pickImageGallery();
              },
            ),
          ),
        ),
        SizedBox(width: MediaQuery.of(context).size.width * 0.03),
        if (filePath != null)
          Container(
            width: MediaQuery.of(context).size.width * 0.58,

            height: MediaQuery.of(context).size.height * 0.06,
            child: FilledButtonTheme(
              data:
                  HelperFunction.isDark(context)
                      ? AppTheme.darkTheme.filledButtonTheme
                      : AppTheme.lightTheme.filledButtonTheme,
              child: FilledButton(
                onPressed: () async {
                  // try {
                  //   await predictBird(imageFile);
                  //   setState(() {
                  //     label = BirdResult().prediction;
                  //     conf = BirdResult().confidence;
                  //   });
                  // } catch (e) {
                  //   print("Prediction error: $e");
                  // }

                  setState(() {
                    isLoading = true;
                  });
                  try {
                    await predictBird(imageFile);
                    setState(() {
                      label = BirdResult().prediction;
                    });
                  } catch (e) {
                    print("Prediction error: $e");
                  } finally {
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
                child: const Text("Detect"),
              ),
            ),
          ),
      ],
    );
  }

  Widget _clearButton() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.06,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(width: 2),
        color: Color(0xFFFFFFFF),
      ),
      child: IconButtonTheme(
        data:
            HelperFunction.isDark(context)
                ? AppIconButtonTheme.darkIconButtonTheme
                : AppIconButtonTheme.lightIconButtonTheme,

        child: IconButton(
          icon: Icon(Icons.close_sharp),
          onPressed: () {
            _clearCard();
          },
        ),
      ),
    );
  }

  Widget _predictionBox() {
    return Container(
      width: MediaQuery.of(context).size.width * 0.9,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color:
            HelperFunction.isDark(context)
                ? Colors.grey[900]
                : Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueAccent, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Prediction: $label",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            "How we arrive at this prediction:",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 4),
          Text(
            "The network follows a classic architecture pattern: Feature Extraction (Convolutional Layers) followed by Classification (Dense Layers).",
          ),
          SizedBox(height: 4),
          Text(
            "1) Input: Grayscale Images (28 x 28 pixels).ReLU: Activation function.",
          ),
          Text(
            "2) Conv Layer 1: Detects low-level features (edges, curves) using 32 filters.",
          ),
          Text("3) ReLU: Activation function to add non-linearity."),
          Text(
            "4) Conv Layer 2: Detects high-level features (shapes, loops) using 64 filters.",
          ),
          Text("5) ReLU: Activation function."),
          Text("6) Flatten: Converts the 3D feature maps into a 1D vector."),
          Text(
            "7) Dense Layer 1: A standard fully connected hidden layer with 128 neurons.",
          ),
          Text(
            "8) Dense Layer 2 (Output): A fully connected layer with 10 neurons (for digits 0-9).",
          ),
          Text("9) Softmax: Converts scores into probabilities."),
          SizedBox(height: 4),
          Table(
            children: [
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Layer",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Input Shape",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Params Shape",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Output Shape",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Notes",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              //input
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Input"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,1,28,28)"),
                  ),
                  Padding(padding: const EdgeInsets.all(8.0), child: Text("-")),
                  Padding(padding: const EdgeInsets.all(8.0), child: Text("-")),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Grayscale Image"),
                  ),
                ],
              ),

              //conv1
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Conv1"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,1,28,28)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(32,1,3,3)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,32,26,26)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("32 Filters"),
                  ),
                ],
              ),

              //conv2
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Conv2"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,32,26,26)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(64,32,3,3)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,64,24,24)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("64 Filters"),
                  ),
                ],
              ),

              //flatten
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Flatten"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,64,24,24)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("-"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(B,36864)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("-"),
                  ),
                ],
              ),
            
              //dense1
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Dense1"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(36864,B)*"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("128,36864)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(128,B)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("*Transposed for Dense"),
                  ),
                ],
              ),
            
              //dense2
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Dense2"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(128,B)*"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(10,128)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(10,B)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Output Logits"),
                  ),
                ],
              ),
            
              //softmax
              TableRow(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Softmax"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(10,B)*"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("-"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("(10,B)"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text("Probabilities"),
                  ),
                ],
              ),
            
            
            ],
          ),
        ],
      ),
    );
  }
}
