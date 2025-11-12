<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $pseudo = $_POST['pseudo'];
    $password = $_POST['password'];
    $cin = $_POST['cin'];
    $idFiscal = $_POST['id_fiscal'];
    $nom = $_POST['nom'];
    $prenom = $_POST['prenom'];
    $email = $_POST['email'];
    $association = $_POST['association'];
    
    $conn = new mysqli("localhost", "root", "", "association_projet");
    if ($conn->connect_error) {
        die("Échec de la connexion: " . $conn->connect_error);
    }
    
    $req = $conn->prepare("INSERT INTO responsables (pseudo, password, cin, id_fiscal, nom, prenom, email, association) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
    $req->bind_param("ssssssss", $pseudo, $password, $cin, $idFiscal, $nom, $prenom, $email, $association);
    
    if ($req->execute()) {
        echo "Inscription réussie !";
    } else {
        echo "Erreur: " . $req->error;
    }
    $req->close();
    $conn->close();
}
?>