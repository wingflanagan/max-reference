			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
							<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b>
									<%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%><%if len(objRS("AKA"))>0 then response.write " ("&objRS("AKA")&")" %></b></Font></td>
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
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Last Name </font><font color="Red">*</font></td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="purple">Middle Name</font></td>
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
							<td colspan="2"><%=objRS("PatientType")%> <%if objRS("SeenSpokane") then response.write "<i>  Seen in Spokane</i>"%></td>
							<td></td>
							<td colspan="2"><%=objRS("AKA")%></td>
							<td ></td>
							<td ><%=objRS("MaidenName")%></td>
						</tr>
						<tr>
							<td width="18%" bgcolor="#dbdbdb">Record ID</td>
							<td width="18%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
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
							<td width="18%"><%=objRS("PatientID")%></td>
							<td width="18%">U<%=objRS("HospitalNum")%></td>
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
							<td width="18%" bgcolor="#dbdbdb" >Patient Status</td>
							<td width="82%"><%=objRS("PatientStatus")%></td>
						</tr>
						<tr></tr>
						</table>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb"><font color="Purple">Death Date</td>
							<td width="69%" bgcolor="#dbdbdb"><font color="Purple">Cause of Death</td>
							<td width="19%" bgcolor="#dbdbdb"><font color="Purple">Specify</td>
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
							<td bgcolor="#dbdbdb" >E-mail</td>
							<td bgcolor="#dbdbdb">Consent for E-mail use?</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb">Fax</td>
							<td></td>
							<td bgcolor="#dbdbdb">
                <% if Len(objRS("TelemedCap"))>0 then response.write "<font color=Blue>" %>Telemedicine Capability: <%=objRS("TelemedCap")%>
            </td>
						</tr>
						<tr>
							<td ><a href="mailto:<%=objRS("email")%>"><%=objRS("email")%></a></td>
							<td><%if objRS("EmailConsent") then response.write "Yes" else response.write "No"%></td>
							<td></td>
							<td><%=objRS("Fax")%></td>
							<td></td>
              <td bgcolor="#dbdbdb">
                <% if Len(objRS("SignECare"))>0 then response.write "<font color=Blue>" %>eCare signed up: <%=objRS("SignECare")%>

                </td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">Working for income</td>
							<td width="2%"></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Employment status</td>
              <td ></td>
              <td bgcolor="#dbdbdb">
                  <font color="Purple">Highest Education Level
                </td>
              </td>
						
						</tr>
						<tr>
							<td colspan="2"><%=objRS("Working")%></td>
							<td></td>
							<td ><%=objRS("EmploymentStatus")%></td>
              <td></td>
              <td>
                <%=objRS("Education")%>
              </td>
						</tr>


					</table>
					<table border="0" cellpadding="0" cellspacing="1" width="100%">
						
						<tr><td colspan="2"><hr color="#191995"></td></tr>
						<%if objRS("EPICLabOrders") or Len(objRS("EPICLabOrdersDate"))>0 then %>
						<tr>
								<td colspan="2"><font color=green>EPIC Standing Lab Orders end date: <%=objRS("EPICLabOrdersDate")&" "&objRS("EPICLabOrdersDetail")%></td>

						</tr>
						<%end if %>
             <%if objRS("LocalLabOrders") or Len(objRS("LocalLabOrdersDate"))>0 then %>
						<tr>
								<td colspan="2"><font color=green>Local Standing Lab Orders start date: <%=objRS("LocalLabOrdersDate")&" "&objRS("LocalLabOrdersDetail")%></td>

						</tr>
						<%end if %>
             
                <%if objRS("LocalLabOrdersEnd") or Len(objRS("LocalLabOrdersDateEnd"))>0 then %>
                <tr>
                  <td colspan="2">
                    <font color=green>
                      Local Standing Lab Orders end date: <%=objRS("LocalLabOrdersDateEnd")&" "&objRS("LocalLabOrdersDetailEnd")%>
                  </td>

                </tr>
                <%end if%>
                  <%if Len(objRS("KPCheckoutInfo"))>0 then %>
                  <tr>
                    <td bgcolor="#dbdbdb" >KP Checkout Information:</td>
                    <td>   <%=objRS("KPCheckoutInfo")%>
                    </td>
                  </tr>

                  <%end if%>      
						<tr>
							<td bgcolor="#dbdbdb" width="30%">1. Lab. Address/Phone: </td>
							<td width="70%"><%=objRS("Laboratory")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >2. Lab. Address/Phone: </td>
							<td >
								<%=objRS("Laboratory2")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Pharmacy Address/Phone: </td>
							<td><%=objRS("Pharmacy")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Pharmacy Address/Phone: </td>
							<td>
								<%=objRS("Pharmacy2")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">1. Other Medical Facility Address: </td>
							<td>
								<%=objRS("MedFacility")%>
								</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">2. Other Medical Facility Address: </td>
							<td>
								<%=objRS("MedFacility2")%>
								</td>
						</tr>
						</table>
