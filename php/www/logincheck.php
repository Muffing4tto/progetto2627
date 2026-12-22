<?php
require_once "./session.php";
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (isset($_POST["user"])) $user = $_POST["user"];
    if (isset($_POST["psw"])) $psw = $_POST["psw"];

    $url = "http://localhost:". $_SERVER["SERVER_PORT"] ."/api/login";
    $payload = json_encode(['user' => $user, 'psw' => $psw]);
    // die;

    $ch = curl_init($url);


    curl_setopt_array($ch, [
        CURLOPT_POST           => true,
        CURLOPT_POSTFIELDS     => $payload,
        CURLOPT_HTTPHEADER     => ['Content-Type: application/json'],
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_CONNECTTIMEOUT => 5,
        CURLOPT_TIMEOUT        => 10,
    ]);
   $result = curl_exec($ch);
    if ($result === false) {
        echo "Errore cURL: " . curl_error($ch);
    } else {
        $httpCode = curl_getinfo($ch, CURLINFO_RESPONSE_CODE);
        if ($httpCode === 200) {
            curl_close($ch);
            Session::start();
            $_SESSION["username"] = $user;
            header('Location: index.php');
            exit;
        }
        header("Location: index.php?error=$httpCode");
        // echo $result;
    }
    curl_close($ch);
}
