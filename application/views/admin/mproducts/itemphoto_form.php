<?php
if (isset($item)) {
    $id = $item->id_item;
    $nm_item = $item->nm_item;
    $brand_item = $item->brand_item;
    $cat_item = $item->cat_item;
    $desc_item = $item->desc_item;
    $prc_item = $item->prc_item;
    $stk_item = $item->stk_item;
    $photo_item = $item->img_item;
}
?>

<div class="container-xxl flex-grow-1 container-p-y">
    <h4 class="fw-bold py-3 mb-4"><span class="text-muted fw-light">Admin /</span> Kelola Foto Produk</h4>
    
    <?php if($this->session->flashdata('msg')): ?>
        <?= $this->session->flashdata('msg'); ?>
    <?php endif; ?>

    <?php if($this->session->flashdata('upload_error')): ?>
        <div class="alert alert-danger alert-dismissible" role="alert">
            <i class="bx bx-error me-2"></i>
            <?= $this->session->flashdata('upload_error'); ?>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <?php endif; ?>

    <div class="row">
        <div class="col-md-8">
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Form Upload Foto</h5>
                    <small class="text-muted float-end">ID Produk: #<?= $id; ?></small>
                </div>
                <div class="card-body">
                    <div class="text-center mb-4">
                        <label class="form-label d-block text-start">Pratinjau Foto</label>
                        <img src="<?= base_url('assets/upload/' . $photo_item); ?>" 
     id="preview"
     class="img-fluid rounded shadow-sm border" 
     style="max-block-size: 250px; min-inline-size: 150px; object-fit: cover;"
     alt="<?= $nm_item; ?>">
                        <p class="mt-2 mb-0 small text-secondary"><?= $photo_item; ?></p>
                    </div>

                    <hr class="my-4">
                    
                    <form action="<?= base_url('admin/mitem/update_foto/' . $id); ?>" method="POST" enctype="multipart/form-data" id="formKelolaFoto">
                        <div class="mb-3">
                            <label class="form-label" for="img_item">Pilih Foto Baru</label>
                            <input type="file" class="form-control" name="img_item" id="img_item" accept="image/jpeg,image/png,image/gif">
                            <div class="form-text">Format: JPG, PNG, atau GIF. Maksimal 2MB.</div>
                        </div>
                        
                        <div class="d-flex gap-2 pt-2">
                            <button type="submit" name="action" value="upload" class="btn btn-primary">
                                <i class="bx bx-upload me-1"></i> Simpan Foto
                            </button>
                            
                            <?php if($photo_item !== "default.png"): ?>
                            <button type="submit" name="action" value="remove" class="btn btn-outline-danger">
                                <i class="bx bx-trash me-1"></i> Hapus
                            </button>
                            <?php endif; ?>
                            
                            <a href="<?= base_url('admin/mitem'); ?>" class="btn btn-label-secondary">
                                Kembali
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0">Detail Produk</h5>
                </div>
                <div class="card-body">
                    <ul class="list-unstyled">
                        <li class="mb-3">
                            <span class="fw-bold d-block">Nama Produk:</span>
                            <span><?= $nm_item; ?></span>
                        </li>
                        <li class="mb-3">
                            <span class="fw-bold d-block">Kategori & Brand:</span>
                            <span class="badge bg-label-primary"><?= $cat_item; ?></span>
                            <span class="badge bg-label-info"><?= $brand_item; ?></span>
                        </li>
                        <li class="mb-3">
                            <span class="fw-bold d-block">Harga:</span>
                            <span class="text-success fw-semibold">Rp <?= number_format($prc_item, 0, ',', '.'); ?></span>
                        </li>
                        <li>
                            <span class="fw-bold d-block">Stok Tersedia:</span>
                            <span><?= $stk_item; ?> Unit</span>
                        </li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
const form = document.getElementById('formKelolaFoto');
const fileInput = document.getElementById('img_item');
const previewImg = document.getElementById('preview');

// Live Preview Foto (Opsional tapi sangat membantu user)
fileInput.addEventListener('change', function() {
    const file = this.files[0];
    if (file) {
        // Validasi Ukuran (2MB)
        if (file.size > 2 * 1024 * 1024) {
            alert('Ukuran file terlalu besar! Maksimal 2MB.');
            this.value = '';
            return;
        }

        // Validasi Tipe
        const validTypes = ['image/jpeg', 'image/png', 'image/gif', 'image/jpg'];
        if (!validTypes.includes(file.type)) {
            alert('Format file tidak didukung! Gunakan JPG, PNG, atau GIF.');
            this.value = '';
            return;
        }

        // Jalankan Preview
        const reader = new FileReader();
        reader.onload = function(e) {
            previewImg.src = e.target.result;
        }
        reader.readAsDataURL(file);
    }
});

// Konfirmasi Sebelum Submit
form.addEventListener('submit', function(e) {
    const action = e.submitter.value;

    if (action === 'upload' && fileInput.files.length === 0) {
        e.preventDefault();
        alert('Pilih file foto terlebih dahulu sebelum klik Simpan.');
    } else if (action === 'remove') {
        if (!confirm('Hapus foto produk ini dan gunakan foto default?')) {
            e.preventDefault();
        }
    }
});
</script>
