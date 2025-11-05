<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if (session.getAttribute("username") == null) {
    response.sendRedirect("login.jsp");
    return;
}

String username = (String) session.getAttribute("username");
String role = (String) session.getAttribute("role");

int totalBahan = 0, totalSupplier = 0, totalBarangMasuk = 0;
String bahanLabels = "", bahanValues = "";

try {
    PreparedStatement ps1 = conn.prepareStatement("SELECT COUNT(*) FROM bahan_kimia");
    ResultSet rs1 = ps1.executeQuery();
    if (rs1.next()) totalBahan = rs1.getInt(1);
    rs1.close(); ps1.close();

    PreparedStatement ps2 = conn.prepareStatement("SELECT COUNT(*) FROM supplier");
    ResultSet rs2 = ps2.executeQuery();
    if (rs2.next()) totalSupplier = rs2.getInt(1);
    rs2.close(); ps2.close();

    PreparedStatement ps3 = conn.prepareStatement("SELECT COUNT(*) FROM barang_masuk");
    ResultSet rs3 = ps3.executeQuery();
    if (rs3.next()) totalBarangMasuk = rs3.getInt(1);
    rs3.close(); ps3.close();

    PreparedStatement ps4 = conn.prepareStatement("SELECT nama_bahan, stok FROM bahan_kimia LIMIT 6");
    ResultSet rs4 = ps4.executeQuery();
    StringBuilder labels = new StringBuilder();
    StringBuilder values = new StringBuilder();
    while (rs4.next()) {
        labels.append("'").append(rs4.getString("nama_bahan")).append("',");
        values.append(rs4.getInt("stok")).append(",");
    }
    rs4.close(); ps4.close();

    if (labels.length() > 0) {
        bahanLabels = labels.substring(0, labels.length() - 1);
        bahanValues = values.substring(0, values.length() - 1);
    }

} catch (SQLException e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Dashboard - Sistem Stok Bahan Kain Celup</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body {
    font-family: 'Poppins', sans-serif;
    background-color: #1f2937;
    color: #e5e7eb;
    margin: 0;
    overflow-x: hidden;
}

.sidebar {
    width: 250px;
    height: 100vh;
    position: fixed;
    background: linear-gradient(180deg, #0d1117, #1e293b);
    color: #f8fafc;
    border-right: 2px solid #0ea5e9;
    box-shadow: 3px 0 10px rgba(0,0,0,0.3);
    padding-top: 25px;
}
.sidebar h4 {
    text-align: center;
    font-weight: 700;
    margin-bottom: 35px;
    color: #38bdf8;
}
.sidebar a {
    color: #e2e8f0;
    display: block;
    padding: 12px 25px;
    margin: 5px 10px;
    border-radius: 8px;
    text-decoration: none;
    transition: all 0.3s ease;
}
.sidebar a:hover, .sidebar a.active {
    background: #0ea5e9;
    color: white;
    transform: translateX(5px);
}
.main-content {
    margin-left: 260px;
    padding: 40px;
}
.card {
    border: none;
    border-radius: 14px;
    background: linear-gradient(145deg, #1e293b, #334155);
    color: #f1f5f9;
    box-shadow: 4px 4px 10px rgba(0,0,0,0.5), -3px -3px 8px rgba(255,255,255,0.05);
    transition: transform 0.2s ease, box-shadow 0.2s ease;
}
.card:hover {
    transform: scale(1.03);
    box-shadow: 0 0 15px rgba(14,165,233,0.5);
}
h3.fw-bold {
    color: #38bdf8;
}
.table {
    color: #f8fafc;
}
.table thead {
    background-color: #0ea5e9;
    color: white;
}
.chart-container {
    background: #111827;
    border-radius: 15px;
    padding: 20px;
    box-shadow: 0 0 12px rgba(14,165,233,0.3);
}
footer {
    margin-top: 40px;
    text-align: center;
    color: #94a3b8;
}
</style>
</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h4><i class="bi bi-gear-fill"></i> STOK BARANG KAIN CELUP</h4>
    <a href="dashboard.jsp" class="active"><i class="bi bi-speedometer2"></i> Dashboard</a>
    <a href="bahanlist.jsp"><i class="bi bi-beaker"></i> Data Bahan</a>
    <a href="barangmasuk.jsp"><i class="bi bi-box-arrow-in-down"></i> Barang Masuk</a>
    <a href="supplierlist.jsp"><i class="bi bi-truck"></i> Supplier</a>
    <a href="laporan.jsp"><i class="bi bi-bar-chart"></i> Laporan</a>
    <a href="notifstok.jsp"><i class="bi bi-bell"></i> Notifikasi</a>
    <a href="riwayatstok.jsp"><i class="bi bi-clock-history"></i> Riwayat</a>
    <% if ("admin".equals(role)) { %>
        <a href="userlist.jsp"><i class="bi bi-person-gear"></i> Manajemen User</a>
    <% } %>
    <hr style="border-color: #0ea5e9;">
    <a href="logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
</div>

<!-- Main -->
<div class="main-content">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-0"><i class="bi bi-speedometer2"></i> Dashboard Produksi</h3>
            <small class="text-light">Selamat datang, <strong><%= username %></strong> (Role: <%= role %>)</small>
        </div>
    </div>

    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-beaker text-info" style="font-size:45px;"></i>
                <h5 class="mt-3">Total Bahan</h5>
                <h3 class="fw-bold"><%= totalBahan %></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-truck text-success" style="font-size:45px;"></i>
                <h5 class="mt-3">Total Supplier</h5>
                <h3 class="fw-bold"><%= totalSupplier %></h3>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-4 text-center">
                <i class="bi bi-box-arrow-in-down text-warning" style="font-size:45px;"></i>
                <h5 class="mt-3">Total Barang Masuk</h5>
                <h3 class="fw-bold"><%= totalBarangMasuk %></h3>
            </div>
        </div>
    </div>

    <div class="chart-container mb-5">
        <h5 class="fw-bold mb-3"><i class="bi bi-graph-up-arrow"></i> Grafik Stok Bahan Kimia</h5>
        <canvas id="stokChart" height="110"></canvas>
    </div>

    <div class="card p-4 mt-4">
        <h5 class="fw-bold mb-3"><i class="bi bi-box-arrow-in-down"></i> Barang Masuk Terbaru</h5>
        <table class="table table-hover align-middle">
            <thead>
                <tr>
                    <th>Tanggal</th>
                    <th>Keterangan Bahan</th>
                    <th>Jumlah</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        PreparedStatement psMasuk = conn.prepareStatement(
                            "SELECT tanggal, keterangan_bahan, jumlah FROM barang_masuk ORDER BY tanggal DESC LIMIT 5"
                        );
                        ResultSet rsMasuk = psMasuk.executeQuery();
                        while (rsMasuk.next()) {
                %>
                    <tr>
                        <td><%= rsMasuk.getDate("tanggal") %></td>
                        <td><%= rsMasuk.getString("keterangan_bahan") %></td>
                        <td><%= rsMasuk.getInt("jumlah") %></td>
                    </tr>
                <%
                        }
                        rsMasuk.close();
                        psMasuk.close();
                    } catch (SQLException e) {
                        out.println("<tr><td colspan='3' class='text-center text-muted'>Tidak ada data</td></tr>");
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<script>
const ctx = document.getElementById('stokChart');
new Chart(ctx, {
    type: 'bar',
    data: {
        labels: [<%= bahanLabels %>],
        datasets: [{
            label: 'Jumlah Stok',
            data: [<%= bahanValues %>],
            backgroundColor: 'rgba(14,165,233,0.6)',
            borderColor: '#38bdf8',
            borderWidth: 1,
            borderRadius: 8
        }]
    },
    options: {
        scales: {
            y: { beginAtZero: true, ticks: { color: '#f8fafc' } },
            x: { ticks: { color: '#f8fafc' } }
        },
        plugins: {
            legend: { labels: { color: '#f8fafc' } }
        }
    }
});
</script>
</body>
</html>
