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
					Dim conn_mind
					Dim sql
					dim MindRSApp
					Dim MindRSAppLast

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Liver Transplant Patients Referred to be Seen in Spokane as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
if len(Request.QueryString("ORD"))>0 then
strOpen = "Select * from max_adm.listLReferralSpokane ORDER BY "&Request.QueryString("ORD")&" "
else
strOpen = "Select * from max_adm.listLReferralSpokane ORDER BY ReferralDate, Lastname"
end if
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><a href="../reports/listLReferralSpokane.asp?ORD=<%=ofield.name%>"><%=ofield.name%></a></th>

<%next%>
<th>FirstAppointDate</th>
<th>Status</th>
<th>LastAppointDate</th>
<th>Status</th>
<%
Do while not objRS1.EOF
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td><font size=-1>"&ofield.value & "&nbsp;</td>"
next


sql = "SELECT appt_status,appt_start_dttm,appt_reason" & _
" FROM appt_sch" & _
" WHERE pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _
" AND appt_poc in ('7398')" & _
" AND appt_reason in ('6038','6037','9000')" & _
" AND rev_status = 'A'" & _
" AND appt_start_dttm > '"&objRS1("ReferralDate")&"'" & _
" Order by appt_start_dttm "
Set MindRSApp = conn_mind.Execute(sql)
%>
<td><%if not MindRSApp.EOF then response.write MindRSApp("appt_start_dttm")%></td>
<td><%if not MindRSApp.EOF then response.write MindRSApp("appt_status")%></td>
<%If not MindRSApp.EOF then

sql = "SELECT appt_status,appt_start_dttm,appt_reason" & _
" FROM appt_sch" & _
" WHERE pat_no = 'U" & Replace(objRS1("HospitalNum"),"-","") & "'" & _
" AND appt_poc in ('7398')" & _
" AND appt_reason in ('6038','6037','9000')" & _
" AND rev_status = 'A'" & _
" AND appt_start_dttm > '"&MindRSApp("appt_start_dttm")&"'" & _
" Order by appt_start_dttm desc"
Set MindRSAppLast = conn_mind.Execute(sql)
%>
<td><%if not MindRSAppLast.EOF then response.write MindRSAppLast("appt_start_dttm")%></td>
<td><%if not MindRSAppLast.EOF then response.write MindRSAppLast("appt_status")%></td>
<%

MindRSAppLast.Close
Set MindRSAppLast = Nothing

Else

Response.write "<td><font size=-1>&nbsp;</td>"
Response.write "<td><font size=-1>&nbsp;</td>"

End if

MindRSApp.Close
Set MindRSApp = Nothing
				  
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
