<?php
header('Content-Type: text/plain; charset=utf-8');

$id = $_GET['id'] ?? 0; 

if (empty($id) || !is_numeric($id)) {
    http_response_code(400);
    die("Erro: ID do depoimento inválido.");
}

try {
    $con = new PDO("mysql:host=localhost;dbname=avaliacao3;charset=utf8", "root", "");
    $con->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = "UPDATE depoimentos SET numero_curtidas = numero_curtidas + 1 WHERE id = :id";
    $qry = $con->prepare($sql);
    $qry->bindValue(":id", $id, PDO::PARAM_INT);
    $qry->execute();

    if ($qry->rowCount() > 0) {
        echo "Curtida registrada com sucesso!";
    } else {
        echo "Erro: Depoimento não encontrado.";
    }
} catch (PDOException $e) {
    http_response_code(500);
    echo "Erro ao curtir depoimento: " . $e->getMessage();
}
?>