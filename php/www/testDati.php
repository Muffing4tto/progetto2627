<?php
require_once "./session.php";
function user_exists(array $users, string $name): User|bool
{
    foreach ($users as $u) {
        if ($u->getUsername() === $name) return $u;
    }
    return false;
}

function validate_password(string $p)
{
    if (strlen($p) < 8) return false;
    return true;
}

require_once "./user.php";
header("Content-Type: application/json");
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $data = $_POST;
}

if (!file_exists("./data")) {
    file_put_contents("./data", serialize(array(new User("admin", password_hash("admin", PASSWORD_BCRYPT)))));
}
$users = unserialize(file_get_contents("./data"));

if (is_array($users)) {
    $username = $_POST["user"] ?? null;
$psw = $_POST["psw"] ?? null;

if ($psw === null) {
    $sessionUser = Session::getUsername();

    if ($sessionUser !== null && ($username === null || $username === $sessionUser)) {
        http_response_code(200);
        echo json_encode("you're authenticated");
        // header("Location: dashboard.php");
    } else {
        http_response_code(401);
        echo json_encode("not authenticated");
        // header("Location: index.php");
    }
    exit;
}

if ($username === null) {
    http_response_code(400);
    echo json_encode("Malformed request");
    // header("Location: index.php");
}



    $user = user_exists($users, $username);
    if ($user !== false) {
        if (password_verify($psw, $user->getPswHash())) {
            Session::login($user->getUsername());
            http_response_code(200);
            echo json_encode("login successful");
            // header("Location: dashboard.php");
        } else {
            http_response_code(401);
            echo json_encode("wrong credentials");
            // header("Location: index.php");
        }
    } else {
        if (validate_password($psw)) {
            $users[] = new User($username, password_hash("$psw", PASSWORD_BCRYPT));
            http_response_code(200);
            echo json_encode("successfully created user $username");
            file_put_contents("./data", serialize($users));
            // header("Location: dashboard.php");
        } else {
            http_response_code(401);
            echo json_encode("invalid password");
            // header("Location: index.php");
        }
    }
}
