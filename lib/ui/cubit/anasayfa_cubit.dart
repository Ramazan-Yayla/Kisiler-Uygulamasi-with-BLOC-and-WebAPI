import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kisiler_uygulamasi/data/entity/kisiler.dart';
import 'package:kisiler_uygulamasi/data/repo/kisilerdao_repository.dart';

class AnaSayfaCubit extends Cubit<List<Kisiler>>{
  AnaSayfaCubit():super(<Kisiler>[]);

  var krepo= KisilerDaoRepository();

  Future<void> kisileriYukle() async{
    var kisilerListesi = await krepo.kisileriYukle();
    emit(kisilerListesi);
  }

  Future<void> ara (String aramaKelimesi) async {  // Arama textfiedline yazılan veriyi alttaki kişiler listesinde araması için yazdık !
    var liste = await krepo.ara(aramaKelimesi);
    emit(liste);
  }

  Future<void> sil (int kisiId) async {  // Arama textfiedline yazılan veriyi alttaki kişiler listesinde araması için yazdık !
    await krepo.sil(kisiId);
    kisileriYukle();  // Kişi vt' dan silindikten sonra arayüzde de silinsin diye yazdık !
  }

}