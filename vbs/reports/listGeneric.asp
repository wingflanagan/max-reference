<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			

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

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
		<tr>
				

				<td valign="top" width="597">


					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
<%
If Request.Form("Action") = "Search" Then%>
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
Set objRS1 = Nothing%>


<%Else%>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr><form  target="report" action="listPreviewGeneric.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
				<input type="hidden" name="Action" value="Search">
				<input type="hidden" name="Table" value=<%=Request.Form("txtTable")%>>
							<td></td>
							<td>Field:<Select name=txtField1>
											<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
											objRS1.Open ""&Request.Form("txtTable")&"", Oconn, 1, 3%>
											<option></Option>
											<%
											'Loop through the fields
											For Each ofield in objRS1.Fields%>
											<Option><%=ofield.name%></option>
											<%Next%>
											</select>
							<input type=radio name=txtCompare1 value="=">=
							<input type=radio name=txtCompare1 value=">">>
							<input type=radio name=txtCompare1 value="<"><
							<input type=radio name=txtCompare1 value="<>"><>
								<input type=text name="txtCriteria1" size=20></td>

						</tr>
						<tr><td width="20%"><input type=radio name=txtAndOr1 value=And >And
							<input type=radio name=txtAndOr1 value=Or >Or</td>
							<td width="80%">Field:<Select name=txtField2>
											<%objRS1.MoveFirst%>
											<option></Option>
											<%
											'Loop through the fields
											For Each ofield in objRS1.Fields%>
											<Option><%=ofield.name%></option>
											<%Next%>
											</select>
								<input type=radio name=txtCompare2 value="=">=
							<input type=radio name=txtCompare2 value=">">>
							<input type=radio name=txtCompare2 value="<"><
							<input type=radio name=txtCompare2 value="<>"><>
							 <input type=text name="txtCriteria2" size=20></td>

						</tr>
						<tr><td><input type=radio name=txtAndOr2 value=And >And
							<input type=radio name=txtAndOr2 value=Or >Or</td>
							<td>Field:<Select name=txtField3>
											<%objRS1.MoveFirst%>
											<option></Option>
											<%
											'Loop through the fields
											For Each ofield in objRS1.Fields%>
											<Option><%=ofield.name%></option>
											<%Next%>
											</select>
								<input type=radio name=txtCompare3 value="=">=
							<input type=radio name=txtCompare3 value=">">>
							<input type=radio name=txtCompare3 value="<"><
							<input type=radio name=txtCompare3 value="<>"><>
							 <input type=text name="txtCriteria3" size=20></td>

						</tr>
						<tr><td><input type=radio name=txtAndOr3 value=And >And
							<input type=radio name=txtAndOr3 value=Or >Or</td>
							<td>Field:<Select name=txtField4>
											<%objRS1.MoveFirst%>
											<option></Option>
											<%
											'Loop through the fields
											For Each ofield in objRS1.Fields%>
											<Option><%=ofield.name%></option>
											<%Next%>
											</select>
								<input type=radio name=txtCompare4 value="=">=
							<input type=radio name=txtCompare4 value=">">>
							<input type=radio name=txtCompare4 value="<"><
							<input type=radio name=txtCompare4 value="<>"><>
							 <input type=text name="txtCriteria4" size=20></td>

						</tr>
						<tr>
						<td align="center">Show the field/s:<input type=checkbox checked name=txtShowAll value=All>All</td>
						<td>or (separate with , )<input type=text name="txtShowField" size=50></td>
						</tr>
						<tr>
						<td colspan="2">(Enter Number with no delimiters, Text with single quotes ' delimiters, Date with single quotes ' delimiters. It is not key sensitive.)
						</td>
						</tr>

						<tr>
						<td><input type=submit name=btnSubmit value="Search">
						</form></td>
						<td></td></tr>
					</table>
		<%End IF
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

