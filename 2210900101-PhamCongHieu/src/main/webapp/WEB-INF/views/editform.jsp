<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<h1>Edit Employee</h1>
<form:form method="POST" action="/2210900101-PhamCongHieu/editsave">
	<table>
		<tr>
			<td></td>
			<td><form:hidden path="id" /></td>
		</tr>
		<tr>
			<td>tieu de :</td>
			<td><form:input path="tieude_2210900101" /></td>
		</tr>
		<tr>
			<td>ngay tao :</td>
			<td><form:input path="ngaytao_2210900101" /></td>
		</tr>
		<tr>
			<td>noi dung :</td>
			<td><form:input path="noidung_2210900101" /></td>
		</tr>

		<tr>
			<td></td>
			<td><input type="submit" value="Edit Save" /></td>
		</tr>
	</table>
</form:form>
