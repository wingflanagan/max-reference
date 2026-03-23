<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head>
<title>MAX Communications</title>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<SCRIPT LANGUAGE="JavaScript">
function validateSubmission(){
	return confirm("Are you sure you want to send the note to ORCA?");
}

</SCRIPT>

</head>
<body bgcolor=white style="font:10pt Arial">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objCmd
					Dim objRS4
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim myMail
					Dim NurseEmail
					Dim Emailing
					Emailing=""
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim strSQL4
					Dim objParm2
					Dim adCmdText
					Dim objParm3
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim note
                    Dim adText
                    Dim varMessage
					Dim adParamInput
					Dim patno,MRN,qYear,rs,msg
					qYear = DatePart("yyyy",DateAdd("yyyy",-3,Date))
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function msgStr(str,lf)
						If Len(str) > 0 Then msgStr = Replace(Replace(Replace(Replace(Replace(Replace(Replace(str,"%"," percent"),"&gt;",">"),"&lt;","<"),"&quot;","''"),"&"," and "),"#","Number "),vbcrlf,lf)
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adText = 200

					'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE FullAccess = 1 and UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE Inactive=0 and EmployeeLogin = '" &Session("user_id")& "'")

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm
					Set objRS = objCmd.Execute

					MRN = Replace(Replace(objRS("HospitalNum"),"-",""),"#","")

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				    objRS3.Open "Select TxDate from Transplants where PatientID ='" &Request.QueryString("ID")& "' order by TxDate desc ", Oconn, 1, 3
				    %>
			<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
			<tr><td><b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;<%=objRS("MiddleName")%>&nbsp;&nbsp;U<%=MRN%></td>
			<td><b><%=objRS("PatientType")%>&nbsp;<%if not objRS3.EOF then response.write objRS3("TxDate")%></td>
			<td align=right><b>DOB <%=objRS("DOB")%></td></tr>
			<tr><td colspan=3><hr noshade size=1></td></tr>
			</table>
			<table border=0 cellpadding="0" cellspacing="0" width=635>
			<tr valign=top>
			<td><form target=_blank action="<%=Session("max2Url")%>default.aspx?tab=ce&MRN=U<%=MRN%>&page=vbs/patient/medicalEvent.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Events">
					</form></td>
			<td><form target=_blank action="<%=Session("max2Url")%>default.aspx?tab=labs&page=labs.aspx&ID=<%=Request.QueryString("ID")%>&MRN=U<%=MRN%>&app=" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Labs">
					</form></td>
			<td><form target=_blank action="<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=MRN%>&page=vbs/patient/medication.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Meds">
					</form></td>
			<td><form target=_blank action="../reports/correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input style="width:160px" type=submit name=btnSubmit value="Outside Corr. Sheet">
					</form></td>
			<td><form target=_blank action="<%=Session("max2Url")%>default.aspx?tab=remind&MRN=U<%=MRN%>&page=vbs/patient/reminderLog.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Reminders">
					</form></td>
			<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				    objRS4.Open "Select ReferralID from Workup where PatientID ='" &Request.QueryString("ID")& "' and Status <>'Inactive' and Status <>'Died' order by ReferralDate desc ", Oconn, 1, 3

			if not objRS4.EOF then %>
			<td><form target=_top action="<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=MRN%>&page=vbs/pre-tx/studies.asp&Referral=<%=objRS4("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="WU Studies">
					</form></td>
		    <%end if

		      objRS4.Close
				Set objRS4 = Nothing %>
			<td align=right><input onclick = "window.print();" value="Print" type="button"/></td>
			</tr>
			</table>
			<%
