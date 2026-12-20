import 'package:f7_ghi_chu/data/cai_dat.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('loads defaults and persists app settings', () async {
    SharedPreferences.setMockInitialValues({'sap_xep': 99});
    await CaiDat.instance.khoiTao();

    expect(CaiDat.instance.cheDoToi, isFalse);
    expect(CaiDat.instance.sapXep, KieuSapXep.moiNhat);
    expect(CaiDat.instance.soLanMo, 0);

    await CaiDat.instance.datCheDoToi(true);
    await CaiDat.instance.datSapXep(KieuSapXep.tieuDe);
    await CaiDat.instance.tangSoLanMo();

    expect(CaiDat.instance.cheDoToi, isTrue);
    expect(CaiDat.instance.sapXep, KieuSapXep.tieuDe);
    expect(CaiDat.instance.soLanMo, 1);
  });
}
