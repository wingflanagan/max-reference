<%Option Explicit%>
<html>
<head><title>MAX XVIVO</title></head>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

If Request("btnSubmit") = "Save" Then
	conn_max.Execute("UPDATE PatientDemographic SET XVIVO = '" & Request("XVIVO") & "' WHERE PatientID = " & Request("ID"))
End If
Set rs = conn_max.Execute("SELECT XVIVO FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<form action="xvivoInd.asp?ID=<%=Request("ID")%>" method=post>
<b>XVIVO:</b>&nbsp;&nbsp;<input type=radio name=XVIVO value="Y" <%If rs("XVIVO") = "Y" Then Response.Write "CHECKED"%>>Yes
&nbsp;<input type=radio name=XVIVO value="N" <%If rs("XVIVO") = "N" Then Response.Write "CHECKED"%>>Not yet contacted
&nbsp;<input type=radio name=XVIVO value="R" <%If rs("XVIVO") = "R" Then Response.Write "CHECKED"%>>Refused
<p/><input type=submit name=btnSubmit value=Save>
</form>
<%
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</body>
</html>