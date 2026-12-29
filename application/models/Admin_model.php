<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Admin_model extends CI_Model {

	protected $table = 'tb_users';

	public function get_by_username($username)
	{
		return $this->db->select('user_id as id, name as nama, username, password')
						->get_where($this->table, array('username' => $username))
						->row();
	}

	public function get_by_id($id)
	{
		return $this->db->select('user_id as id, name as nama, username, password')
						->get_where($this->table, array('user_id' => $id))
						->row();
	}

	public function update_password($id, $hashed_password)
	{
		$this->db->where('user_id', $id);
		return $this->db->update($this->table, array(
			'password'   => $hashed_password,
			'updated_at' => date('Y-m-d H:i:s')
		));
	}
}
