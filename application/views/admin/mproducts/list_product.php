<div class="container-xxl flex-grow-1 container-p-y">
    <div style="margin-block-start: 0; margin-block-end: 10px;">
        <a href="<?= site_url('admin/mitem/addItem'); ?>" class="btn btn-success">
            <i class="bx bx-plus me-1"></i> Tambah Data Produk
        </a>
    </div>

    <div class="card">
        <h5 class="card-header">Data Produk</h5>
        
        <form action="<?= site_url('admin/mitem/index'); ?>" method="post">
            <div class="input-group mb-3 ms-3 w-25">
                <input type="text" class="form-control" placeholder="Search ..." name="keyword" autocomplete="off" autofocus>
                <button class="btn btn-primary" type="submit" name="search" value="Search">
                    <i class="bx bx-search"></i> Search
                </button>
            </div>
        </form>

        <div class="px-3">
            <?= $this->session->flashdata('msg'); ?>
        </div>

        <div class="table-responsive text-nowrap">
            <?php if (!empty($items)) : ?>
                <table class="table">
                    <thead>
                        <tr class="text-nowrap">
                            <th>No.</th>
                            <th>Name</th>
                            <th>Brand</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Stock</th>
                            <th class="text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php foreach ($items as $it) : ?>
                            <tr>
                                <td><?= ++$start; ?></td>
                                <td><strong><?= $it->nm_item; ?></strong></td>
                                <td><?= $it->brand_item; ?></td>
                                <td><span class="badge bg-label-primary"><?= $it->cat_item; ?></span></td>
                                <td>Rp <?= number_format($it->prc_item, 0, ',', '.'); ?></td>
                                <td><?= $it->stk_item; ?></td>
                                <td>
                                    <div class="d-flex justify-content-center gap-2">
                                        <a href="<?= site_url('admin/mitem/viewItem/' . $it->id_item) ?>" class="btn btn-icon btn-outline-info btn-sm" title="View Detail">
                                            <i class="bx bx-show-alt"></i>
                                        </a>
                                        <a href="<?= site_url('admin/mitem/editItem/' . $it->id_item) ?>" class="btn btn-icon btn-outline-warning btn-sm" title="Edit Data">
                                            <i class="bx bx-edit-alt"></i>
                                        </a>
                                        <a href="<?= site_url('admin/mitem/addphoto/' . $it->id_item); ?>" class="btn btn-icon btn-outline-primary btn-sm" title="Manage Photo">
                                            <i class="bx bx-image-add"></i>
                                        </a>
                                        <a href="<?= site_url('admin/mitem/delItem/' . $it->id_item); ?>" class="btn btn-icon btn-outline-danger btn-sm" onclick="return confirm('Apakah anda yakin ingin menghapus produk ini?')" title="Delete Item">
                                            <i class="bx bx-trash"></i>
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        <?php endforeach ?>
                    </tbody>
                </table>
            <?php else : ?>
                <div class="text-center py-5">
                    <h5 class="text-muted">No Data Entry Found</h5>
                </div>
            <?php endif; ?>

            <div class="mt-3 px-3">
                <?= $this->pagination->create_links(); ?>
            </div>
        </div>
    </div>
    </div>

<div class="modal fade" id="addphoto" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5" id="staticBackdropLabel">Add Photo</h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form method="POST" enctype="multipart/form-data" action="<?= site_url('admin/mitem/update_foto'); ?>">
                    <div class="mb-3">
                        <label for="img_item" class="form-label">Upload Gambar</label>
                        <input type="file" class="form-control" name="img_item" accept="image/*" required>
                        <div class="form-text">Upload file .jpg/.png (Maksimal 2MB)</div>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Submit</button>
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
