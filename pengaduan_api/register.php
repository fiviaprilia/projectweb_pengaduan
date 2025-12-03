<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);

include 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $nama = $_POST['nama'];
    $username = $_POST['username'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $role = 'masyarakat'; // default role

    // Query ke tabel users
    $sql = "INSERT INTO users (nama, username, password, role) VALUES ('$nama', '$username', '$password', '$role')";

    if ($conn->query($sql) === TRUE) {
        echo json_encode([
            "success" => true,
            "message" => "Registrasi berhasil",
            "redirect" => "login_page.php"
        ]);
    } else {
        echo json_encode([
            "success" => false,
            "message" => "Gagal registrasi: " . $conn->error
        ]);
    }
}
?>
