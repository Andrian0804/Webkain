<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if (session.getAttribute("username") == null) {
    response.sendRedirect("login.jsp");
    return;
}

if (request.getParameter("btnSimpan") != null) {
    String bahan = request.getParameter("keterangan_bahan");
    String jumlah = request.getParameter("jumlah");
    String tanggal = request.getParameter("tanggal");

    try {
        PreparedStatement ps = conn.prepareStatement(
            "INSERT INTO barang_masuk (keterangan_bahan, jumlah, tanggal) VALUES (?, ?, ?)"
        );
        ps.setString(1, bahan);
        ps.setInt(2, Integer.parseInt(jumlah));
        ps.setString(3, tanggal);
        ps.executeUpdate();
        ps.close();

        out.println("<script>alert('Data berhasil disimpan!'); window.location='barangmasuk.jsp';</script>");
    } catch (SQLException e) {
        out.println("<script>alert('Gagal menyimpan data: " + e.getMessage() + "');</script>");
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tambah Barang Masuk</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

<div class="container">
    <h3 class="mb-4 text-success">? Tambah Barang Masuk</h3>

    <form method="post" class="border p-4 rounded shadow-sm bg-light">
        <div class="mb-3">
            <label class="form-label">Nama / Keterangan Bahan</label>
            <input type="text" name="keterangan_bahan" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Jumlah (kg / liter)</label>
            <input type="number" name="jumlah" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Tanggal Masuk</label>
            <input type="date" name="tanggal" class="form-control" required>
        </div>

        <button type="submit" name="btnSimpan" class="btn btn-primary">Simpan</button>
        <!-- Tombol kembali langsung ke dashboard -->
        <a href="dashboard.jsp" class="btn btn-secondary">Kembali</a>
    </form>
</div>

</body>
</html>
