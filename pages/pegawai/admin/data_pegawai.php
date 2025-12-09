<?php
require $_SERVER['DOCUMENT_ROOT'] . '/kemenPU/include/autoload.php';
require INCLUDE_PATH . 'sidebar.php';


// Fitur Search
$search = isset($_GET['search']) ? $_GET['search'] : '';

$sql = "
    SELECT 
        p.*, 
        ROUND(AVG(n.nilai_kedisiplinan), 2) AS avg_dis,
        ROUND(AVG(n.kinerja), 2) AS avg_kin,
        ROUND(AVG(n.sikap), 2) AS avg_sik,
        ROUND(AVG(n.kepemimpinan), 2) AS avg_kep,
        ROUND(AVG(n.loyalitas), 2) AS avg_loy,
        ROUND(AVG(n.it), 2) AS avg_it,
        ROUND(AVG(n.rata_rata), 2) AS avg_total,

        (SELECT nilai_kedisiplinan FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_dis,
        (SELECT kinerja FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_kin,
        (SELECT sikap FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_sik,
        (SELECT kepemimpinan FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_kep,
        (SELECT loyalitas FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_loy,
        (SELECT it FROM penilaian WHERE nip = p.nip ORDER BY tahun DESC, bulan DESC LIMIT 1) AS last_it

    FROM pegawai p
    LEFT JOIN penilaian n ON p.nip = n.nip
    WHERE p.nama_lengkap LIKE '%$search%' OR p.nip LIKE '%$search%'
    GROUP BY p.nip
    ORDER BY p.sort_order ASC, p.nama_lengkap ASC
";

$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Data Pegawai</title>
<link rel="stylesheet" href="<?= BASE_URL ?>1_css/sidebar.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
/* === STYLE tetap stylish modern === */
body {
  font-family: 'Poppins', sans-serif;
  background-color: #f5f6fa;
  margin: 0;
  padding: 0;
}

.main-content {
  margin-left: 240px;
  padding: 25px;
  transition: margin-left 0.3s ease;
  opacity: 0;                 
  transform: translateY(50px); /* start lebih jauh dari bawah */
  animation: fadeSlideIn 1s ease forwards; /* durasi lebih panjang */
}

@keyframes fadeSlideIn {
  to {
    opacity: 1;
    transform: translateY(0); /* posisi normal */
  }
}

.main-content.collapsed { margin-left: 70px; }

.top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
.top-bar h1 { color: #6a11cb; font-size: 24px; font-weight: 600; }

.actions { display: flex; align-items: center; gap: 10px; }
.search-box { display: flex; background: #fff; border-radius: 8px; border: 1px solid #ddd; overflow: hidden; }
.search-box input { border: none; padding: 8px 10px; width: 180px; font-size: 14px; }
.search-box button { background-color: #6a11cb; color: #fff; border: none; padding: 8px 10px; cursor: pointer; }

.btn-tambah {
  background-color: #6a11cb;
  color: white;
  border: none;
  padding: 8px 14px;
  border-radius: 6px;
  cursor: pointer;
  text-decoration: none;
  transition: 0.3s;
}
.btn-tambah:hover { background-color: #5311b0; }

.container {
  padding: 10px;
}

/* GRID 6 KOLOM */
.pegawai-grid {
  display: grid;
  grid-template-columns: repeat(6, 1fr);
  gap: 22px;
  padding: 10px;
}

/* TAMPILAN CARD */
.pegawai-card {
  position: relative;
  width: 100%;
  height: 480px; /* lebih tinggi – sesuai gambar */
  overflow: hidden;
  background: #ffffff;
  border-radius: 22px;
  cursor: pointer;
  box-shadow: 0 6px 16px rgba(0,0,0,0.25);
  display: flex;
  flex-direction: column;
  transition: 0.3s ease;
}

.pegawai-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 26px rgba(0,0,0,0.35);
}

/* BADGE */
.rate-badge {
  position: absolute;
  top: 12px;
  left: 12px;
  background: rgba(255,255,255,0.35);
  padding: 6px 12px;
  border-radius: 10px;
  font-size: 14px;
  color: #fff;
  backdrop-filter: blur(6px);
  border: 1px solid rgba(255,255,255,0.3);
  z-index: 10;
}

/* FOTO – 48% CARD */
.foto-container {
  width: 100%;
  height: 70%;
  overflow: hidden;
  border-radius: 22px 22px 0 0;
}

.foto-container img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: top;
  transition: 0.3s ease;
}

.pegawai-card:hover .foto-container img {
  transform: scale(1.05);
}

/* NAMA PANEL – SESUAI SCREENSHOT */
.nama-panel {
  background: #8b1e34;  /* merah wine seperti gambar */
  text-align: center;
  padding: 13px 10px 5px;
  color: #fff;
}

.nama-panel h3 {
  font-size: 15px;
  font-weight: 600;
  margin: 0;
}

.nama-panel p {
  font-size: 12px;
  margin: 3px 0 0;
  color: #fef3c7;
}

/* PANEL NILAI — ORANYE */
.nilai-horizontal {
  flex: 1;
  background: #c2641d;
  padding: 30px 5px;
  font-size: 11px;
  text-align: center;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 0 0 22px 22px;
  line-height: 16px;
}


.modal { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); justify-content: center; align-items: center; z-index: 2000; }
.modal-content { background: white; padding: 25px; border-radius: 12px; width: 320px; box-shadow: 0 5px 15px rgba(0,0,0,0.3); position: relative; }
.modal-content h2 { margin-bottom: 10px; color: #6a11cb; }
.modal-content p { margin: 6px 0; font-size: 14px; }
.close { position: absolute; top: 10px; right: 15px; font-size: 24px; cursor: pointer; }
.modal-actions { display: flex; justify-content: space-between; margin-top: 20px; }
.modal-actions a { padding: 8px 12px; border-radius: 6px; color: white; text-decoration: none; font-size: 13px; }
.modal-actions .lihat { background-color: #6a11cb; }
.modal-actions .edit { background-color: #4caf50; }
.modal-actions .hapus { background-color: #e53935; }
.modal-actions a:hover { opacity: 0.9; }

</style>
</head>
<body>
<div class="main-content">
  <div class="top-bar">
    <h1>Data Pegawai</h1>
    <div class="actions">
      <form method="get" class="search-box">
        <input type="text" name="search" placeholder="Cari nama atau NIP..." value="<?= htmlspecialchars($search) ?>">
        <button type="submit">🔍</button>
      </form>
      <a href="tambah_pegawai.php" class="btn-tambah">+ Tambah Pegawai</a>
    </div>
  </div>

  <div class="container">
    <div id="sortablePegawai" class="pegawai-grid" aria-live="polite">
      <?php if ($result->num_rows > 0): ?>
        <?php while($row = $result->fetch_assoc()): 
          // prepare safe variables
          $id = (int)$row['id_pegawai'];
          $nip = htmlspecialchars($row['nip'], ENT_QUOTES);
          $nama = htmlspecialchars($row['nama_lengkap'], ENT_QUOTES);
          $jabatan = htmlspecialchars($row['jabatan'] ?: '-', ENT_QUOTES);
          $foto = $row['foto_profil'] ? htmlspecialchars($row['foto_profil'], ENT_QUOTES) : 'default.jpg';
          $dis = $row['last_dis'] ?? 0;
          $kin = $row['last_kin'] ?? 0;
          $sik = $row['last_sik'] ?? 0;
          $kep = $row['last_kep'] ?? 0;
          $loy = $row['last_loy'] ?? 0;
          $it  = $row['last_it']  ?? 0;
          $avg_total = $row['avg_total'] ?? null;
        ?>
          <div class="pegawai-card"
               data-id="<?= $id ?>"
               data-nip="<?= $nip ?>"
               data-nama="<?= $nama ?>"
               data-jabatan="<?= $jabatan ?>"
               data-foto="<?= $foto ?>">

            <div class="rate-badge">★<?= $avg_total !== null ? number_format($avg_total, 1) : '-' ?></div>

            <div class="foto-container">
              <img src="<?= BASE_URL ?>uploads/<?= $foto ?>" alt="Foto <?= $nama ?>">
            </div>

            <div class="inner">
              <div class="nama-panel">
                <h3><?= $nama ?></h3>
                <p><?= $jabatan ?></p>
              </div>

              <div class="nilai-horizontal">
                DIS: <?= $dis ?> / KIN: <?= $kin ?> / SIK: <?= $sik ?> / KEP: <?= $kep ?> / LOY: <?= $loy ?> / IT: <?= $it ?>
              </div>
            </div>
          </div>
        <?php endwhile; ?>
      <?php else: ?>
        <div class="no-data">Tidak ada data pegawai.</div>
      <?php endif; ?>
    </div>
  </div>
</div>

<!-- Modal -->
<div class="modal" id="pegawaiModal" role="dialog" aria-modal="true">
  <div class="modal-content">
    <button class="close" style="float:right;border:none;background:none;font-size:20px;cursor:pointer;" aria-label="Tutup" id="modalClose">&times;</button>
    <h2 id="modalNama"></h2>
    <p><strong>NIP:</strong> <span id="modalNip"></span></p>
    <p><strong>Jabatan:</strong> <span id="modalJabatan"></span></p>

    <div class="modal-actions">
      <a href="#" id="lihatBtn" class="lihat" style="background:#6a11cb;color:#fff;padding:8px 12px;border-radius:6px;text-decoration:none;">Lihat Profil</a>
      <a href="#" id="editBtn" class="edit" style="background:#4caf50;color:#fff;padding:8px 12px;border-radius:6px;text-decoration:none;">Edit Data</a>
      <a href="#" id="hapusBtn" class="hapus" style="background:#e53935;color:#fff;padding:8px 12px;border-radius:6px;text-decoration:none;">Hapus</a>
    </div>
  </div>
</div>

<!-- SortableJS -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/Sortable/1.15.0/Sortable.min.js"></script>
<script>
/* ---------- Modal handler (no inline onclick, safe) ---------- */
const modal = document.getElementById('pegawaiModal');
const modalNama = document.getElementById('modalNama');
const modalNip = document.getElementById('modalNip');
const modalJabatan = document.getElementById('modalJabatan');
const lihatBtn = document.getElementById('lihatBtn');
const editBtn = document.getElementById('editBtn');
const hapusBtn = document.getElementById('hapusBtn');
const modalClose = document.getElementById('modalClose');

function openModalFromCard(card) {
  const nama = card.dataset.nama || '';
  const nip = card.dataset.nip || '';
  const jabatan = card.dataset.jabatan || '';
  modalNama.textContent = nama;
  modalNip.textContent = nip;
  modalJabatan.textContent = jabatan;
  lihatBtn.href = 'profil_pegawai.php?user=' + encodeURIComponent(nip);
  editBtn.href = 'edit_pegawai.php?user=' + encodeURIComponent(nip);
  hapusBtn.href = 'pegawai_hapus.php?user=' + encodeURIComponent(nip);
  modal.style.display = 'flex';
}
modalClose.addEventListener('click', () => modal.style.display = 'none');
window.addEventListener('click', e => { if (e.target === modal) modal.style.display = 'none'; });

/* attach click listeners to cards (delegation) */
document.getElementById('sortablePegawai').addEventListener('click', function(e) {
  let card = e.target;
  while (card && !card.classList.contains('pegawai-card')) card = card.parentElement;
  if (card && e.target.closest('.pegawai-card')) {
    // If clicked but dragging is in progress, ignore
    if (card.classList.contains('dragging')) return;
    openModalFromCard(card);
  }
});

/* ---------- Sortable (grid) ---------- */
const el = document.getElementById('sortablePegawai');
const sortable = new Sortable(el, {
  animation: 200,
  ghostClass: 'sortable-ghost',
  chosenClass: 'sortable-chosen',
  onStart: function (evt) {
    evt.item.classList.add('dragging');
  },
  onEnd: function (evt) {
    evt.item.classList.remove('dragging');

    // Build order array: [{id:..., pos:1}, ...]
    const nodes = el.querySelectorAll('.pegawai-card');
    const order = Array.from(nodes).map((node, idx) => ({ id: node.dataset.id, position: idx + 1 }));

    // Send to server
    fetch('update_order.php', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ order })
    }).then(r => r.json()).then(data => {
      if (data && data.status === 'success') {
        console.log('Order saved');
      } else {
        console.warn('Order save failed', data);
      }
    }).catch(err => {
      console.error('Order save error', err);
    });
  }
});
</script>
</body>
</html>