<?php
// non-aktifkan warning/notice sementara supaya output JSON tidak tercampur HTML
error_reporting(0);
header('Content-Type: application/json');

include 'config.php'; // pastikan file ini definisikan $conn (mysqli)

if (!isset($_GET['id_user'])) {
    echo json_encode([]); // tidak ada id_user -> kirim array kosong
    exit;
}

$id_user = intval($_GET['id_user']); // amankan input

// gunakan prepared statement untuk keamanan
$stmt = $conn->prepare("SELECT id_pengaduan, id_user, judul, isi_laporan, tanggal, status FROM pengaduan WHERE id_user = ? ORDER BY tanggal DESC");
$stmt->bind_param("i", $id_user);
$stmt->execute();
$result = $stmt->get_result();

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
