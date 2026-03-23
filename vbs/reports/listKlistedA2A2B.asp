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
					Dim strSQL
					Dim objParm2
					Dim ObjRS2
					Dim objCmd3
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
                    'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					
	If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select ReferralID from max_adm.ListKListedA2A2B ", Oconn, 1, 3

				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					 strSQL = strSQL & ", A2KDonorComment = '"& Cstr(newstr(Request.Form("txtA2KDonorComment"&objRS1("ReferralID"))))&"'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
      End If				


					%>
	<br><center><font size=+2>UWMC Kidney Transplant Program</font></center>
						<center><font size=+1>Patients Waitlist with B Blood Type as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

strOpen = "Select * from max_adm.ListKListedA2A2B order by EmployFName, PatientName "


objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="80%">
<form action="listKListedA2A2B.asp" method=post name=frmDisplay>
<th>NC</th>
<th>PatientName</th>
<th>PatientStatus</th>

<th>ABO</th>
<th>A2/A2B Donor Form Signed</th>
<th>Comment</th>
<th>Titer</th>
<th>DateRange</th>
<%
Do while not objRS1.EOF%>
<tr>
<td><font size=-2><%=objRS1("EmployFName")%>&nbsp;</td>
<td><font size=-2><%=objRS1("PatientName")%>&nbsp;</td>
<td><font size=-2><%=objRS1("PatientStatus")%>&nbsp;</td>

<td><font size=-2><%=objRS1("ABO")%>&nbsp;</td>
<td><font size=-2><%=objRS1("Done By")%>&nbsp;</td>
<td><font size=-2> <input type=text name="txtA2KDonorComment<%=objRS1("ReferralID")%>"  maxlength=500 size=35 value="<%=objRS1("A2KDonorComment")%>"></td>
<td><font size=-2><%=objRS1("Titer")%>&nbsp;</td>
<td><font size=-2><%=objRS1("Date Range")%>&nbsp;</td>

<%objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>

<%If FullAccess then%>
					<input type=submit name=btnSubmit value="Save">
					<Input Type="reset" Value="Reset">
								
<%End If%>
	</form>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
