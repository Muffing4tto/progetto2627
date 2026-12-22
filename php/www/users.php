<?php
require_once __DIR__ . "/db.php";

class Users
{
    public static function getPswFromID(string $uname) : string|bool
    {
        $connection = Database::getConnection();

        $query = 'SELECT u.hashed_psw FROM USER_ACCOUNT u WHERE (u.username = :uname )';
        $stmt = $connection->prepare($query);
        $stmt->execute(array("uname" => $uname));
        $fetch = $stmt->fetch(PDO::FETCH_ASSOC);
        if (isset($fetch["hashed_psw"])) return $fetch["hashed_psw"];
        return false;
    }

    public static function exists(string $uname) : bool
    {
        $connection = Database::getConnection();

        $query = 'SELECT COUNT(*) num FROM USER_ACCOUNT u WHERE (u.username = :uname )';
        $stmt = $connection->prepare($query);
        $stmt->execute(array("uname" => $uname));
        $fetch = $stmt->fetch(PDO::FETCH_ASSOC);
        if (isset($fetch["num"])) return ($fetch["num"] > 0);
        return false;
    }

    public static function register(string $uname, string $psw) : void
    {
        $connection = Database::getConnection();

        $query = 'INSERT INTO USER_ACCOUNT (hashed_psw, username) VALUES ( :psw , :uname )';
        $stmt = $connection->prepare($query)->execute(array("psw"=> password_hash("$psw", PASSWORD_BCRYPT), "uname" => $uname));
    }
}
