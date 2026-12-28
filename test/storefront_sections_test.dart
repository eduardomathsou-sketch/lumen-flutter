import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lumen_store/store/catalog_api.dart';
import 'package:lumen_store/store/product_card.dart';
import 'package:lumen_store/store/store_chrome.dart';
import 'package:lumen_store/store/store_pages.dart';

import 'product_detail_test.dart' show account;

/// Catálogo com Feminino e Masculino que anota o filtro pedido.
class TwoSidedCatalog implements ProductsRepository {
  final requested = <int?>[];
  @override
  Future<List<StoreProduct>> listProducts({
    String? search,
    int? categoryId,
    int skip = 0,
    int limit = 20,
  }) async {
    requested.add(categoryId);
    return [
      StoreProduct(
        id: categoryId == 2 ? 20 : 10,
        name: categoryId == 2 ? 'Peruana texturizada' : 'Corset branco',
        description: '',
        price: 80,
        stock: 2,
      ),
    ];
  }

  @override
  Future<StoreProduct> product(int id) async => (await listProducts()).first;
  @override
  Future<List<StoreCategory>> categories() async => const [
    StoreCategory(1, 'Feminino'),
    StoreCategory(2, 'Masculino'),
  ];
}

void main() {
  testWidgets('Feminino and Masculino tiles ask for their category', (
    tester,
  ) async {
    final asked = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: CategoryTiles(onCategory: asked.add)),
      ),
    );
    await tester.tap(find.text('Feminino'));
    await tester.tap(find.text('Masculino'));
    expect(asked, ['femin', 'masculin']);
  });

  testWidgets('catalog opened from a shortcut is already filtered', (
    tester,
  ) async {
    final catalog = TwoSidedCatalog();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CatalogPage(
            repository: catalog,
            account: account(),
            onOpen: (_) {},
            onAdd: (_) {},
            initialCategory: 'masculin',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(catalog.requested.first, 2);
    expect(find.text('Peruana texturizada'), findsOneWidget);
    final masculino = tester.widget<ChoiceChip>(
      find.widgetWithText(ChoiceChip, 'Masculino'),
    );
    expect(masculino.selected, isTrue);
  });

  testWidgets('unknown shortcut category falls back to everything', (
    tester,
  ) async {
    final catalog = TwoSidedCatalog();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CatalogPage(
            repository: catalog,
            account: account(),
            onOpen: (_) {},
            onAdd: (_) {},
            initialCategory: 'infantil',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(catalog.requested.first, isNull);
  });

  testWidgets('menu and footer link to the store Instagram', (tester) async {
    final chosen = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(children: [StoreFooter(onSelect: chosen.add)]),
          endDrawer: StoreMenu(signedIn: false, onSelect: chosen.add),
        ),
      ),
    );
    expect(find.text('Loja online · Serra Talhada - PE'), findsOneWidget);
    await tester.tap(find.text('Instagram @use_lumenn'));
    tester.state<ScaffoldState>(find.byType(Scaffold)).openEndDrawer();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('@use_lumenn'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('@use_lumenn'));
    expect(chosen, ['instagram', 'instagram']);
  });
}
