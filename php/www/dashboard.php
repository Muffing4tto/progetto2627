<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
</head>
<body>
    <?php
        require_once "./session.php";
        Session::start();
        if (!isset($_SESSION["username"])) header("Location: /");
        echo "<h1>Welcome ".$_SESSION['username']."</h1>";
    ?>
</body>
</html>