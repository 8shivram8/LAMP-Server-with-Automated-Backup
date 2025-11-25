<?php
$connection = mysqli_connect("localhost", "webuser", "Password@123", "webdata");

if ($connection) {
    echo "<h2 style='color:green;'>Database connection successful!</h2>";
} else {
    echo "<h2 style='color:red;'>Database connection failed!</h2>";
}
?>

