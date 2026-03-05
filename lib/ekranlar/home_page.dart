import 'package:depouygulama/siniflar/veritabani.dart';
import 'package:flutter/material.dart';
import 'urun_ekle.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isChaked = false;
  bool isDark = false;

 

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: isDark ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
      floatingActionButton: FloatingActionButton(
          onPressed: () async {
    await Navigator.push(context, MaterialPageRoute(builder: (context) => UrunEkle()));
    setState(() {});
  },
        
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          
            Row(
              children: [
                Text("Fiyat Göster"),
                Checkbox(
                  value: isChaked,
                  onChanged: (newValue) {
                    setState(() {
                      isChaked = newValue ?? false;
                    });
                  },
                ),
                Text("Ürün sayısı: ${Veritabani.urunler.length}"),

                Switch(
                  value:isDark,
                  onChanged: (newValue) {
                    setState(() {
                      isDark = newValue ?? false;
                    });
                  },
                )
              ],
            ),
          
          
          Expanded(
            child: ListView.builder(
              itemCount: Veritabani.urunler.length,
              itemBuilder: (context, index) {
                final urun = Veritabani.urunler[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(urun.ad[0]),
                  ),
                  title: Text(urun.ad),
                  subtitle: Text(
                    isChaked
                        ? 'Fiyat: ${urun.fiyat} TL | Kategori: ${urun.kategori}'
                        : 'Kategori: ${urun.kategori}',
                  ),
                  onTap: () => showDialog(context: context, builder: (context) => AlertDialog(
                    title: Text(urun.ad),
                    content: Text('Fiyat: ${urun.fiyat} TL | Kategori: ${urun.kategori}'),
                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Kapat'))],
                  )),
                    
                  onLongPress: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Ürünü Sil'),
                        content: Text('"${urun.ad}" ürününü silmek istediğinize emin misiniz?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('İptal'),
                          ),
                          TextButton(
                            onPressed: () {
                              Veritabani.urunler.removeAt(index);
                              setState(() {});
                              Navigator.pop(context);
                            },
                            child: Text('Sil', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    ));

  }
}