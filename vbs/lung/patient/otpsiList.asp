<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
<head><title>MAX OTPSI List</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim app,conn_max,rs
app = "lung"
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%> <%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%></td>
<td align=right><b>DOB <%=rs("DOB")%></td></tr>
<tr><td colspan=3><hr noshade size=1></td></tr>
</table>
<b>Organ Transplant Psychiatric Screening Instrument</b><p/>
<%rs.Close
If Request("btnSubmit") = "Add" Then
    If Len(Request("OTPSIDate")) = 0 Then
        Response.Write "<p><font color=red><b>Must enter a Date."
        Response.End
    End If
    conn_max.Execute("INSERT INTO OTPSI (PatientID,OTPSIDate) VALUES ("&Request("ID")&",'"&Request("OTPSIDate")&"')")
    conn_max.Close
    Set conn_max = Nothing
    Response.Redirect "otpsi.asp?ID="&Request("ID")&"&OTPSIDate="&Request("OTPSIDate")
    Response.End
End If%>
<form action="otpsiList.asp?ID=<%=Request("ID")%>" method=post>
<table border=0 cellpadding=2 cellspacing=0 style='font:10pt Arial'>
<tr valign=baseline><td>Date</td><td>
<%Set rs = conn_max.Execute("SELECT OTPSIDate FROM OTPSI WHERE PatientID = "&Request("ID")&" ORDER BY OTPSIDate desc")
Do While Not rs.EOF%>
    <a href="otpsi.asp?ID=<%=Request.QueryString("ID")%>&OTPSIDate=<%=rs("OTPSIDate")%>"><%=rs("OTPSIDate")%></a><br>
    <%rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
<input type=text name=OTPSIDate onBlur="validate_date(this,'Date')" maxlength=10 size=7 style="font:10pt Arial"><input type=submit name=btnSubmit value="Add"></td</tr>
</table>
</form>
</body>
</html>