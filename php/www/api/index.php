<?php
require_once __DIR__ . "/../session.php";

const psw_reg = "/(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^\w\s]).{8,}$/";

function user_exists(array $users, string $name): User|bool
{
    foreach ($users as $u) {
        if ($u->getUsername() === $name) return $u;
    }
    return false;
}

function validate_password(string $p)
{
    //requires at least
    //one lowercase letter
    //one uppercase letter
    //one digit
    //one special charcater
    //with a total of at least 8 characters
    return preg_match(psw_reg, $p);
}

// require_once __DIR__ . "/../user.php";
header("Content-Type: application/json");
$method = $_SERVER["REQUEST_METHOD"];
$input = json_decode(file_get_contents('php://input'), true);
$path =  parse_url($_SERVER["REQUEST_URI"], PHP_URL_PATH);

require_once __DIR__ . "/../users.php";

switch ($method) {
    case "POST": {
            if (str_ends_with($path, "/login")) {
                $username = $input["user"] ?? "";
                $psw = $input["psw"] ?? "";

                if (password_verify($psw, Users::getPswFromID($username))) {
                    Session::login($username);
                    http_response_code(200);
                    echo json_encode(["message:" => "login successful"]);
                } else {
                    http_response_code(401);
                    echo json_encode(["error:" => "wrong credentials"]);
                }
                exit;
            }
            if (str_ends_with($path, "/register")) {
                $username = $input["user"] ?? "";
                $psw = $input["psw"] ?? "";
                if (Users::exists($username)) {
                    http_response_code(409);
                    echo json_encode(["error:" => "user already exists"]);
                    exit;
                }
                if (validate_password($psw)) {
                    http_response_code(201);
                    echo json_encode(["message:" => "successfully created user"]);
                    Users::register($username, $psw);
                } else {
                    http_response_code(400);
                    echo json_encode(["error:" => "invalid password"]);
                }
                exit;
            }
        }
}
http_response_code(500);
echo "{}";
