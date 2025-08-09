import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisiler_uygulamasi/ui/cubit/kayitSayfa_cubit.dart';

class KayitSayfa extends StatefulWidget {
  const KayitSayfa({super.key});
  @override
  State<KayitSayfa> createState() => _KayitSayfaState();
}

class _KayitSayfaState extends State<KayitSayfa> {

  var tfKisi_ad = TextEditingController();
  var tfKisi_tel = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kişi Kayıt"),),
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
                context.read<KayitSayfaCubit>().kaydet(tfKisi_ad.text, tfKisi_tel.text);
                tfKisi_ad.text ="";
                tfKisi_tel.text="";
              }, child: Padding(
                padding: const EdgeInsets.all(10),
                child: const Text("KAYDET", style: TextStyle(fontWeight: FontWeight.bold),),
              )),
            ],
          ),
        )
      )
    );
  }
}
