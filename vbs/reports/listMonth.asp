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
					Dim MindRSApp
					Dim objParm2
					Dim ObjRS2
					Dim ObjRS3
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim apptDt
					Dim sql
					Dim Counter
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					 Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Anniversary of Transplanted Patients for <%=Request.Form("txtOrgan")%> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListAnniversary"
If Len(Request.Form("txtOrgan"))>0 then
		if Request.Form("txtOrgan")="Liver" then
		strOpen = strOpen & " where Organ='"&Request.Form("txtOrgan")&"' and  TxMonth='"&Request.Form("txtMonth")&"' order by PatientName "
		Else
		strOpen = strOpen & " where Organ<>'Liver' and  TxMonth='"&Request.Form("txtMonth")&"' order by PatientName "
		End If

ElseIf Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' and Nurse='"&Request.Form("txtNC")&"' order by PatientName "
ELSE
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' order by PatientName"
End If
objRS1.Open strOpen , Oconn, 1, 3
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th>Last seen(EPIC)</th>
<th>PatientName</th>
<th>MRN</th>
<th>PatientStatus</th>
<th>TxDate</th>
<th>LDiagnosis</th>
<th>Alert</th>
<th>Flag</th>
<%Do while not objRS1.EOF

Set objRS2 = Server.CreateObject("ADODB.Recordset")
	objRS2.Open "Select * from FUVisits Where PatientID="&objRS1("PatientID")&" Order by VisitDate desc", Oconn, 1, 3
	
Set objRS3 = Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select * from max_adm.ListReferringMD Where PatientID="&objRS1("PatientID")&" ", Oconn, 1, 3	
	
	' get scheduled appt date
				  sql = "SELECT  max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('046','545')" & _
				   " AND rev_status = 'A'" & _
				  " AND appt_status in ('AR','COM')"
				  
				  Set MindRSApp = conn_mind.Execute(sql)
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp(0)
				    
				  Else
				    apptDt = ""
				   
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing	

Response.write "<tr>"%>

<td><%=apptDt%>&nbsp;</td>
<td><%=objRS1("PatientName") %>&nbsp;</td>
<td>U<%=replace(objRS1("HospitalNum"),"-","")%>&nbsp;</td>
<td><%=objRS1("PatientStatus") %>&nbsp;</td>
<td><%=objRS1("TxDate") %>&nbsp;</td>

<td><%=objRS1("LDiagnosis") %>&nbsp;</td>
<td><%=objRS1("Alert") %>&nbsp;</td>
<td><%=objRS1("Flag") %>&nbsp;</td>
<%objRS1.MoveNext

objRS2.Close
Set objRS2 = Nothing
objRS3.Close
Set objRS3 = Nothing
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListAnniversaryOutsideTx"
If Len(Request.Form("txtOrgan"))>0 then
	if Request.Form("txtOrgan")="Liver" then
		strOpen = strOpen & " where Organ='"&Request.Form("txtOrgan")&"' and  TxMonth='"&Request.Form("txtMonth")&"' order by PatientName "
		Else
		strOpen = strOpen & " where Organ<>'Liver' and  TxMonth='"&Request.Form("txtMonth")&"' order by PatientName "
		End If

ElseIf Len(Request.Form("txtNC"))>0 then
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' and Nurse='"&Request.Form("txtNC")&"' order by PatientName "
ELSE
strOpen = strOpen & " where TxMonth='"&Request.Form("txtMonth")&"' order by PatientName "
End If
objRS1.Open strOpen , Oconn, 1, 3
if not objRS1.EOF then	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th>Last seen(EPIC)</th>
<th>PatientName</th>
<th>MRN</th>
<th>PatientStatus</th>
<th>TxDate</th>

<th>LDiagnosis</th>
<th>Alert</th>
<th>Flag</th>
<%
Do while not objRS1.EOF

Set objRS2 = Server.CreateObject("ADODB.Recordset")
	objRS2.Open "Select * from FUVisits Where PatientID="&objRS1("PatientID")&" Order by VisitDate desc", Oconn, 1, 3

Set objRS3 = Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select * from max_adm.ListReferringMD Where PatientID="&objRS1("PatientID")&" ", Oconn, 1, 3		
	
	' get scheduled appt date
				  sql = "SELECT  max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('046','545')" & _
				   " AND rev_status = 'A'" & _
				  " AND appt_status in ('AR','COM')"
				  
				  Set MindRSApp = conn_mind.Execute(sql)
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp(0)
				    
				  Else
				    apptDt = ""
				   
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing	


%>
<tr>

<td><%=apptDt%>&nbsp;</td>
<td><%=objRS1("PatientName") %>&nbsp;</td>
<td>U<%=replace(objRS1("HospitalNum"),"-","") %>&nbsp;</td>
<td><%=objRS1("PatientStatus") %>&nbsp;</td>
<td><%=objRS1("TxDate") %>&nbsp;</td>


<td>&nbsp;</td>
<td><%=objRS1("Alert") %>&nbsp;</td>
<td><%=objRS1("Flag") %>&nbsp;</td>

<%objRS1.MoveNext
objRS2.Close
Set objRS2 = Nothing
objRS3.Close
Set objRS3 = Nothing
Response.write "</tr>"
Loop%>
</table>

<%End If

'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
