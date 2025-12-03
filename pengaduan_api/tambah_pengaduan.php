<?php
include 'config.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $id_user = $_POST['id_user'];
    $judul = $_POST['judul'];
    $isi_laporan = $_POST['isi_laporan'];
    $tanggal = date('Y-m-d');
    $status = 'menunggu';

    $sql = "INSERT INTO pengaduan (id_user, judul, isi_laporan, tanggal, status)
            VALUES ('$id_user', '$judul', '$isi_laporan', '$tanggal', '$status')";

    if ($conn->query($sql) === TRUE) {
        echo json_encode(["success" => true, "message" => "Pengaduan berhasil dikirim"]);
    } else {
        echo json_encode(["success" => false, "message" => "Gagal kirim pengaduan: " . $conn->error]);
    }
}
?>
