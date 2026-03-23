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
					
If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from max_adm.listKPTeamVisitlist  ", oConn, 1, 3

				Do While not objRS1.EOF
				
				  				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE KPTeamVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & " MorT = '"& Cstr(Request.Form("txtMorT"&objRS1("TeamID")))&"'"
                    strSQL = strSQL & ", Testing = '"& Cstr(newstr(Request.Form("txtTesting"&objRS1("TeamID"))))&"'"
                    strSQL = strSQL & ", Notes = '"& Cstr(newstr(Request.Form("txtNotes"&objRS1("TeamID"))))&"'"
                    If Request.Form("txtDone"&objRS1("TeamID")) = 1 Then
					strSQL = strSQL & ", Done = 1 "
					Else
					strSQL = strSQL & ", Done = 0 "
					End If
					If Request.Form("txtRemoved"&objRS1("TeamID")) = 1 Then
					strSQL = strSQL & ", Removed = 1 "
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (TeamID ='"&objRS1("TeamID")&"') "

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
					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from max_adm.listKPTeamVisitlist  order by AddDate "
                                        
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Kidney/Pancreas Team Visits List as of <%=Date%> </font></center>
						<br>
						<br>
<form action=listKPTeamVisitlist.asp method=post name=frmDisplay>
<input type=submit name=btnSubmit value="Save">
<%If Request.Form("btnSubmit") = "Save" Then response.write "<font color=red>Saved Successfully!</font>"%>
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
<th>Delete</th>
<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td align="center">
<input type=checkbox name="txtDone<%=objRS1("TeamID")%>" value=1 <%if objRS1("Done") then Response.Write "CHECKED"%> >
</td>
<%
Response.write "<td>"&objRS1("NC")&"&nbsp;</td>"
Response.write "<td>"&objRS1("AddDate")&"&nbsp;</td>"%>
<TD align="center"><a target=New href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a></TD>
						
<%
Response.write "<td>U"&replace(objRS1("HospitalNum"),"-","")&"&nbsp;</td>"
Response.write "<td>"&objRS1("PAtientStatus")&"&nbsp;</td>"
Response.write "<td><input type=text name='txtMorT"&objRS1("TeamID")&"' size=10 value='"&objRS1("MorT")&"'></td>"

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

Response.write "<td><textarea rows=4 cols=30  name='txtTesting"&objRS1("TeamID")&"'>"&objRS1("OtherTesting")&"</textarea></td>"
Response.write "<td><textarea rows=4 cols=30  name='txtNotes"&objRS1("TeamID")&"'>"&objRS1("Notes")&"</textarea></td>"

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
			                    
Response.write "<td>"&PatUnit&"&nbsp;</td>"		%>
<td align="center">
<input type=checkbox name="txtRemoved<%=objRS1("TeamID")%>" value=1  >
</td>	                     
<%
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
</form>

<center><form target="report" action="listKPTeamVisitListPreview.asp" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Printable Report"></form></center>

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