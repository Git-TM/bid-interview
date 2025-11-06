## Fonctionnement

### Structure des fichiers
- Un dossier spec avec mes tests second_price_auction_spec.rb, et le spec_helper 
- second_price_auction.rb (Classe qui permet de lancer mon programme a partir d'une liste de personnes qui encherissent et un prix de reserve)
- main.rb (Fichier qui définit ceux qui encherissent, et lance le programme)


### Comment lancer mon programme ?

Dans le fichier main.rb, vous pourrez définir la liste des participants et leurs encheres.


```ruby
bidders = {
  "Axel" => [110, 130],
  "Béatrice" => [],
  "Corentin" => [125],
}
```

Le nom de celui qui enchérit doit etre une String, et les prix des entiers comme montré sur l'exemple. 

Pour lancer le programme, aller a la racine du projet bid-interview et lancer la commande :

```ruby
ruby main.rb
```

## Mes partis pris
- Je code en anglais car c'est la norme, mais j'aurai pu en francais si administration francaise.
- Mise en place de Rspec et quelques tests sur l'efficacité de mon programme et validations des inputs
- Découpage en fonctions unitaires pour avoir une lisibilité du programme et de la fonction simulate
- Un premier jet de validation pour détecter des erreurs sur la liste des enchères que l'on passe


## Les limites de mon programme :
- Si on met deux fois la meme clef dans la variable bidders alors cela ne lève pas d'erreur. Il faudrait définir mes bidders en Array d'Array pour pouvoir déterminer si il y'a duplication de donnée.
- Les encheres doivent etre des prix "ronds", des entiers positifs. On pourrait avoir envie d'afficher des centimes également.
- Pas tres pratique pour des non-devs d'aller définir des variables dans le fichier main.rb
