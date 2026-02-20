import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PokemonDetailScreen extends StatefulWidget {
  final pokemonDetail;
  final Color color;
  final int heroTag; 

  const PokemonDetailScreen({Key? key, this.pokemonDetail, required this.color, required this.heroTag}) : super(key: key);

  @override
  State<PokemonDetailScreen> createState() => _PokemonDetailScreenState();
}

class _PokemonDetailScreenState extends State<PokemonDetailScreen> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: widget.color,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // BACK BUTTON
          Positioned(
            top: 40,
            left: 10,
            child: 
              IconButton(
                onPressed: (){
                  Navigator.pop(context);
                }, 
                icon: Icon(Icons.arrow_back, color: Colors.white, size: 30)
              )
          ),
          // HEADER NAME
          Positioned(
            top: 100,
            left: 20,
            child: 
              Text(
                widget.pokemonDetail["name"], 
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30
                ),
              )
          ),
          // HEADER TYPE
          Positioned(
            top: 150,
            left: 20,
            child: 
              Container(
                decoration: 
                  BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    color: Colors.black26
                  ),
                child: Padding(
                  padding: const EdgeInsets.only(left:  8.0, right: 8.0, top: 4.0, bottom: 4.0),
                  child: 
                    Text(widget.pokemonDetail['type'].join(','), style: 
                      TextStyle(
                        color: Colors.white
                      ),
                    ),
                ),
              ),
          ),
          // HEADER POKEBALL
          Positioned(
            top: height * 0.18,
            right: -30,
            child: Image.asset('images/pokeball.png', height: 200, fit: BoxFit.fitHeight)
          ),
          
          // BODY SECTION
          Positioned(
            bottom: 0,
            child: Container(
              width: width,
              height: height * 0.65,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                color: Colors.white
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: 30,),
                    // name
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width * 0.3,
                            child: Text("Name ", style: TextStyle(color: Colors.blueGrey, fontSize: 18)),
                          ),
                          Container(
                            width: width * 0.3,
                            child: Text(widget.pokemonDetail["name"],style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold))
                          )
                        ],
                      ),
                    ),
                    // heght
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width * 0.3,
                            child: Text("Height ", style: TextStyle(color: Colors.blueGrey, fontSize: 18)),
                          ),
                          Container(
                            width: width * 0.3,
                            child: Text(widget.pokemonDetail["height"],style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold))
                          )
                        ],
                      ),
                    ),
                    // weight
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width * 0.3,
                            child: Text("Weight ", style: TextStyle(color: Colors.blueGrey, fontSize: 18)),
                          ),
                          Container(
                            width: width * 0.3,
                            child: Text(widget.pokemonDetail["weight"],style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold))
                          )
                        ],
                      ),
                    ),
                    // spawn time
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width * 0.3,
                            child: Text("Spawn Time ", style: TextStyle(color: Colors.blueGrey, fontSize: 18)),
                          ),
                          Container(
                            width: width * 0.3,
                            child: Text(widget.pokemonDetail["spawn_time"],style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold))
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: width * 0.3,
                            child: Text("Weakness ", style: TextStyle(color: Colors.blueGrey, fontSize: 18)),
                          ),
                          Container(
                            width: width * 0.3,
                            child: Text(widget.pokemonDetail["weaknesses"].join(","),style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold))
                          )
                        ],
                      ),
                    )
                  ],
                ),
              )
            ),
          ),
          // HEADER IMG
          Positioned(
            top: height * 0.18, 
            left: (width / 2) - 100,
            child: 
              CachedNetworkImage(
                imageUrl: widget.pokemonDetail['img'], 
                height: 200, 
                fit: BoxFit.fitHeight
              )
          )
        ],
      ),
    );
  }
}