import 'dart:io';

String goldenPath(String name) {
  final prefix = Platform.isLinux ? 'goldens/linux' : 'goldens';
  return '$prefix/$name.png';
}
