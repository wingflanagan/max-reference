			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&Left(objRS("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
			</table>
				<hr>
				<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Last Name <font color="Red">*</font></td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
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
							<td bgcolor="#dbdbdb" colspan="2">Patient Type <font color="Red">*</font></td>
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
							<td width="36%" colspan="2" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">Soc.Sec.Number</td>
							<td width="12%" bgcolor="#dbdbdb">Alt. SSN</td>
							<td width="2%"></td>
							<td width="20%" bgcolor="#dbdbdb">
								<font color="Purple">
									Birth Date <font color="Red">*</font> 
									<font color="Purple">Gender</td>
						</tr>
						<tr>
							<td width="36%" colspan="2">U<%=objRS("HospitalNum")%></td>
							<td width="2%"></td>
							<td width="19%"><%If ViewSSN then response.Write objRS("SSN") else response.Write "###-##-"&Right(objRS("SSN"),4)%></td>
							<td width="12%">
								<%If ViewSSN then response.Write objRS("AltSSN") else response.Write "###-##-"&Right(objRS("AltSSN"),4)%>
							</td>
							<td width="2%"></td>
							<td width="20%">
								<%=objRS("DOB")&" "%>
								<% If objRS("Gender")="F" Then Response.Write "Female" Else If objRS("Gender")="M" Then Response.Write "Male"%>
								</td>
						</tr>
						
					</table>
					<hr color="#191995" >
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Patient Status</td>
							<td width="30%"><%=objRS("LungPatientStatus")%></td>
							<td width="16%" bgcolor="#dbdbdb">Guardian Salutation</td>
							<td><%=objRS("GuarSal")%></td>
						</tr>
						<tr></tr>
						</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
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
					<hr color="#191995">
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Race</td>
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
							<td><font color="Purple"><%=objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td width="14%" bgcolor="#dbdbdb"><font color="Purple">State</td>
							<td width="17%" bgcolor="#dbdbdb"><font color="Purple">Zip/Postal Code</td>
							<td width="2%"></td>
							<td width="17%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="28%" bgcolor="#dbdbdb"><font color="Purple">Citizenship</td>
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Is waiting in permanent Zip?</td>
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
							<td bgcolor="#dbdbdb"><font color="Purple">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2"><a href="mailto:<%=objRS("email")%>"><%=objRS("email")%></a></td>
							<td></td>
							<td><%=objRS("Fax")%></td>
							<td></td>
							<td><%=objRS("Education")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Working for income</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb"><font color="Purple">Employment status</td>
						
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Working")%></td>
							<td></td>
							<td colspan="3"><%=objRS("EmploymentStatus")%></td>
						</tr>


					</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						
						<tr><td colspan="2"><hr color="#191995"></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">1. Lab: </td>
							<td width="80%"><%=objRS("Laboratory")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="20%">2. Lab: </td>
							<td width="80%">
								<%=objRS("Laboratory2")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Pharmacy: </td>
							<td><%=objRS("Pharmacy")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Pharmacy: </td>
							<td>
								<%=objRS("Pharmacy2")%>
							</td>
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
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Home Infusion/VNS/O2 Co.: </td>
							<td><%=objRS("HomeInfusion")%></td>
						</tr>
						</table>