<?php
include '../config.php';
session_start();
if (!isset($_SESSION['admin_id'])) {
    header("Location: ../admin_login.php");
    exit();
}

$sql = "SELECT * FROM pengaduan WHERE status = 'selesai'";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Pengaduan Selesai</title>
</head>
<body>
    <h2>Daftar Pengaduan yang Sudah Diverifikasi (Selesai)</h2>
    <a href="dashboard.php">⬅ Kembali ke Dashboard</a> |
    <a href="daftar_pengaduan.php">Daftar Semua Pengaduan</a>
    <br><br>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Nama Pelapor</th>
            <th>Isi Pengaduan</th>
            <th>Tanggal</th>
            <th>Status</th>
        </tr>
        <?php while ($row = $result->fetch_assoc()) { ?>
            <tr>
                <td><?= $row['id']; ?></td>
                <td><?= $row['nama']; ?></td>
                <td><?= $row['isi_pengaduan']; ?></td>
                <td><?= $row['tanggal_pengaduan']; ?></td>
                <td><?= ucfirst($row['status']); ?></td>
            </tr>
        <?php } ?>
    </table>
</body>
</html>
