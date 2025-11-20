<%@page import="moviecrud.entity.Movie"%>
<%@page import="java.util.List"%>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movies</title>
</head>
<body>
<div align ="center">
 <h1>Movies</h1>
 <table border="1">
   <tr>
     <th>Name</th>
     <th>Genre</th>
     <th>Image</th>
     <th>Rating</th>
     <th>Actions</th>
    </tr>
    <%
    List<Movie> movies = (List<Movie>)request.getAttribute("movies");
    for (Movie movie : movies){
    %>
    <tr>
     <td><%=movie.getName() %></td>
     <td><%=movie.getGenre() %></td>
     <td><img height="100px" width="100px"
     src="<%=movie.getImagelink() %>"></td>
     <td><%=movie.getRating() %></td>
     
      <td>
      <a href="delete?id=<%=movie.getId()%>"><button>Delete</button></a>
      <a href="edit?id=<%=movie.getId()%>"><button>Edit</button></a>
      </td>
     </tr>  
     
      <%
      }
      %>  
 </table>
</div>
<%
if(request.getAttribute("message") != null){
%>
<script>
alert%("${message}");

</script>
<% } %>
</body>
</html>