<?php
defined('BASEPATH') or exit('No direct script access allowed');

/**
 * @property CI_Input $input
 * @property CI_Session $session
 * @property CI_DB $db
 * @property CI_URI $uri
 * @property CI_Pagination $pagination
 * @property User_model $User_model
 * @property Cart_model $Cart_model
 * @property Sewa_model $Sewa_model
 * @property Item_model $Item_model
 * @property CI_User_agent $agent
 * @property CI_Upload $upload
 * @property CI_Form_validation $form_validation
 * @property Auth_model $Auth_model
 * @property CI_Cart $cart
 */
class User extends CI_Controller
{
    public function update_ktp()
    {
        $user_id = $this->session->userdata('id_user');
        $this->load->library('upload');
        $this->load->model('User_model');
		

        $data = [];

        if (!empty($_FILES['img_ktp']['name'])) {
            $config_ktp = [
                'upload_path' => './uploads/ktp/',
                'allowed_types' => 'jpg|jpeg|png',
                'max_size' => 2048,
                'file_name' => 'ktp_' . $user_id . '_' . time(),
                'overwrite' => true,
            ];

            $this->upload->initialize($config_ktp);

            if ($this->upload->do_upload('img_ktp')) {
                $uploadData = $this->upload->data();
                $data['img_ktp'] = $uploadData['file_name'];
            } else {
                echo $this->upload->display_errors();
                return;
            }
        }

        if (!empty($data)) {
            $update = $this->User_model->updateUserFiles($user_id, $data);
            if (!$update) {
                echo "Gagal update database.";
                return;
            }
        } else {
            echo "Tidak ada file yang diupload.";
            return;
        }

        redirect('page');
    }

    public function update_kk()
    {
        $user_id = $this->session->userdata('id_user');
        $this->load->library('upload');
        $this->load->model('User_model');

        $data = [];

        if (!empty($_FILES['kk_file']['name'])) {
            $config_kk = [
                'upload_path' => './uploads/kk/',
                'allowed_types' => 'jpg|jpeg|png|pdf',
                'max_size' => 2048,
                'file_name' => 'kk_' . $user_id . '_' . time(),
                'overwrite' => true,
            ];

            $this->upload->initialize($config_kk);

            if ($this->upload->do_upload('kk_file')) {
                $uploadData = $this->upload->data();
                $data['img_kk'] = $uploadData['file_name'];
            } else {
                echo $this->upload->display_errors();
                return;
            }
        }

        if (!empty($data)) {
            $update = $this->User_model->updateUserFiles($user_id, $data);
            if (!$update) {
                echo "Gagal update database.";
                return;
            }
        } else {
            echo "Tidak ada file yang diupload.";
            return;
        }

        redirect('page');
    }

    public function update_foto_profil()
    {
        $user_id = $this->session->userdata('id_user');
        $this->load->library('upload');
        $this->load->model('User_model');

        $data = [];

        if (!empty($_FILES['img_user']['name'])) {
            $config_profile = [
                'upload_path' => './uploads/avatar/',
                'allowed_types' => 'jpg|jpeg|png',
                'max_size' => 8192,
                'file_name' => 'profil_' . $user_id . '_' . time(),
                'overwrite' => true,
            ];

            $this->upload->initialize($config_profile);

            if ($this->upload->do_upload('img_user')) {
                $uploadData = $this->upload->data();
                $data['img_user'] = $uploadData['file_name'];
            } else {
                echo $this->upload->display_errors();
                return;
            }
        } else {
            echo "Tidak ada file foto profil yang diupload.";
            return;
        }

        if (!empty($data)) {
            $update = $this->User_model->updateUserFiles($user_id, $data);
            if (!$update) {
                echo "Gagal update foto profil di database.";
                return;
            }
        }

        redirect('page');
    }
}
