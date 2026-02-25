<?php
defined('BASEPATH') or exit('No direct script access allowed');

/**
 * @property CI_Input $input
 * @property CI_Session $session
 * @property CI_DB $db
 * @property CI_URI $uri
 * @property CI_Pagination $pagination
 * @property Item_model $Item_model
 * @property CI_Upload $upload
 */

class Mitem extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('Item_model');
        $this->load->library('upload');
        $this->load->library('pagination');
        $this->load->database();

        // Proteksi Login
        if (!$this->session->userdata('username')) {
            redirect('auth/auth_admin');
        }
    }

    // --- DAFTAR PRODUK (INDEX) ---
    public function index()
    {
        // Logika Pencarian
        if ($this->input->post('search')) {
            $keyword = $this->input->post('keyword', TRUE) ?? '';
            $this->session->set_userdata('keyword', $keyword);
        } else {
            $keyword = $this->session->userdata('keyword') ?? '';
        }

        if ($keyword !== '') {
            $this->db->like('nm_item', $keyword);
            $this->db->or_like('brand_item', $keyword);
            $this->db->or_like('cat_item', $keyword);
        }

        $this->db->from('tb_items');

        // Konfigurasi Pagination
        $config['base_url'] = base_url('admin/mitem/index/');
        $config['total_rows'] = $this->db->count_all_results();
        $config['per_page'] = 5;
        $config['uri_segment'] = 4;

        // Styling Pagination Bootstrap agar rapi
        $config['full_tag_open'] = '<ul class="pagination">';
        $config['full_tag_close'] = '</ul>';
        $config['attributes'] = array('class' => 'page-link');
        $config['first_link'] = 'First';
        $config['last_link'] = 'Last';
        $config['first_tag_open'] = '<li class="page-item">';
        $config['first_tag_close'] = '</li>';
        $config['prev_link'] = '&laquo';
        $config['prev_tag_open'] = '<li class="page-item">';
        $config['prev_tag_close'] = '</li>';
        $config['next_link'] = '&raquo';
        $config['next_tag_open'] = '<li class="page-item">';
        $config['next_tag_close'] = '</li>';
        $config['last_tag_open'] = '<li class="page-item">';
        $config['last_tag_close'] = '</li>';
        $config['cur_tag_open'] = '<li class="page-item active"><a href="#" class="page-link">';
        $config['cur_tag_close'] = '</a></li>';
        $config['num_tag_open'] = '<li class="page-item">';
        $config['num_tag_close'] = '</li>';

        $this->pagination->initialize($config);

        // --- SOLUSI ERROR HALAMAN 1 ---
        // Kita paksa nilainya jadi 0 jika segment 4 kosong/null
        $start = ($this->uri->segment(4)) ? $this->uri->segment(4) : 0;

        $data = [
            'start' => $start,
            'title' => 'Items',
            'items' => $this->Item_model->getAllpage($config['per_page'], $start, $keyword)
        ];

        $this->load->view('admin/partial/ahead', $data);
        $this->load->view('admin/partial/anavbar');
        $this->load->view('admin/mproducts/list_product', $data);
        $this->load->view('admin/partial/afooter');
    }

    // --- KELOLA FOTO (UPDATE & REMOVE) ---
    // Nama function ini harus sinkron dengan form action di view
    public function update_foto($id)
    {
        $action = $this->input->post('action');
        $item = $this->Item_model->getItem($id);

        if ($action == 'upload') {
            $config['upload_path']   = './assets/upload/';
            $config['allowed_types'] = 'gif|jpg|png|jpeg';
            $config['max_size']      = 2048; 
            $config['file_name']     = 'item_' . $id . '_' . time();

            $this->upload->initialize($config);

            if ($this->upload->do_upload('img_item')) {
                // Hapus foto lama jika bukan default
                if ($item->img_item !== "default.png" && file_exists('./assets/upload/' . $item->img_item)) {
                    unlink('./assets/upload/' . $item->img_item);
                }

                $filename = $this->upload->data('file_name');
                
                // Update ke database
                $this->db->set('img_item', $filename);
                $this->db->where('id_item', $id);
                $this->db->update('tb_items');

                $this->session->set_flashdata('msg', '<div class="alert alert-success">Foto berhasil diupdate!</div>');
            } else {
                $this->session->set_flashdata('upload_error', $this->upload->display_errors());
            }
        } 
        elseif ($action == 'remove') {
            if ($item->img_item !== "default.png" && file_exists('./assets/upload/' . $item->img_item)) {
                unlink('./assets/upload/' . $item->img_item);
            }

            $this->db->set('img_item', 'default.png');
            $this->db->where('id_item', $id);
            $this->db->update('tb_items');

            $this->session->set_flashdata('msg', '<div class="alert alert-warning">Foto dihapus (Kembali ke Default).</div>');
        }

        redirect('admin/mitem/addphoto/' . $id);
    }

    // Menampilkan halaman form kelola foto
    public function addphoto($id)
    {
        $data = [
            'item' => $this->Item_model->getItem($id),
            'title' => 'Kelola Foto Produk'
        ];

        $this->load->view('admin/partial/ahead', $data);
        $this->load->view('admin/partial/anavbar');
        $this->load->view('admin/mproducts/itemphoto_form', $data);
        $this->load->view('admin/partial/afooter');
    }

    // --- FUNGSI LAINNYA ---
    public function addItem() {
        if ($this->input->post('submit')) {
            $this->Item_model->insData();
            $this->session->set_flashdata('msg', '<div class="alert alert-success">Item Berhasil Ditambah!</div>');
            redirect('admin/mitem');
        }
        $data = ['title' => 'Add Item', 'kategori' => $this->Item_model->getAllkat()];
        $this->load->view('admin/partial/ahead', $data);
        $this->load->view('admin/partial/anavbar');
        $this->load->view('admin/mproducts/form_item', $data);
        $this->load->view('admin/partial/afooter');
    }

    public function editItem($id) {
        if ($this->input->post('submit')) {
            $this->Item_model->uptData($id);
            $this->session->set_flashdata('msg', '<div class="alert alert-success">Item Berhasil Diedit!</div>');
            redirect('admin/mitem');
        }
        $data = [
            'title' => 'Edit Item',
            'item' => $this->Item_model->getItem($id),
            'kategori' => $this->Item_model->getAllkat()
        ];
        $this->load->view('admin/partial/ahead', $data);
        $this->load->view('admin/partial/anavbar');
        $this->load->view('admin/mproducts/form_item', $data);
        $this->load->view('admin/partial/afooter');
    }

    public function delItem($id) {
        $this->Item_model->delData($id);
        redirect('admin/mitem');
    }
}
