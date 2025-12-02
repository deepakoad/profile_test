import 'package:flutter/material.dart';
import '../viewmodels/edit_profile_viewmodel.dart';
import '../models/user_model.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final vm = EditProfileViewModel();
  final addr = TextEditingController();
  final pin = TextEditingController();

  bool loading = true;
  UserModel? user;
  String status = '';

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    user = await vm.load();
    if (user != null) {
      addr.text = user!.address;
      pin.text = user!.pincode;
    }
    setState(() => loading = false);
  }

  @override
  void dispose() {
    addr.dispose();
    pin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // 🔵 Gradient Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 55, bottom: 35),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: const [
                Text(
                  "Edit Profile",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Update your details",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // 🔳 Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 📍 Pincode Field
                        _input(
                          controller: pin,
                          label: "Pincode",
                          icon: Icons.pin_drop,
                          type: TextInputType.number,
                        ),
                        const SizedBox(height: 14),

                        // 🔎 Fetch Address Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              setState(() => status = "Searching...");
                              final res =
                              await vm.searchPincode(pin.text.trim());
                              setState(() =>
                              status = res ?? "Pincode Not Found");

                              if (res != null) addr.text = res;
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent,
                              padding:
                              const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Fetch Address",
                              style: TextStyle(fontSize: 16,color: Colors.white),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // 🟦 Status Chip
                        if (status.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              status,
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                        const SizedBox(height: 18),

                        // 🏠 Address Field
                        _input(
                          controller: addr,
                          label: "Address",
                          icon: Icons.home,
                          lines: 3,
                        ),

                        const SizedBox(height: 24),

                        // 💾 Save Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (user == null) return;

                              final updated = UserModel(
                                fullName: user!.fullName,
                                email: user!.email,
                                username: user!.username,
                                password: user!.password,
                                address: addr.text.trim(),
                                pincode: pin.text.trim(),
                              );

                              await vm.updateUser(updated);
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              padding:
                              const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              "Save",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Reusable Input Field
  Widget _input({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType type = TextInputType.text,
    int lines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: lines,
      keyboardType: type,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.black54),
        filled: true,
        fillColor: Colors.white,
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.deepPurple),
          borderRadius: BorderRadius.circular(14),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.black12),
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
