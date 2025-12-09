<?php
require $_SERVER['DOCUMENT_ROOT'] . '/kemenPU/include/autoload.php';
header('Content-Type: application/json');

$raw = file_get_contents('php://input');
$data = json_decode($raw, true);

if (empty($data['order']) || !is_array($data['order'])) {
    echo json_encode(['status'=>'error', 'message'=>'Invalid data']);
    exit;
}

$conn->begin_transaction();
try {
    $stmt = $conn->prepare("UPDATE pegawai SET sort_order = ? WHERE id_pegawai = ?");
    foreach ($data['order'] as $item) {
        $pos = intval($item['position']);
        $id  = intval($item['id']);
        $stmt->bind_param('ii', $pos, $id);
        $stmt->execute();
    }
    $conn->commit();
    echo json_encode(['status'=>'success']);
} catch (Exception $e) {
    $conn->rollback();
    echo json_encode(['status'=>'error', 'message'=>$e->getMessage()]);
}
