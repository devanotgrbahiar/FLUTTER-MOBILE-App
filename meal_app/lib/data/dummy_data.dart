import 'package:flutter/material.dart';
import 'package:meal_app/models/category.dart';
import 'package:meal_app/models/meal.dart';


const availableCategories = [
  Category(id: 'c1', title: 'Chicken Katsu', color: Colors.purple),
  Category(id: 'c2', title: 'Chicken Teriyaki', color: Colors.red),
  Category(id: 'c3', title: 'Fried Chicken', color: Colors.blue),
  Category(id: 'c4', title: 'Iced Tea', color: Colors.deepPurple),
  Category(id: 'c5', title: 'Salad', color: Colors.green),
  Category(id: 'c6', title: 'Dessert', color: Colors.orange),
  Category(id: 'c7', title: 'Breakfast', color: Colors.teal),
  Category(id: 'c8', title: 'Indian Food', color: Colors.brown),
  Category(id: 'c9', title: 'Fine Dessert', color: Colors.pink),
  Category(id: 'c10', title: 'Healthy Menu', color: Colors.lightGreen),
];

const dummyMeals = [
  // ===============================================
  // CATEGORY c1 — Chicken Katsu
  // ===============================================
  Meal(
    id: 'm1',
    categories: ['c1'],
    title: 'Chicken Katsu',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://asset.kompas.com/crops/9lFFaZvFAdwhz97zRL5-q62CHyU=/122x69:949x620/1200x800/data/photo/2021/07/10/60e8fa452ec7a.jpeg',
    duration: 25,
    ingredients: ['Chicken Breast', 'Egg', 'Flour', 'Breadcrumbs', 'Oil'],
    steps: ['Season chicken.', 'Coat in flour → egg → breadcrumbs.', 'Fry.'],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  // ===============================================
  // CATEGORY c2 — Chicken Teriyaki
  // ===============================================
  Meal(
    id: 'm2',
    categories: ['c2'],
    title: 'Chicken Teriyaki',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://akcdn.detik.net.id/visual/2023/08/24/chicken-teriyaki_169.jpeg?w=1200',
    duration: 30,
    ingredients: ['Chicken Thighs', 'Soy Sauce', 'Sugar', 'Garlic', 'Ginger'],
    steps: ['Cook chicken.', 'Add garlic & ginger.', 'Add sauce.'],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  // ===============================================
  // CATEGORY c3 — Fried Chicken
  // ===============================================
  Meal(
    id: 'm3',
    categories: ['c3'],
    title: 'Fried Chicken',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFOFZscMt38qGcvsmlqzRcm-ifwiELGNJ1bw&s',
    duration: 40,
    ingredients: ['Chicken', 'Spices', 'Flour', 'Oil'],
    steps: ['Season chicken.', 'Coat with flour.', 'Fry until crispy.'],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  // ===============================================
  // CATEGORY c4 — Iced Tea
  // ===============================================
  Meal(
    id: 'm4',
    categories: ['c4'],
    title: 'Iced Tea',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://hips.hearstapps.com/hmg-prod/images/delish-210419-iced-tea-02-landscape-jg-1619020612.jpg?crop=0.670xw:1.00xh;0.176xw,0&resize=1200:*',
    duration: 5,
    ingredients: ['Tea', 'Water', 'Sugar', 'Lemon', 'Ice'],
    steps: ['Brew tea.', 'Add sugar.', 'Cool.', 'Serve with ice.'],
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),

  // ===============================================
  // OTHER MENUS SAME AS BEFORE
  // ===============================================

  Meal(
    id: 'm5',
    categories: ['c5', 'c10'],
    title: 'Salad with Smoked Salmon',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2016/10/25/13/29/smoked-salmon-salad-1768890_1280.jpg',
    duration: 15,
    ingredients: ['Arugula', 'Salmon', 'Oil', 'Vinegar'],
    steps: ['Cut vegetables.', 'Add salmon.', 'Add dressing.'],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  Meal(
    id: 'm6',
    categories: ['c6'],
    title: 'Delicious Orange Mousse',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2017/05/01/05/18/pastry-2274750_1280.jpg',
    duration: 240,
    ingredients: ['Gelatine', 'Orange', 'Cream'],
    steps: ['Mix.', 'Chill.', 'Serve.'],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm7',
    categories: ['c7'],
    title: 'Pancakes',
    affordability: Affordability.affordable,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/07/10/21/23/pancake-3529653_1280.jpg',
    duration: 20,
    ingredients: ['Flour', 'Milk', 'Egg'],
    steps: ['Mix.', 'Cook on pan.'],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm8',
    categories: ['c8'],
    title: 'Indian Chicken Curry',
    affordability: Affordability.pricey,
    complexity: Complexity.challenging,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/06/18/16/05/indian-food-3482749_1280.jpg',
    duration: 35,
    ingredients: ['Chicken', 'Spices', 'Coconut Milk'],
    steps: ['Cook chicken.', 'Add spices.', 'Add coconut milk.'],
    isGlutenFree: true,
    isVegan: false,
    isVegetarian: false,
    isLactoseFree: true,
  ),

  Meal(
    id: 'm9',
    categories: ['c9'],
    title: 'Chocolate Souffle',
    affordability: Affordability.affordable,
    complexity: Complexity.hard,
    imageUrl:
        'https://cdn.pixabay.com/photo/2014/08/07/21/07/souffle-412785_1280.jpg',
    duration: 45,
    ingredients: ['Chocolate', 'Milk', 'Eggs'],
    steps: ['Mix.', 'Bake.'],
    isGlutenFree: false,
    isVegan: false,
    isVegetarian: true,
    isLactoseFree: false,
  ),

  Meal(
    id: 'm10',
    categories: ['c2', 'c5', 'c10'],
    title: 'Asparagus Salad with Tomatoes',
    affordability: Affordability.luxurious,
    complexity: Complexity.simple,
    imageUrl:
        'https://cdn.pixabay.com/photo/2018/04/09/18/26/asparagus-3304997_1280.jpg',
    duration: 30,
    ingredients: ['Asparagus', 'Tomatoes', 'Oil'],
    steps: ['Cut.', 'Cook.', 'Mix.'],
    isGlutenFree: true,
    isVegan: true,
    isVegetarian: true,
    isLactoseFree: true,
  ),
];