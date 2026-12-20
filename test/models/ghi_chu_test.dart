import 'package:f7_ghi_chu/models/ghi_chu.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GhiChu', () {
    test('toMap omits a null id and encodes bool and DateTime', () {
      final capNhatLuc = DateTime.fromMillisecondsSinceEpoch(123456789);
      final ghiChu = GhiChu(
        tieuDe: 'Tiêu đề',
        noiDung: 'Nội dung',
        ghim: true,
        capNhatLuc: capNhatLuc,
      );

      expect(ghiChu.toMap(), {
        'tieu_de': 'Tiêu đề',
        'noi_dung': 'Nội dung',
        'ghim': 1,
        'cap_nhat_luc': 123456789,
      });
    });

    test('fromMap decodes persisted values', () {
      final ghiChu = GhiChu.fromMap({
        'id': 7,
        'tieu_de': 'Tiêu đề',
        'noi_dung': 'Nội dung',
        'ghim': 1,
        'cap_nhat_luc': 123456789,
      });

      expect(ghiChu.id, 7);
      expect(ghiChu.tieuDe, 'Tiêu đề');
      expect(ghiChu.noiDung, 'Nội dung');
      expect(ghiChu.ghim, isTrue);
      expect(
        ghiChu.capNhatLuc,
        DateTime.fromMillisecondsSinceEpoch(123456789),
      );
    });

    test('fromMap supplies defaults for optional legacy fields', () {
      final ghiChu = GhiChu.fromMap({});

      expect(ghiChu.id, isNull);
      expect(ghiChu.tieuDe, isEmpty);
      expect(ghiChu.noiDung, isEmpty);
      expect(ghiChu.ghim, isFalse);
      expect(ghiChu.capNhatLuc, DateTime.fromMillisecondsSinceEpoch(0));
    });
  });
}
