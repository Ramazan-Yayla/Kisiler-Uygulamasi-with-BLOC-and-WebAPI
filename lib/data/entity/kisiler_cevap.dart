import 'package:kisiler_uygulamasi/data/entity/kisiler.dart';

class KisilerCevap {
  List<Kisiler> kisiler;
  int success;

  KisilerCevap({required this.kisiler, required this.success});

  factory KisilerCevap.fromJson(Map<String, dynamic> json) {  // dynamc' den sonra yazılan json kısmına istenilen yazı yazılabilir !
    var jsonArray = json["kisiler"] as List;
    int success = json["success"] as int;

    var kisiler = jsonArray.map((jsonArrayNesnesi) => Kisiler.fromJson(jsonArrayNesnesi)).toList(); // En karmaşık ve önemli kısım burasıdır.
          // Burada KisilerCevap model dosyası içindeki jsonArray değişkeni içindeki array yapısını Kisiler model dosyasındaki nesne yapısını kullanarak her bir nesne yapısını map ile gezip List' e çevirerek kisiler değişkenine atar !
    return KisilerCevap(kisiler: kisiler, success: success);
  }
}

