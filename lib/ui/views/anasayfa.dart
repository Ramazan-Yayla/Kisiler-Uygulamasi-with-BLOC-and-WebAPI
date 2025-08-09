import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisiler_uygulamasi/data/entity/kisiler.dart';
import 'package:kisiler_uygulamasi/ui/cubit/anasayfa_cubit.dart';
import 'package:kisiler_uygulamasi/ui/views/kayit_sayfa.dart';
import 'package:kisiler_uygulamasi/ui/views/kisi_detay_sayfa.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {

  bool aramaYapiliyorMu = false; // İlk sayfa açıldığında ve tıklama işlemlerindensonra arayüzün şekillenmesini sağlamak için bu değişkeni oluşturduk. İlk sayfa açıldığındaki gözüken arayüzü aşşağıda false' a göre ayarldık.
  var tfaranacakKisiBilgisi = TextEditingController(); // Arama textfiedleine girilen veri üzerinde işlem yapabilmek için tanımladık.

  @override
  void initState() {
    super.initState();

    context.read<AnaSayfaCubit>().kisileriYukle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: aramaYapiliyorMu ?
        TextField(
          controller: tfaranacakKisiBilgisi,
          decoration: const InputDecoration(hintText: "Ara"),
          onChanged: (aramaSonucu){  //Textfielde veri girdikçe her veride bu onChange calışır ve ara metoduna gönderir !
            context.read<AnaSayfaCubit>().ara(aramaSonucu);
          },
        ) :
        const Text("Kişiler"),
        actions: [
          aramaYapiliyorMu ?
          IconButton(onPressed: (){
            setState(() {
              aramaYapiliyorMu = false;
              tfaranacakKisiBilgisi.text="";
            });
            context.read<AnaSayfaCubit>().kisileriYukle();  // Bunu arama yaptıktan sonra çarpı iconuna tıkladığımızda yani aram işlemimiz bittiğinde ana sayfada vt da ki tüm kişiler gözüksün diye yazdık !
          }, icon: Icon(Icons.clear)) :
          IconButton(onPressed: (){
            setState(() {
              aramaYapiliyorMu = true ;
            });
          }, icon: Icon(Icons.search))
        ],
      ),
      body: BlocBuilder<AnaSayfaCubit, List<Kisiler>>(  // Emit ile dönen listeyi yakalamk için Blocbuilder yapısını kullanırız !
        builder: (context, kislerListesi){  // Burada emit ile dönen kisiler listesine "kisilerListesi" adında bir değişken oluşturup dönen değeri bunun içinde tuttuk.
          if(kislerListesi.isNotEmpty){  // Verinin gelmemsi durumunda burada isNotEmpty diyerek verinin olup olmadığını kontrol ederiz. Yoksa else girip boş bir center gönderiri ve uyg çökmez !
            return ListView.builder(  // Bu her bir kişi için arayüzde oluşacak yapıyı kodlagımız kısımdır.
              itemCount: kislerListesi.length,  // Bu yapının kaç kere çalışacağını bildirdiğimiz kısımdır. Bu örnek için liste uzunluğu kadar dinamik olarak çalışacaktır !
              itemBuilder: (context, indeks){  // Burada indeks sırasıyla liste içindeki kişileri indekse atayarak tek tek altındaki kodları çalışturır. Yani her bir kişiyi tek tek ele alır.
                var kisi= kislerListesi[indeks];  //Burada sırasıyla gelen indeks kisiye atanır ve altta ilgili kişi için arayüz oluşturma işlemleri başlar.
                return GestureDetector(  // Card widgetinin tıklanma özelliği olmadığından (alt+enter) ile widget seçerek Card' atıklanma özelliği atadık.
                  onTap: (){  //Tıklama işleminde yapılacak olayları bunun içine yazarız. Bu yapıda da detay sayfasına tıklanılan carddaki kişi bilgilerini gönderir.
                    Navigator.push(context, MaterialPageRoute(builder: (context) => KisiDetaySayfa(kisi: kisi)))
                        .then((value){
                      context.read<AnaSayfaCubit>().kisileriYukle();  // Bunu güncelleme yaptıktan sonra ana sayfaya döndüğümüzde vt da ki yeni güncel hal arayüzde de gözüksün diye yazdık !
                    });

                  },
                  child: Card(  // Burada da her bir kişi için card yapısı oluşturulur !
                    child: SizedBox( height: 100,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly,crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Text(kisi.kisi_ad,style: TextStyle(fontSize: 20),),
                               Text(kisi.kisi_tel),
                             ],
                            ),
                          ),
                          const Spacer(), // Kart içinde column ve Icon button arasında boşluk oluşturdu.
                          IconButton(onPressed: (){
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("${kisi.kisi_ad} silinsin mi ?"),
                                  action: SnackBarAction(
                                    label: "Evet",
                                    onPressed: (){
                                      context.read<AnaSayfaCubit>().sil(int.parse(kisi.kisi_id));
                                      showDialog(context: context, builder: (BuildContext context){
                                        return AlertDialog(
                                            title: Text("Kişi başarıyla silindi :)", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),),
                                            backgroundColor: Colors.white,
                                        );
                                      });
                                    },
                                  ),
                                )
                            );
                          }, icon: Icon(Icons.clear, color: Colors.black54,))
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }else{
            return const Center();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => const KayitSayfa()))
              .then((value){
            context.read<AnaSayfaCubit>().kisileriYukle();  // Bunu kayıt yaptıktan sonra ana sayfaya döndüğümüzde vt da ki yeni kayıt arayüzde de gözüksün diye yazdık !
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
