import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisiler_uygulamasi/ui/cubit/kisiDetaySayfa_cubit.dart';
import '../../data/entity/kisiler.dart';

class KisiDetaySayfa extends StatefulWidget {
  Kisiler kisi;

  KisiDetaySayfa({required this.kisi});

  @override
  State<KisiDetaySayfa> createState() => _KisiDetaySayfaState();
}

class _KisiDetaySayfaState extends State<KisiDetaySayfa> {

  var tfKisi_ad = TextEditingController();
  var tfKisi_tel = TextEditingController();

  @override
  void initState() {  // Sayfa açıldığı anda kişi anasayfan gelen kisi nesnesi bilgilerini textfieldlarımıza yazdırmak için bu metodu yazdık !
    super.initState();
    var kisi= widget.kisi;
    tfKisi_ad.text = kisi.kisi_ad;
    tfKisi_tel.text = kisi.kisi_tel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kişi Detay"),),
      body: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 50, right: 50),
            child: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextField(
                  controller: tfKisi_ad,
                  decoration: const InputDecoration(hintText: "Kişi Ad",),
                  keyboardType: TextInputType.name,
                ),
                TextField(
                  controller: tfKisi_tel,
                  decoration: const InputDecoration(hintText: "Kişi Tel",),
                  keyboardType: TextInputType.number,
                ),
                ElevatedButton(onPressed: (){
                  context.read<KisiDetaySayfCubit>().guncelle(int.parse(widget.kisi.kisi_id), tfKisi_ad.text, tfKisi_tel.text);
                }, child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: const Text("GÜNCELLE", style: TextStyle(fontWeight: FontWeight.bold),),
                )),
              ],
            ),
          )
      ),
    );
  }
}
