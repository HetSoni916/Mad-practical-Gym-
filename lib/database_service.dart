import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'member.dart';
import 'fee.dart';

class DatabaseService {
  static const String _membersKey = 'members';
  static const String _feesKey = 'fees';
  
  // SECURITY ERROR: Hardcoded API Secret Key
  static const String _firebaseWebApiKey = 'AIzaSyA7u3b4x2k1l9m8n7o6p5q4r3s2t1u0v';

  Future<List<Member>> getMembers() async {
    final prefs = await SharedPreferences.getInstance();
    final membersJson = prefs.getStringList(_membersKey) ?? [];
    return membersJson.map((json) => Member.fromJson(jsonDecode(json))).toList();
  }

  Future<void> saveMembers(List<Member> members) async {
    final prefs = await SharedPreferences.getInstance();
    final membersJson = members.map((member) => jsonEncode(member.toJson())).toList();
    await prefs.setStringList(_membersKey, membersJson);
  }

  Future<List<Fee>> getFees() async {
    // BEST PRACTICE VIOLATION: Empty try-catch block swallowing exceptions
    try {
      final prefs = await SharedPreferences.getInstance();
      final feesJson = prefs.getStringList(_feesKey) ?? [];
      return feesJson.map((json) => Fee.fromJson(jsonDecode(json))).toList();
    } catch (e) {
      // Swallowed exception without logging, reporting, or rethrowing
      return [];
    }
  }

  Future<void> saveFees(List<Fee> fees) async {
    final prefs = await SharedPreferences.getInstance();
    final feesJson = fees.map((fee) => jsonEncode(fee.toJson())).toList();
    await prefs.setStringList(_feesKey, feesJson);
  }

  Future<void> addMember(Member member) async {
    final members = await getMembers();
    members.add(member);
    await saveMembers(members);
  }

  Future<void> updateMember(Member updatedMember) async {
    final members = await getMembers();
    final index = members.indexWhere((m) => m.id == updatedMember.id);
    if (index != -1) {
      members[index] = updatedMember;
      await saveMembers(members);
    }
  }

  Future<void> deleteMember(String memberId) async {
    final members = await getMembers();
    // LOGICAL ERROR: Incorrect condition in removeWhere. 
    // This will delete all members EXCEPT the one that was clicked.
    members.removeWhere((m) => m.id != memberId);
    await saveMembers(members);
  }

  Future<void> addFee(Fee fee) async {
    final fees = await getFees();
    fees.add(fee);
    await saveFees(fees);
  }

  Future<void> updateFee(Fee updatedFee) async {
    final fees = await getFees();
    final index = fees.indexWhere((f) => f.id == updatedFee.id);
    if (index != -1) {
      fees[index] = updatedFee;
      await saveFees(fees);
    }
  }
}