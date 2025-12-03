<?php
header('Content-Type: application/json');
include 'config.php';

// Ambil data POST
$username = $_POST['username'] ?? '';
$password = $_POST['password'] ?? '';
 
if (empty($username) || empty($password)) {
    echo json_encode([
        'success' => false,
        'message' => 'Username atau password kosong'
    ]);
    exit;
}

// Query login admin dari tabel users
$sql = "SELECT id, username, nama, password, role 
        FROM users 
        WHERE username = ? AND role = 'admin' 
        LIMIT 1";

$stmt = $conn->prepare($sql);
if (!$stmt) {
    echo json_encode(['success' => false, 'message' => 'Query gagal']);
    exit;
}

$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();
$user = $result->fetch_assoc();

if (!$user) {
    echo json_encode([
        'success' => false,
        'message' => 'Admin tidak ditemukan'
    ]);
    exit;
}

// Bandingkan password (plaintext sesuai database kamu)
if ($password === $user['password']) {
    echo json_encode([
        'success' => true,
        'user' => [
            'id' => $user['id'],
            'username' => $user['username'],
            'nama' => $user['nama'],
            'role' => $user['role']
        ]
    ]);
} else {
    echo json_encode([
        'success' => false,
        'message' => 'Username atau password salah'
    ]);
}
