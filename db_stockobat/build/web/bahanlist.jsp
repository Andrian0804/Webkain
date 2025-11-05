<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if (session.getAttribute("username") == null) {
    response.sendRedirect("login.jsp");
    return;
}

String role = (String) session.getAttribute("role");

// --- proses simpan bahan baru (kalau admin mengetik manual) ---
if ("admin".equals(role) && request.getParameter("btnTambah") != null) {
    String nama = request.getParameter("nama_bahan");
    String satuan = request.getParameter("satuan");
    int stok = Integer.parseInt(request.getParameter("stok"));
    
    PreparedStatement ps = conn.prepareStatement(
        "INSERT INTO bahan_kimia (nama_bahan, satuan, stok, tanggal_update) VALUES (?, ?, ?, NOW())"
    );
    ps.setString(1, nama);
    ps.setString(2, satuan);
    ps.setInt(3, stok);
    ps.executeUpdate();
    ps.close();

    out.println("<script>alert('Bahan berhasil ditambahkan!');window.location='bahanlist.jsp';</script>");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Data Bahan Kimia</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

<h3>Daftar Bahan Kimia</h3>
<a href="dashboard.jsp" class="btn btn-secondary mb-3">Kembali</a>

<!-- Form tambah bahan manual -->
<% if ("admin".equals(role)) { %>
<div class="card mb-4">
  <div class="card-header bg-primary text-white">
    Tambah Bahan Kimia Baru
  </div>
  <div class="card-body">
    <form method="post">
      <div class="row">
        <div class="col-md-4 mb-2">
          <input type="text" name="nama_bahan" class="form-control" placeholder="Nama Bahan" required>
        </div>
        <div class="col-md-2 mb-2">
          <input type="text" name="satuan" class="form-control" placeholder="Satuan (kg/liter)" required>
        </div>
        <div class="col-md-2 mb-2">
          <input type="number" name="stok" class="form-control" placeholder="Stok Awal" min="0" required>
        </div>
        <div class="col-md-2 mb-2">
          <input type="submit" name="btnTambah" class="btn btn-success w-100" value="Tambah">
        </div>
      </div>
    </form>
  </div>
</div>
<% } %>

<!-- Tabel bahan -->
<table class="table table-bordered table-striped">
  <thead class="table-dark">
    <tr>
      <th>ID</th>
      <th>Nama Bahan</th>
      <th>Stok</th>
      <th>Satuan</th>
      <th>Tanggal Update</th>
      <% if ("admin".equals(role)) { %><th>Aksi</th><% } %>
    </tr>
  </thead>
  <tbody>
  <%
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM bahan_kimia ORDER BY id DESC");
    while (rs.next()) {
        int stok = rs.getInt("stok");
        String warna = (stok < 10) ? "table-danger" : "";
  %>
    <tr class="<%=warna%>">
      <td><%= rs.getInt("id") %></td>
      <td><%= rs.getString("nama_bahan") %></td>
      <td><%= stok %></td>
      <td><%= rs.getString("satuan") %></td>
      <td><%= rs.getDate("tanggal_update") %></td>
      <% if ("admin".equals(role)) { %>
      <td>
        <a href="bahanform.jsp?id=<%=rs.getInt("id")%>" class="btn btn-sm btn-warning">Edit</a>
        <a href="bahandelete.jsp?id=<%=rs.getInt("id")%>" onclick="return confirm('Hapus data ini?')" class="btn btn-sm btn-danger">Hapus</a>
      </td>
      <% } %>
    </tr>
  <% } rs.close(); st.close(); %>
  </tbody>
</table>
</body>
</html>
