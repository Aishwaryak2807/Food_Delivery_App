import 'package:flutter/material.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  // Form values
  String name = "";
  String email = "";
  String phoneNumber = "";
  String password = "";
  String gender = "male";
  bool acceptTerms = false;
  bool notifications = false;
  String? country;
  double sliderValue = 20; //default value
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  Map<String, String>? submittedData; // stores value if submitted

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Registration Form"),
      //   backgroundColor: Color.fromARGB(255, 140, 91, 144),
      //   foregroundColor: Colors.white,
      // ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Name
              TextFormField(
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person_3_rounded),
                  prefixIconColor: Color.fromARGB(255, 80, 18, 179),
                  labelText: "Name",
                  labelStyle: TextStyle(
                    fontSize: 16, // size of the label
                    fontWeight: FontWeight.bold, // bold or normal
                    color: Colors.deepPurple, // label color
                    letterSpacing: 1.2, // spacing between letters
                  ),
                  hintText: "Enter your Name",
                  border: OutlineInputBorder(
                    // Border style
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true, // Fills background
                  fillColor: const Color.fromARGB(255, 248, 236, 248),
                ),
                onSaved: (value) => name = value ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter name";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // Email
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email_rounded),
                  prefixIconColor: Color.fromARGB(255, 80, 18, 179),
                  labelText: "Email",
                  labelStyle: TextStyle(
                    fontSize: 16, // size of the label
                    fontWeight: FontWeight.bold, // bold or normal
                    color: Colors.deepPurple, // label color
                    letterSpacing: 1.2, // spacing between letters
                  ),
                  hintText: "Enter your Email",
                  border: OutlineInputBorder(
                    // Border style
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true, // Fills background
                  fillColor: const Color.fromARGB(255, 248, 236, 248),
                ),

                onSaved: (value) => email = value ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              //Phone Number
              TextFormField(
                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone_android),
                  prefixIconColor: Color.fromARGB(255, 80, 18, 179),
                  labelText: "Phone Number",
                  labelStyle: TextStyle(
                    fontSize: 16, // size of the label
                    fontWeight: FontWeight.bold, // bold or normal
                    color: Colors.deepPurple, // label color
                    letterSpacing: 1.2, // spacing between letters
                  ),
                  hintText: "Enter your Phone Number",
                  //suffixIcon: Icon(Icons.check),
                  //helperText: "We will not share",
                  border: OutlineInputBorder(
                    // Border style
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true, // Fills background
                  fillColor: const Color.fromARGB(255, 248, 236, 248),
                ),
                onSaved: (value) => phoneNumber = value ?? "",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter phone number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // Password
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Password",
                  labelStyle: TextStyle(
                    fontSize: 16, // size of the label
                    fontWeight: FontWeight.bold, // bold or normal
                    color: Colors.deepPurple, // label color
                    letterSpacing: 1.2, // spacing between letters
                  ),

                  prefixIcon: Icon(Icons.lock),
                  prefixIconColor: Color.fromARGB(255, 80, 18, 179),
                  border: OutlineInputBorder(
                    // Border style
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true, // Fills background
                  fillColor: const Color.fromARGB(255, 248, 236, 248),
                ),
                obscureText: true,
                onSaved: (value) => password = value ?? "",
              ),

              SizedBox(height: 20),
              // Dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Country",
                  labelStyle: TextStyle(
                    fontSize: 16, // size of the label
                    fontWeight: FontWeight.bold, // bold or normal
                    color: Colors.deepPurple, // label color
                    letterSpacing: 1.2, // spacing between letters
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true, // Fills background
                  fillColor: const Color.fromARGB(255, 248, 236, 248),
                ),

                /*items: [
                        DropdownMenuItem(value: "India", child: Text("India")),
                        DropdownMenuItem(value: "USA", child: Text("USA")),
                        DropdownMenuItem(value: "UK", child: Text("UK")),
                      ],*/
                items: ["India", "USA", "UK"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => country = val),
              ),
              SizedBox(height: 20),

              // Gender (Radio)
              Text("Gender:", style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio(
                    value: "male",
                    groupValue: gender,
                    onChanged: (val) => setState(() => gender = val!),
                  ),
                  Text("Male"),
                  SizedBox(width: 20),
                  Radio(
                    value: "female",
                    groupValue: gender,
                    onChanged: (val) => setState(() => gender = val!),
                  ),
                  Text("Female"),
                ],
              ),

              // Checkbox
              CheckboxListTile(
                title: Text("Accept Terms & Conditions"),
                value: acceptTerms,

                onChanged: (val) => setState(() => acceptTerms = val!),
              ),

              // Switch
              SwitchListTile(
                title: Text("Enable Notifications"),
                value: notifications,
                onChanged: (val) => setState(() => notifications = val),
              ),

              SizedBox(height: 20),

              // Slider
              Text("Age: ${sliderValue.round()} years"),
              Slider(
                value: sliderValue,
                min: 0,
                max: 100,
                divisions: 100,
                label: sliderValue.round().toString(),
                onChanged: (val) => setState(() => sliderValue = val),
              ),
              SizedBox(height: 20),


              // Date Picker
              Row(
                children: [
                  Text(
                    selectedDate == null
                        ? "No Date Chosen"
                        : "Date: ${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                  ),
                  Spacer(),
                  ElevatedButton(
                    child: Text("Pick Date"),
                    onPressed: () async {
                      DateTime? date = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2100),
                      );
                      if (date != null) {
                        setState(() => selectedDate = date);
                      }
                    },
                  ),
                ],
              ),
              SizedBox(height: 20),


              // Time Picker
              Row(
                children: [
                  Text(
                    selectedTime == null
                        ? "No Time Chosen"
                        : "Time: ${selectedTime!.format(context)}",
                  ),
                  Spacer(),
                  ElevatedButton(
                    child: Text("Pick Time"),
                    onPressed: () async {
                      TimeOfDay? time = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (time != null) {
                        setState(() => selectedTime = time);
                      }
                    },
                  ),
                ],
              ),

              SizedBox(height: 30),

              // Submit Button
              Center(
                child: ElevatedButton(
                  child: Text("Submit"),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Form Submitted ✅")),
                      );

                      setState(() {
                        submittedData = {
                          "Name": name,
                          "Email": email,
                          "Phone": phoneNumber,
                          "Password": password,
                          "Country": country ?? "",
                          "Gender": gender,
                          "Terms Accepted": acceptTerms ? "Yes" : "No",
                          "Notifications": notifications
                              ? "Enabled"
                              : "Disabled",
                          "Age": sliderValue.round().toString(),
                          "Date": selectedDate == null
                              ? "Not chosen"
                              : "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                          "Time": selectedTime == null
                              ? "Not chosen"
                              : selectedTime!.format(context),
                        };
                      });
                    }
                  },
                ),
              ),

              if (submittedData != null) ...[
                SizedBox(height: 40),
                Text(
                  "Form Summary",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("S.No.")),
                      DataColumn(label: Text("Field")),
                      DataColumn(label: Text("Value")),
                    ],
                    rows: List.generate(submittedData!.length, (index) {
                      final entry = submittedData!.entries.elementAt(index);
                      return DataRow(
                        cells: [
                          DataCell(Text("${index + 1}")),
                          DataCell(Text(entry.key)),
                          DataCell(Text(entry.value)),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
