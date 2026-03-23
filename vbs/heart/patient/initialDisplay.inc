			<table width=100% border=0 cellpadding=0 cellspacing=0 style="font:12pt Arial;color:purple">
			<tr><td><b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;<%=objRS("MiddleName")%>&nbsp;&nbsp;U<%=Replace(objRS("HospitalNum"),"-","")%></td>
			<td><b><%=objRS("PatientType")%></td>
			<td align=right><b>DOB <%=objRS("DOB")%></td></tr>
			<tr><td colspan=3><hr></td></tr>
			</table>
			<br>
			<table border="0" cellpadding="0" cellspacing="1" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Referral Information</td></tr>
						<tr><td colspan="8"><hr></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="19%">Referral Date:</td>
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
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Nurse:</td>
							<td colspan="6"><%=objRS("NurseFName")&" "&objRS("NurseLName")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Referring Provider:</td>
							<td colspan="6"><%=objRS("FName")&" "&objRS("LName")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Referral Reason: </td>
							<td colspan="7"><%=objRS("ReferralReason")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Referral Type: </td>
							<td colspan="7"><%=objRS("ReferralType")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Comments: </td>
							<td colspan="7"><%=objRS("Comments")%></td>
						</tr>
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="1" width="100%">
						<tr><td colspan="8"><p><font face=arial><b>Patient Information</td></tr>
						<tr><td colspan="8"><hr></td></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="17%">Patient Type:</td>
							<td width="16%"><%=objRS("PatientType")%></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="14%" nowrap>Organ Type:</td>
							<td width="23%"><%=objRS("Organ")%></td>
							<td width="2%"></td>
							<td width="10%"> </td>
							<td width="19%"></td>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Patient Status:</td>
							<td colspan="7"><% =objRS("HeartPatientStatus")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance to be verified by:</td>
							<td><%=objRS("VerifyInsByDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" nowrap>Insurance Comments:</td>
							<td><%=objRS("InsComments")%></td>
						</tr>
					</table>