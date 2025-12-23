import 'package:flutter/material.dart';
import 'package:grocery/components/grocery_item_tile.dart';
import 'package:grocery/model/crad_model.dart';
import 'package:provider/provider.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<CradModel>(context);
    final favItems = value.shopItems.where((item) => item[4] == true).toList();

    if (favItems.isEmpty) {
      return const Center(child: Text("No favorite items yet"));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: favItems.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final item = favItems[index];
        return groceryItemTile(
          itemName: item[0],
          itemPrice: item[1],
          imagePath: item[2],
          color: item[3],
          isFavorite: item[4],
         
          onFavoritePressed: () {
            value.toggleFavorite(value.shopItems.indexOf(item));
          },
          onPressed: () {
            value.addItemToCart(value.shopItems.indexOf(item));
          },
        );
      },
    );
  }
}