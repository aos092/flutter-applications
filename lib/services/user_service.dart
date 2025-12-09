import 'dart:io';
import 'package:path_provider/path_provider.dart';

class UserService {

  // Get file reference
  Future<File> _getFile() async {
    final dir = await getApplicationSupportDirectory();
    final file = File("${dir.path}/sign_file.txt");

    if (!file.existsSync()) {
      file.createSync();
    }
    return file;
  }

  // Save user (append to file)
  Future<void> save(String username, String password, String department) async {
    final file = await _getFile();
    String line =
        "username_$username, password_$password, department_$department\n";
    await file.writeAsString(line, mode: FileMode.append);
  }

  // Check user exists (Sign In)
  Future<bool> checkValue(String username, String password) async {
    final file = await _getFile();
    List<String> lines = file.readAsLinesSync();

    for (String line in lines) {
      if (line.contains("username_$username") &&
          line.contains("password_$password")) {
        return true;
      }
    }
    return false;
  }

  // Reset Password
  Future<bool> resetPassword(
      String username, String oldPass, String newPass) async {
    final file = await _getFile();
    List<String> lines = file.readAsLinesSync();

    bool found = false;
    List<String> newLines = [];

    for (String line in lines) {
      if (line.contains("username_$username") &&
          line.contains("password_$oldPass")) {
        // Replace password
        String newLine = line.replaceFirst("password_$oldPass", "password_$newPass");
        newLines.add(newLine);
        found = true;
      } else {
        newLines.add(line);
      }
    }

    if (found) {
      await file.writeAsString(newLines.join());
    }

    return found;
  }
}
