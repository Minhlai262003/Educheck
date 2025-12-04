import 'dart:convert';
import 'package:educheck_web/src/domain/entities/key_word_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class KeyWordSearchManagement {
  Future<void> saveKeyWord(KeyWordEntity keywords, String name);
  Future<KeyWordEntity?> getKeyWord(String name);
  Future<void> cleanKeyWord();
}

class KeyWordSearchManagementImpl implements KeyWordSearchManagement {
  final SharedPreferences _preference;

  KeyWordSearchManagementImpl(this._preference);

  @override
  Future<void> saveKeyWord(KeyWordEntity keywords, String name) async {
    final jsonString = jsonEncode(keywords.toJson());
    await _preference.setString(name, jsonString);
  }

  @override
  Future<KeyWordEntity?> getKeyWord(String name) async {
    final jsonString = _preference.getString(name);
    if (jsonString == null) return null;
    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return KeyWordEntity.fromJson(jsonMap);
  }

  @override
  Future<void> cleanKeyWord() async {
    await _preference.clear();
  }
}
