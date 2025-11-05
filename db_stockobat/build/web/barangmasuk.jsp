<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
if (session.getAttribute("username") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Data Barang Masuk</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4">

<div class="container">
    <h3 class="mb-4 text-primary"> Data Barang Masuk</h3>

    <a href="barangmasuk_tambah.jsp" class="btn btn-success mb-3">+ Tambah Barang Masuk</a>
    <a href="dashboard.jsp" class="btn btn-secondary mb-3">Kembali</a>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>No</th>
                <th>Nama / Keterangan Bahan</th>
                <th>Jumlah</th>
                <th>Tanggal Masuk</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            <%
                int no = 1;
                try {
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM barang_masuk ORDER BY tanggal DESC");
                    while (rs.next()) {
            %>
            <tr>
                <td><%= no++ %></td>
                <td><%= rs.getString("keterangan_bahan") %></td>
                <td><%= rs.getInt("jumlah") %></td>
                <td><%= rs.getDate("tanggal") %></td>
                <td>
                    <a href="barangmasuk_hapus.jsp?id=<%=rs.getInt("id_masuk")%>" 
                       class="btn btn-danger btn-sm" 
                       onclick="return confirm('Yakin ingin menghapus data ini?')">
                       Hapus
                    </a>
                </td>
            </tr>
            <%
                    }
                    rs.close();
                    st.close();
                } catch (SQLException e) {
                    out.println("<tr><td colspan='5' class='text-center text-danger'>Terjadi kesalahan: " + e.getMessage() + "</td></tr>");
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
