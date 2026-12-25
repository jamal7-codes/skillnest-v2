<?php
// Page de test de l'environnement : à supprimer quand tout marche.
try {
 $pdo = new PDO('mysql:host=db;dbname=skillnest;charset=utf8mb4', 'root', 'root');
 echo 'Connexion réussie ! Version de MySQL : ' . $pdo->query('SELECT VERSION()')->fetchColumn();
} catch (PDOException $e) {
 echo 'Erreur de connexion : ' . $e->getMessage();
}
