			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
			</table>
				<hr>
		<%	Set objRSTx = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select TxDate from HeartTransplants Where PatientID =" & Request.QueryString("ID") &" order by TxDate desc "
			'Open the recordset getting the patient details
			objRSTx.Open strSQL, objConn,1 , 3

			adCmdStoredProc = 4
			adInteger = 3
			adParamInput = 1

			Set objCmd = Server.CreateObject("ADODB.command")
			Set objParm = Server.CreateObject("ADODB.Parameter")
			Set objRSDate = Server.CreateObject("ADODB.recordset")

			Set objCmd.ActiveConnection = objConn
			objCmd.CommandText = "qLastContactDate"
			objCmd.CommandType = adCmdStoredProc

			objParm.Name = "ID"
			objParm.Type = adInteger
			objParm.Direction = adParamInput
			objParm.Value = Request.QueryString("ID")
			objCmd.Parameters.Append objParm

			Set objRSDate = objCmd.Execute

			
			HRisk = ""
			Set objRS5 =  Server.CreateObject("ADODB.Recordset")
			objRS5.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and Removed ='0' ", objConn, 1, 3
			If not objRS5.EOF then
			HRisk = "Recipient of organ from PHS increased risk donor<br>Labs Due: " & DateAdd("m",1,objRS5("TxDate")) & " and " & DateAdd("yyyy",1,objRS5("TxDate"))
			End If
			objRS5.Close
			Set objRS5 = Nothing%>
			
			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right" valign=top>
							<td>
							<Font color="#191995"  size=2>
								<%If not objRSDate.EOF then
								End If%>
							</Font></td>
							<td align="left">
							<%If objRS("FlagStartDate")<=Now() and objRS("FlagEndDate")>=Now() then%>
								<Font color="red"  size=3><b><%=objRS("Flag")%></b></Font>
							<%End IF%>
							<%if len(HRisk)>0 then%>
								<Font color="red"  size="3"><b><%=HRisk%></b></Font>
							<%end if%>	
							</td>	
							<td align="left" >
							<Font color="#191995"  size=3>
								<b><%If not objRSTx.EOF then Response.write objRSTx("TxDate")%></b></Font></td>

							<td align="right">
							<Font color="#191995"  size=3>
								<b><%=objRS("HeartPatientStatus")%></b></Font></td>
							</tr>
			</table><hr>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr valign=top>
			<td><form target=_top action="<%=Session("max2Url")%>heart/default.aspx?tab=labs&page=labs.aspx&ID=<%=Request.QueryString("ID")%>&MRN=U<%=objRS("HospitalNum")%>&app=heart" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Labs">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>heart/default.aspx?tab=med&MRN=U<%=objRS("HospitalNum")%>&page=vbs/heart/patient/medication.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Meds">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>heart/default.aspx?tab=com&page=comList.aspx&ID=<%=Request.QueryString("ID")%>&MRN=U<%=objRS("HospitalNum")%>&app=heart" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Communications">
					</form></td>
			<td><form target="report" action="/vbs/reports/correspondenceCoverSheet.asp?ID=<%=Request.QueryString("ID")%>&app=heart" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Outside Corr. Cover">
					</form></td>
			<td><form target=_top action="<%=Session("max2Url")%>heart/default.aspx?tab=remind&MRN=U<%=objRS("HospitalNum")%>&page=vbs/heart/patient/reminderLog.asp&ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name=btnSubmit value="Reminders">
					</form></td>
			<td><input onclick = "window.print();" value="Print" type="button"/></td>
			</tr>
			</table>
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Last Name</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Middle Name</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("LastName")%></td>
							<td></td>
							<td colspan="2"><%=objRS("FirstName")%></td>
							<td ></td>
							<td><%=objRS("MiddleName")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Type</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Maiden Name</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("PatientType")%></td>
							<td></td>
							<td colspan="2"><%=objRS("AKA")%></td>
							<td ></td>
							<td ><%=objRS("MaidenName")%></td>
						</tr>
						<tr>
							<td width="18%" bgcolor="#dbdbdb">Record ID</td>
							<td width="18%" bgcolor="#dbdbdb">Hospital Number</td>
							<td width="2%"></td>
							<td width="16%" bgcolor="#dbdbdb">Epic SSN</td>
							<td width="15%" bgcolor="#dbdbdb">MAX Alt SSN</td>
							<td width="2%"></td>
							<td width="12%" bgcolor="#dbdbdb">Birth Date</td>
							<td width="10%" bgcolor="#dbdbdb">Age</td>
							<td width="10%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td width="18%"><%=objRS("PatientID")%></td>
							<td width="18%">U<%=objRS("HospitalNum")%></td>
							<td width="2%"></td>
							<td width="16%"><%If ViewSSN then response.Write objRS("SSN") else response.Write "###-##-"&Right(objRS("SSN"),4)%></td>
							<td width="15%"><%If ViewSSN then response.Write objRS("AltSSN") else response.Write "###-##-"&Right(objRS("AltSSN"),4)%></td>
							<td width="2%"></td>
							<td><%=objRS("DOB")%></td>
							<td><%=objRS("Age")%></td>
							<td><%If objRS("Gender")="F" Then Response.Write "Female" Else Response.Write "Male"%></td>
						</tr>
					</table>
					<hr>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width=12% bgcolor="#dbdbdb">Patient Status</td>
							<td width=36%><%=objRS("HeartPatientStatus")%></td>
							<td width=17% bgcolor="#dbdbdb">Indication for Implant</td>
							<td width=8%><%=objRS("ImplantInd")%></td>
							<td width=18% bgcolor="#dbdbdb">Date Orders Submitted</td>
							<td><%=objRS("SWNoteDt")%></td>
						</tr>
						<tr></tr>
						</table>
					<table border="0" cellpadding="0" cellspacing="1" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Death Date</td>
							<td width="69%" bgcolor="#dbdbdb">Cause of Death</td>
							<td width="19%" bgcolor="#dbdbdb">Specify</td>
						</tr>
						<tr>
							<td ><%=objRS("DeathDate")%></td>
							<td ><%=objRS("CauseDeath")%></td>
							<td><%=objRS("DeathSpec")%></td>
						</tr>
					</table>
					<hr>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Race</td>
						</tr>
						<tr>
							<td  colspan="2" rowspan="2"><%=objRS("Address")%></td>
							<td width="2%"></td>
							<td><%=objRS("HomePhone")%></td>
							<td width="2%"></td>
							<td><%=objRS("Race")%></td>
						</tr>
						<tr>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Ethnicity</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("City")%></td>
							<td width="2%"></td>
							<td ><%=objRS("WorkPhone")%></td>
							<td width="2%"></td>
							<td><%=objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td width="14%" bgcolor="#dbdbdb">State</td>
							<td width="17%" bgcolor="#dbdbdb">Zip/Postal Code</td>
							<td width="2%"></td>
							<td width="17%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="28%" bgcolor="#dbdbdb">Citizenship</td>
						</tr>
						<tr>
							<td><%=objRS("State")%></td>
							<td><%=objRS("Zip")%>- <%=objRS("Zipext")%></td>
							<td width="2%"></td>
							<td><%=objRS("CellPhone")%></td>
							<td></td>
							<td><%=objRS("Citizenship")%><%If objRS("Citizenship")="Non-Resident Alien" then response.write" entered in "& objRS("YearEntrytoUS")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Country</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Country")%></td>
							<td width="2%"></td>
							<td><%=objRS("AltPhone")%></td>
							<td width="2%"></td>
							<td><%=objRS("HomeCountry")%></td>
						</tr>
						<%If Len(objRS("TMP_ADDR_LINE_1")) > 0 And objRS("TMP_ADDR_START_DT") <= Date And objRS("TMP_ADDR_END_DT") >= Date Then
							Response.Write "<tr><td colspan=4 nowrap><hr><b><font color=red>Temporary Address from "&objRS("TMP_ADDR_START_DT")&" to "&objRS("TMP_ADDR_END_DT")&"</font><br>"&objRS("TMP_ADDR_LINE_1")
							If Len(objRS("TMP_ADDR_LINE_2")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_2")
							If Len(objRS("TMP_ADDR_LINE_3")) > 0 Then Response.Write "<br>"&objRS("TMP_ADDR_LINE_3")
							Response.Write "<br>"&objRS("TMP_CITY")&", "&objRS("TMP_STATE")&" "&objRS("TMP_ZIP")&"<hr></td></tr>"
						End If%>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Is waiting in permanent Zip?</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="3">Local Address</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("IsWaitingZip")%></td>
							<td width="2%"></td>
							<td colspan="3"><%=objRS("LocalAddress")%></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Travel Time</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Pager</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Language</td>
						</tr>
						<tr>
							<td colspan="2"><%=objRS("TravelTime")%></td>
							<td width="2%"></td>
							<td><%=objRS("Pager")%></td>
							<td width="2%"></td>
							<td><%=objRS("PrimLanguage")%> Interpreter needed?<% If objRS("Interpreter")=True Then Response.Write  " Yes" Else Response.Write " No"%>
								</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Fax</td>
							<td></td>
							<td bgcolor="#dbdbdb">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2"><a href="mailto:<%=objRS("email")%>"><%=objRS("email")%></a></td>
							<td></td>
							<td><%=objRS("Fax")%></td>
							<td></td>
							<td><%=objRS("Education")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Working for income</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Employment status</td>
						
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Working")%></td>
							<td></td>
							<td colspan="3"><%=objRS("EmploymentStatus")%></td>
						</tr>
					</table>
					<table border="0" cellpadding="2" cellspacing="0" width="100%">
						<tr><td colspan="2"><hr></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">1. Lab:</td>
							<td width="80%"><%=objRS("Laboratory")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">2. Lab:</td>
							<td width="80%"><%=objRS("Laboratory2")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Pharmacy:</td>
							<td><%=objRS("Pharmacy")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Pharmacy:</td>
							<td><%=objRS("Pharmacy2")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>1. Other Medical Facility:</td>
							<td><%=objRS("MedFacility")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>2. Other Medical Facility:</td>
							<td><%=objRS("MedFacility2")%></td>
						</tr>
					</table>