<?php
include '../config.php';
session_start();
if (!isset($_SESSION['admin_id'])) {
    header("Location: ../admin_login.php");
    exit();
}

$sql = "SELECT * FROM pengaduan";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Daftar Pengaduan</title>
</head>
<body>
    <h2>Daftar Pengaduan Masyarakat</h2>
    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>Nama Pelapor</th>
            <th>Isi Pengaduan</th>
            <th>Status</th>
            <th>Aksi</th>
        </tr>
        <?php while ($row = $result->fetch_assoc()) { ?>
            <tr>
                <td><?= $row['id']; ?></td>
                <td><?= $row['nama']; ?></td>
                <td><?= $row['isi_pengaduan']; ?></td>
                <td><?= $row['status']; ?></td>
                <td>
                    <a href="verifikasi_pengaduan.php?id=<?= $row['id']; ?>&status=proses">Proses</a> |
                    <a href="verifikasi_pengaduan.php?id=<?= $row['id']; ?>&status=selesai">Selesai</a> |
                    <a href="verifikasi_pengaduan.php?id=<?= $row['id']; ?>&status=tolak">Tolak</a>
                </td>
            </tr>
        <?php } ?>
    </table>
</body>
</html>
