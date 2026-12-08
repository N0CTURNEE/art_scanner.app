import 'package:image/image.dart' as img;

List<List<List<double>>> preprocessImage(img.Image image) {
  // Resize به 224x224
  img.Image resized = img.copyResize(image, width: 224, height: 224);

  List<List<List<double>>> result = List.generate(224, (y) =>
    List.generate(224, (x) {
      var pixel = resized.getPixel(x, y);
      return [
        (img.getRed(pixel) / 255.0),
        (img.getGreen(pixel) / 255.0),
        (img.getBlue(pixel) / 255.0)
      ];
    })
  );
  return result;
}
