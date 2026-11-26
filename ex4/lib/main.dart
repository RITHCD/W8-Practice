
import 'package:flutter/material.dart';
import 'jokes.dart';

Color appColor = Colors.green.shade300;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const JokeScreen(),
    );
  }
}

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {

  // Store the ID of the favorite joke
  String? favoriteJokeId;

  // Update the favorite joke
  void selectFavorite(String jokeId) {
    setState(() {
      if (favoriteJokeId == jokeId) {
        favoriteJokeId = null;
      } else {
        favoriteJokeId = jokeId;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),

      body: ListView.builder(
        itemCount: jokes.length,

        itemBuilder: (context, index) {
          final joke = jokes[index];

          return FavoriteCard(
            joke: joke,
            isFavorite: favoriteJokeId == joke.id,
            onFavoriteClick: () {
              selectFavorite(joke.id);
            },
          );
        },
      ),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteClick,
  });

  final Joke joke;
  final bool isFavorite;
  final VoidCallback onFavoriteClick;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: .5,
            color: Colors.grey,
          ),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),

      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(joke.description),
              ],
            ),
          ),

          IconButton(
            onPressed: onFavoriteClick,
            icon: Icon(
              isFavorite
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
