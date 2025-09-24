<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<h1>Add New Employee</h1>
<form:form method="post" action="save">
	<table>
		<tr>
			<td>tieu de:</td>
			<td><form:input path="tieude_2210900101" /></td>
		</tr>
		<tr>
			<td>ngaY tao :</td>
			<td><form:input path="ngaytao_2210900101" /></td>
		</tr>
		<tr>
			<td>noi dung:</td>
			<td><form:input path="noidung_2210900101" /></td>
		</tr>
		<tr>
			<td></td>
			<td><input type="submit" value="Save" /></td>
		</tr>
	</table>
</form:form>
