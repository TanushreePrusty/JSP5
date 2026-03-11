<%@ page import="javax.servlet.http.Cookie" %>
<%@ page import="java.net.URLEncoder" %>

<%
String name = request.getParameter("username");

if(name != null){
    name = URLEncoder.encode(name, "UTF-8");   // encode spaces and special characters
}

Cookie c = new Cookie("user", name);
c.setMaxAge(60*60);

response.addCookie(c);
%>

<html>
<body>

<h2>Cookie Stored Successfully!</h2>

<a href="getCookie.jsp">Click here to view cookie</a>

</body>
</html>
