<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Laporan Pendapatan</title>
    <style>
        body {
            font-family: DejaVu Sans, sans-serif;
            font-size: 12px;
        }
		h1 {
            text-align: center;
            margin-bottom: 30px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            border: 1px solid #000;
            padding: 6px 8px;
            text-align: left;
        }
        th {
            background-color: #eee;
        }
        .total-row th {
            text-align: right;
        }
    </style>
</head>
<body>
	<h1>Apex Nusantara</h1>
    <h2>Laporan Pendapatan Tahun <?= $tahun ?></h2>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>ID Transaksi</th>
                <th>Tgl Transaksi</th>
                <th>ID Booking</th>
                <th>Tanggal Sewa</th>
                <th>Total Pembayaran</th>
            </tr>
        </thead>
        <tbody>
            <?php $i = 1; foreach($transaksi as $tr): ?>
                <tr>
                    <td><?= $i++ ?></td>
                    <td><?= $tr->id_transaksi ?></td>
                    <td><?= $tr->tgl_transaksi ?></td>
                    <td><?= $tr->id_sewa ?></td>
					<td><?= $tr->tanggal_sewa ?: '-' ?></td>
                    <td>Rp <?= number_format($tr->total_pembayaran) ?>,-</td>
                </tr>
            <?php endforeach; ?>
            <tr class="total-row">
                <th colspan="5"><strong>Total Pendapatan</strong></th>
                <th><strong>Rp <?= number_format($total) ?>,-</strong></th>
            </tr>
        </tbody>
    </table>

    <p style="margin-top: 30px; font-size: 11px;">Dicetak: <?= date('d-m-Y H:i') ?> oleh Sistem Aplikasi Apex Nusantara</p>
</body>
</html>
