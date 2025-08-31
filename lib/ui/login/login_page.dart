import 'package:ecomarce_app/routes/app_routes.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/uesr_event.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_bloc.dart';
import 'package:ecomarce_app/ui/sing_up/bloc/user_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController email = TextEditingController();
  TextEditingController pass = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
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
                Text(
                  "Welcome back",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                _buildTextField("Email", controller: email),
                const SizedBox(height: 12),
                _buildTextField("Password", controller: pass, obscure: true),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: BlocConsumer<UserBloc , UserState>(
                      listener: (_, state) {
                        if (state is UserLoadingState) {
                          isLoading = true;
                        }
                        if (state is UserFailureState) {
                          isLoading = false;
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Error : ${state.errorMsg}",
                              style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                            backgroundColor: Colors.red,));
                        }
                        if (state is UserSuccessState) {
                          isLoading = false;
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Login Successfull !!",
                              style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
                            backgroundColor: Colors.green,));
                        }
                        Navigator.pushNamed(context, AppRoutes.DASHBOARD_PAGE);
                      },
                      builder: (context, state) {
                        return ElevatedButton(
                          onPressed: () {
                            context.read<UserBloc>().add(UserLoginEvent(email: email.text, password: pass.text));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text( isLoading ? "Please wait....": "Login",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        );
                      }
                  ),
                ),
                const SizedBox(height: 15),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.black),
                    ),
                    TextButton(onPressed: (){
                      Navigator.pushNamed(context, AppRoutes.REGISTER_PAGE);
                    }, child: Text("Sign Up",style: TextStyle(color: Colors.blue,fontWeight: FontWeight.bold),))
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
      {bool obscure = false, TextEditingController? controller}) {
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
