import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:note_application_isar_database/components/my_drawer.dart';
import 'package:note_application_isar_database/components/my_memo_list.dart';
import 'package:note_application_isar_database/models/memo.dart';
import 'package:note_application_isar_database/models/memo_database.dart';
import 'package:provider/provider.dart';

class MemoPage extends StatefulWidget {
  const MemoPage({super.key});

  @override
  State<MemoPage> createState() => _MemoPageState();
}

class _MemoPageState extends State<MemoPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    readMemo();
  }

  //get the access of the text controller
  final textController = TextEditingController();
  //create memo

  void createMemo() {
    //show dialog box when u pressed the button
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: textController,
          decoration: InputDecoration(
            border: OutlineInputBorder(),

            hintText: "Add new Note",
          ),
        ),
        actions: [
          MaterialButton(
            onPressed: () {
              //this method will return if the textfield is empty
              final text = textController.text.trim();

              if (text.isEmpty) {
                return; //do nothing
              }

              //add the note

              context.read<MemoDatabase>().addMemo(textController.text);

              //clear the textField
              textController.clear();

              //pop the dialog box
              Navigator.pop(context);
            },
            child: Text("Create"),
          ),
        ],
      ),
    );
  }

  //read the memo

  void readMemo() {
    context.read<MemoDatabase>().fetchMemo();
  }

  //update the memo

  void updateMemo(Memo memo) {
    textController.text = memo.text;

    //show dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: TextField(
          controller: textController,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            hintText: "Update note",
          ),
        ),

        actions: [
          //show the update butoons
          MaterialButton(
            onPressed: () {
              //update the note
              context.read<MemoDatabase>().updateMemo(
                memo.id,
                textController.text,
              );

              //clear the updated notes
              textController.clear();

              //pop the box
              Navigator.pop(context);
            },
            child: Text("Update"),
          ),
        ],
      ),
    );
  }

  //delete the memo

  void deleteMemo(int id) {
    context.read<MemoDatabase>().deleteMemo(id);
  }

  @override
  Widget build(BuildContext context) {
    //get the acces of the memo database
    final memoDatabase = context.watch<MemoDatabase>();

    //get the list
    List<Memo> currentMemos = memoDatabase.currentMemos;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(),

      drawer: MyDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: createMemo,
        child: Icon(Icons.add),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //text
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: Text("Notes", style: GoogleFonts.dmSerifText(fontSize: 42)),
          ),

          //list of notes
          Expanded(
            child: ListView.builder(
              itemCount: currentMemos.length,
              itemBuilder: (context, index) {
                //get the individual memo

                final memo = currentMemos[index];

                //return the list tiles ui
                return MyMemoList(
                  text: memo.text,

                  onEditPressed: () => updateMemo(memo),
                  onDeletePressed: () => deleteMemo(memo.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
