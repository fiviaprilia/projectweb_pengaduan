<?php
error_reporting(0);
header('Content-Type: application/json');
include 'config.php';

// Query gabungkan pengaduan dengan users untuk mendapatkan nama user
$stmt = $conn->prepare("
    SELECT p.id_pengaduan, p.id_user, p.judul, p.isi_laporan, p.tanggal, p.status, u.nama AS nama_user
    FROM pengaduan p
    JOIN users u ON p.id_user = u.id
    ORDER BY p.tanggal DESC
");
$stmt->execute();
$result = $stmt->get_result();

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
