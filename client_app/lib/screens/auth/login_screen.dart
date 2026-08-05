import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../l10n/app_localizations.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  String _countryCode = '+20';

  Future<void> _submit() async {
    final auth = context.read<AuthProvider>();
    final fullPhone = '$_countryCode${_phoneController.text.trim()}';
    final ok = await auth.requestOtp(fullPhone);
    if (ok && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => OtpScreen(phone: fullPhone)),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذر إرسال الرمز، حاول مرة أخرى')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(t.welcome, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(t.loginTitle, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 32),
              Row(
                children: [
                  CountryCodePicker(
                    onChanged: (c) => _countryCode = c.dialCode ?? '+20',
                    initialSelection: 'EG',
                    favorite: const ['+20', 'EG'],
                  ),
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(hintText: t.phoneHint),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: auth.isLoading ? null : _submit,
                child: auth.isLoading
                    ? const SizedBox(
                        height: 20, width: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : Text(t.sendOtp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
