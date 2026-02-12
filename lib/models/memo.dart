import 'package:isar/isar.dart';

//this line is needed to create the file

//then run this command = dart run build_runner build

part 'memo.g.dart';

@Collection()
class Memo {
  Id id = Isar.autoIncrement;
  late String text;
}
