import 'dart:io';
import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:highlight/resources/basic_export.dart';

class HelperFuctions {
  static int getRandomInt(int from, to) {
    var random = Random();
    int lowerBound = 1;
    int upperBound = 3;
    int ri = lowerBound + random.nextInt(upperBound - lowerBound);
    return ri;
  }

  static String getFileName(File file) {
    return file.path.split('/').last;
  }

  static bool isValidCardNumber(String value) {
    // Remove any non-digit characters from the input
    String cleanNumber = value.replaceAll(RegExp(r'\D'), '');

    // Check if the cleaned number matches the format of a typical card number
    return RegExp(r'^[0-9]{16}$').hasMatch(cleanNumber);
  }

  static bool isValidCvc(String value) {
    // Remove any non-digit characters from the input
    String cleanNumber = value.replaceAll(RegExp(r'\D'), '');

    // Check if the cleaned number matches the format of a typical card number
    return RegExp(r'^[0-9]{3}$').hasMatch(cleanNumber);
  }

  static String getFormattedDate(DateTime date) {
    G.Log(date);
    String formattedDate = DateFormat('MM/dd/yyyy').format(date);
    return formattedDate;
  }

  static String getFormattedExpiryDate(DateTime date) {
    G.Log(date);
    String formattedDate = DateFormat('MM/yyyy').format(date);
    return formattedDate;
  }

  static String getFormattedDate2(DateTime date) {
    String formattedDate = DateFormat.yMMMMd().format(date);
    return formattedDate;
  }

  static String getformattedTime(TimeOfDay time) {
    final now = DateTime.now();
    final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    final formatter = DateFormat.jm(); // Formats the time in 12-hour format
    return formatter.format(dateTime);
  }

  static String getDayName(DateTime date) {
    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[date.weekday - 1];
  }

  static Future<DateTime?> selectDate(
    BuildContext context, {
    int? startYear,
    int? initialYear,
    DateTime? lastDate,
    DateTime? initialDate,
    bool restrictPastDates = false, // Added parameter to restrict past dates
  }) async {
    DateTime? selectedDate;

    // Set the first date to the current date if restricting past dates
    DateTime firstDate = restrictPastDates ? DateTime.now() : DateTime(startYear ?? 1900);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? DateTime(initialYear ?? DateTime.now().year),
      firstDate: firstDate,
      lastDate: lastDate ?? DateTime.now().add(const Duration(days: 365 * 10)), // Default to 10 years from now
    );

    if (picked != null) {
      selectedDate = picked;
    }

    return selectedDate;
  }

  static Future<TimeOfDay?> selectTime(BuildContext context, TimeOfDay selectedTime) async {
    final TimeOfDay? picked = await showTimePicker(context: context, initialTime: selectedTime);
    if (picked != null && picked != selectedTime) {
      selectedTime = picked;
    }
    return selectedTime;
  }

  static Future<File?> pickImage({File? file}) async {
// Pick an image.
    FilePickerResult? image = await FilePicker.platform.pickFiles(
      // source: ImageSource.gallery
      type: FileType.image,
      allowMultiple: false,
    );
    if (image != null) {
      file = File(image.files.single.path!);
    }
    return file;
  }

//   static Future<List<File?>> pickImages() async {
// // Pick an image.
//     FilePickerResult? image = await FilePicker.platform.pickFiles(
//       // source: ImageSource.gallery
//       type: FileType.image,
//       allowMultiple: true,
//     );
//     List<File?> file = [];

//     if (image != null && image.files.isNotEmpty) {
//       for (var img in image.files) {
//         file.add(File(img.path!));
//       }
//       // file = File(image.files.single.path!);
//     }
//     return file;
//   }

  static Future<List<File?>> pickImages({bool fromCamera = false}) async {
    List<File?> files = [];
    final picker = ImagePicker();

    if (fromCamera) {
      final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        files.add(File(pickedFile.path));
      }
    } else {
      final List<XFile>? pickedFiles = await picker.pickMultiImage();

      if (pickedFiles != null && pickedFiles.isNotEmpty) {
        for (var file in pickedFiles) {
          files.add(File(file.path));
        }
      }
    }

    return files;
  }

  static Future<File?> pickSingleImage({bool fromCamera = false}) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: fromCamera ? ImageSource.camera : ImageSource.gallery,
    );

    return pickedFile != null ? File(pickedFile.path) : null;
  }

  static Future<File?> pickFile() async {
    // Pick an image.
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowMultiple: false,
      allowedExtensions: ['pdf'],
    );
    File? file;
    if (result != null) {
      file = File(result.files.single.path!);
    }
    return file;
  }

  static String formatCardNumber(String cardNumber) {
    // Remove any non-digit characters from the card number
    String cleanNumber = cardNumber.replaceAll(RegExp(r'\D'), '');

    // Split the clean number into groups of 4 digits
    List<String> groups = [];
    for (int i = 0; i < cleanNumber.length; i += 4) {
      groups.add(cleanNumber.substring(i, i + 4));
    }

    // Join the groups with spaces and mask the first 12 digits with asterisks
    String maskedNumber = '**** **** **** ${groups.last}';

    return maskedNumber;
  }

  static String formatPrice(price) {
    NumberFormat formatter = NumberFormat.currency(locale: 'en_US', symbol: '\$');
    // Format the price
    String formattedPrice = formatter.format(price);
    return formattedPrice;
  }
}
