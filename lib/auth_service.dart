import 'dart:io';
import 'package:path_provider/path_provider.dart';

class AuthService {

  Future<File> _getFile() async {
    final dir = await getApplicationSupportDirectory();
    final file = File('${dir.path}/sign_file.txt');
    if (!file.existsSync()) {
      await file.create();
    }
    return file;
  }

  Future<void> save(String username, String password, String department) async {
    final file = await _getFile();
    String data = 'username_$username, password_$password, department_$department\n';
    await file.writeAsString(data, mode: FileMode.append);
  }

  Future<bool> checkValue(String username, String password) async {
    final file = await _getFile();
    final lines = await file.readAsLines();

    for (var line in lines) {
      if (line.contains('username_$username') &&
          line.contains('password_$password')) {
        return true;
      }
    }
    return false;
  }

  Future<void> updatePassword(String username, String newPassword) async {
    final file = await _getFile();
    final lines = await file.readAsLines();

    List<String> updated = [];

    for (var line in lines) {
      if (line.contains('username_$username')) {
        final parts = line.split(',');
        parts[1] = ' password_$newPassword';
        updated.add(parts.join(','));
      } else {
        updated.add(line);
      }
    }

    await file.writeAsString(updated.join('\n'));
  }
}
