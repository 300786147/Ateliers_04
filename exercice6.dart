abstract class Connectable {
  void connecter(String utilisateur);
  void deconnecter();
}

class ServeurAPI implements Connectable {
  @override
  void connecter(String utilisateur) {
    print('ServeurAPI : Connexion établie pour $utilisateur.');
  }

  @override
  void deconnecter() {
    print('ServeurAPI : Déconnexion réussie.');
  }
}

class BaseDeDonnees implements Connectable {
  @override
  void connecter(String utilisateur) {
    print('BaseDeDonnees : Utilisateur $utilisateur connecté à la Base de données.');
  }

  @override
  void deconnecter() {
    print('BaseDeDonnees : Déconnexion de la Base de données réussie.');
  }
}

void main() {
  var api = ServeurAPI();
  var bd  = BaseDeDonnees();

  var services = <Connectable>[api, bd];

  for (var s in services) {
    s.connecter('mamadou');
    s.deconnecter();
  }
}