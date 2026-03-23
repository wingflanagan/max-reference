				<hr color="#191995" ><table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Last Name <font color="Red">*</font></td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Middle Name</td>
						</tr>
						<tr>
							<td ><%=objRS("LastName")%></td>
							<td></td>
							<td colspan="2"><%=objRS("FirstName")%></td>
							<td ></td>
							<td><%=objRS("MiddleName")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Relationship to Patient</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
						</tr>
						<tr>
							<td>
							<%If objRS("Relationship") = "Other" Then
							    Response.Write objRS("RelationOther")
							Else
							    Response.Write objRS("Relationship")
							End If%>
							</td>
							<td></td>
							<td colspan="2"><%=objRS("Address")%></td>
							<td ></td>
							<td><%=objRS("HomePhone")%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Comments</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
						</tr>
						<tr>
							<td rowspan="2"><%=objRS("Comments")%></td>
							<td></td>
							<td colspan="2"><%=objRS("City")%></td>
							<td ></td>
							<td><%=objRS("WorkPhone")%></td>
						</tr>
						<tr>
							<td ></td>	
							<td  bgcolor="#dbdbdb">State</td>
							<td  bgcolor="#dbdbdb">Zip/Postal Code</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Cell Phone</td>
						</tr>
						<tr>
							<td width="39%  bgcolor="#dbdbdb"><font color=red>Priority Order:<%=objRS("PriorityNumber")%></font></td>
							<td width="2%"></td>	
							<td width="19%"><%=objRS("State")%></td>
							<td width="19%"><%=objRS("Zip")%></td>
							<td width="2%"></td>
							<td width="19%"><%=objRS("OtherPhone")%></td>
						</tr>
						<tr>
							<td rowspan="2">

							<%If FullAccess or Len(Request.Form("ID"))>0 then%>
								<form action="updateEmerg.asp" method="post" name="frmUpdate">
								<input type="hidden" name="Action" value="Update">
								<input type="hidden" name="ID" value='<%=objRS("PatientID")%>'>
								<input type="hidden" name="RecordID" value='<%=objRS("EmergID")%>'>
								<input type=submit name=btnSubmit value="Update info">
								</form>
								<input type="button" value="Remove" onClick="window.location.href='RemoveContact.asp?ID=<%=objRS("PatientID")%>&RecordID=<%=objRS("EmergID")%>' ">
							<%end If%>
							</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="2"><%=objRS("Country")%></td>
							<td ></td>
							<td></td>
						</tr>
					</table>


					
