import 'package:ecomarce_app/ui/sing_up/bloc/uesr_event.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_bloc.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../routes/app_routes.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    TextEditingController fullNameController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController phoneNumberController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();

    bool isLoading = false;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title:   Text(
        "ClickMart",
        style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),centerTitle: true,),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Create an account",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextField("Full Name", controller: fullNameController),
                const SizedBox(height: 12),
                _buildTextField("Email", controller: emailController),
                const SizedBox(height: 12),
                _buildTextField(
                    "Phone Number", controller: phoneNumberController),
                const SizedBox(height: 12,),
                _buildTextField(
                    "Password", obscure: true, controller: passwordController),
                const SizedBox(height: 12),
                _buildTextField("Confirm Password", obscure: true,
                    controller: confirmPasswordController),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: BlocConsumer<UserBloc, UserState>(
                    listener: (context, state){

                      if(state is UserLoadingState) {
                        isLoading = true;
                      }

                      if(state is UserSuccessState){
                        isLoading = false;
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("User Register Successfully"),backgroundColor: Colors.green,),
                        );
                        Navigator.pop(context);
                      }

                      if(state is UserFailureState){
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.errorMsg),backgroundColor: Colors.red,)
                        );
                      }
                    },
                    builder: (context , state) {
                      bool isLoading = state is UserLoadingState;
                      return ElevatedButton(
                        onPressed: () {
                          context.read<UserBloc>().add(UserRegisterEvent(
                              email: emailController.text,
                              phone: phoneNumberController.text,
                              password: passwordController.text,
                              name: fullNameController.text));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: isLoading ? CircularProgressIndicator() : Text(
                          "Register",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      );
                    }
                  ),
                ),
                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(onPressed: (){
                      Navigator.pushNamed(context, AppRoutes.LOGIN_PAGE);
                    }, child: Text("Login",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),))
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint,
      {bool obscure = false, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
