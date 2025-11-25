<?php
header('Content-Type: text/plain; charset=utf-8');

$texto = $_POST['texto'] ?? '';
$nome_cliente = $_POST['nome_cliente'] ?? '';

if (empty($nome_cliente) || empty($texto)) {
    die("Erro: Nome e depoimento são obrigatórios.");
}

try {
    $con = new PDO("mysql:host=localhost;dbname=avaliacao3;charset=utf8", "root", "");
    $con->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);


    $sql = "INSERT INTO depoimentos (nome_cliente, texto) VALUES (:nome_cliente, :texto)";
    $qry = $con->prepare($sql);
    $qry->bindValue(":nome_cliente", $nome_cliente, PDO::PARAM_STR);
    $qry->bindValue(":texto", $texto, PDO::PARAM_STR);
    $qry->execute();

    echo "Depoimento salvo com sucesso!";
} catch (PDOException $e) {
    echo "Erro: " . $e->getMessage();
}
?>