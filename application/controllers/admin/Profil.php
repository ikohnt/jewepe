<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Profil extends Admin_Controller {

	public function __construct()
	{
		parent::__construct();
		$this->load->model('Profil_model');
	}

	public function index()
	{
		$data['title']  = 'Kelola Profil Website';
		$data['profil'] = $this->Profil_model->get_profil();

		$this->load->view('admin/templates/header', $data);
		$this->load->view('admin/templates/sidebar', $data);
		$this->load->view('admin/profil/index', $data);
		$this->load->view('admin/templates/footer', $data);
	}

	public function update()
	{
		$id = (int) $this->input->post('id');

		$data = array(
			'nama_website' => $this->input->post('nama_website', TRUE),
			'telepon'      => $this->input->post('telepon', TRUE),
			'email'        => $this->input->post('email', TRUE),
			'alamat'       => $this->input->post('alamat', TRUE),
			'jam_header'   => $this->input->post('jam_header', TRUE),
			'jam_waktu'    => $this->input->post('jam_waktu', TRUE),
		);

		$this->Profil_model->update_profil($id, $data);

		$this->session->set_flashdata('sukses', 'Profil website berhasil diperbarui.');
		redirect('admin/profil');
	}

	public function update_password()
	{
		$this->load->model('Admin_model');
		$this->load->library('form_validation');

		$this->form_validation->set_rules('password_lama', 'Password Saat Ini', 'required');
		$this->form_validation->set_rules('password_baru', 'Password Baru', 'required|min_length[6]');
		$this->form_validation->set_rules('konfirmasi_password', 'Konfirmasi Password Baru', 'required|matches[password_baru]');

		if ($this->form_validation->run() === FALSE)
		{
			$this->session->set_flashdata('error', validation_errors(' ', ' '));
			redirect('admin/profil');
			return;
		}

		$admin_id = $this->session->userdata('admin_id');
		$admin = $admin_id ? $this->Admin_model->get_by_id($admin_id) : null;

		if (!$admin)
		{
			$admin = $this->Admin_model->get_by_username($this->session->userdata('admin_username'));
		}

		$password_lama = $this->input->post('password_lama');
		$password_baru = $this->input->post('password_baru');

		if (!$admin || !password_verify($password_lama, $admin->password))
		{
			$this->session->set_flashdata('error', 'Password saat ini salah.');
			redirect('admin/profil');
			return;
		}

		$hash_baru = password_hash($password_baru, PASSWORD_BCRYPT);
		$this->Admin_model->update_password($admin->id, $hash_baru);

		$this->session->set_flashdata('sukses', 'Password administrator berhasil diperbarui.');
		redirect('admin/profil');
	}
}
