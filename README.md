Projet DevOps CI/CD pour une application Cloud-IoT
1. Présentation
Ce projet vise à mettre en place une infrastructure DevOps CI/CD pour une application IoT afin d'automatiser progressivement les tests, la construction et le déploiement.
2. Objectifs
- Étudier et choisir une application IoT existante.
- Gérer le code avec Git et GitHub.
- Conteneuriser l'application avec Docker.
- Automatiser les vérifications et les tests avec un pipeline CI.
- Préparer la livraison et le déploiement continu (CD).
- Documenter les étapes et les résultats.
3. Applications IoT étudiées
Candidat 1 — IoT Sensor Dashboard
Dépôt : https://github.com/xjasonlyu/iot-sensor-dashboard

Tableau de bord IoT utilisant notamment React, Express, PostgreSQL et MQTT. Le projet propose une configuration Docker Compose pour lancer plusieurs services.
Candidat 2 — ESP32 IoT Monitoring Dashboard
Dépôt : https://github.com/InnoDataNiako/esp32-iot-monitoring-dashboard

Tableau de bord de surveillance IoT utilisant Python, Flask et Socket.IO, pour afficher des mesures comme la température et l'humidité. Le contenu du dépôt et ses prérequis seront vérifiés avant le choix final.

Statut : les applications sont à l'étude. L'application retenue sera indiquée ici après validation par l'équipe.
4. Technologies envisagées
- Git et GitHub : gestion du code source.
- Docker : environnement d'exécution reproductible.
- GitHub Actions ou Jenkins : automatisation du pipeline CI/CD.
- Outils de test adaptés à l'application : vérification du fonctionnement.
- Jira : organisation et suivi des tâches.
Les outils définitifs seront confirmés pendant la mise en œuvre.
5. Étapes du projet
1. Organiser les tâches et les responsabilités dans Jira.
2. Comparer les applications IoT et choisir une application.
3. Cloner le dépôt choisi et vérifier le fonctionnement local.
4. Ajouter ou adapter les tests automatisés.
5. Créer et tester le Dockerfile et, si nécessaire, Docker Compose.
6. Configurer le pipeline CI pour exécuter les vérifications et les tests.
7. Préparer le pipeline CD et l'environnement de déploiement.
8. Tester l'ensemble et documenter les résultats.
6. Membres de l'équipe
- Hajar
- Hind
- Yasmine
7. État d'avancement
- [x] Création du projet Jira et du tableau Kanban
- [x] Identification de deux applications IoT candidates
- [ ] Validation de l'application à retenir
- [ ] Création et vérification du dépôt de travail
- [ ] Exécution locale de l'application
- [ ] Conteneurisation avec Docker
- [ ] Mise en place des tests automatisés
- [ ] Configuration du pipeline CI/CD
- [ ] Tests finaux et documentation
Mettre à jour les cases uniquement lorsque chaque étape est réellement terminée.

8. Licence et attribution
Les applications candidates appartiennent à leurs auteurs respectifs. Avant de réutiliser du code, vérifier la licence et respecter les conditions d'attribution. La licence de ce dépôt de projet sera définie par l'équipe et l'encadrant.
