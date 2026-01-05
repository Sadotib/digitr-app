import 'package:flutter/material.dart';
import 'package:digitr/utils/helper/helper.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:digitr/widgets/label_card.dart';
import 'package:flutter/services.dart';

class LabelImagesPage extends StatelessWidget {
  final Map<String, String> labelImageMap;

  const LabelImagesPage({super.key, required this.labelImageMap});

  void _launchURL() async {
    final url = Uri.parse('http://yann.lecun.com/exdb/mnist/');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Dataset",
          style: TextStyle(
            color: HelperFunction.isDark(context) ? Colors.white : Colors.black,
            fontSize: 40,
            fontFamily: 'MyFont',
          ),
        ),
        actions: [
          IconButton(
            onPressed: _launchURL,
            icon: Icon(Icons.open_in_new_rounded, size: 30),
          ),
        ],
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title("MNIST Dataset"),

            const SizedBox(height: 12),

            _subtitle("Context: "),
            _paragraph(
              "MNIST is a subset of a larger set available from NIST (it's copied from http://yann.lecun.com/exdb/mnist/)",
            ),

            const SizedBox(height: 12),

            // _image("assets/images/bird_sample.jpg"),
            _subtitle("Context: "),
            _paragraph(
              "The MNIST database of handwritten digits has a training set of 60,000 examples, and a test set of 10,000 examples."
              "Four files are available:",
            ),
            _bullet(
              "train-images-idx3-ubyte.gz: training set images (9912422 bytes)",
            ),
            _bullet(
              "train-labels-idx1-ubyte.gz: training set labels (28881 bytes)",
            ),
            _bullet(
              "t10k-images-idx3-ubyte.gz: test set images (1648877 bytes)",
            ),
            _bullet("t10k-labels-idx1-ubyte.gz: test set labels (4542 bytes)"),

            const SizedBox(height: 12),

            _subtitle("How to read"),
            _link(
              "See sample MNIST reader",
              "https://www.kaggle.com/code/hojjatk/read-mnist-dataset",
            ),

            const SizedBox(height: 24),

            _subtitle("Why this dataset?"),
            _bullet("Real-world Indian bird species"),
            _bullet("Good class diversity"),
            _bullet("Suitable for beginners & research"),

            const SizedBox(height: 24),

            // _image("assets/images/mnist.png"),
          ],
        ),
      ),
    );
  }
}

Widget _title(String text) {
  return Text(
    text,
    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
  );
}

Widget _subtitle(String text) {
  return Text(
    text,
    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  );
}

Widget _paragraph(String text) {
  return Text(text, style: const TextStyle(fontSize: 16, height: 1.5));
}

Widget _bullet(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [const Text("•  "), Expanded(child: Text(text, style: TextStyle(fontSize: 16)))],
    ),
  );
}

// Widget _image(String path) {
//   return Image(image: AssetImage(path));
// }

Widget _link(String text, String url) {
  return InkWell(
    onTap: () => launchUrl(Uri.parse(url)),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.blue,
        fontSize: 16,
        decoration: TextDecoration.underline,
      ),
    ),
  );
}

Widget _spacer(double height) {
  return SizedBox(height: height);
}