import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:tflite_flutter_helper/tflite_flutter_helper.dart';
import 'package:image/image.dart' as img;

class ArtStyleClassifier {
  late Interpreter _interpreter;

  Future<void> loadModel() async {
    _interpreter = await Interpreter.fromAsset('models/art_style_model.tflite');
    print("TFLite model loaded successfully");
  }

  Future<List<double>> predict(img.Image image) async {
    // resize و normalize تصویر
    img.Image resized = img.copyResize(image, width: 224, height: 224);

    List<List<List<double>>> input = List.generate(224, (y) =>
      List.generate(224, (x) {
        var pixel = resized.getPixel(x, y);
        return [
          (img.getRed(pixel) / 255.0),
          (img.getGreen(pixel) / 255.0),
          (img.getBlue(pixel) / 255.0)
        ];
      })
    );

    var output = List.filled(1 * 4, 0).reshape([1, 4]);
    _interpreter.run([input], output);

    return List<double>.from(output[0]);
  }
}
