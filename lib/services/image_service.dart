
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImageService {
  final ImagePicker picker = ImagePicker();

  Future<String?> pickAndSaveImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image == null) return null;

    final directory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory(
      p.join(directory.path, 'school_images'),
    );

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final extension = p.extension(image.path);

    final fileName =
        '${DateTime.now().microsecondsSinceEpoch}$extension';

    final savedFile = await File(image.path).copy(
      p.join(imageDirectory.path, fileName),
    );

    return savedFile.path;
  }
}
