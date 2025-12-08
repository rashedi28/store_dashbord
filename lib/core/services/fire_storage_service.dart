import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as p;
import 'package:store_dashbord/core/services/storage_service.dart';

class FireStorageService implements StorageService {
  final storageRef = FirebaseStorage.instance.ref();

  @override
  Future<String> uploadFile(File file, String path) async {
    String fileName = p.basename(file.path);
    String extensionName = p.extension(file.path);
    var fileRef = storageRef.child('$path/$fileName.$extensionName');
    await fileRef.putFile(file);
    var fileUrl = fileRef.getDownloadURL();
    return fileUrl;
  }
}
