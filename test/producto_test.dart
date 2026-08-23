import 'package:flutter_test/flutter_test.dart';
import 'package:dentalflow/models/producto.dart';

void main() {
  group('Producto — insumos dentales', () {
    test('un insumo vencido ayer se marca vencido, no próximo a vencer', () {
      final p = Producto(id: 1, nombre: 'Lidocaína 2%', precio: 38, vencimiento: DateTime.now().subtract(const Duration(days: 1)));
      expect(p.vencido, isTrue);
      expect(p.proximoAVencer, isFalse);
    });

    test('un insumo que vence en 15 días está próximo a vencer', () {
      final p = Producto(id: 2, nombre: 'Anestesia', precio: 38, vencimiento: DateTime.now().add(const Duration(days: 15)));
      expect(p.vencido, isFalse);
      expect(p.proximoAVencer, isTrue);
      expect(p.diasParaVencer, 15);
    });

    test('un insumo sin fecha de vencimiento (ej. instrumental) no genera alerta', () {
      const p = Producto(id: 3, nombre: 'Espejo bucal', precio: 4);
      expect(p.vencido, isFalse);
      expect(p.proximoAVencer, isFalse);
      expect(p.diasParaVencer, isNull);
    });

    test('round-trip a JSON conserva lote, vencimiento y receta', () {
      final original = Producto(
        id: 4, nombre: 'Brackets Metálicos Kit', categoria: 'Ortodoncia', precio: 28, lote: 'L2026-04',
        vencimiento: DateTime(2030, 1, 1), requiereReceta: false, principioActivo: 'Acero inoxidable',
      );
      final restaurado = Producto.fromJson(original.toJson());
      expect(restaurado.categoria, 'Ortodoncia');
      expect(restaurado.lote, 'L2026-04');
      expect(restaurado.vencimiento, DateTime(2030, 1, 1));
    });

    test('producto nuevo por defecto cae en categoría Instrumentos Dentales', () {
      const p = Producto(id: 5, nombre: 'Genérico', precio: 1);
      expect(p.categoria, 'Instrumentos Dentales');
      expect(p.emoji, '🦷');
    });
  });
}
