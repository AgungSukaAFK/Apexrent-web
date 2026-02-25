<!DOCTYPE html>
<html>
<head>
    <title>Struk Laporan Keuangan</title>
    <style>
        table {
            border-collapse: collapse;
            width: 100%;
        }
        th, td {
            border: 1px solid #aaa;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #eee;
        }
    </style>
</head>
<body>

<h2>Struk Laporan Keuangan</h2>

<table>
    <thead>
        <tr>
            <th>Tanggal</th>
            <th>Keterangan</th>
            <th>Jumlah</th>
        </tr>
    </thead>
    <tbody>
        <?php if (!empty($laporan)): ?>
            <?php foreach ($laporan as $row): ?>
                <tr>
                    <td><?= htmlspecialchars($row->tanggal) ?></td>
                    <td><?= htmlspecialchars($row->keterangan) ?></td>
                    <td><?= number_format($row->jumlah, 0, ',', '.') ?></td>
                </tr>
            <?php endforeach; ?>
        <?php else: ?>
            <tr><td colspan="3" style="text-align:center;">Data laporan tidak ditemukan</td></tr>
        <?php endif; ?>
    </tbody>
</table>

</body>
</html>
