import 'dart:io';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:tflite_flutter_helper/tflite_flutter_helper.dart';
import 'package:image/image.dart' as img;

class ModelService {
  late Interpreter _interpreter;

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('assets/model/art_model.tflite');
  }

  List<double> runModelOnImage(File imageFile) {

    img.Image? image = img.decodeImage(imageFile.readAsBytesSync());
    if (image == null) throw Exception("Cannot decode image");


    img.Image resizedImage = img.copyResize(image, width: 224, height: 224);


    var input = List.generate(1, (_) => List.generate(224, (i) => List.generate(224, (j) => List.generate(3, (k) => resizedImage.getPixel(j, i) & 0xFF / 255.0)))));


    var output = List.filled(1 * N, 0.0).reshape([1, N]);

    _interpreter.run(input, output);

    return List<double>.from(output[0]);
  }
}
