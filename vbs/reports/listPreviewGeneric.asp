<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Transplant Services Clinic</font></center>
						<br><hr width="75%">
						<br><center><font size=+3>Table: <%=Request.Form("Table")%></font></center>
						<br>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
	If Request.Form("txtShowAll")="All" then
		if Len(Request.Form("txtField4"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&" "&Request.Form("txtAndOr2")&" "&Request.Form("txtField3")&" "&Request.Form("txtCompare3")&" "&Request.Form("txtCriteria3")&" "&Request.Form("txtAndOr3")&" "&Request.Form("txtField4")&" "&Request.Form("txtCompare4")&" "&Request.Form("txtCriteria4")&"" , Oconn, 1, 3
		Elseif Len(Request.Form("txtField3"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&" "&Request.Form("txtAndOr2")&" "&Request.Form("txtField3")&" "&Request.Form("txtCompare3")&" "&Request.Form("txtCriteria3")&"" , Oconn, 1, 3
		Elseif Len(Request.Form("txtField2"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&"" , Oconn, 1, 3
		Else
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" " , Oconn, 1, 3
		End If
	Else
		if Len(Request.Form("txtField4"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&" "&Request.Form("txtAndOr2")&" "&Request.Form("txtField3")&" "&Request.Form("txtCompare3")&" "&Request.Form("txtCriteria3")&" "&Request.Form("txtAndOr3")&" "&Request.Form("txtField4")&" "&Request.Form("txtCompare4")&" "&Request.Form("txtCriteria4")&"" , Oconn, 1, 3
		Elseif Len(Request.Form("txtField3"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&" "&Request.Form("txtAndOr2")&" "&Request.Form("txtField3")&" "&Request.Form("txtCompare3")&" "&Request.Form("txtCriteria3")&"" , Oconn, 1, 3
		Elseif Len(Request.Form("txtField2"))>0 then
		objRS1.Open "Select * from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" "&Request.Form("txtAndOr1")&" "&Request.Form("txtField2")&" "&Request.Form("txtCompare2")&" "&Request.Form("txtCriteria2")&"" , Oconn, 1, 3
		Else
		objRS1.Open "Select "&Request.Form("txtShowField")&" from "&Request.Form("Table")&" where "&Request.Form("txtField1")&" "&Request.Form("txtCompare1")&" "&Request.Form("txtCriteria1")&" " , Oconn, 1, 3
		End If
	End IF%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
