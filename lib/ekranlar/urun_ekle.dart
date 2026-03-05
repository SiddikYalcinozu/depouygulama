import 'package:depouygulama/siniflar/veritabani.dart';
import 'package:flutter/material.dart';
import 'package:depouygulama/siniflar/urun.dart';


class UrunEkle extends StatefulWidget {
  const UrunEkle({super.key});

  @override
  State<UrunEkle> createState() => _UrunEkleState();
}

class _UrunEkleState extends State<UrunEkle> {
  TextEditingController _urunad = TextEditingController();
  TextEditingController _fiyat = TextEditingController();
  TextEditingController _kategori = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Yeni Ürün Ekle'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _urunad,
              decoration: InputDecoration(
                labelText: 'Ürün Adı',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _fiyat,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Fiyat',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _kategori,
              decoration: InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                if (_urunad.text.isNotEmpty && _fiyat.text.isNotEmpty && _kategori.text.isNotEmpty) {
                  Veritabani.urunler.add(Urun(
                    ad: _urunad.text,
                    fiyat: double.parse(_fiyat.text),
                    kategori: _kategori.text,
                  ));
                  Navigator.pop(context);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tüm alanları doldurunuz!')),
                  );
                }
              },
              child: Text('Ürün Ekle'),
            )
          ],
        ),
      ),
    );
  }
}