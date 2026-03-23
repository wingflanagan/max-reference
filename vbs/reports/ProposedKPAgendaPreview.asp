<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
			
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >
	<p>

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim MRN 
					Dim iReason
					Dim donorFlag
					Dim conn_tatyana
					
					Dim objRSCre
					Dim objRSDelete
					Dim AgendaDate
					Dim objRSBili
					Dim objRSINR
					Dim mindRS
					Dim UMRN
					Dim mindRS1
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				
										
						AgendaDate = Request.Form("txtCommitteeDate")
						
						%>
            <Table border=0 cellpadding="0" cellspacing="0" width="100%" >
					<tr><td align="center"><font color="#191995" size=3><b>UNIVERSITY OF WASHINGTON MEDICAL CENTER
						<br />KIDNEY/PANCREAS TRANSPLANT MEETING AGENDA</b></font>
						<br />
						<br /><font size=2><b>Date:  <%=AgendaDate %></font></b>
					</td></tr>
					
				</Table>			
                   
                    
                    <%if len(AgendaDate)>0  then %>
                    
                    
                    
                         <br />
                        <br />
                        <h2>
						<b>Revisit</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
						<td bgcolor="#dbdbdb" align="center">FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						</tr>
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Revisit' and not PatientStatus  like '%Active%'  ORDER BY PatientStatus , PatientName "
						objRS.Open strSQL, Oconn, 1, 3%>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						
						<TR>
						    <td valign="top" align="center"><input type=checkbox  ></td>
						    <td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                                <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>
						                  <br /> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
							
							objRS1.Close
					        Set objRS1 = Nothing
						
						Loop%>
						<%objRS.Close
					        Set objRS = Nothing%>
					        
					        
					    <%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Revisit' and PatientStatus like '%Active%' ORDER BY PatientName "
						objRS.Open strSQL, Oconn, 1, 3%>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						
						<TR>
						    <td valign="top" align="center"><input type=checkbox  ></td>
						    <td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                                <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>
						                  <br /> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
							
							objRS1.Close
					        Set objRS1 = Nothing
						
						Loop%>
						<%objRS.Close
					        Set objRS = Nothing%>    
					        
						</table>
                    
                    
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Team' ORDER BY PatientName "
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <br />
                        <h2>
						<b>Team</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
						<td bgcolor="#dbdbdb" align="center">FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						</tr>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						
						<TR>
						    <td valign="top" align="center"><input type=checkbox  ></td>
						    <td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                                <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>
						                  <br /> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
							
							objRS1.Close
					        Set objRS1 = Nothing
						
						Loop%>
						<%objRS.Close
					        Set objRS = Nothing%>
						</table>
						
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'SurgicalReview' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						%>
                        <br />
                        <br />
                         <h2>
						<b>Surgical Review	</b>
																
                         </h2>
                         
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
						
						<td bgcolor="#dbdbdb" align="center" >FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">____Date_Seen____</td>
						</tr>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						<TR>
						<td valign="top" align="center"><input type=checkbox ></td>
						<td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                               <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("ClinicDate")%> 
						                  <br /> <%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>  &nbsp; </TD>
						
						</TR>
						
							<%
							objRS1.Close
					        Set objRS1 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						
						
						
						
					   
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'StatusReview' ORDER BY PatientName "
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <br />
                        <h2>
						<b>Status Review</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
						<td bgcolor="#dbdbdb" align="center">FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						</tr>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						
						<TR>
						    <td valign="top" align="center"><input type=checkbox  ></td>
						    <td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                                <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>
						                  <br /> &nbsp; </TD>
						</TR>
							<%objRS.MoveNext
							
							objRS1.Close
					        Set objRS1 = Nothing
						
						Loop%>
						<%objRS.Close
					        Set objRS = Nothing%>
						</table>
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'New' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						%>
                        <br />
                        <br />
                         <h2>
						<b>New	</b>
																
                         </h2>
                         
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
						
						<td bgcolor="#dbdbdb" align="center" >FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">____Date_Seen____</td>
						</tr>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						<TR>
						<td valign="top" align="center"><input type=checkbox ></td>
						<td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                               <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("ClinicDate")%> 
						                  <br /> <%=objRS("Nephrologist")%>
						                  <br /><%=objRS("Surgeon")%>  &nbsp; </TD>
						
						</TR>
						
							<%
							objRS1.Close
					        Set objRS1 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Referral Review' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						%>
                        <br />
                        <br />
                         <h2>
						<b>Referral Review	</b>
																
                         </h2>
                         
						<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
						
						<td bgcolor="#dbdbdb" align="center" >FC</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						
						</tr>
						
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select FirstDialysis from qSummary where  PatientID = '"&objRS("PatientID")&"' and (organ = 'Kidney' or organ = 'Kidney&Pancreas' ) order by ReferralDate desc", oConn, 1, 3
                        %>
						<TR>
						<td valign="top" align="center"><input type=checkbox ></td>
						<td valign="top" align="center"><input type=checkbox ></td>
						<TD valign="top" align="left"><b><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font></b>
						                <br /><b>Diagnosis: </b><%=objRS("KPDiagnosis")%>
						               
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp;</TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%If objRS("DialysisType")="Hemodialysis" then response.write "HD" else if objRS("DialysisType")="Peritoneal Dialysis" then response.write "PD" else response.write objRS("DialysisType")%>
						                               <%If not objRS1.eof then if Len(objRS1("FirstDialysis"))>0 then response.write "<br>"&objRS1("FirstDialysis") %>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("HasLRD")%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Age")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("Sex")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("OrganType")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("RefMD")%> &nbsp; </TD>
						
						
						</TR>
						
							<%
							objRS1.Close
					        Set objRS1 = Nothing
							
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'LRD' ORDER BY PatientName "
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <br />
                        <h2>
						<b>Upcoming LRDs</b>
					    </h2>
						 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
						
						<td bgcolor="#dbdbdb"  align="center">LRD Date</td>
						<td bgcolor="#dbdbdb"  align="center">_______Recipient_______ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">_______Donor_______ </td>
						<td bgcolor="#dbdbdb" align="center">_______Relationship_______ </td>
						</tr>
						
						<%Do While not objRS.EOF%>
						
						<TR>
						<TD valign="top" align="center"><%=objRS("LRDDate")%> &nbsp; </TD>
						<TD align="left"><font size=+1><%=objRS("PatientName")%><br><%= objRS("HospitalNum")%></font>
						                <%if Len(objRS("CommComments"))>0 then %>
						                <br /><b>Issues: </b><%=objRS("CommComments")%>
						                <%end if %>
						                <br /><br /><br /><br />
						                 </TD>
						<TD valign="top" align="center"><%=objRS("PatientStatus")%> &nbsp; </TD>
						<TD valign="top" align="center"><%If Len(objRS("Nurse"))>0 then response.write Left(objRS("Nurse"), 1)&Mid(objRS("Nurse"), InStr(objRS("Nurse")," ") + 1, 1)%>&nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("DonorName")%> &nbsp; </TD>
						<TD valign="top" align="center"><%=objRS("DonorRelation")%> &nbsp; </TD>
						
						</TR>
							<%objRS.MoveNext
						
						Loop%>
						<%objRS.Close
					        Set objRS = Nothing%>
						</table>
						
						<br />
						<font size ="-1"><i>Printed on <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></i></font>
					
					
					
					
					

                <%End If
                     
					oConn.Close
					Set oConn = Nothing%>
					

	</body>

</html>


