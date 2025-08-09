import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:kisiler_uygulamasi/data/entity/kisiler_cevap.dart';

import '../entity/kisiler.dart';

class KisilerDaoRepository {

  List<Kisiler> parseKisiler(String cevap) {
    return KisilerCevap.fromJson(json.decode(cevap)).kisiler;
  }


  Future<List<Kisiler>> kisileriYukle() async{
    var url = "http://kasimadalan.pe.hu/kisiler/tum_kisiler.php";  // Bu url hocanın eğitim için kullanabilrisiniz dediği php web servis (api) dosya urlsidir.
    var cevap = await Dio().get(url);  // Veri göndermediğimiz için get ile apidan gelen cevabı cevab' a atadık.
    return parseKisiler(cevap.data.toString());  // parseKisiler metodu string bir cevap beklediğinden stringe cevirerek gelen cevabın datasını gparse Kisilere gönderdik. ve return ile parseKisiler deki çalışan yapıyı anasayfayaCubite geri gönderdik.
  }

  Future<void> kaydet(String kisi_ad, String kisi_tel) async{
    var url = "http://kasimadalan.pe.hu/kisiler/insert_kisiler.php";  // Bu url hocanın eğitim için kullanabilrisiniz dediği php web servis (api) dosya urlsidir.
    var veri = {"kisi_ad":kisi_ad,"kisi_tel":kisi_tel};
    var cevap = await Dio().post(url, data: FormData.fromMap(veri));   // Veri gönderdiğimiz için post ile veri gönderdik. Gönderme yapısı bu ezberle !
    print("Kişi Kayıt Durumu: ${cevap.data.toString()}");  // Vt' na kayıt edildikten sonra geri gelen cevabı konsola yazdırdık !
  }

  Future<void> guncelle(int kisi_id, String kisi_ad, String kisi_tel) async{
    var url = "http://kasimadalan.pe.hu/kisiler/update_kisiler.php";  // Bu url hocanın eğitim için kullanabilrisiniz dediği php web servis (api) dosya urlsidir.
    var veri = {"kisi_id":kisi_id,"kisi_ad":kisi_ad,"kisi_tel":kisi_tel};
    var cevap = await Dio().post(url, data: FormData.fromMap(veri));   // Veri gönderdiğimiz için post ile veri gönderdik. Gönderme yapısı bu ezberle !
    print("Kişi Güncelleme Durumu: ${cevap.data.toString()}");   // Vt' nında güncellenndikten sonra geri gelen cevabı konsola yazdırdık !
  }

  Future<List<Kisiler>> ara (String aramaKelimesi) async {  // Arama textfiedline yazılan veriyi alttaki kişiler listesinde araması için yazdık !
    var url = "http://kasimadalan.pe.hu/kisiler/tum_kisiler_arama.php";  // Bu url hocanın eğitim için kullanabilrisiniz dediği php web servis (api) dosya urlsidir.
    var veri = {"kisi_ad":aramaKelimesi};
    var cevap = await Dio().post(url, data: FormData.fromMap(veri));   // Veri gönderdiğimiz için post ile veri gönderdik. Gönderme yapısı bu ezberle !
    return parseKisiler(cevap.data.toString());
  }

  Future<void> sil (int kisiId) async {  // Arama textfiedline yazılan veriyi alttaki kişiler listesinde araması için yazdık !
    var url = "http://kasimadalan.pe.hu/kisiler/delete_kisiler.php";  // Bu url hocanın eğitim için kullanabilrisiniz dediği php web servis (api) dosya urlsidir.
    var veri = {"kisi_id":kisiId};
    var cevap = await Dio().post(url, data: FormData.fromMap(veri));   // Veri gönderdiğimiz için post ile veri gönderdik. Gönderme yapısı bu ezberle !
    print("Kişi Silme Durumu: ${cevap.data.toString()}");

  }

}