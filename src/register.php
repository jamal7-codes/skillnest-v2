<? $erreurs = [];
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $nom = trim($_POST['nom'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $mdp = $_POST['mdp'] ?? '';
    if ($nom === '') {
        $erreurs[] = 'Le nom est obligatoire.';
    }
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $erreurs[] = "L'email n'est pas valide.";
    }
    if (strlen($mdp) < 8) {
        $erreurs[] = '8 caractères minimum.';
    }
    if (!$erreurs) {
        try {
            $stmt = $pdo->prepare('INSERT INTO membres (nom, email, mot_de_passe) VALUES (:nom, :email, :mdp)');
            $stmt->execute(['nom' => $nom, 'email' => $email, 'mdp' => password_hash($mdp, PASSWORD_DEFAULT)]);
            header('Location: connexion.php');
            exit;
        } catch (PDOException $e) {
            if ($e->errorInfo[1] === 1062) {
                $erreurs[] = 'Cet email est déjà utilisé.';
            } else {
                throw $e;
            }
        }
    }
}
