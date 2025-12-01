import 'package:flutter/material.dart';
import 'package:helloworld/services/favorite_service.dart';

class FavoriteButton extends StatefulWidget {
  final String recipeId;

  const FavoriteButton({super.key, required this.recipeId});

  @override
  State<StatefulWidget> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  final FavoriteService _service = FavoriteService();
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkStatus();
  }

  void _checkStatus() async {
    bool isFav = await _service.isFavorite(widget.recipeId);
    if (mounted) {
      setState(() {
        _isFavorite = isFav;
      });
    }
  }

  void _toggle() async {
    await _service.toggleFavorite(widget.recipeId);
    _checkStatus();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: _toggle,
        icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border,
            color: _isFavorite ? Colors.red : Colors.white));
  }
}
