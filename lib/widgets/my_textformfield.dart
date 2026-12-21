import 'package:material_ui/material_ui.dart';

class MyWidget extends StatelessWidget {
  const new({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.isObscure = false,

  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final bool isObscure;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure,
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
          filled: true,
          fillColor: Colors.amber[100],
          labelText: labelText,
          border: OutlineInputBorder(),
          prefixIcon:Icon(Icons.numbers),
          suffixIcon: IconButton(
              onPressed: (){
                controller.clear();
              },
              icon: Icon(Icons.clear)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.orange.shade100
              )
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.orange.shade100
              )
          ),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.blue.shade100
              )
          ),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                  color: Colors.blue.shade100
              )
          )
      ),
      cursorColor: Colors.blue[100],
      validator: (value){
        if (value == null || value.isEmpty){
          return errorText;
        }
        return null;
      },
    );
  }
}