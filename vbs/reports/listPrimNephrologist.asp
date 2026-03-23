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
					Dim objRS3
					Dim objRS5
					Dim objRS6
					Dim objRS7
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim sql
					Dim apptDt
					Dim TxDates
					Dim conn_mind
					Dim MindRS
					Dim conn_mindh
					Dim maxlabsdate
					Dim MRN
					Dim MindRS1
					Dim maxcollectdate
					Dim maxcollectdate1

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				
					
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>UW Primary Nephrologist Dr.<%=Request.Form("cboName") %>'s Patient List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.qPrimNephPatients where ProviderName='"&Request.Form("cboName")&"' "
If Request.Form("txtSort")="PatientStatus" then
strOpen = strOpen & " order by "&Request.Form("txtSort")&", PatientName "
Else
strOpen = strOpen & " order by "&Request.Form("txtSort")&" "
End If
objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>Patient Name</th>
<th>Hopsital Num</th>
<th>Patient Type</th>
<th>Status</th>
<th>Transplant Date</th>
<th>Last Labs Date</th>
<th>Labs Due Date</th>
<th>EPIC Neph. Appoint.</th>
<th>DSAs Date</th>
<th>Biopsy</th>
<th>Rejection</th>
<%Do while not objRS1.EOF
TxDates = ""

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select  TxDate from Transplants  Where PatientID ='" &objRS1("PatientID")&"' order by TxDate desc ",  oConn,1 , 3
Do While not objRS.EOF
	TxDates = TxDates &objRS("TxDate")&" "
objRS.MoveNext
loop

Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select * from listAnniversaryOutsideTx Where PatientID =" &objRS1("PatientID")&" ",  oConn,1 , 3

' get scheduled appt date
  sql = "SELECT max(appt_start_dttm)" & _
  " FROM appt_sch" & _
  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
  " AND appt_poc IN ('079','485','046','535','564','565','534')" & _
  " AND rev_status = 'A'" & _
  " AND appt_status in ('AR','SCH','COM')"
  Set MindRS = conn_mind.Execute(sql)
  If Not MindRS.EOF Then
    apptDt = MindRS(0)
  Else
    apptDt = ""
  End If
  MindRS.Close
  Set MindRS = Nothing
  
Set objRS3 = Server.CreateObject("ADODB.Recordset")
objRS3.Open "Select * from DSAResults Where PatientID =" &objRS1("PatientID")&" order by SampleDate desc",  oConn,1 , 3    
  
Set objRS4 = Server.CreateObject("ADODB.Recordset")
objRS4.Open "Select * from LabDue Where PatientID =" &objRS1("PatientID")&" order by nLabDt desc",  oConn,1 , 3  

Set objRS5 = Server.CreateObject("ADODB.Recordset")
objRS5.Open "Select * from Events Where PatientID =" &objRS1("PatientID")&" and Type ='Biopsy performed' order by EventDate desc",  oConn,1 , 3 
 
 
Set objRS6 = Server.CreateObject("ADODB.Recordset")
objRS6.Open "Select * from Events Where PatientID =" &objRS1("PatientID")&" and Type like '%rejection%' order by EventDate desc",  oConn,1 , 3 


set objRS7 = Server.CreateObject("ADODB.Recordset")
objRS7.Open "Select LabDate from ImmunoReview Where PatientID =" &objRS1("PatientID")&"  order by LabDate desc",  oConn,1 , 3 					


   
%>
					
<tr>
<td><%=objRS1("EmployFName")%>&nbsp;</td>
<td><a target=report2 href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/Patient/summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("PatientName")%></a></td>
<td><%=objRS1("HospitalNum")%>&nbsp;</td>
<td><%=objRS1("PatientType")%>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%If objRS1("PatientType")="Outside Tx" and not objRS2.EOF then Response.write objRS2("TxDate")%><%=TxDates %>&nbsp;</td>
<td><%if not objRS7.EOF then response.write objRS7("LabDate")%>&nbsp;</td>
<td><%if not objRS4.EOF then response.write objRS4("nLabDt")%>&nbsp;</td>
<td><%=apptDt %>&nbsp;</td>
<td><%if not objRS3.EOF then response.write objRS3("SampleDate")%>&nbsp;</td>
<td><%if not objRS5.EOF then response.write objRS5("EventDate")&" "&objRS5("OtherType")%>&nbsp;</td>
<td><%if not objRS6.EOF then response.write objRS6("EventDate")&" "&objRS6("Type")&" "&objRS6("OtherType")&" "&objRS6("Treatment")%>&nbsp;</td>
</tr>
<%
objRS.Close
Set objRS = Nothing

objRS2.Close
Set objRS2 = Nothing

objRS3.Close
Set objRS3 = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS5.Close
Set objRS5 = Nothing

objRS6.Close
Set objRS6 = Nothing


objRS7.Close
Set objRS7 = Nothing

objRS1.MoveNext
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
