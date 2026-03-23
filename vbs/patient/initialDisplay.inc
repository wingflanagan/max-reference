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
			<hr><br>
			<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Referral Information</td></tr>
						<tr><td colspan="8"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="19%">Referral Date <font color="Red">*</font>: </td>
							<td width="9%"><%=objRS("ReferralDate")%></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="16%">Received via: </td>
							<td width="18%"><%=objRS("Via")%></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="16%">Received by: </td>
							<td width="18%"><%=objRS("EmployFName")&" "& objRS("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Is Referral directed to specific attending?</td>
							<td ><% =objRS("DirectRef")%>
							</td>
							<td></td>
							<td  bgcolor="#dbdbdb">Attending: </td>
							<td ><%=objRS("Name")%></td>
						</tr>
						<%if objRS("Organ")="Liver" then %>
						<tr></tr>
						<tr>
							<td colspan="4"></td>
							<td ></td>
							<td></td>
							<td  bgcolor="#dbdbdb">Primary Hepatologist: </td>
							<td ><%=objRS("HepName")%></td>
						</tr>
						<%end If%>
						<tr></tr>
						
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Nurse:</td>
							<td colspan="6"><%=objRS("NurseFName")&" "&objRS("NurseLName")%></td>
						</tr>
						<tr></tr>
							<tr>
								<td bgcolor="#dbdbdb" colspan="2">Pgr. Coordinator:</td>
								<td colspan="6">
									<%=objRS("WUSpecialFName")&" "&objRS("WUSpecialLName")%></td>
								
							</tr>
						<tr></tr>
							<tr>
								<td bgcolor="#dbdbdb" colspan="2">Financial Counselor:</td>
								<td colspan="6">
									<%=objRS("FCFName")&" "&objRS("FCLName")%></td>
							</tr>
						<tr></tr>
							<tr>
								<td bgcolor="#dbdbdb" colspan="2">Fellow:</td>
								<td colspan="6">
									<%=objRS("Fellow")%>
								</td>
							</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Social Worker:</td>
							<td colspan="6"><%=objRS("SocialWorker")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Referring Provider:</td>
							<td colspan="3"><%=objRS("FName")&" "&objRS("LName")%></td>
							<td bgcolor="#dbdbdb" colspan="2">Initiated Referral:</td>
							<td ><%=objRS("RefMDInitiated")%></td>
							
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Referral Reason: </td>
							<td colspan="7"><%=objRS("ReferralReason")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Comments: </td>
							<td colspan="7"><%=objRS("Comments")%></td>
						</tr>
						
					</table>	
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Patient Information</td></tr>
						<tr><td colspan="8"><hr noshade size=1></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="17%">Patient Type <font color="Red">*</font>: </td>
							<td width="16%"><%=objRS("PatientType")%></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="14%">Organ Type <font color="Red">*</font>: </td>
							<td width="23%"><%=objRS("Organ")%></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="10%">Has LRD? </td>
							<td width="19%"><% =objRS("HasLRD")%>
								</td>
						</tr>
						
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb" >Patient Status <font color="Red">*</font>: </td>
							<td width="27%"><% =objRS("PatientStatus")%></td>
							<td width="24%" bgcolor="#dbdbdb" >Liver Referral Code: </td>
							<td width="32%"><% =objRS("LReferralCode")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance to be verified by: </td>
							<td><%=objRS("VerifyInsByDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance Comments: </td>
							<td><%=objRS("InsComments")%></td>
						</tr>
						</table>