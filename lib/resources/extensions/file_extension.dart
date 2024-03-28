import 'dart:io';

extension FileExtensions on File {
  bool isImage() {
    // List of supported image file extensions
    final List<String> supportedExtensions = [
      'jpg',
      'jpeg',
      'png',
      'gif',
      'webp',
      'bmp',
      'wbmp',
    ];

    // Get the file extension
    String extension = this.path.split('.').last.toLowerCase();

    // Check if the file extension is in the list of supported extensions
    return supportedExtensions.contains(extension);
  }
}
