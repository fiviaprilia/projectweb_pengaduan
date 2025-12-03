<?php
include '../config.php';
session_start();
if (!isset($_SESSION['admin_id'])) {
    header("Location: ../admin_login.php");
    exit();
}

if (isset($_GET['id']) && isset($_GET['status'])) {
    $id = $_GET['id'];
    $status = $_GET['status'];

    $sql = "UPDATE pengaduan SET status='$status' WHERE id='$id'";
    if ($conn->query($sql)) {
        echo "<script>alert('Status pengaduan berhasil diperbarui!'); window.location='daftar_pengaduan.php';</script>";
    } else {
        echo "<script>alert('Gagal memperbarui status!'); window.location='daftar_pengaduan.php';</script>";
    }
}
?>
