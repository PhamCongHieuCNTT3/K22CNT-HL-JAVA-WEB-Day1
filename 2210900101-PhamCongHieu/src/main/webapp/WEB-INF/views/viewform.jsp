<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<h1>Employees List</h1>
<table border="2" width="70%" cellpadding="2">
	<tr>
		<th>Id</th>
		<th>tieuDe_2210900101</th>
		<th>ngayTao_2210900101</th>
		<th>noiDung_2210900101</th>
		<th>Edit</th>
		<th>Delete</th>
	</tr>
	<c:forEach var="SanPham" items="${list}">
		<tr>
			<td>${blog_2210900101.id_2210900101}</td>
			<td>${blog_2210900101.tieude_2210900101}</td>
			<td>${blog_2210900101.ngaytao_2210900101}</td>
			<td>${blog_2210900101.noidung_2210900101}</td>
			<td><a href="editblog_2210900101/${blog_2210900101.id_2210900101}">Edit</a></td>
			<td><a href="deleteemp/${blog_2210900101.id_2210900101}">Delete</a></td>
		</tr>
	</c:forEach>
</table>
<br />
<a href="saveform">Add New Employee</a>