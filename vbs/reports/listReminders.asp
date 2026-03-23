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
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


If Request.Form("Action") = "Delete"  Then


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from Reminder where (ReminderID = " & Request.Form("txtReminderID")&") " , Oconn, 1, 3

				objRS.Delete

				'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing
				
End If				

					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Reminders List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

strOpen = "Select * from ListReminders where ReminderFor='"&Request.Form("cboNurse")&"' or ReminderFor2='"&Request.Form("cboNurse")&"' or ReminderFor3='"&Request.Form("cboNurse")&"'"

If Len(Request.Form("txtSort"))>0 then
strOpen = strOpen & " order by "&Request.Form("txtSort")&" "
End If
objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Done</th>
<th>PatientName</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next
Do while not objRS1.EOF
Response.write "<tr>"
%>
<td>
<form action="listReminders.asp" method=post name=frmDisplay>
    <input type="hidden" name="txtReminderID" value=<%=objRS1("ReminderID") %>>
	<input type="hidden" name="Action" value="Delete">
	<input type="hidden" name="cboNurse" value="<%=Request.Form("cboNurse")%>">
	<input type="hidden" name="txtSort" value="<%=Request.Form("txtSort") %>">
	<Input  Type=submit Value="Delete" name=btnSubmit>
</form></td>
<td><a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("PatientName")%></a></td>
<%For each ofield in objRS1.Fields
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