' *******************************************************************************************************
' * Step1: Display the list of Communication Log of a selected Patient from scroll bar
' *******************************************************************************************************
	If Len(Request.QueryString("Message")) = 0 Then

	        If Request.Form("Action") = "Status" Then
					'Set required variables
					adCmdText = 1

                 'If email to NC is selected
                         If Request.Form("btnSubmit") = "Email NC Regarding Status Change" then
                            If Len(Request.Form("EmailAddress"))>0 then
							    Set myMail=CreateObject("CDO.Message")
							    myMail.Subject="You have a message in MAX"
							    myMail.From=userRS1("Email")
							    myMail.Cc=userRS1("Email")

							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							    'Name or IP of Remote SMTP Server
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							    'Server port (typically 25)
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
							    myMail.Configuration.Fields.Update
							    myMail.HTMLBody=" Donor "&newstr(objRS("Lastname"))&", "&objRS("Firstname")&" U"&Replace(MRN, CHR(34), "&pound;")&" changed status to "&Request.Form("txtPatientStatus")&", update recipient "&Request.Form("RecipientName")
							    myMail.To = Request.Form("EmailAddress")

							    myMail.Send
							    set myMail=nothing
			                End If
                            End If

					'If KP recipient has living donors and the patient status changed, notify Kami by email

				strSQL4 = "Select * from qLivingDonors Where PatientID =" &objRS("PatientID")&" and PatientStatus <> 'Withdrew' and PatientStatus <> 'Denied' and PatientStatus <> 'Post-donation'"
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, oConn, 1, 3

				If not objRS4.EOF then

				    If objRS("PatientStatus")<>Request.Form("txtPatientStatus") then

				    'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" changed status from "&objRS("PatientStatus")&" to "&Request.Form("txtPatientStatus")

							myMail.To="kamis@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							myMail.Send


							set myMail=nothing


				    End If


				End if

				objRS4.Close
				Set objRS4 = Nothing




					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where PatientID =" &Request.QueryString("ID") &" "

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

					Set objRS = objCmd.Execute
				End If

			If Request.Form("btnSubmit") = "Send" then

			             'Set required variables
				    	adCmdText = 1

                             'update communication table with info
	                    'Start building the SQL string to update IDReview table
						strSQL = "UPDATE Communication SET "
						'Add the value to the SQL string
						strSQL = strSQL & " SendToORCA = '"&Now()&"'"


						'Set the Where clause
						strSQL = strSQL & " Where (ComID =" &Request.Form("ComID")&") "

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


							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS("HospitalNum"),"-","")&"_"&Request.Form("ComID")&"_"&request.form("ComDate")

							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							If objRS("PatientType")= "Infectious Disease" then
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Allergy and Infectious Diseases - Outpatient Record"
							Else
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							End If
							note = note & "<br>Service Date: "&request.form("ComDate")
							note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date

							note = note & "<p><br>"&msgStr(request.form("Message"),"<br>")

							note = note &"<br><br><br><b>Signature Line</b>"
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")

							If objRS("PatientType")= "Infectious Disease" then
							note = note &"<br>Division of Allergy and Infectious Diseases<br>Box 356423"
							Else
							note = note &"<br>Transplant Services<br>Box 356174"
							End If

							note = note & "</html>"
			'Response.Write note
			 If objRS("PatientType")= "Infectious Disease" then
			 saveNote Mid(patno,1,8),note,"IDOUTP^flex","3-Infect Dis",request.form("ComDate"),"","","","","",""
			 Elseif UserRS1("Job")="Pharm" then
			 saveNote Mid(patno,1,8),note,"PHARMOUTP^flex","Transplant Services",request.form("ComDate"),"","","","","",""
			 Elseif UserRS1("Job")="Dietician" then
			 saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",request.form("ComDate"),"","","","","",""
             Else
             saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",request.form("ComDate"),"","","","","",""
             End If

			End If

			If Request.Form("btnSubmit") = "Email Now" then

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
							myMail.Configuration.Fields.Update
							If Len(objRS("ClinicRoadmap"))>0 then
							myMail.HTMLBody=request.form("Type")&" on "&request.form("ComDate")&" for patient "&newstr(objRS("Firstname"))&" "&objRS("Lastname")&" U"&Replace(MRN, CHR(34), "&pound;")&"<br><br>"&msgStr(request.form("Message"),"<br>")&"<br><br>Clinical Roadmap:<br>"&msgStr(objRS("ClinicRoadmap"),"<br>")
							Else
							myMail.HTMLBody=request.form("Type")&" on "&request.form("ComDate")&" for patient "&newstr(objRS("Firstname"))&" "&objRS("Lastname")&" U"&Replace(MRN, CHR(34), "&pound;")&"<br><br>"&msgStr(request.form("Message"),"<br>")
							End IF
							If Len(Request.Form("EmailAddress")) > 0 then
							    If request.form("Type")="Scheduling request" and Instr(Request.Form("EmailAddress"),"cecelee")>0 then
							    myMail.To = userRS1("Email")&"; mkr9@uw.edu; johndan@uw.edu; jyuk2@uw.edu"
							    Else
							    myMail.To = Request.Form("EmailAddress")
								End if
								myMail.Send
							Else%>
							<SCRIPT LANGUAGE="JavaScript">
							alert("Alert, No Nurse Assigned to The Patient, ONLY YOU got the email!")
							</SCRIPT>
							<%Emailing="Failed"
							    myMail.To = userRS1("Email")
								myMail.Send

							End If

							set myMail=nothing
			End If
			If Request.Form("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtComDate"))>0 Then
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtComDate")) & "' "
					End If

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(Request.Form("cboEmployeeID")) & "' "
					End If

					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", Type"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "' "
					End If

					If Len(Request.Form("txtMessage"))>0 Then
					strInsert = strInsert & ", Message"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMessage"))) & "' "
					End If

					If Len(Request.Form("txtEmailTo"))>0 Then
					strInsert = strInsert & ", EmailTo"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtEmailTo"))) & "' "
					End If

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					'For Janette only add to Team Visit list if checked box
					If Request.Form("txtAddTeam")=1 then

					        'Start building the SQL string
					        strInsert = "Insert into KPTeamVisits (PatientID, AddDate, NCName "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &",'"& Cstr(Request.Form("txtComDate")) & "','Janette' "


    				        'Create the command object
					        Set objCmd2 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd2.ActiveConnection = oConn
					        objCmd2.CommandText = strInsert &") "& strValues &")"
					        objCmd2.CommandType = adCmdText

					        'Execute the command
					        objCmd2.Execute

					        'Close and dereference database objects
					        Set objCmd2 = Nothing

					End If


				End If
				If Request.Form("Action") = "Update" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Communication SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientID = "& Cstr(Request.QueryString("ID")) & " "
					strSQL = strSQL & ", EmailTo = '" &Cstr(newstr(Request.Form("txtEmailTo"))) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where ComID =" & Request.Form("ComID") &" "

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
				End If


                If Len(Request.QueryString("ORD1"))>0 or Len(Request.QueryString("All")) >0 then
                    if Left(Request.QueryString("ORD1"),2)="DA" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"'  order by ComDate DESC, CreationDate DESC" , oConn, 1, 3
                    Elseif Left(Request.QueryString("ORD1"),2)="EM" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"'  order by EmployLName ASC,ComDate DESC" , oConn, 1, 3
			        Elseif Left(Request.QueryString("ORD1"),2)="TY" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"'  order by Type ASC,ComDate DESC" , oConn, 1, 3
			        Else
			            Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"'  order by ComDate DESC, CreationDate DESC" , oConn, 1, 3
                    End If

                Else
                    if Left(Request.QueryString("ORD"),2)="DA" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"' and ComDate>='1/1/" & qYear & "' order by ComDate DESC, CreationDate DESC" , oConn, 1, 3
                    Elseif Left(Request.QueryString("ORD"),2)="EM" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"' and ComDate>='1/1/" & qYear & "' order by EmployLName ASC,ComDate DESC" , oConn, 1, 3
			        Elseif Left(Request.QueryString("ORD"),2)="TY" then
                        Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"' and ComDate>='1/1/" & qYear & "' order by Type ASC,ComDate DESC" , oConn, 1, 3
			        Else
			            Set objRS1 = Server.CreateObject("ADODB.Recordset")
			            objRS1.Open "Select * From qAllCommunications where PatientID = '"&Request.QueryString("ID")&"' and ComDate>='1/1/" & qYear & "' order by ComDate DESC, CreationDate DESC" , oConn, 1, 3
                    End If

                End If

                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
                if objRS("PatientType")="Donor" then
				objRS2.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
				else
				objRS2.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
				End If


                   %>
                   <form action=communicationLog.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
				   <input type=hidden name=Action value="Status" >
                   Patient Status:
                            <Select name="txtPatientStatus" >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS2.EOF%>
							<option value="<%=objRS2("Status")%>" <% If objRS("PatientStatus")=objRS2("Status") Then Response.Write "Selected"%> >
							<%=objRS2("Status")%></option>
							<%
							objRS2.MoveNext
							Loop

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select>
                   <input type=submit name=btnSubmit value="Save">


                    <% if objRS("PatientType")="Donor" then

                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				    	objRS2.Open "Select PatientDemographic.PatientID, Lastname, Firstname, HospitalNum from LivingDonors  INNER JOIN dbo.PatientDemographic ON dbo.LivingDonors.PatientID = dbo.PatientDemographic.PatientID where DonorPatientID = " & Request.QueryString("ID")&" ", oConn, 1, 3

                        If not objRS2.EOF then

                           Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Email from qNurseEmail where PatientID ="&objRS2("PatientID")&" and Status<>'Inactive' Order by ReferralDate DESC", Oconn, 1, 3
                                 NurseEmail=""
                                If not objRS4.EOF then
                                NurseEmail=objRS4("Email")
                                end if
                                If objRS4.RecordCount>=2 then
                                objRS4.MoveNext
                                Do while not objRS4.EOF

                                    NurseEmail=NurseEmail&"; "&objRS4("Email")

                                objRS4.MoveNext
						        Loop
                                End If

                            objRS4.Close
							Set objRS4 = Nothing



							%>
                        <%if Len(NurseEmail)>0 then%>
						<input type="hidden" name="EmailAddress" value="<%=NurseEmail%>">
						<%else %>
						<input type="hidden" name="EmailAddress" value="">
						<%end If %>
                        <input type="hidden" name="RecipientName" value="<%=objRS2("Lastname")&", "&objRS2("Firstname")&"  "&objRS2("HospitalNum")%>">
                        <%If Request.Form("btnSubmit") = "Email NC Regarding Status Change"  then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif not UserRS1.EOF and not UserRS.EOF and len(NurseEmail)>0 then%>
							<input type=submit name=btnSubmit value="Email NC Regarding Status Change">
							<%End if
						End If
						objRS2.Close
						Set objRS2 = Nothing

					End If		%>



                   </form>

					<div style="font:11pt Arial"><b>Communications</b></div>
					<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
						<tr bgcolor=lightyellow>
						<td align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=com&MRN=U<%=MRN %>&page=vbs/patient/CommunicationLog.asp_ORD<%=Request.QueryString("All")%>=DA&ID=<%=Request.QueryString("ID") %>>Date</td>
						<td align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=com&MRN=U<%=MRN %>&page=vbs/patient/CommunicationLog.asp_ORD<%=Request.QueryString("All")%>=EM&ID=<%=Request.QueryString("ID") %>>Employee</td>
						<td align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=com&MRN=U<%=MRN %>&page=vbs/patient/CommunicationLog.asp_ORD<%=Request.QueryString("All")%>=TY&ID=<%=Request.QueryString("ID") %>>Type</td>
						<td align="center">Message</td>
						<td colspan="2" align="center">Datetime Stamp</td>
						<td align="center">Comment</td>
						<%if not userRS1.EOF then%>
							<td align="center" nowrap>Send to ORCA</td>
						<%end If%>
						</tr>

		<%If not UserRS.EOF and not UserRS1.EOF then%>

					<form action=communicationLog.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<tr>
						<td align=center width="13%" ><input type=text name=txtComDate size=8 value="<%=Date%>" onBlur="validate_date(this,'Date')" maxlength=10></td>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where  EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

								 %>
							<td width="15%" align=center>
							<input type=hidden name=cboEmployeeID value="<%=objRS2("EmployeeID")%>" >
							<%=objRS2("EmployLName")&", "& objRS2("EmployFName")%>



							<%

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select></td>
						<td align=center width="15%" ><Select name="txtType" >
										<Option >
										<Option >Referral
										<Option >Action
										<option>Chart in review
										<option>Check out
										<Option >Email message
										<Option >Epic Message
										<Option >Financial
										<Option >Financial Escalation
										<Option >Labs Frequency
										<Option >Letter sent
										<Option >Medical info
										<Option >Meds/Ins/Fin Assistance
										<Option>Organ Offer
										<Option>Phone message
										<Option>Prescription refill
										<Option <% If Request.Form("btnSubmit")="See Template for Prolonged Services" Then Response.Write "Selected"%>>Prolonged Services
										<Option >Scheduling request
										<Option >Surgical review
										<Option>Donor Screening
                                        <Option>Communication with SCH


                                 	</Select>


                                 	</td>

						<td width="40%">
						<%if not UserRS1.EOF then%>
						<%if UserRS1("Inactive")=0 and (UserRS1("Title")="Professor of Transplant Surgery" or UserRS1("Title")="Assistant Professor of Transplant Surgery" or UserRS1("Title")="Associate Professor of Transplant Surgery") then %>
						<input type=submit name=btnSubmit value="See Template for Prolonged Services">
						<%end if %>
						<%end if %>

						<% If Request.Form("btnSubmit")="See Template for Prolonged Services" Then%>
						<textarea rows=6 cols=50 name="txtMessage" style="font:10pt Arial">Prolonged Services: 109805
