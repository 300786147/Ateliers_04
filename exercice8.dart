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

  void main() {
  var l1 = Livre('Le Monde', 'illiasa');
  var r1 = Roman('un voyage en Afrique', 'shmurda', 'Policier');
  var r2 = Roman('le tour d'Europe', 'Alkla', 'Aventure');


