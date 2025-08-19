<?php
$servername = "localhost";  // Usually localhost
$username = "root";
$password = "";
$dbname = "travel_spot_db";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
    echo "Connected Not successfully";
}

// echo "Connected successfully";

$conn->close();
