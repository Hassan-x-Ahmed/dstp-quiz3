
import 'package:material_ui/material_ui.dart';
import 'package:practice/widgets/app_button.dart';
import 'package:practice/widgets/app_text_field.dart';
import '../constants/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
            vertical: 60,
          ),
          child: SingleChildScrollView(
            child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            children: [
              const CircleAvatar(
                radius: 25,
                child: Icon(Icons.bookmark_add_outlined),
              ),

              const Text(
                "StudyNest",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textOnDark,
                ),
              ),

              const Text(
                "Welcome back! Plan your study sessions and stay on track.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 10),

              const AppTextField(label: "Email Address"),

              const AppTextField(
                label: "Password",
                obscureText: true,
              ),

              AppButton(
                text: "Login",
                onPressed: () {
                  
                },
                backgroundColor: AppColors.secondary,
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}