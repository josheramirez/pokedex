import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart' show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pokemon/main.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  var pokeApi = "https://raw.githubusercontent.com/Biuni/PokemonGO-Pokedex/master/pokedex.json";
  List pokedex = [];

  @override
  void initState() {
    super.initState();
    if(mounted){
      fetchPokemonData();
    }
  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset('images/pokeball.png', width: 200, fit: BoxFit.fitWidth)
          ),
          Positioned(
            top: 80,
            left: 20,
            child: Text("Pokedex",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
            )
          ),
          Positioned(
            top: 150,
            bottom: 0,
            width: width,
            child: Column(
              children: [
                pokedex.isNotEmpty ? 
                  Expanded (
                      child:  
                        GridView.builder(
                          gridDelegate: 
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.4,
                            ), 
                          itemCount: pokedex.length,
                          itemBuilder: (context, index){
                            var type = pokedex[index]['type'][0];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.green,
                                  borderRadius: BorderRadius.all(Radius.circular(20))
                                ),
                                child: Stack(
                                  children: [
                                    // pokeball
                                    Positioned(
                                      bottom: -10,
                                      right: -10,
                                      child: Image.asset('images/pokeball.png',
                                       height: 100, 
                                       fit: BoxFit.fitHeight
                                      )
                                    ),
                                    // pokemon name
                                    Positioned(
                                      top: 20,
                                      left: 10,
                                      child: Text(
                                        pokedex[index]['name'],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      )
                                    ),
                                    // pokemon type
                                    Positioned(
                                      top: 45,
                                      left: 15,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(20)),
                                          color: Colors.black26
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 4.0, bottom: 4.0),
                                          child: Text(
                                            type.toString()
                                          ),
                                        ),
                                      )
                                    ),
                                    // pokemon img
                                    Positioned(
                                      bottom: 5,
                                      right: 5,
                                      child: CachedNetworkImage(
                                        imageUrl: pokedex[index]['img'],
                                        height: 100,
                                        fit: BoxFit.fitHeight,
                                      )
                                    )
                                  ]
                                ),
                              ),
                            );
                          },
                        ),
                  )
                  : 
                  Center(
                    child: CircularProgressIndicator(),
                  ) 
              ],
                    ),
          ),
        ]
      )
    );
  }

  void fetchPokemonData(){
    var url =Uri.https("raw.githubusercontent.com","/Biuni/PokemonGO-Pokedex/master/pokedex.json");
    http.get(url).then((value){
      if (value.statusCode == 200) {
        var decodedJsonData = jsonDecode(value.body);
        pokedex = decodedJsonData['pokemon'];
        print(pokedex[0]);
        setState(() {
          
        });
      }                                                            
      }
    );
  }
}