<?php
include 'config.php';
$pass = password_hash('12345', PASSWORD_DEFAULT);
$sql = "INSERT INTO users (nama, username, password, role) VALUES ('Admin Desa', 'admin', '$pass', 'admin')";
$conn->query($sql);
echo "Admin berhasil ditambahkan!";
?>
