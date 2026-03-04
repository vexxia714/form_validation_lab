import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';
import '../widgets/custom_form_field.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() =>
      _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();

  String _gender = 'ชาย';
  bool _accept = false;
  double _age = 25;

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final user = User(
        firstName: _name.text,
        lastName: '',
        email: _email.text,
        password: _password.text,
        phone: _phone.text,
        province: 'กรุงเทพมหานคร',
        age: _age.round(),
        acceptTerms: _accept,
        gender: _gender,
        rating: _age,
      );

      await StorageService.saveUser(user);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ลงทะเบียน")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomFormField(
                label: "ชื่อ",
                controller: _name,
                validator: (v) =>
                    v!.isEmpty ? "กรุณากรอกชื่อ" : null,
              ),
              const SizedBox(height: 16),
              CustomFormField(
                label: "อีเมล",
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) =>
                    !v!.contains("@") ? "อีเมลไม่ถูกต้อง" : null,
              ),
              const SizedBox(height: 16),
              CustomFormField(
                label: "เบอร์โทร",
                controller: _phone,
                keyboardType: TextInputType.phone,
                validator: (v) =>
                    v!.length != 10 ? "เบอร์ต้อง 10 หลัก" : null,
              ),
              const SizedBox(height: 16),
              CustomFormField(
                label: "รหัสผ่าน",
                controller: _password,
                obscureText: true,
                validator: (v) =>
                    v!.length < 6 ? "รหัสผ่านอย่างน้อย 6 ตัว" : null,
              ),
              const SizedBox(height: 16),
              RadioListTile(
                value: 'ชาย',
                groupValue: _gender,
                title: const Text("ชาย"),
                onChanged: (v) => setState(() => _gender = v!),
              ),
              RadioListTile(
                value: 'หญิง',
                groupValue: _gender,
                title: const Text("หญิง"),
                onChanged: (v) => setState(() => _gender = v!),
              ),
              Slider(
                value: _age,
                min: 18,
                max: 80,
                label: "${_age.round()}",
                onChanged: (v) => setState(() => _age = v),
              ),
              CheckboxListTile(
                value: _accept,
                title: const Text("ยอมรับเงื่อนไข"),
                onChanged: (v) => setState(() => _accept = v!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _accept ? _submit : null,
                child: const Text("ลงทะเบียน"),
              )
            ],
          ),
        ),
      ),
    );
  }
}