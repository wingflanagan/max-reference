<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim MRN
					Dim objCmd2
					Dim objRS1
					Dim objCmd3
					Dim objCmd
					Dim objRS4
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim strInsert
					Dim strValues
					Dim ObjRS
					Dim Counter
					Dim strSQL

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					
					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					%>
			<tr>
				
				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>	
<%

If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtNewVisitDate"))>0 Then
					
							'Start building the SQL string
							strInsert = "Insert into FUVisits (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", VisitDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitDate"))&"' "
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewVisitType"))&"' "

							strInsert = strInsert & ", Program"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewProgram"))&"' "
							strInsert = strInsert & ", Center"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewCenter"))&"' "
							
							strInsert = strInsert & ", FunctionStatus "
							strValues = strValues &", '" &Cstr(Request.Form("txtFunctionStatus")) & "' "
                           
                            If Len(Request.Form("cboProviderID"))>0 Then
                            strInsert = strInsert & ", PhysicianID"
                            strValues = strValues &", "&CInt(Request.Form("cboProviderID"))& " "
							End If
							

							'Create the command object
							Set objCmd = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd.ActiveConnection = oConn
							objCmd.CommandText = strInsert &") "& strValues &")"
							objCmd.CommandType = adCmdText

							'Execute the command
							objCmd.Execute

							'Close and dereference database objects
							Set objCmd = Nothing
                    End If
    End If    
    
    If Request.Form("Action") = "Edit" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from FUVisits where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				
				    If Request.Form("btnSubmit"&objRS1("VisitID"))="Save"  then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", VisitType = '"& Cstr(Request.Form("txtVisitType"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", PhysicianID = '"& Cstr(Request.Form("cboProviderID"&objRS1("VisitID")))&"'"
					strSQL = strSQL & ", Program = '"& Cstr(Request.Form("txtProgram"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", Center = '"& Cstr(Request.Form("txtCenter"&objRS1("VisitID")))&"'"
                    strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus"&objRS1("VisitID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & objRS1("VisitID")&") "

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
					
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				
				End If
            

' *******************************************************************************************************
' * Step1: Display UNOS reports of a selected Recipient
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" Then	%>
					
			<font face="Arial Black">TCR - Transplant Candidate Registration Form</font>
			
			<%Set objRS =  Server.CreateObject("ADODB.Recordset")
			objRS.Open "Select ReferralDate, NephrologyOnly, HepatologyOnly, LiverTumorOnly, ReferralID, Organ, Status from Workup where PatientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
			%>
			<br /><i>Select a Referral Date for corresponding TCR data</i>
			
							<Table border=1 >
							<tr>
							
							<td bgcolor="#dbdbdb" align="center">Referral Date</td>
							<td bgcolor="#dbdbdb" align="center">Organ Type</td>
							<td bgcolor="#dbdbdb" align="center">Referral Status</td>
							</tr>
							<%
							Do While not objRS.EOF
							  if  objRS("NephrologyOnly") or objRS("HepatologyOnly") or objRS("LiverTumorOnly") then
							  Else%>
							<TR>

							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=unosTiediTCR.aspx&MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&Referral=<%=objRS("ReferralID")%>><%=objRS("ReferralDate")%></a></TD>
							<TD align="center"><%=objRS("Organ")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Status")%> &nbsp;</TD>
							</TR>
							<%End If
							objRS.MoveNext
							Loop%>
							</table>
							
			<%'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing %>				
			
			
					 <hr color="#191995">
					 <font face="Arial Black">TRR - Transplant Recipient Registration Form</font>
					
					<%Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select TxDate, TxID, organ, status, Transplants.ReferralID from Transplants Join Workup ON Transplants.ReferralID = Workup.ReferralID  where Transplants.PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate desc", Oconn, 1, 3
					%>
			<br /><i>Select a Transplant Date for corresponding TRR data</i>
			
							<Table border=1 >
							<tr>
							
							<td bgcolor="#dbdbdb" align="center">Transplant Date</td>
							<td bgcolor="#dbdbdb" align="center">Organ Type</td>
							<td bgcolor="#dbdbdb" align="center">Referral Status</td>
							</tr>
							<%
							Do While not objRS.EOF
							  %>
							<TR>

							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=tx&page=unosTiediTRR.aspx&MRN=<%=MRN%>&ID=<%=objRS2("PatientID")%>&Tx=<%=objRS("TxID")%>&Referral=<%=objRS("ReferralID")%>><%=objRS("TxDate")%></a></TD>
							<TD align="center"><%=objRS("Organ")%>&nbsp; </TD>
							<TD align="center"><%=objRS("Status")%> &nbsp;</TD>
							</TR>
							<%
							objRS.MoveNext
							Loop%>
							</table>
							
			<%'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing %>			
					
					
		   <hr color="#191995">
		   <font face="Arial Black">TRF - Transplant Recipient Follow-up Form</font>
		   
		   <%
		   Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute %>
		   
		   <br /><i>Select a Visit Date for corresponding TRF data</i>
		   <form  onsubmit="return formvalidation(this)" action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<td bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Program <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Visit Type <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Follow-up care provided by</td>
							<td bgcolor="#dbdbdb" align="center">Physician</td>
							<td bgcolor="#dbdbdb" align="center">Functional Status (only for 5 years and prior followup):</td>
							<td bgcolor="#dbdbdb" ></td>

						

						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewProgram>
											<Option value="">
											<Option value="Kidney">Kidney
											<Option value="Kidney&Pancreas">Kidney&Pancreas
											<Option value="Liver">Liver
											<Option value="Pancreas">Pancreas
											<Option value="Intestine">Intestine
											
											</Select></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<Option value="">
											<Option >6 months followup
											<Option >1 year followup
											<Option >2 years followup
											<Option >3 years followup
											<Option >4 years followup
											<Option >5 years followup
											<Option >6 years followup
											<Option >7 years followup
											<Option >8 years followup
											<Option >9 years followup
											<Option >10 years followup
											<Option >11 years followup
											<Option >12 years followup
											<Option >13 years followup
											<Option >14 years followup
											<Option >15 years followup
											<Option >16 years followup
											<Option >17 years followup
											<Option >18 years followup
											<Option >19 years followup
											<Option >20 years followup
											<Option >21 years followup
											<Option >22 years followup
											<Option >23 years followup
											<Option >24 years followup
											<Option >25 years followup
											</Select></TD>				
							<TD align="center"><Select name=txtNewCenter>
											<Option value="">
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
											
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN where Attendings.Inactive=0 ORDER BY Name", Oconn, 1, 3
								%><td ><select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PhysicianID")%>"  >
							<%=objRS4("FullName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>				
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>				
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>
								
							</TR>
						</form >
							<form  action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							        <%if objRS2("PatientType")="Donor" Then %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/donorClinical.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%Else %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%end If %>
							        <TD align="center"><Select name="txtProgram<%=objRS("VisitID")%>">
											
											<Option <% If objRS("Program")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Program")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("Program")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											<Option <% If objRS("Program")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("Program")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("Program")="Intestine" Then Response.Write "Selected"%>>Intestine
										
											</Select></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 months followup" Then Response.Write "Selected"%>>6 months followup
											<Option <% If objRS("VisitType")="1 year followup" Then Response.Write "Selected"%>>1 year followup
											<Option <% If objRS("VisitType")="2 years followup" Then Response.Write "Selected"%>>2 years followup
											<Option <% If objRS("VisitType")="3 years followup" Then Response.Write "Selected"%>>3 years followup
											<Option <% If objRS("VisitType")="4 years followup" Then Response.Write "Selected"%>>4 years followup
											<Option <% If objRS("VisitType")="5 years followup" Then Response.Write "Selected"%>>5 years followup
											<Option <% If objRS("VisitType")="6 years followup" Then Response.Write "Selected"%>>6 years followup
											<Option <% If objRS("VisitType")="7 years followup" Then Response.Write "Selected"%>>7 years followup
											<Option <% If objRS("VisitType")="8 years followup" Then Response.Write "Selected"%>>8 years followup
											<Option <% If objRS("VisitType")="9 years followup" Then Response.Write "Selected"%>>9 years followup
											<Option <% If objRS("VisitType")="10 years followup" Then Response.Write "Selected"%>>10 years followup
											<Option <% If objRS("VisitType")="11 years followup" Then Response.Write "Selected"%>>11 years followup
											<Option <% If objRS("VisitType")="12 years followup" Then Response.Write "Selected"%>>12 years followup
											<Option <% If objRS("VisitType")="13 years followup" Then Response.Write "Selected"%>>13 years followup
											<Option <% If objRS("VisitType")="14 years followup" Then Response.Write "Selected"%>>14 years followup
											<Option <% If objRS("VisitType")="15 years followup" Then Response.Write "Selected"%>>15 years followup
											<Option <% If objRS("VisitType")="16 years followup" Then Response.Write "Selected"%>>16 years followup
											<Option <% If objRS("VisitType")="17 years followup" Then Response.Write "Selected"%>>17 years followup
											<Option <% If objRS("VisitType")="18 years followup" Then Response.Write "Selected"%>>18 years followup
											<Option <% If objRS("VisitType")="19 years followup" Then Response.Write "Selected"%>>19 years followup
											<Option <% If objRS("VisitType")="20 years followup" Then Response.Write "Selected"%>>20 years followup
											<Option <% If objRS("VisitType")="21 years followup" Then Response.Write "Selected"%>>21 years followup
											<Option <% If objRS("VisitType")="22 years followup" Then Response.Write "Selected"%>>22 years followup
											<Option <% If objRS("VisitType")="23 years followup" Then Response.Write "Selected"%>>23 years followup
											<Option <% If objRS("VisitType")="24 years followup" Then Response.Write "Selected"%>>24 years followup
											<Option <% If objRS("VisitType")="25 years followup" Then Response.Write "Selected"%>>25 years followup
											
										
											
											</Select></TD>				
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
											
							             <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							            objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN ORDER BY Name", Oconn, 1, 3
								            %><td ><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
							            <%
							            'Loop through the recordset adding each physician to the combo box
							            Do While Not objRS4.EOF%>
							            <option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							            <%=objRS4("FullName")%></option>
            							
							            <%
							            objRS4.MoveNext
							            Loop

							            'Close and dereference database objects
							            objRS4.Close
							            Set objRS4 = Nothing

							            %>
							            </select>
							            </td>				
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>	
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							  
							    <TR>
							        
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							       
							        <TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							        
							 <%end if %>      
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>
					
					<%	'Close and dereference database objects
                    objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					
					
					 %>
					<hr color="#191995">
		             <font face="Arial Black">End Stage Renal Disease - Medicare Entitlement and/or Patient Registration</font>
		            <form target="report" action="CMS2728Form.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					<input type=submit name=btnSubmit value="FORM CMS-2728-U3" ID="Submit15">
					</form>
					<%
					
			
		
' *******************************************************************************************************
' * Step2: Display UNOS reportd of a selected Donor
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then	%>
				<font face="Arial Black">LDR - Living Donor Registration Form</font>
				
				
				<%Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select AdmitDate, DischargeDate, InPatientID, Reason, Program from InPatients where PatientID=" &Request.QueryString("ID")&" and Reason='Donor' ORDER BY AdmitDate desc", Oconn, 1, 3
								%>
			<br /><i>Select an Admit Date for corresponding LDR data</i>
			
							<Table border=1 >
							<tr>
							
							<td bgcolor="#dbdbdb" align="center">Admit Date</td>
							<td bgcolor="#dbdbdb" align="center">Organ Type</td>
							<td bgcolor="#dbdbdb" align="center">Patient Status</td>
							</tr>
							<%
							Do While not objRS.EOF
							  %>
							<TR>

							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hosp&page=unosTiediLDR.aspx&MRN=<%=MRN%>&Donor=1&ID=<%=objRS2("PatientID")%>&IPID=<%=objRS("InPatientID")%>><%=objRS("AdmitDate")%></a></TD>
							<TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							<TD align="center"><%=objRS2("PatientStatus")%> &nbsp;</TD>
							</TR>
							<%
							objRS.MoveNext
							Loop%>
							</table>
							
			<%'Close and dereference database objects
				objRS.Close
				Set objRS = Nothing %>	
				
				<hr color="#191995">
		
					<font face="Arial Black">LDF - Living Donor Follow-up Form</font>
		<%
		   Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute %>
		   
		   <br /><i>Select a Visit Date for corresponding LDF data</i>
		   <form  onsubmit="return formvalidation(this)" action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<td bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Program <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Visit Type <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Follow-up care provided by</td>
							<td bgcolor="#dbdbdb" align="center">Physician</td>
							<td bgcolor="#dbdbdb" align="center">Functional Status (only for 5 years and prior followup):</td>
							<td bgcolor="#dbdbdb" ></td>

						

						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewProgram>
											<Option value="Donor">Donor
											</Select></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<Option value="">
											<Option >6 months followup
											<Option >1 year followup
											<Option >2 years followup
											</Select></TD>				
							<TD align="center"><Select name=txtNewCenter>
											<Option value="">
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
											
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN where Attendings.Inactive=0 ORDER BY Name", Oconn, 1, 3
								%><td ><select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PhysicianID")%>"  >
							<%=objRS4("FullName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>				
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>				
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>
								</form>
							<form  action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/LDFTiedi.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <TD align="center"><Select name="txtProgram<%=objRS("VisitID")%>">
											<Option <% If objRS("Program")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Program")="Donor" Then Response.Write "Selected"%>>Donor
											
											</Select></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 months followup" Then Response.Write "Selected"%>>6 months followup
											<Option <% If objRS("VisitType")="1 year followup" Then Response.Write "Selected"%>>1 year followup
											<Option <% If objRS("VisitType")="2 years followup" Then Response.Write "Selected"%>>2 years followup
											
											
											</Select></TD>				
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
											
							             <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							            objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN ORDER BY Name", Oconn, 1, 3
								            %><td ><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
							            <%
							            'Loop through the recordset adding each physician to the combo box
							            Do While Not objRS4.EOF%>
							            <option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							            <%=objRS4("FullName")%></option>
            							
							            <%
							            objRS4.MoveNext
							            Loop

							            'Close and dereference database objects
							            objRS4.Close
							            Set objRS4 = Nothing

							            %>
							            </select>
							            </td>				
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>	
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							  
							    <TR>
							       <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/LDFTiedi.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        
							        <TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							        
							 <%end if %>      
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>
					
					<%	'Close and dereference database objects
                    objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display UNOS reportd of a selected Outside Tx just follow-up at UWMC
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Outside Tx" Then	%>
			<font face="Arial Black">TRF - Transplant Recipient Follow-up Form</font>
			  <%
		   Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.recordset")
					Set objRS = objCmd3.Execute %>
		   
		   <br /><i>Select a Visit Date for corresponding TRF data</i>
		   <form  onsubmit="return formvalidation(this)" action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<td bgcolor="#dbdbdb" align="center">Visit Date <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Program <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Visit Type <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" align="center">Follow-up care provided by</td>
							<td bgcolor="#dbdbdb" align="center">Physician</td>
							<td bgcolor="#dbdbdb" align="center">Functional Status (only for 5 years and prior followup):</td>
							<td bgcolor="#dbdbdb" ></td>

						

						<TR>
							<TD align="center"><input type=text name=txtNewVisitDate onBlur="validate_date(this,'Visit Date')" maxlength=10  size=9></TD>
							<TD align="center"><Select name=txtNewProgram>
											<Option value="">
											<Option value="Kidney">Kidney
											<Option value="Kidney&Pancreas">Kidney&Pancreas
											<Option value="Liver">Liver
											<Option value="Pancreas">Pancreas
											<Option value="Intestine">Intestine
											
											</Select></TD>
							<TD align="center"><Select name=txtNewVisitType>
											<Option value="">
											<Option >6 months followup
											<Option >1 year followup
											<Option >2 years followup
											<Option >3 years followup
											<Option >4 years followup
											<Option >5 years followup
											<Option >6 years followup
											<Option >7 years followup
											<Option >8 years followup
											<Option >9 years followup
											<Option >10 years followup
											<Option >11 years followup
											<Option >12 years followup
											<Option >13 years followup
											<Option >14 years followup
											<Option >15 years followup
											<Option >16 years followup
											<Option >17 years followup
											<Option >18 years followup
											<Option >19 years followup
											<Option >20 years followup
											<Option >21 years followup
											<Option >22 years followup
											<Option >23 years followup
											<Option >24 years followup
											<Option >25 years followup
											</Select></TD>				
							<TD align="center"><Select name=txtNewCenter>
											<Option value="">
											<Option value="Transplant Center">Transplant Center
											<Option value="Non Transplant Center Specialty Physician">Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician">Primary Care Physician
											<Option value="Other">Other
											</Select></TD>
											
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN where Attendings.Inactive=0 ORDER BY Name", Oconn, 1, 3
								%><td ><select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("PhysicianID")%>"  >
							<%=objRS4("FullName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>				
							<td><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option>Unknown
											</Select></td>				
							<td align="center">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
							</td>
								
							</TR>
						</form >
							<form  action="UNOSTiedi.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Edit">
							<%Do While not objRS.EOF%>
							<%If Request.Form("btnSubmit"&objRS("VisitID")) = "Edit" Then %>
							      <TR>
							        <%if objRS2("PatientType")="Donor" Then %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=dfup&page=vbs/follow-up/donorClinical.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%Else %>
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							        <%end If %>
							        <TD align="center"><Select name="txtProgram<%=objRS("VisitID")%>">
											
											<Option <% If objRS("Program")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Program")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("Program")="Kidney&Pancreas" Then Response.Write "Selected"%>>Kidney&Pancreas
											<Option <% If objRS("Program")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("Program")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("Program")="Intestine" Then Response.Write "Selected"%>>Intestine
										
											</Select></TD>
							        <TD align="center"><Select name="txtVisitType<%=objRS("VisitID")%>">
											
											<option <% If objRS("VisitType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisitType")="6 months followup" Then Response.Write "Selected"%>>6 months followup
											<Option <% If objRS("VisitType")="1 year followup" Then Response.Write "Selected"%>>1 year followup
											<Option <% If objRS("VisitType")="2 years followup" Then Response.Write "Selected"%>>2 years followup
											<Option <% If objRS("VisitType")="3 years followup" Then Response.Write "Selected"%>>3 years followup
											<Option <% If objRS("VisitType")="4 years followup" Then Response.Write "Selected"%>>4 years followup
											<Option <% If objRS("VisitType")="5 years followup" Then Response.Write "Selected"%>>5 years followup
											<Option <% If objRS("VisitType")="6 years followup" Then Response.Write "Selected"%>>6 years followup
											<Option <% If objRS("VisitType")="7 years followup" Then Response.Write "Selected"%>>7 years followup
											<Option <% If objRS("VisitType")="8 years followup" Then Response.Write "Selected"%>>8 years followup
											<Option <% If objRS("VisitType")="9 years followup" Then Response.Write "Selected"%>>9 years followup
											<Option <% If objRS("VisitType")="10 years followup" Then Response.Write "Selected"%>>10 years followup
											<Option <% If objRS("VisitType")="11 years followup" Then Response.Write "Selected"%>>11 years followup
											<Option <% If objRS("VisitType")="12 years followup" Then Response.Write "Selected"%>>12 years followup
											<Option <% If objRS("VisitType")="13 years followup" Then Response.Write "Selected"%>>13 years followup
											<Option <% If objRS("VisitType")="14 years followup" Then Response.Write "Selected"%>>14 years followup
											<Option <% If objRS("VisitType")="15 years followup" Then Response.Write "Selected"%>>15 years followup
											<Option <% If objRS("VisitType")="16 years followup" Then Response.Write "Selected"%>>16 years followup
											<Option <% If objRS("VisitType")="17 years followup" Then Response.Write "Selected"%>>17 years followup
											<Option <% If objRS("VisitType")="18 years followup" Then Response.Write "Selected"%>>18 years followup
											<Option <% If objRS("VisitType")="19 years followup" Then Response.Write "Selected"%>>19 years followup
											<Option <% If objRS("VisitType")="20 years followup" Then Response.Write "Selected"%>>20 years followup
											<Option <% If objRS("VisitType")="21 years followup" Then Response.Write "Selected"%>>21 years followup
											<Option <% If objRS("VisitType")="22 years followup" Then Response.Write "Selected"%>>22 years followup
											<Option <% If objRS("VisitType")="23 years followup" Then Response.Write "Selected"%>>23 years followup
											<Option <% If objRS("VisitType")="24 years followup" Then Response.Write "Selected"%>>24 years followup
											<Option <% If objRS("VisitType")="25 years followup" Then Response.Write "Selected"%>>25 years followup
											
										
											
											</Select></TD>				
						        	<TD align="center"><Select name="txtCenter<%=objRS("VisitID")%>">
											<Option <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Center")="Transplant Center" Then Response.Write "Selected"%>>Transplant Center
											<Option <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option <% If objRS("Center")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
											
							             <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							            objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN ORDER BY Name", Oconn, 1, 3
								            %><td ><select name="cboProviderID<%=objRS("VisitID")%>">
							            <option></option>
							            <%
							            'Loop through the recordset adding each physician to the combo box
							            Do While Not objRS4.EOF%>
							            <option value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%>>
							            <%=objRS4("FullName")%></option>
            							
							            <%
							            objRS4.MoveNext
							            Loop

							            'Close and dereference database objects
							            objRS4.Close
							            Set objRS4 = Nothing

							            %>
							            </select>
							            </td>				
							            <td><Select name="txtFunctionStatus<%=objRS("VisitID")%>" >
											            <Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											            <Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											            <Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											            <Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											            <Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											            <Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											            <Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											            <Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											            <Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											            <Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											            <Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											            <Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											            </Select></td>	
							                    <td>
							                    <%If FullAccess then%>
							                    <input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Save">
							                    <%end if %>
							                    </td>
							                    </TR>
							 <%else %>
							  
							    <TR>
							        
							        <TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/providerStatus.asp&VID=<%=objRS("VisitID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("VisitDate")%></a></TD>
							       
							        <TD align="center"><%=objRS("Program")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("VisitType")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("Center")&" "&objRS("OtherCenter")%>&nbsp; </TD>
							        <TD align="center"><%=objRS("FName")&" "&objRS("LName")%>&nbsp; </TD>
							        <td align="center"><%=objRS("FunctionStatus")%>&nbsp;</td>
							        <td><input type=submit name="btnSubmit<%=objRS("VisitID")%>" value="Edit"></td>
							        </TR>
							        
							 <%end if %>      
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>
					
					<%	'Close and dereference database objects
                    objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

		End If
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

                    UserRS.Close
		            Set UserRS=Nothing
            
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

