					<%'Set the SQL2 string
					Set objRS2= Server.CreateObject("ADODB.recordset")
					strSQL2 = "Select * from Physicians Where PhysicianID ="& objRS("PhysicianID")&" "
					'Open the recordset getting the patient details
					objRS2.Open strSQL2, oConn	
					%>			
<hr color="#191995" ><table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%> </td>
							<td colspan="5"</td>
						</tr>
						<tr>
							<td >Specialty: <%=objRS2("Specialty")%></td>
							<td colspan="5"></td>
						</tr>

						<tr>
							<td ><%=objRS2("Agency")%></td>
							<td colspan="2"></td>
							<td>Records</td>
							<td>Records</td>
							<td></td>
						</tr>
						<tr>
							<td ><%=objRS2("Address")%></td>
							<td colspan="2"></td>
							<td>Requested</td>
							<td>Received</td>
							<td></td>
						</tr>
						<tr>
							<td><%=objRS2("City")%>, <%=objRS2("State")%> <%=objRS2("Zip")%> <%=objRS2("Country")%></td>
							<td>Referring</td>
							<td>PCP</td>
							<td>Date</td>
							<td>Date</td>
							<td>Inactive</td>
						</tr>
						<tr>
							<td>Phone: <%=objRS2("Phone")%> Fax: <%=objRS2("Fax")%> </td>
							<td align=center><Input type=checkbox 
								<%If objRS("Referring") Then Response.Write "Checked"%>></td>
							<td align=center><Input type=checkbox 
								<%If objRS("PCP") Then Response.Write "Checked"%>></td>
							<td ><%=objRS("RecordsReq")%></td>
							<td ><%=objRS("RecordsRec")%></td>
							<td align=center><Input type=checkbox
								<%If objRS("Inactive") Then Response.Write "Checked"%>></td>

						</tr>
						<tr>
							<td ><%=objRS2("Email")%></td>
							<td colspan="5"></td>
						</tr>
						<tr>
							<td >Comments: <%=objRS("Comments")%></td>
							<td colspan="5"></td>
						</tr>
					</table>
				<%	objRS2.Close
					Set objRS2 = Nothing
				%>


					
