import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/meal.dart';

class FavoriteMealsNotifer extends Notifier<List<Meal>> {
  @override
  List<Meal> build() => [];

  bool toggleMealFavoriteStatus(Meal meal) {
    if (state.contains(meal)) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider =
    NotifierProvider<FavoriteMealsNotifer, List<Meal>>(
      FavoriteMealsNotifer.new,
    );
