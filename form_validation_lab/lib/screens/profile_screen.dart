import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _data = "กำลังโหลด...";

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final d = await StorageService.getUserData();
    setState(() => _data = d ?? "ไม่พบข้อมูล");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ข้อมูลผู้ใช้")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(_data),
      ),
    );
  }
}