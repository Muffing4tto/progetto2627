<?php
    require_once "./session.php";
    Session::start();
    if (isset($_SESSION['username'])) header('Location: dashboard.php');
?>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login page</title>
    <link rel="stylesheet" href="bootstrap.min.css">
    <!-- <link href="https://cdn.jsdelivr.net/npm/bootstrap@6.0.0-alpha.1/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-B/GM4XqrwHnWXNOWMbloTmrYXZg10cakYGmpfsR/bbzQ6JAJI4ihuyADKLnBgrCe" crossorigin="anonymous"> -->
    <link rel="stylesheet" href="core.css">
    <script src="core.js"></script>
</head>

<body>
    <div class="container">
        <h1 class="text-center">Login (WIP)</h1>
        <div class="container">
            <form action="./logincheck.php" method="post" class="form-horizontal d-grid gap-10 login-form col-12 md:col-12 lg:col-8">
                <div class="form-group">
                    <label for="user" class="form-label">Username</label>
                    <input type="text" class="form-control" name="user" id="user" placeholder="user">
                </div>
                <div class="form-group">
                    <label for="pwd" class="form-label">Password:</label>
                    <div style="display: flex;">
                        <input type="password" class="form-control" id="pwd" name="psw" placeholder="password">
                        <button onclick="togglePsw()" style="padding: 0 10px;" type="button">h</button>
                    </div>
                </div>
                <div class="form-group">
                    <button type="submit" class="btn btn-default">Submit</button>
                </div>
        </div>
        </form>
    </div>
</body>

</html>