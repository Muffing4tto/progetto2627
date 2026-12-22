<?php
require_once __DIR__ . "/db.php";

class User
{
    private array $info;

    public function __construct(string $uname)
    {
        $connection = Database::getConnection();

        $query = 'SELECT * FROM user_account u WHERE (u.username = :uname )';
        $stmt = $connection->prepare($query);
        $stmt->execute(array("uname" => $uname));
        $this->info = $stmt->fetch(PDO::FETCH_ASSOC);
    }
}
