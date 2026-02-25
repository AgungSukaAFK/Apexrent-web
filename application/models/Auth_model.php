<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Auth_model extends CI_Model
{
	public function create()
	{
		$data = [
			'usrnm_user' => $this->input->post('username'),
			'pw_user' => password_hash($this->input->post('password'), PASSWORD_DEFAULT),
			'email_user' => $this->input->post('email'),
			'status' => 1,
			'valid_user' => 0, // contoh, tergantung logika kamu
			// tambahin field lain sesuai database kamu
		];

		$this->db->insert('tb_users', $data);
	}

	// user registration
	public function regist()
	{
		$data = array(
			'usrnm_user' => $this->input->post('username'),
			'pw_user' => password_hash($this->input->post('password'), PASSWORD_DEFAULT),
			'email_user' => $this->input->post('email'),
			'type_user' => 'enduser'
		);

		return $this->db->insert('tb_users', $data);
	}

	public function editData($data, $id)
	{
		$this->db->where('id_user', $id);
		return $this->db->update('tb_users', $data);
	}

	// function untuk mendapatkan data user
	public function getuser($username)
	{
		$this->db->where('usrnm_user', $username);
		return $this->db->get('tb_users')->row();
	}

	// function untuk mendapatkan data user by ID
	public function getuserby($id)
	{
		$this->db->where('id_user', $id);
		return $this->db->get('tb_users')->row();
	}


	// function untuk mendapatkan data admin
	public function getadmin($username)
	{
		$this->db->where('usrnm_admin', $username);
		return $this->db->get('tb_admin')->row();
	}

	public function newpass($new_password, $email_user)
{
    $hashed = password_hash($new_password, PASSWORD_DEFAULT);
    $this->db->set('pw_user', $hashed);
    $this->db->where('email_user', $email_user);
    return $this->db->update('tb_users');
}

}
