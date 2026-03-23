<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim objCmd1
					Dim objRS4
					Dim objRS1
				    Dim objRS4bis
					Dim objRS5
					Dim D5Cr
					Dim objRS6
					Dim oRSStent 
					Dim oConn
					Dim strValues
					Dim objRSMind
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim adCmdText
					Dim objRS2
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim conn_tatyana
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPActiveSheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" &Request.QueryString("ID")&" and (Relationship<>'Guarantor' or Relationship is Null) order by PriorityNumber"
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3
					
					
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					objRS2.open "Select * from max_adm.listReferringMD where PatientID = " &Request.QueryString("ID")&"  ", oConn, 1, 3
					
					Function ShowStudyDate(studyitem)
					    
					    Dim objRS3
					    
					    Set objRS3 = Server.CreateObject("ADODB.recordset")
					    objRS3.open "Select * from AdditionalStudies where ReferralID = '"&Request.QueryString("Referral")&"' and Study = '"&studyitem&"' order by StudyDate desc ", oConn, 1, 3
					    If objRS3.EOF then
					    ShowStudyDate = Null
					    Else
					    ShowStudyDate = objRS3("StudyDate")
					    End If
					    
					    objRS3.Close
					    Set objRS3 = Nothing
					    
					End Function
					
					%>
						
						<p><center><font face="Arial Black" color="#191995" >Pre-Tx Kidney/Pancreas Annual Review Evaluation Sheet</font></center>
						</p>
						
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%><%if len(objRS("AKA"))>0 then response.write " ("&objRS("AKA")&")" %></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
							<tr>
							    <td><Font color="#191995"  size=3><b>NC: <%= objRS("EmployFName")%></b></td>
							    <td><Font color="#191995"  size=3><b><%= objRS("PatientStatus")%></b></td>
							    <td align="right"><Font color="#191995"  size=3><b>SW: <%= objRS("SocialWorker")%></b></td>
							</tr>
			            </table>
			         <hr color="#191995">
			            <table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							
							<td width="10%" bgcolor="#dbdbdb">Gender:</td>
							<td width="2%"></td>
							<td width="6%" bgcolor="#dbdbdb">Age:</td>
							<td width="2%"></td>
							<td width="14%" bgcolor="#dbdbdb">Organ type:</td>
							
						</tr>
						<tr>
							
							<td width="14%"><% If objRS("Gender")="F" Then Response.Write "Female" Else if objRS("Gender")="M" then Response.Write "Male"%></td>
							<td width="2%"></td>
							<td width="14%"><%=Int((Date()-objRS("DOB"))/365.25)%>yrs</td>
							<td width="2%"></td>
							<td width="20%"><%=objRS("Organ")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Emergency Contact 1</td>
						</tr>
						<tr>
							<td   rowspan="6"><%=UCase(objRS("FirstName"))&" "& UCase(objRS("LastName"))%><br /><%=UCase(objRS("Address"))%><br /><%=UCase(objRS("City")&", "&objRS("State")&" "&objRS("Zip"))%></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<%If objRS1.EOF then%>
							<td rowspan="4"></td>
							<%Else%>
							<td rowspan="4"><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<tr>

							<td></td>
							<td></td>
							<td></td>

						</tr>
						<tr>

							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
							<td width="2%"></td>
						</tr>
						<tr>

							<td width="2%"></td>
							<td ><%=objRS("WorkPhone")%></td>
							<td width="2%"></td>
						</tr>
						<tr>


							<td ></td>
							<td  bgcolor="#dbdbdb">Cell Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Emergency Contact 2</td>
						</tr>
						<tr>


							<td width="2%"></td>
							<td><%=objRS("CellPhone")%></td>
							<td></td>
							<%if not objRS1.EOF then objRS1.MoveNext
							If objRS1.EOF then%>
							<td ></td>
							<%Else%>
							<td ><%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("Relationship")&") <br>"&"Home:"&objRS1("HomePhone")&"<br>"&"Work:"&objRS1("WorkPhone")&" Cell:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
							<%ENd If%>
						</tr>
						<tr>
							<td width="40%" bgcolor="#dbdbdb" >Country</td>
							<td width="2%"></td>
							<td width="15%" bgcolor="#dbdbdb">Alt. Phone</td>
							<td width="2%"></td>
							<td width="40%" bgcolor="#dbdbdb">Email</td>

						</tr>
						<tr>
							<td ><%=objRS("Country")%></td>
							<td width="2%"></td>
							<td><%=objRS("AltPhone")%></td>
							<td width="2%"></td>
							<td><%=objRS("Email")%>
							<%if objRS("EmailConsent") then response.write "<br>Consent for use: Yes" else response.write "<br>Consent for use: No"%></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Language</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb"></td>
							
						</tr>

						<tr>
							<td ><%=objRS("PrimLanguage")%> Interpreter needed?<% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
								</td>

							<td width="2%"></td>
							<td colspan="3"></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Outside Nephrologist</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Diagnosis</td>
						</tr>
						<tr>
							<td  ><%If not objRS2.EOF then response.write objRS2("FName")&" "& objRS2("LName")&", "& objRS2("Prefixe")%></td>
							<td width="2%"></td>
							<td colspan="3" ><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%>, <%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%>, <%=objRS("OtherDx")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Tx Nephrologist</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Tx Surgeon</td>
						</tr>
						<tr>
							<td  ><%=objRS("Name") %></td>
							<td width="2%"></td>
							<td colspan="3" ><%=objRS("TalkToWhom") %></td>
						</tr>
					</table>	
            <hr color="#191995">
					<table border="1" cellpadding="0" cellspacing="0" width="100%" >
					<tr>  <td width="33%" bgcolor="#dbdbdb" align="center"><Font color="#191995"  size=3><b>MAX Overview</td>
						<td width="33%" bgcolor="#dbdbdb" align="center"><Font color="#191995"  size=3><b>Organization</td>
						<td width="34%" bgcolor="#dbdbdb" align="center"><Font color="#191995"  size=3><b>Action Items</td>
					</tr>
					<tr><td bgcolor="#dbdbdb" ><u>Pre-Tx</td>
						<td bgcolor="#dbdbdb" ><u>Communications</td>
						<td bgcolor="#dbdbdb" >&nbsp; </td>
					</tr>
										
					<tr><td><b>>Medical History</b><br /><%If Len(objRS("Diabetes"))>0 then response.write objRS("Diabetes") else response.write "____"%> DM<br /><%If Len(objRS("SysHypertension"))>0 then response.write objRS("SysHypertension") else response.write "____"%> HTN<br /><%If Len(objRS("DialysisType"))>0 then response.write objRS("DialysisType")&" <i>"&objRS("FirstDialysis")&"</i>" else response.write "____ Dialysis"%> ____________<br /><br /><br /><b>>Organ Matching</b><br />Last CPRA ___<%=objRS("CPRA")&" <i>"&objRS("PRADate")%>_________</b><br><br><br /><br /></td>
						<td>Review: What needs to be done?<br><br><br><br><br><br><br><br><br><br><br></td>
						<td><u><b>Call Patient</b></u><br />_____ Update Demographics<br />_____ Review Care Plan<br />_____ Check Health/Hospitalizations<br />_____ Inform about letter with update tests & appts<br />
						<br /><br /><br /><u><b>Create EPIC Letter</b></u><br />Instructions on Reverse<br><br></td>
					</tr>
					<tr><td bgcolor="#dbdbdb" ><u>Infectious Desease</td>
						<td bgcolor="#dbdbdb" ><u>Demographics</td>
						<td > </td>
					</tr>
					<tr><td><b>>Assessment</b><br />CMVAb <u><%=objRS("CMVAb")%></u> ___<br>CMVIgG <u><%=objRS("CMVIgG")%></u> ___<br>CMVIgM <u><%=objRS("CMVIgM")%></u> ___<br>EBVIgG <u><%=objRS("EBVIgG")%></u> ___<br>EBVIgM <u><%=objRS("EBVIgM")%></u> ___<br><br /><br />Vaccinations ____________<br /><br /><br /><br /><br /><br /><br /><br /><br /><br /></td>
						<td><b>>Summary<br />&nbsp;&nbsp;&nbsp;>WU Studies</b><br /><%If Len(ShowStudyDate("Cardiac Stress"))>0 then response.write ShowStudyDate("Cardiac Stress") else response.write "_____"%> Cardiac Stress test
						<br /><%If Len(ShowStudyDate("Colonoscopy"))>0 then response.write ShowStudyDate("Colonoscopy") else response.write "_____"%> Colonoscopy
						<br /><%If Len(ShowStudyDate("CXR"))>0 then response.write ShowStudyDate("CXR") else response.write "_____"%> CXR
						<br /><%If Len(ShowStudyDate("ECHO"))>0 then response.write ShowStudyDate("ECHO") else response.write "_____"%> ECHO
						<br /><%If Len(ShowStudyDate("EKG"))>0 then response.write ShowStudyDate("EKG") else response.write "_____"%> EKG
						<br /><%If Len(ShowStudyDate("Recent Labs"))>0 then response.write ShowStudyDate("Recent Labs") else response.write "_____"%> Recent Labs
						<br /><%If Len(ShowStudyDate("Recent H&P"))>0 then response.write ShowStudyDate("Recent H&P") else response.write "_____"%> Recent H&P
						<br /><%If Len(ShowStudyDate("Dialysis Center Report"))>0 then response.write ShowStudyDate("Dialysis Center Report") else response.write "_____"%> Dialysis Rounding Report
						<br /><%If Len(ShowStudyDate("Tx Nephrology Visit"))>0 then response.write ShowStudyDate("Tx Nephrology Visit") else response.write "_____"%> Tx Nephrology Visit
						<br /><%If Len(ShowStudyDate("Tx Surgeon Visit"))>0 then response.write ShowStudyDate("Tx Surgeon Visit") else response.write "_____"%> Tx Surgeon Visit
						<br /><%If Len(ShowStudyDate("Mammogram"))>0 then response.write ShowStudyDate("Mammogram") else response.write "_____"%> Mammogram (annual after 40)
						<br /><%If Len(ShowStudyDate("Pap Smear"))>0 then response.write ShowStudyDate("Pap Smear") else response.write "_____"%> Pap Smear (q3y)
						<br /><%If Len(ShowStudyDate("Pelvis US"))>0 then response.write ShowStudyDate("Pelvis US") else response.write "_____"%> Pelvis US (q3y)
						<br /><%If Len(ShowStudyDate("Dental"))>0 then response.write ShowStudyDate("Dental") else response.write "_____"%> Dental Form Completed
						<br /><br />
						</td>
						<td><u><b>Mail Letters to Patients</b></u><br />All: <i>Letter&Form Kidney Yearly Update</i><br />Status 7/Deferred: <i>Kidney Review Update with Testing</i><br />Active Listing: <i>Kidney Yearly Update with Testing</i>
						<br /><br /><u><b>eHealth</b></u><br />_____ Request<br>_____ Follow-up<br><br><u><b>Communications</b></u><br />_____ Note in Communication<br>_____ Email Communication to Staff<br><br><u><b>Reminders</b></u><br />_____ Update Reminders<br /><br /></td>
					</tr>
					

					</table>
					


				<%	'Close and dereference database objects
										
					objRS2.Close
					set objRS2 = Nothing
					
					objRS1.Close
					Set objRS1 = Nothing
				

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
	

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
