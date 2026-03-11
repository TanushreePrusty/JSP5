<%@ page import="javax.servlet.http.Cookie" %>

<html>
<body>

<h2>Stored User Information</h2>

<%
Cookie cookies[] = request.getCookies();

String username = "";

if(cookies != null)
{
    for(Cookie c : cookies)
    {
        if(c.getName().equals("user"))
        {
            username = c.getValue();
        }
    }
}
%>

Welcome <%= username %>

</body>
</html>
