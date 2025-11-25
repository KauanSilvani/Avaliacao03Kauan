<?php
header('Content-Type: text/plain; charset=utf-8');

$titulo = $_POST['titulo'] ?? '';
$conteudo_resumo = $_POST['conteudo_resumo'] ?? '';
$link_completo = $_POST['link_completo'] ?? '';
$imagem_url = $_POST['imagem_url'] ?? '';
$autor = $_POST['autor'] ?? '';
$data_publicacao = date('Y-m-d'); 

if (empty($titulo) || empty($conteudo_resumo)) {
    http_response_code(400);
    die("Erro: Título e resumo são obrigatórios.");
}

try {
    $con = new PDO("mysql:host=localhost;dbname=avaliacao3;charset=utf8", "root", "");
    $con->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $sql = "INSERT INTO posts (titulo, conteudo_resumo, link_completo, imagem_url, autor, data_publicacao) 
            VALUES (:titulo, :conteudo_resumo, :link_completo, :imagem_url, :autor, :data_publicacao)";
    $qry = $con->prepare($sql);
    $qry->bindValue(":titulo", $titulo, PDO::PARAM_STR);
    $qry->bindValue(":conteudo_resumo", $conteudo_resumo, PDO::PARAM_STR);
    $qry->bindValue(":link_completo", $link_completo, PDO::PARAM_STR);
    $qry->bindValue(":imagem_url", $imagem_url, PDO::PARAM_STR);
    $qry->bindValue(":autor", $autor, PDO::PARAM_STR);
    $qry->bindValue(":data_publicacao", $data_publicacao, PDO::PARAM_STR);
    $qry->execute();

    echo "Post salvo com sucesso!";
} catch (PDOException $e) {
    http_response_code(500);
    echo "Erro ao inserir post: " . $e->getMessage();
}
?>