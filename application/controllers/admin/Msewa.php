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
*/

class Msewa extends CI_Controller
{
    public function __construct()
    {
        parent::__construct();
        $this->load->model('Sewa_model');
    }

    public function cancel($id)
    {
        $this->Sewa_model->cancel($id);
        if($this->db->affected_rows() > 0)
        {
            $this->session->set_flashdata('msg', '<p style="color: red">Pesanan Berhasil Dibatalkan!</p>');
            redirect($this->agent->referrer());
        }
    }
}