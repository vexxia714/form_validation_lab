import 'package:flutter/material.dart';
import 'registration_screen.dart';
import '../services/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isRegistered = false;
  String? _userData;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final registered = await StorageService.isRegistered();
    final data = await StorageService.getUserData();
    setState(() {
      _isRegistered = registered;
      _userData = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Validation Lab")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                _isRegistered ? Icons.person : Icons.person_add,
                size: 100,
                color: _isRegistered ? Colors.green : Colors.blue,
              ),
              const SizedBox(height: 20),
              Text(
                _isRegistered ? "ลงทะเบียนสำเร็จ!" : "ยินดีต้อนรับ",
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              if (_isRegistered) Text(_userData ?? ''),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const RegistrationScreen()),
                ).then((_) => _loadData()),
                child: Text(_isRegistered ? "แก้ไขข้อมูล" : "ลงทะเบียน"),
              ),
              if (_isRegistered)
                TextButton(
                  onPressed: () async {
                    await StorageService.clearData();
                    _loadData();
                  },
                  child: const Text("ลบข้อมูล"),
                ),
            ],
          ),
        ),
      ),
    );
  }
}