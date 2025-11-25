<?php
header('Content-Type: application/json; charset=utf-8');
$con = new PDO("mysql:host=localhost;dbname=avaliacao3;charset=utf8", "root", "");
$sql = "SELECT * FROM depoimentos ORDER BY id DESC"; 
$qry = $con->prepare($sql);
$qry->execute();
$registros = $qry->fetchAll(PDO::FETCH_OBJ);
echo json_encode($registros);
?>