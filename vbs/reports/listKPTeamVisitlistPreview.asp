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
					Dim objParm1
					Dim PatUnit
					Dim patno
					Dim objRS1
					dim conn_mind
					Dim objRS3
					Dim strSQL3
					Dim apptDt
					Dim strOpen
					Dim MindRSApp
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim strSQL
					Dim objCmd3
					Dim i
					Dim sql
					Dim PersonCounter
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1
					
                    Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listKPTeamVisitlist  order by AddDate "
                                        
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Kidney/Pancreas Team Visits List as of <%=Date%> </font></center>
						<br>
						<br>


<br />
<br />
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>Ready</th>
<th>NC</th>
<th>AddDate</th>
<th>Patient</th>
<th>U#</th>
<th>Status</th>
<th>M or T</th>
<th>Testing Needed</th>
<th>Other Testing</th>
<th>Notes</th>
<th>EPIC Clinic Appoint</th>
<th>IP Unit</th>

<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td align="center">
<input type=checkbox name="txtDone<%=objRS1("TeamID")%>" value=1 <%if objRS1("Done") then Response.Write "CHECKED"%> >
</td>
<%
Response.write "<td>"&objRS1("NC")&"&nbsp;</td>"
Response.write "<td>"&objRS1("AddDate")&"&nbsp;</td>"%>
<TD align="center"><%=objRS1("PatientName")%></TD>
						
<%
Response.write "<td>U"&replace(objRS1("HospitalNum"),"-","")&"&nbsp;</td>"
Response.write "<td>"&objRS1("PAtientStatus")&"&nbsp;</td>"
Response.write "<td>"&objRS1("MorT")&"&nbsp;</td>"

Set objRS = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from AdditionalStudies where ReferralID='"&objRS1("ReferralID")&"' and StudyDate is Null and  Routine=1  order by Study desc "
 objRS.Open strOpen , Oconn, 1, 3
                 

Response.write "<td>"
Do while not objRS.EOF
Response.write objRS("Study")&"<br>"
objRS.MoveNext
Loop

Response.write"&nbsp;</td>"

objRS.Close
Set objRS = Nothing

Response.write "<td>"&objRS1("OtherTesting")&"</td>"
Response.write "<td>"&objRS1("Notes")&"</td>"

 ' get scheduled appt date
				  sql = "SELECT max(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('564','536','534')" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRSApp = conn_mind.Execute(sql)
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp(0)
				  Else
				    apptDt = ""
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing
				  
				  
				  
Response.write "<td>"&apptDt&"&nbsp;</td>"

    'get inpatient unit
            PatUnit = ""
            patno = ""
            patno = "U" & Replace(objRS1("HospitalNum"),"-","")
             Set objRS3 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&patno&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
                                If Not objRS3.EOF Then 
                                
                                PatUnit = objRS3("Unit")
                                End If
                                
                                objRS3.Close
			                    Set objRS3 = Nothing   
			                    
Response.write "<td>"&PatUnit&"&nbsp;</td>"		
	                     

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