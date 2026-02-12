import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:note_application_isar_database/models/memo.dart';
import 'package:path_provider/path_provider.dart';

class MemoDatabase with ChangeNotifier {
  static late Isar isar;

  //initialize  the database
  static Future<void> initialize() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open([MemoSchema], directory: dir.path);
  }

  //list of memos
  List<Memo> currentMemos = [];

  //creating the note and save in the database
  Future<void> addMemo(String textFromUser) async {
    //creating the new note object
    final newMemo = Memo()..text = textFromUser;

    //save in the database
    await isar.writeTxn(() => isar.memos.put(newMemo));

    //re-read the database
    fetchMemo();
  }

  //read the database
  Future<void> fetchMemo() async {
    List<Memo> fetchedMemo = await isar.memos.where().findAll();
    currentMemos.clear();
    currentMemos.addAll(fetchedMemo);
    notifyListeners();
  }

  //update the database
  Future<void> updateMemo(int id, String newText) async {
    final existingMemo = await isar.memos.get(id);
    if (existingMemo != null) {
      existingMemo.text = newText;
      await isar.writeTxn(() => isar.memos.put(existingMemo));
      await fetchMemo();
    }
  }

  //delte the note

  Future<void> deleteMemo(int id) async {
    await isar.writeTxn(() => isar.memos.delete(id));

    await fetchMemo();
  }
}
