import 'dart:developer';
import 'package:mongo_dart/mongo_dart.dart';
import 'constant.dart';

class MongoDatabase {
  static late Db db;
  static late DbCollection collection;

  static connect() async {
    try {
      db = await Db.create(MONGO_URL);
      await db.open();
      inspect(db);
      collection = db.collection(COLLECTION_NAME);
      print("Successfully connected to MongoDB");
    } catch (e) {
      print("MongoDB Connection Error: $e");
      // Handle error (e.g., show a dialog to the user later)
    }
  }
}
