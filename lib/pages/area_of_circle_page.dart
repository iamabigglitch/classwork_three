import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const new({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {

  final TextEditingController radiuscontroller = TextEditingController();
  double result = 0;
  // key
  final _globalKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Circle"),
        centerTitle: true,
      ),
      body: Form(
        key: _globalKey,
        child: Padding(
          padding: .all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: radiuscontroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Enter Radius",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter radius";
                    }

                    return null;
                  },
                ),
                SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      //check first weather the validator is valid or not
                      if (_globalKey.currentState!.validate()) {
                        final radius = double.parse(
                          radiuscontroller.text.trim(),
                        );
                        setState(() {
                          result = 3.14 * radius * radius;
                        });
                      }
                    },
                    child: Text("Calculate"),
                  ),
                ),
                Text(
                  "Result : $result",
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}