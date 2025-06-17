import 'package:cloud_firestore/cloud_firestore.dart';

class BannedCharacters {
  static const List<String> bannedCharactersList = [
    // Marvel Characters
    "Iron Man", "Hulk", "Thor", "Spider Man", "Spider man", "Captain America",
    "Black Panther",
    "Doctor Strange", "Deadpool", "Wolverine", "Loki", "Hawkeye",
    "Scarlet Witch",
    "Vision", "Ant-Man", "Black Widow", "Nick Fury", "Star-Lord", "Gamora",
    "Rocket Raccoon", "Groot", "Drax", "Shang-Chi", "Moon Knight", "Ms. Marvel",
    "She-Hulk", "Daredevil", "The Punisher", "Silver Surfer", "Magneto",

    // DC Characters
    "Superman", "super man", "Iron Man", "Ironman", "Batman", "Wonder Woman",
    "The Flash",
    "Green Lantern",
    "Aquaman",
    "Cyborg", "Joker", "Harley Quinn", "Lex Luthor", "Catwoman", "Shazam",
    "Black Adam", "Darkseid", "Green Arrow", "Robin", "Batgirl", "Nightwing",
    "Bane", "Riddler", "Penguin", "Poison Ivy", "Two-Face",

    // Disney Characters
    "Mickey Mouse", "Minnie Mouse", "Donald Duck", "Goofy", "Pluto", "Simba",
    "Mufasa", "Ariel", "Belle", "Beast", "Cinderella", "Snow White",
    "Aladdin", "Jasmine", "Genie", "Rapunzel", "Moana", "Elsa", "Anna", "Olaf",
    "Hercules", "Hades", "Pocahontas", "Mulan", "Tiana", "Dumbo", "Pinocchio",

    // Pixar Characters
    "Woody", "Buzz Lightyear", "Lightning McQueen", "Sully", "Mike Wazowski",
    "Remy", "Nemo", "Dory", "Marlin", "Merida", "WALL-E",
    "Carl Fredricksen",
    "Russell", "Mr. Incredible", "Elastigirl", "Dash", "Violet", "Jack Jack",

    // Looney Tunes Characters
    "Bugs Bunny", "Daffy Duck", "Tweety", "Sylvester", "Elmer Fudd",
    "Porky Pig",
    "Speedy Gonzales", "Marvin the Martian", "Foghorn Leghorn",

    // Cartoon Network Characters
    "Ben 10", "Johnny Bravo", "Dexter", "Dee Dee", "Samurai Jack",
    "The Powerpuff Girls",
    "Courage the Cowardly Dog", "Eddy", "Jake the Dog",
    "Finn the Human",

    // Nickelodeon Characters
    "SpongeBob", "Patrick Star", "Squidward", "Mr. Krabs", "Sandy Cheeks",
    "Plankton",
    "Danny Phantom", "Jimmy Neutron", "Timmy Turner", "Cosmo", "Wanda", "Aang",
    "Zuko", "Katara", "Toph", "Sokka", "Korra",

    // Anime Characters
    "Goku", "Vegeta", "Naruto", "Sasuke", "Sakura", "Kakashi", "Luffy", "Zoro",
    "Ichigo", "Light Yagami", "Edward Elric", "Alphonse Elric", "Inuyasha",
    "Sailor Moon", "Shinji Ikari", "Astro Boy", "Doraemon", "Pikachu",
    "Ash Ketchum",
    "Mewtwo", "Charizard",

    // Video Game Characters
    "Mario", "Luigi", "Bowser", "Peach", "Yoshi", "Donkey Kong", "Kirby",
    "Link",
    "Zelda", "Ganondorf", "Samus Aran", "Fox McCloud", "Solid Snake", "Kratos",
    "Nathan Drake", "Master Chief", "Cortana", "Marcus Fenix", "Lara Croft",
    "Geralt of Rivia", "Sonic", "Tails", "Shadow", "Ezio Auditore", "Altair",
    "Agent 47", "Ryu", "Ken", "Chun-Li", "Scorpion", "Sub-Zero", "Pac-Man",

    // Famous Comics & Movie Characters
    "Sherlock Holmes", "Dracula", "Frankenstein", "James Bond", "Godzilla",
    "King Kong", "Predator", "Terminator", "John Wick", "Indiana Jones",
    "Darth Vader", "Yoda", "Luke Skywalker", "Han Solo", "Chewbacca",
    "R2-D2", "C-3PO", "Leia Organa", "Kylo Ren", "Obi-Wan Kenobi",

    // TV Show Characters
    "Homer Simpson", "Marge Simpson", "Bart Simpson", "Lisa Simpson",
    "Maggie Simpson",
    "Rick Sanchez", "Morty Smith", "BoJack Horseman", "Peter Griffin",
    "Stewie Griffin",
    "Eric Cartman", "Kenny McCormick", "Stan Marsh", "Kyle Broflovski",

    // Miscellaneous & Trademarked Mascots
    "Ronald McDonald", "Barney the Dinosaur", "Thomas the Tank Engine",
    "Winnie the Pooh",
    "Tigger", "Eeyore", "Paddington Bear", "Garfield", "Snoopy",
    "Charlie Brown",
    "Hatsune Miku", "Shrek", "Fiona", "Donkey", "Puss in Boots"
  ];

  static String? isBannedAdvanced(String input) {
    // Return null if the input is empty
    if (input.trim().isEmpty) {
      return null;
    }

    // Trim and convert input to lowercase
    input = input.toLowerCase().trim();

    // Split the input into words
    List<String> words = input.split(RegExp(r'\s+')); // Split by whitespace

    for (String bannedCharacter in bannedCharactersList) {
      String lowerBannedCharacter = bannedCharacter.toLowerCase();

      // Check for exact matches in the list of words
      if (words.contains(lowerBannedCharacter)) {
        return bannedCharacter; // Return the matched banned character
      }

      // Check for similarity using Levenshtein Distance
      int distance = _levenshteinDistance(input, lowerBannedCharacter);
      if (distance <= 2 && lowerBannedCharacter.length > 1) {
        // Ensure the banned character is longer than 1 character
        return bannedCharacter; // Return the similar banned character
      }
    }

    return null; // Return null if no match is found
  }

  /// Calculates the Levenshtein Distance between two strings.
  static int _levenshteinDistance(String a, String b) {
    return const ListEquality().equals(a.runes.toList(), b.runes.toList())
        ? 0
        : _computeDistance(a.runes.toList(), b.runes.toList());
  }

  static int _computeDistance(List<int> a, List<int> b) {
    if (a.isEmpty) return b.length;
    if (b.isEmpty) return a.length;

    List<int> v0 = List<int>.filled(b.length + 1, 0);
    List<int> v1 = List<int>.filled(b.length + 1, 0);

    for (int i = 0; i < v0.length; i++) {
      v0[i] = i;
    }

    for (int i = 0; i < a.length; i++) {
      v1[0] = i + 1;

      for (int j = 0; j < b.length; j++) {
        int cost = (a[i] == b[j]) ? 0 : 1;
        v1[j + 1] = [v1[j] + 1, v0[j + 1] + 1, v0[j] + cost]
            .reduce((x, y) => x < y ? x : y);
      }

      for (int j = 0; j < v0.length; j++) {
        v0[j] = v1[j];
      }
    }

    return v1[b.length];
  }
}
