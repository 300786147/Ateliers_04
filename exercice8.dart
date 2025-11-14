class Livre {
  String titre;
  String auteur;
  int _pages = 200; 
  static int totalLivres = 0;

  
  Livre(this.titre, this.auteur) {
    totalLivres += 1;
  }

  int get pages => _pages;

  void afficherInfos() {
    print('Titre: $titre, Auteur: $auteur, Pages: $pages');
  }

  static void afficherTotal() {
    print('Total de livres créés: $totalLivres');
  }
}

class Roman extends Livre {
  String genre;
  Roman(String titre, String auteur, this.genre) : super(titre, auteur);

  void afficherAvecGenre() {
    print('Titre: $titre, Auteur: $auteur, Genre: $genre, Pages: $pages');
  }
}

void main() {
  var l1 = Livre('Le tour du Monde', 'Colomb');
  var r1 = Roman('Tour Afrique', 'charles', 'Policier');
  var r2 = Roman('le prince de new york', 'Teddy', 'Aventure');

  l1.afficherInfos();
  r1.afficherAvecGenre();
  r2.afficherAvecGenre();

  Livre.afficherTotal();
}