&nbsp;I spent a total duration of *** minutes of non-face-to-face service for patient visit on {DOS} regarding *** from {start time} until {stop time}. {If not continuous, enter each additional start and stop time and summary of activity performed for each block of time}</textarea></td>
						<%else %>
						<textarea rows=6 cols=50 name="txtMessage" style="font:10pt Arial"></textarea></td>
						<%end if %>

						<td width="17%" colspan=2>
						<%if Session("user_id")="mpeccoud" or Session("user_id")="morantes" then %>
						<input type=checkbox  name="txtAddTeam" value=1 >Add to Team Visit</input>
						<br><br>
						<%end if %>
						<input type=submit name=btnSubmit value="Save">
						<input type=hidden name=ID value=<%=Request.QueryString("ID")%>></td>
						<td><textarea rows=2 cols=20 name=txtEmailTo style="font:8pt Arial"></textarea></form></td>
						<td></td>
					</tr>

				<%End If%>
						<%Do While not objRS1.EOF%>
						<TR>
							<%msg = objRS1("Message")
							If objRS1("app") = "lung" And Len(msg) = 4000 Then
							 	Set rs = Oconn.Execute("SELECT Message FROM LungCommunication WHERE ComID = " & objRS1("ComID"))
							    If Not rs.EOF Then msg = rs("Message")
								rs.Close
								Set rs = Nothing
							End If%>
							<td align="center"><%=objRS1("ComDate")%></td>
							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%=objRS1("Type")%>&nbsp;</td>
							<td height="50" width="40%"><%=msgStr(msg,"<br>")%> <%If Len(objRS1("app"))=0 and objRS1("ComID")=747320 then response.write "<br> <a href=../reports/PathReportU2574007_2-25-2016.pdf target=_blank>Pathology Report</a>"%><%If Len(objRS1("app"))=0 and objRS1("ComID")=787718 then response.write "<br> <a href=../reports/CTReportU3732669_7-5-2016.pdf target=_blank>Pathology Report</a>"%><%If Len(objRS1("app"))=0 and objRS1("ComID")=930161 then response.write "<br> <a href=../reports/OPReportU2483552_3-29-1996.pdf target=_blank>Operative Report</a>"%></td>
							<td align="center"><%=objRS1("CreationDate")%></td>
							<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select Email from qNurseEmail where PatientID ="& Request.QueryString("ID")&" and Status<>'Inactive' Order by ReferralDate DESC", Oconn, 1, 3
                                 NurseEmail=""
                                If not objRS2.EOF then
                                NurseEmail=objRS2("Email")
                                end if
                                If objRS2.RecordCount>=2 then
                                objRS2.MoveNext
                                Do while not objRS2.EOF

                                    NurseEmail=NurseEmail&"; "&objRS2("Email")

                                objRS2.MoveNext
						        Loop
                                End If
                                Set rs = Oconn.Execute("SELECT * FROM max_adm.NKRList WHERE PatientID = '"&Request.QueryString("ID")&"' and StopDate is null ")
							    If Not rs.EOF Then NurseEmail = NurseEmail&"; kamis@uw.edu"
								rs.Close
								Set rs = Nothing

								Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				                objRS4.Open "Select ReferralID from Workup where PatientID ='" &Request.QueryString("ID")& "' and Status <>'Inactive' and Status <>'Died' and Organ='Intestine' ", Oconn, 1, 3

			                    if not objRS4.EOF then NurseEmail = NurseEmail&"; boyerjen@u.washington.edu"

							    objRS4.Close
			            	    Set objRS4 = Nothing

			            	   if objRS("PatientType")="Donor" then
			            	           Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				                        objRS4.Open "Select ReferralID from Workup where PatientID ='" &Request.QueryString("ID")& "' and Status <>'Inactive' and Status <>'Died' and Organ='Liver' ", Oconn, 1, 3

			                            if not objRS4.EOF then NurseEmail = NurseEmail&"; gibbok@u.washington.edu; kbambha@u.washington.edu; sturde@uw.edu; winniehu@u.washington.edu"

							            objRS4.Close
			            	            Set objRS4 = Nothing
								End If

							%><form  action="communicationLog.asp?ID=<%=Request.QueryString("ID")%>&All=<%=Request.QueryString("All")%>" method=post name=frmDisplay>
                            <%If Len(objRS("ClinicRoadmap"))>0 then%>
                                <%if  not userRS1.EOF then
                                    If userRS1("EmployeeLogin")="houckse" then %>
							        <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &cc=<%=userRS1("Email")%>&body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%><%If cdbl(Len(msg))+cdbl(Len(objRS("ClinicRoadmap")))<1600 then response.write "%0D%0A%0D%0A Clinical Roadmap:%0D%0A"&msgStr(objRS("ClinicRoadmap"),"%0D%0A")%>">open email</a>
							        <%elseif Len(msg) > 0 Then%>
							        <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%><%If cdbl(Len(msg))+cdbl(Len(objRS("ClinicRoadmap")))<1600 then response.write "%0D%0A%0D%0A Clinical Roadmap:%0D%0A"&msgStr(objRS("ClinicRoadmap"),"%0D%0A")%>">open email</a>
							        <%end if %>
							     <%else %>
							     <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%><%If cdbl(Len(msg))+cdbl(Len(objRS("ClinicRoadmap")))<1600 then response.write "%0D%0A%0D%0A Clinical Roadmap:%0D%0A"&msgStr(objRS("ClinicRoadmap"),"%0D%0A")%>">open email</a>
							     <%end if %>
							 <%else %>
							      <%if  not userRS1.EOF then
                                    If userRS1("EmployeeLogin")="houckse" then %>
							        <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &cc=<%=userRS1("Email")%>&body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%>">open email</a>
							        <%else %>
							        <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%>">open email</a>
							        <%end if %>
							     <%else %>
							     <td align="center"><a href="mailto:<% If Len(NurseEmail)>0 then response.write NurseEmail%>?subject=You have a message in MAX &body=<%=objRS1("Type")%> on <%=objRS1("ComDate")%> for patient <%=newstr(objRS("Firstname"))&" "&objRS("Lastname")%> U<%=Replace(MRN, CHR(34), "&pound;")%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%>">open email</a>
							     <%end if %>

							 <%end if %>

							<input type="hidden" name="Action" value="Email">
							<input type="hidden" name="EmailAddress" value="<%if Len(NurseEmail)>0 then response.write NurseEmail%>">
							<input type="hidden" name="Type" value="<%=objRS1("Type")%>">
							<input type="hidden" name="ComDate" value="<%=objRS1("ComDate")%>">
							<input type="hidden" name="Message" value="<%=msg%>">
							<input type="hidden" name="ComID" value=<%=objRS1("ComID")%> >
							<%If Request.Form("btnSubmit") = "Email Now" and objRS1("ComID")=CLng(Request.Form("ComID")) and Len(Emailing)=0 then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif not UserRS1.EOF and not UserRS.EOF then%>
							<input type=submit name=btnSubmit value="Email Now">
							<%End if%>
							</td>
							</form>
							<form  action="communicationLog.asp?ID=<%=Request.QueryString("ID")%>&All=<%=Request.QueryString("All")%>"  method=post name=frmDisplay ID="Form2">
							<td align="center" height="50"><textarea rows=2 cols=20 name=txtEmailTo style="font:8pt Arial"><%=objRS1("EmailTo")%></textarea>
							<input type="hidden" name="Action" value="Update" >
							<input type="hidden" name="ComID" value=<%=objRS1("ComID")%> ID="Hidden5">
							<%If not UserRS1.EOF and not UserRS.EOF then%>
							<input type=submit name=btnSubmit value="Save" ID="Submit2">
							<%end if %>
							</td>
							</form>
							<form onsubmit='return validateSubmission()' action="communicationLog.asp?ID=<%=Request.QueryString("ID")%>&All=<%=Request.QueryString("All")%>"  method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Type" value="<%=objRS1("Type")%>" ID="Hidden1">
							<input type="hidden" name="ComDate" value="<%=objRS1("ComDate")%>" ID="Hidden2">
							<input type="hidden" name="Message" value="<%=msg%>" ID="Hidden3">
							<input type="hidden" name="ComID" value=<%=objRS1("ComID")%> ID="Hidden4">
							  <% if not userRS1.EOF and not UserRS.EOF then%>
							    <%If  Len(objRS1("SendToORCA"))>0 then%>
								<td align=center><%=objRS1("SendToORCA")%></td>
							    <%Else%>

							             <%if UserRS1("EmployeeID")=objRS1("EmployeeID") and (UserRS1("Job")="Nurse" or UserRS1("Job")="Pharm" or UserRS1("Job")="Dietician" or UserRS1("Job")="Fellow" or UserRS1("Job")="MD" or UserRS1("Job")="ID Reviewer" or UserRS1("Job")="PCC") then%>
										<td align=center><input type=submit name=btnSubmit value="Send" ID="Submit1"></td>
								         <%End if%>
							    <%end If%>
							<%end If%>
							</form>
							<%'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing%>
						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
							%>


					</table>
            <table>
			<tr>
			<td>
			<form action="communicationLog.asp?ID=<%=Request.QueryString("ID")%>&All=1"  method=post name=frmDisplay >
			<input type=submit name=btnSubmit value="See Prior to <%=qYear%> Communications"></form></td>
			<td><form target="report" action="../reports/communicationReport.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="View Report"></form></td>
			</tr>
            </table>
			<%End If


					'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing

						objRS.Close
						Set objRS = Nothing

						Set objParm = Nothing
						Set objCmd = Nothing
						UserRS.Close
						Set UserRS=Nothing
						UserRS1.Close
						Set UserRS1=Nothing
						oConn.Close
						Set oConn = Nothing
			%>
	</body>
</html>