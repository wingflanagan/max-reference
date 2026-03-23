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
					Dim ifield
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS3
					Dim adText
					Dim Counter
					Dim conn_tatyana

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>



<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Liver Tissue Repository</font></center>
						<center><font size=+1>NIDA Data Set for Specimen Send between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>


<%

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA1Demog Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 1 - Patient Demographics
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Participant ID</th>
<th>Patient Age</th>
<th>Patient Gender</th>
<th>Patient Race</th>

<%Do while not objRS.EOF%>
<tr>
<td><%=objRS("Participant ID")%>&nbsp;</td>
<td><%=objRS("Age")%>&nbsp;</td>
<td><%=objRS("Gender")%>&nbsp;</td>
<td><%=objRS("Race")%>&nbsp;</td>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA2Donor Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 2 - Donor Demographics
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
<th>Participant ID</th>
<th>Donor Age</th>
<th>Donor Gender</th>
<th>Donor Race</th>
<%Do while not objRS.EOF%>
<tr>
<td><%=objRS("Participant ID")%>&nbsp;</td>
<td><%=objRS("LAge")%>&nbsp;</td>
<td><%=objRS("LGender")%>&nbsp;</td>
<td><%=objRS("LRace")%>&nbsp;</td>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA3Dx Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 3 - Patient Diagnosis
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
<th>Participant ID</th>
<th>Primary Diagnosis</th>
<th>Primary Diagnosis Notes</th>
<th>Secondary Diagnosis</th>
<th>Secondary Diagnosis Notes</th>
<th>Other Diagnosis</th>
<%Do while not objRS.EOF%>
<tr>
<td><%=objRS("Participant ID")%>&nbsp;</td>
<td><%=objRS("PrimDx")%>&nbsp;</td>
<td><%=objRS("PrimDxSpecify")%>&nbsp;</td>
<td><%=objRS("SecDx")%>&nbsp;</td>
<td><%=objRS("SecDxSpecify")%>&nbsp;</td>
<td><%=objRS("OtherDx")%>&nbsp;</td>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA4Meds Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 4 - Medication
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
<th>Participant ID</th>
<th>Start Time Point</th>
<th>End Time Point</th>
<th>Medication Name</th>
<th>Dosage</th>

<%Do while not objRS.EOF%>
<tr>
<td><%=objRS("Participant ID")%>&nbsp;</td>
<td><%=objRS("StartPoint")%>&nbsp;</td>
<td><%=objRS("StopPoint")%>&nbsp;</td>
<td><%=objRS("Medication")%>&nbsp;</td>
<td><%=objRS("Dose")%>&nbsp;</td>

</tr>
<%objRS.MoveNext
Loop%>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA5Immuno Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>


<%Do while not objRS.EOF%>
<tr>
<td><%=objRS("Participant ID")%>&nbsp;</td>
<td><%=objRS("StartPoint")%>&nbsp;</td>
<td><%=objRS("StopPoint")%>&nbsp;</td>
<td><%=objRS("Immuno")%>&nbsp;</td>
<td><%=objRS("Dosage")%>&nbsp;</td>

</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA6Screening Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 5 - Patient Screening
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
<%For ifield=0 to objRS.Fields.count-3%>
<th><%=objRS.Fields(ifield).name%></th>
<%next%>
<%Do while not objRS.EOF%>
<tr>
<%For ifield=0 to objRS.Fields.count-3
Response.write "<td>"&objRS.Fields(ifield).value & "&nbsp;</td>"
next%>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA7DonorScreen Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 6 - Donor Screening
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
<%For ifield=0 to objRS.Fields.count-3%>
<th><%=objRS.Fields(ifield).name%></th>
<%next%>
<%Do while not objRS.EOF%>
<tr>
<%For ifield=0 to objRS.Fields.count-3
Response.write "<td>"&objRS.Fields(ifield).value & "&nbsp;</td>"
next%>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing


Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA8Biopsy Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 7 - Samples
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
<%For ifield=0 to objRS.Fields.count-3%>
<th><%=objRS.Fields(ifield).name%></th>
<%next%>
<%Do while not objRS.EOF%>
<tr>
<%For ifield=0 to objRS.Fields.count-3
Response.write "<td>"&objRS.Fields(ifield).value & "&nbsp;</td>"
next%>
</tr>
<%objRS.MoveNext
Loop%>
</table>
<br><br>

<%objRS.Close
Set objRS = Nothing


Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA8Labs Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3
%>

Worksheet 8 - Labs
<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
<%For ifield=0 to objRS.Fields.count-3%>
<th><%=objRS.Fields(ifield).name%></th>
<%next%>
<%Do while not objRS.EOF%>
<tr>
<%For ifield=0 to objRS.Fields.count-3
Response.write "<td>"&objRS.Fields(ifield).value & "&nbsp;</td>"
next%>
</tr>
<%objRS.MoveNext
Loop%>


<%objRS.Close
Set objRS = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * from qNIDA9MindLabs Where SentTo='NIDA' and SentDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' ", oConn,1,3

Do while not objRS.EOF

Set objRS3 = Server.CreateObject("ADODB.Recordset")
objRS3.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE collect_dttm >= '"&objRS("TxDate")&"' and test_mcode IN ('PROINR','BIL','AST','ALT','ALK','GGT','HCQNR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

Do while not objRS3.EOF 
	
	If Len(objRS3("LabValue"))>0 then%>
		<tr><td><%=objRS("Participant")%></td>
			<td><%if Len(objRS("TxDate"))>0  then response.write DateDiff("d",objRS("TxDate"),objRS3("LabDate")) %>&nbsp;</td>
			<td><%=objRS3("code")%></td>
			<td><%=objRS3("LabValue")%></td>
			
		</tr>
<%	End If
objRS3.MoveNext
Loop

objRS3.Close
Set objRS3 = Nothing

objRS.MoveNext
Loop%>
</table>
<%objRS.Close
Set objRS = Nothing
					

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>