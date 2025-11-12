<?php 
session_start();

// Vérifier si le responsable est authentifié
if (!isset($_SESSION['responsable_id'])) {
    header("Location: connexion_responsable.php");
    exit();
}

$conn = new mysqli("localhost", "root", "", "association_projet");

// Vérifier la connexion
if ($conn->connect_error) {
    die("Échec de la connexion: " . $conn->connect_error);
}

// Récupérer les projets du responsable
$sql = "SELECT * FROM projets WHERE responsable_id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $_SESSION['responsable_id']);
$stmt->execute();
$result = $stmt->get_result();

// Récupérer les informations du responsable pour l'affichage de son profil
$responsable_sql = "SELECT * FROM responsables WHERE id = ?";
$responsable_stmt = $conn->prepare($responsable_sql);
$responsable_stmt->bind_param("i", $_SESSION['responsable_id']);
$responsable_stmt->execute();
$responsable_result = $responsable_stmt->get_result();
$responsable_data = $responsable_result->fetch_assoc();

// Vérifier la suppression d'un projet
if (isset($_GET['delete_projet_id'])) {
    $projet_id = $_GET['delete_projet_id'];

    // Vérifier si le projet a des dons
    $don_sql = "SELECT COUNT(*) FROM dons WHERE projet_id = ?";
    $don_stmt = $conn->prepare($don_sql);
    $don_stmt->bind_param("i", $projet_id);
    $don_stmt->execute();
    $don_result = $don_stmt->get_result();
    $don_count = $don_result->fetch_row()[0];

    if ($don_count == 0) {
        // Si aucun don n'a été effectué, supprimer le projet
        $delete_sql = "DELETE FROM projets WHERE id = ?";
        $delete_stmt = $conn->prepare($delete_sql);
        $delete_stmt->bind_param("i", $projet_id);
        
        if ($delete_stmt->execute()) {
            echo "<script>alert('Le projet a été supprimé avec succès.'); window.location.href = 'gestion_projets.php';</script>";
        } else {
            echo "Erreur lors de la suppression du projet.";
        }
        $delete_stmt->close();
    } else {
        echo "<script>alert('Impossible de supprimer ce projet car des dons ont été effectués.');</script>";
    }

    $don_stmt->close();
}
?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Projets</title>
    <link rel="stylesheet" href="ajouter_projet.css">
</head>
<body>
    <nav>
        <ul>
            <li><a href="profil_responsable.php">Mon Profil</a></li>
        </ul>
    </nav>

    <h1>Mes Projets</h1>

    <!-- Affichage des projets -->
    <?php while ($row = $result->fetch_assoc()): ?>
        <div class="projet">
            <h2><?php echo $row['nom_projet']; ?></h2>
            <p><?php echo $row['description']; ?></p>
            <p>Montant total à collecter : <?php echo $row['montant_total']; ?> €</p>

            <!-- Bouton pour afficher les donateurs -->
            <form action="visualiser_donateurs.php" method="GET">
                <input type="hidden" name="projet_id" value="<?php echo $row['id']; ?>">
                <button type="submit">Voir les donateurs</button>
            </form>

            <!-- Bouton de suppression du projet -->
            <form action="ajouter_projet.php" method="GET" onsubmit="return confirm('Êtes-vous sûr de vouloir supprimer ce projet ?');">
                <input type="hidden" name="delete_projet_id" value="<?php echo $row['id']; ?>">
                <button type="submit" style="background-color: red; color: white;">Supprimer ce projet</button>
            </form>
        </div>
    <?php endwhile; ?>

    <hr>
    <!-- Formulaire pour ajouter un projet -->
    <h2>Ajouter un Nouveau Projet</h2>
    <form action="ajouter_projet.php" method="POST">
        <label for="nom_projet">Nom du projet :</label>
        <input type="text" name="nom_projet" required><br>

        <label for="description">Description :</label>
        <textarea name="description" required></textarea><br>

        <label for="montant_total">Montant total à collecter :</label>
        <input type="number" name="montant_total" required><br>

        <button type="submit">Ajouter le projet</button>
    </form>
</body>
</html>

<?php
$stmt->close();
$responsable_stmt->close();
$conn->close();
?>
