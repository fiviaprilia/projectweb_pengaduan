<?php
// config.php
error_reporting(E_ALL);
ini_set('display_errors', 1);

$host = "localhost";
$user = "root";
$pass = "";
$db   = "db_pengaduan1";

$conn = new mysqli($host, $user, $pass, $db);
if ($conn->connect_error) {
    // selama debugging, boleh tampilkan error, nanti matikan display_errors
    die(json_encode(["success" => false, "message" => "Koneksi gagal: " . $conn->connect_error]));
}
?>
