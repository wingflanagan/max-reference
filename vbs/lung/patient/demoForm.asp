<%Option Explicit%>
<html>
	<body bgcolor=white>
					<%
					Dim strInsert
					Dim rs
					Dim rs1
					Dim rs2
					Dim conn_max
					Dim patientId,cnt
					patientId = Request.QueryString ("ID")

					Set conn_max = Server.CreateObject("ADODB.Connection")
					conn_max.open Session("conn_max")

					Set rs = conn_max.Execute("Select * from PatientDemographic Where PatientID =" & patientId)

					Set rs1 = conn_max.Execute("Select * from EmergencyContacts Where PatientID =" & patientId &" and Relationship<>'Guarantor' order by PriorityNumber,LastName,FirstName,MiddleName")

					Set rs2 = conn_max.Execute("Select * from OtherContacts Where PatientID =" & patientId &" order by LastName,FirstName,MiddleName")
					%>
					<table cellpadding="0" cellspacing="0" style="font:10pt Arial" width=600>
					<tr><td align=center><img src="/vbs/images/uwmed-logo.gif"><br><b>Department of Surgery</b>
					<br>University of Washington Medical Center
					<br>1959 NE Pacific Street, Box 356175
					<br>Seattle, WA 98195-6175
					<br>Phone: (206) 598-5277<br>Fax: (206) 598-3425
					<br><br>Please make changes to this form, so we can update our records.
					</td><tr>
					</table><br>
					<table border="1" cellpadding="2" cellspacing="0" style="font:10pt Arial">
						<tr>
							<td bgcolor="#dbdbdb"><b>Last Name</td>
							<td bgcolor="#dbdbdb"><b>First Name</td>
							<td bgcolor="#dbdbdb"><b>Middle Name</td>
							<td bgcolor="#dbdbdb"><b>Birth Date</td>
						</tr>
						<tr>
							<td><%=rs("LastName")%>&nbsp</td>
							<td><%=rs("FirstName")%>&nbsp</td>
							<td><%=rs("MiddleName")%>&nbsp</td>
							<td><%=rs("DOB")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width=150><b>Street</td>
							<td bgcolor="#dbdbdb" width=150><b>City</td>
							<td bgcolor="#dbdbdb" width=150><b>State</td>
							<td bgcolor="#dbdbdb" width=150><b>Zip</td>
						</tr>
						<tr>
							<td><%=rs("Address")%>&nbsp</td>
							<td><%=rs("City")%>&nbsp</td>
							<td><%=rs("State")%>&nbsp</td>
							<td><%=rs("Zip")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Home Phone</td>
							<td bgcolor="#dbdbdb"><b>Work Phone</td>
							<td bgcolor="#dbdbdb"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb"><b>Email</td>
						</tr>
						<tr>
							<td><%=rs("HomePhone")%>&nbsp</td>
							<td><%=rs("WorkPhone")%>&nbsp</td>
							<td><%=rs("CellPhone")%>&nbsp</td>
							<td><%=rs("Email")%>&nbsp</td>
						</tr>
					</table><br>
					<table border="1" cellpadding="2" cellspacing="0" style="font:10pt Arial">
					  <%
					  Do Until rs1.EOF
					    cnt = cnt + 1%>
						<tr>
							<td colspan=4 align=center><b>Emergency Contact <%=cnt%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Last Name</td>
							<td bgcolor="#dbdbdb"><b>First Name</td>
							<td bgcolor="#dbdbdb"><b>Middle Name</td>
							<td bgcolor="#dbdbdb"><b>Relationship</td>
						</tr>
						<tr>
							<td><%=rs1("LastName")%>&nbsp</td>
							<td><%=rs1("FirstName")%>&nbsp</td>
							<td><%=rs1("MiddleName")%>&nbsp</td>
							<td><%=rs1("Relationship")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width=150><b>Street</td>
							<td bgcolor="#dbdbdb" width=150><b>City</td>
							<td bgcolor="#dbdbdb" width=150><b>State</td>
							<td bgcolor="#dbdbdb" width=150><b>Zip</td>
						</tr>
						<tr>
							<td><%=rs1("Address")%>&nbsp</td>
							<td><%=rs1("City")%>&nbsp</td>
							<td><%=rs1("State")%>&nbsp</td>
							<td><%=rs1("Zip")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Home Phone</td>
							<td bgcolor="#dbdbdb"><b>Work Phone</td>
							<td bgcolor="#dbdbdb"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb"><b>Email</td>
						</tr>
						<tr>
							<td><%=rs1("HomePhone")%>&nbsp</td>
							<td><%=rs1("WorkPhone")%>&nbsp</td>
							<td><%=rs1("OtherPhone")%>&nbsp</td>
							<td><%=rs1("Email")%>&nbsp</td>
						</tr>
					    <%rs1.MoveNext
					  Loop
					  Do Until cnt = 3
					    cnt = cnt + 1%>
						<tr>
							<td colspan=4 align=center><b>Emergency Contact <%=cnt%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Last Name</td>
							<td bgcolor="#dbdbdb"><b>First Name</td>
							<td bgcolor="#dbdbdb"><b>Middle Name</td>
							<td bgcolor="#dbdbdb"><b>Relationship</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width=150><b>Street</td>
							<td bgcolor="#dbdbdb" width=150><b>City</td>
							<td bgcolor="#dbdbdb" width=150><b>State</td>
							<td bgcolor="#dbdbdb" width=150><b>Zip</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Home Phone</td>
							<td bgcolor="#dbdbdb"><b>Work Phone</td>
							<td bgcolor="#dbdbdb"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb"><b>Email</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
					  <%Loop%>
					</table>
					<p style="page-break-before:always"/>
					<table border="1" cellpadding="2" cellspacing="0" style="font:10pt Arial">
					  <%cnt = 0
					  Do Until rs2.EOF
					    cnt = cnt + 1%>
						<tr>
							<td colspan=4 align=center><b>Other Contact <%=cnt%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Last Name</td>
							<td bgcolor="#dbdbdb"><b>First Name</td>
							<td bgcolor="#dbdbdb"><b>Middle Name</td>
							<td bgcolor="#dbdbdb"><b>Relationship</td>
						</tr>
						<tr>
							<td><%=rs2("LastName")%>&nbsp</td>
							<td><%=rs2("FirstName")%>&nbsp</td>
							<td><%=rs2("MiddleName")%>&nbsp</td>
							<td><%=rs2("Relationship")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width=150><b>Street</td>
							<td bgcolor="#dbdbdb" width=150><b>City</td>
							<td bgcolor="#dbdbdb" width=150><b>State</td>
							<td bgcolor="#dbdbdb" width=150><b>Zip</td>
						</tr>
						<tr>
							<td><%=rs2("Address")%>&nbsp</td>
							<td><%=rs2("City")%>&nbsp</td>
							<td><%=rs2("State")%>&nbsp</td>
							<td><%=rs2("Zip")%>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Home Phone</td>
							<td bgcolor="#dbdbdb"><b>Work Phone</td>
							<td bgcolor="#dbdbdb"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb"><b>Email</td>
						</tr>
						<tr>
							<td><%=rs2("HomePhone")%>&nbsp</td>
							<td><%=rs2("WorkPhone")%>&nbsp</td>
							<td><%=rs2("OtherPhone")%>&nbsp</td>
							<td><%=rs2("Email")%>&nbsp</td>
						</tr>
					    <%rs2.MoveNext
					  Loop
					  Do Until cnt = 3
					    cnt = cnt + 1%>
						<tr>
							<td colspan=4 align=center><b>Other Contact <%=cnt%></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Last Name</td>
							<td bgcolor="#dbdbdb"><b>First Name</td>
							<td bgcolor="#dbdbdb"><b>Middle Name</td>
							<td bgcolor="#dbdbdb"><b>Relationship</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" width=150><b>Street</td>
							<td bgcolor="#dbdbdb" width=150><b>City</td>
							<td bgcolor="#dbdbdb" width=150><b>State</td>
							<td bgcolor="#dbdbdb" width=150><b>Zip</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><b>Home Phone</td>
							<td bgcolor="#dbdbdb"><b>Work Phone</td>
							<td bgcolor="#dbdbdb"><b>Cell Phone</td>
							<td bgcolor="#dbdbdb"><b>Email</td>
						</tr>
						<tr>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
							<td>&nbsp</td>
						</tr>
					  <%Loop%>
					</table>
					<%
					rs.Close
					Set rs = Nothing
					rs1.Close
					Set rs1 = Nothing
					rs2.Close
					Set rs2 = Nothing
					conn_max.Close
					Set conn_max = Nothing
					%>
	</body>
</html>