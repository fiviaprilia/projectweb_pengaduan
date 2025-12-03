<?php
session_start();
if (!isset($_SESSION['admin_id'])) {
    header("Location: ../admin_login.php");
    exit();
}
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin</title>
</head>
<body>
    <h2>Selamat datang, <?= $_SESSION['admin_nama']; ?>!</h2>
    <a href="daftar_pengaduan.php">Lihat Semua Pengaduan</a> |
    <a href="verifikasi_selesai.php">Pengaduan Selesai</a> |
    <a href="logout.php">Logout</a>

</body>
</html>
