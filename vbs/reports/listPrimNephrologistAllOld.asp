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
					conn_mind.Execute("SET lockmode session where readlock = nolock")
					
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					conn_mindh.Execute("SET lockmode session where readlock = nolock")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>University of Washington Medical Center</font></center>
						<center><font size=+1>Post KP Transplant Patients Less than 3 Years Out for <%=Request.Form("txtNC") %> as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.qPostKPPatients where EmployFName='"&Request.Form("txtNC")&"' "
If Request.Form("txtSort")="PatientStatus" then
strOpen = strOpen & " order by "&Request.Form("txtSort")&", PatientName "
Else
strOpen = strOpen & " order by "&Request.Form("txtSort")&" "
End If
objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">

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
					
                	maxlabsdate=""
                	maxcollectdate = ""
                	maxcollectdate1 = ""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


					objRS7.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  " , oConn, 1, 3
					
		sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" 
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")
					


					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS7("maxlabdate")) Then
		  maxlabsdate = maxcollectdate
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS7("maxlabdate")) Then
		 maxlabsdate = maxcollectdate1
		Else
		  maxlabsdate = objRS7("maxlabdate")
		End If


					objRS7.Close
					Set objRS7 = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
   
%>
					
<tr>

<td><a target=report2 href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/Patient/summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("PatientName")%></a></td>
<td><%=objRS1("HospitalNum")%>&nbsp;</td>
<td><%=objRS1("PatientType")%>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%=objRS1("TxDate") %>&nbsp;</td>
<td><%=maxlabsdate %>&nbsp;</td>
<td><%if not objRS4.EOF then response.write objRS4("nLabDt")%>&nbsp;</td>
<td><%=apptDt %>&nbsp;</td>
<td><%if not objRS3.EOF then response.write objRS3("SampleDate")%>&nbsp;</td>
<td><%if not objRS5.EOF then response.write objRS5("EventDate")&" "&objRS5("OtherType")%>&nbsp;</td>
<td><%if not objRS6.EOF then response.write objRS6("EventDate")&" "&objRS6("Type")&" "&objRS6("OtherType")&" "&objRS6("Treatment")%>&nbsp;</td>
</tr>
<%




objRS3.Close
Set objRS3 = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS5.Close
Set objRS5 = Nothing

objRS6.Close
Set objRS6 = Nothing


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
