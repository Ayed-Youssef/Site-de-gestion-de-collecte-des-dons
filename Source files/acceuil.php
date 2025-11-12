<?php
// Connexion à la base de données
$conn = new mysqli("localhost", "root", "", "association_projet");

// Vérifier la connexion
if ($conn->connect_error) {
    die("Échec de la connexion: " . $conn->connect_error);
}

// Récupérer les projets à afficher
$sql = "SELECT * FROM projets";
$result = $conn->query($sql);

?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - Projet de collecte de dons</title>
    <link rel="stylesheet" href="styleAcceuil.css">
</head>
<body>
    <!-- Titre centré -->
    <h1>Projets disponibles pour les dons</h1>
    
    <!-- Conteneur principal pour les projets et le formulaire -->
    <div class="container">
        <!-- Affichage des projets -->
        <div class="projects">
            <?php while ($row = $result->fetch_assoc()): ?>
                <div>
                    <h2><?php echo $row['nom_projet']; ?></h2>
                    <p><?php echo $row['description']; ?></p>
                    <p>Montant à collecter: <?php echo $row['montant_total']; ?> €</p>
                    <a href="inscription.php">S'inscrire en tant que donateur</a>
                </div>
            <?php endwhile; ?>
        </div>

        <!-- Formulaire de connexion pour responsable -->
        <div class="form-container">
            <h3>Connexion pour les responsables d'association</h3>
            <form action="connexion_responsable.php" method="POST">
                <label for="pseudo">Pseudo :</label>
                <input type="text" name="pseudo" required>
                <label for="password">Mot de passe :</label>
                <input type="password" name="password" required>
                <button type="submit">Se connecter</button>
            </form>
            <p>Si vous n'êtes pas encore inscrit, <a href="inscription.html">inscrivez-vous ici</a>.</p>
        </div>
    </div>

    <!-- Footer avec le copyright -->
    <footer>
        <p>&copy; <?php echo date("Y"); ?> - Tous droits réservés - Projet de collecte de dons</p>
    </footer>

</body>
</html>




<?php
$conn->close();
?>
