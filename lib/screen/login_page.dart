import 'package:flutter/material.dart';
import 'package:latihan_kuis_a/screen/movie_list_page.dart'; 

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
 
  final String _nimPassword = "006";

  void _login() {
    String username = _namaController.text;
    String password = _passController.text;

    // Cek apakah password adalah 3 digit terakhir NIM 
    if (password == _nimPassword && username.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login Berhasil'),
          backgroundColor: Colors.green,
        )
      );
      
      // 2. NAVIGASI: Pindah ke halaman daftar film setelah login sukses [cite: 11]
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        // Kirim username untuk sapaan "Welcome, [username]!" 
        return MovieListPage(username: username); 
      }));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login Gagal. Masukkan 3 digit terakhir NIM!'),
          backgroundColor: Colors.red,
        )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Sesuai wireframe, biasanya login page tidak pakai AppBar yang ramai
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: Center(
          child: ListView(
            shrinkWrap: true, // Agar konten berada di tengah secara vertikal
            children: [
              // Judul sesuai wireframe 
              const Text(
                "Login",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const Text("Welcome back to Minilenst"),
              const SizedBox(height: 40),

              // Field Username [cite: 9, 26]
              TextField(
                controller: _namaController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Username',
                ),
              ),
              const SizedBox(height: 15),

              // Field Password [cite: 9, 27]
              TextField(
                controller: _passController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Password',
                ),
              ),
              const SizedBox(height: 30),

              // Tombol Login [cite: 28]
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300], // Warna sesuai wireframe
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Login"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}