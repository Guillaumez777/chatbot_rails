# Chatbot Rails

Application de chatbot simple construite avec Ruby on Rails.

## Fonctionnalites

- Interface de discussion web (utilisateur + bot)
- Historique des messages stocke en base SQLite
- Validation des messages (contenu obligatoire, taille max)
- Reponse automatique du bot (mode local, sans API externe)

## Structure principale

- `app/controllers/chats_controller.rb` : logique du chat
- `app/models/message.rb` : modele de message
- `app/views/chats/index.html.erb` : interface utilisateur
- `db/migrate/20260507150000_create_messages.rb` : creation de la table des messages
- `config/routes.rb` : route racine vers le chat

## Lancer le projet

1. Installer les gems:

   ```bash
   bundle install
   ```

2. Creer la base puis appliquer la migration:

   ```bash
   rails db:create db:migrate
   ```

3. Demarrer le serveur:

   ```bash
   rails server
   ```

4. Ouvrir `http://localhost:3000`

## Prochaine etape recommandee

Connecter le chatbot a une API d'IA (OpenAI, Mistral, etc.) dans la methode `generate_reply` du controleur.
