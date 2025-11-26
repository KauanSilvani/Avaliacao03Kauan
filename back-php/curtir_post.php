<?php
header('Content-Type: text/plain; charset=utf-8');

$id = $_GET['id'] ?? 0;

if (!is_numeric($id) || $id <= 0) {
    http_response_code(400);
    die("ID inválido");
}

try {
    $con = new PDO("mysql:host=localhost;dbname=avaliacao3;charset=utf8", "root", "");
    $con->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // NOME DA COLUNA CORRETO
    $sql = "UPDATE posts SET numero_curtidas = numero_curtidas + 1 WHERE id = :id";
    $stmt = $con->prepare($sql);
    $stmt->bindValue(':id', $id, PDO::PARAM_INT);
    $stmt->execute();

    echo "Curtida registrada com sucesso!";
} catch (Exception $e) {
    http_response_code(500);
    echo "Erro: " . $e->getMessage();
}
?>