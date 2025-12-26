import 'package:flutter/material.dart';

void main() {
  runApp(const PardusRikaApp());
}

class PardusRikaApp extends StatelessWidget {
  const PardusRikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matbu - Rika Dönüştürücü',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Gözü yormayan açık gri
      ),
      home: const ConverterScreen(),
    );
  }
}

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  // Slider değerini tutan değişken (0.0 = Matbu, 1.0 = Rika)
  double _sliderValue = 0.0;
  
  // Ekranda gösterilecek metin
  final TextEditingController _textController = TextEditingController(text: "نوری تراش");

  @override
  Widget build(BuildContext context) {
    // Akıllı tahta için büyük font boyutu
    const double fontSize = 120.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Matbu'dan Rika'ya Dönüştürücü"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            // --- 1. Metin Giriş Alanı (Öğretmen metni değiştirebilsin diye) ---
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: "Dönüştürülecek Metni Yazın",
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              style: const TextStyle(fontSize: 24),
              onChanged: (val) {
                setState(() {}); // Yazı değiştikçe ekranı güncelle
              },
            ),
            
            const Spacer(),

            // --- 2. Dönüşüm Alanı (Stack ile üst üste bindirme) ---
            // Bu alan iki metni üst üste koyar. Opacity ile geçiş sağlanır.
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Katman 1: MATBU (Basılı) Harfler
                  // Slider sağa gittikçe bu silinir (Opacity azalır)
                  Opacity(
                    opacity: 1.0 - _sliderValue,
                    child: Text(
                      _textController.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: fontSize,
                        color: Colors.black,
                        //fontWeight: FontWeight.bold,
                        fontFamily: 'Arial', 
                        // Eğer özel matbu font varsa: fontFamily: 'Matbu',
                      ),
                    ),
                  ),

                  // Katman 2: RİKA (El Yazısı) Harfler
                  // Slider sağa gittikçe bu belirir (Opacity artar)
                  Opacity(
                    opacity: _sliderValue,
                    child: Text(
                      _textController.text,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: fontSize,
                        color: Colors.blueAccent, // Farkı belli etmek için hafif renk farkı
                        fontFamily: 'Rika', // pubspec.yaml'da tanımladığımız font ailesi
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // --- 3. Kontrol Alanı (Slider) ---
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)
                ],
              ),
              child: Column(
                children: [
                  Text(
                    "Dönüşüm Oranı: %${(_sliderValue * 100).toInt()}",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Slider(
                    value: _sliderValue,
                    min: 0.0,
                    max: 1.0,
                    activeColor: Colors.blueAccent,
                    inactiveColor: Colors.grey[300],
                    thumbColor: Colors.blueGrey[900],
                    onChanged: (newValue) {
                      setState(() {
                        _sliderValue = newValue;
                      });
                    },
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("MATBU", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("RİKA", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Rika')),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}