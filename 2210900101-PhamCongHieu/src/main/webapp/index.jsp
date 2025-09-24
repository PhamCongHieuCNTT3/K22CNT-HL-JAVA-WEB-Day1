<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<mata name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trang JSP Demo</title>
</head>
<body>
  <div class="header">
       <h1>  blog_db_2210900101 </h1>
     </div>
     <div class="content">
      <%
          // viết mã java ở đây
              String message = " Hello, JSP!";
              out.print("<p>" + message + "</p>");
      %>
   </div>
   <a href="saveform"> đến menu chức năng </a>
   <div class="footer">
        <p>&copy; 2024 trang web của bạn </p>
   </div>
</body>
</html>