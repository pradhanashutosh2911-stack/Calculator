<%@ page language="java" %>

<html>
<head>
    <title>JSP Calculator</title>
</head>

<body>

<h2>Simple Calculator</h2>

<form method="post">

    Enter Number 1:
    <input type="number" name="num1" required>
    <br><br>
    Enter Number 2:
    <input type="number" name="num2" required>
    <br><br>
    Operation:
    <select name="op">
        <option value="add">Addition</option>
        <option value="sub">Subtraction</option>
        <option value="mul">Multiplication</option>
        <option value="div">Division</option>
    </select>
    <br><br>
    <input type="submit" value="Calculate">
    
</form>

<%
if(request.getParameter("num1") != null && request.getParameter("num2") != null)
{
    double n1 = Double.parseDouble(request.getParameter("num1"));
    double n2 = Double.parseDouble(request.getParameter("num2"));
    String op = request.getParameter("op");

    double result = 0;

    if(op.equals("add"))
        result = n1 + n2;
    else if(op.equals("sub"))
        result = n1 - n2;
    else if(op.equals("mul"))
        result = n1 * n2;
    else if(op.equals("div"))
        result = n1 / n2;
%>

<h3>Result: <%= result %></h3>

<%
}
%>

</body>
</html>