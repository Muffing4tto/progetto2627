<?php
require_once __DIR__ . "/db.php";

$connection = Database::getConnection();

$query = 'SELECT u.hashed_psw FROM user_account u WHERE (u.username = :uname )';
$stmt = $connection->prepare($query);
$stmt->execute(array("uname" => "mrossi"));
$fetch = $stmt->fetch(PDO::FETCH_ASSOC);
var_dump($fetch["hashed_psw"]);
