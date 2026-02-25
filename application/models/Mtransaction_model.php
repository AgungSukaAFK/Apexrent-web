<?php
defined('BASEPATH') OR exit('No direct script access allowed');

class Mtransaction_model extends CI_Model
{
    public function get_pendapatan_by_year($tahun)
    {
        $this->db->where('YEAR(tgl_transaksi)', $tahun);
        $this->db->where('status_bayar', 1);
        return $this->db->get('tb_transaksi')->result();
    }

	public function get_laporan_keuangan()
{
    $this->db->select('
        tb_transaksi.id_transaksi, 
        tb_transaksi.tgl_transaksi, 
        tb_sewa.id_sewa, 
        tb_sewa.tanggal_sewa, 
        tb_transaksi.total_pembayaran
    ');
    $this->db->from('tb_transaksi', 'tb_sewa');
    $this->db->join('tb_sewa', 'tb_sewa.id_sewa = tb_transaksi.id_sewa');
    $query = $this->db->get();
    return $query->result();
}
}

