<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
	<head>
	<title>MAX Insurance Clearance</title>
	</head>
	<body bgcolor=white style='font:10pt Arial'>
				<%
				Dim max_conn,rs,rs1,sql,sqli,insAccess,pPatientId

				Set max_conn = Server.CreateObject("ADODB.connection")
				max_conn.open Session("conn_max")
				Set rs = max_conn.Execute("SELECT FullInsurance FROM Users WHERE UserLogin = '" & Session("user_id") & "'")
				If Not rs.EOF Then insAccess = rs(0)
				rs.Close
				Set rs = Nothing

				sqli = "SELECT d.LastName,d.FirstName,MRN='U'+Replace(d.HospitalNum,'-',''),d.PatientID,w.*,i.OrderNum,i.GroupName,i.LastChangeAuthor,i.VerifiedOn,i.VerifiedBy,i.InsID" & _
				" FROM PatientDemographic d,WorkupHeart w,Insurance i" & _
				" WHERE d.PatientID = w.PatientID" & _
				" AND w.Status not in ('Inactive','Died')" & _
				" AND w.InsListRemoved = 0" & _
				" AND w.PatientID = i.PatientID" & _
				" AND isnull(i.Inactive,0) = 0" & _
				" ORDER BY isnull(w.VerifyInsByDate,'1/1/1900'),d.PatientID,w.ReferralID,i.OrderNum"

				If Request("btnSubmit") = "Save" Then
					Set rs = max_conn.Execute(sqli)
					Do While Not rs.EOF
						sql = "UPDATE WorkupHeart SET "
						If Request("FlagIns"&rs("ReferralID")) = 1 Then
							sql = sql & "FlagIns = '1'"
						ElseIf Request("FlagIns"&rs("ReferralID")) = 0 Then
							sql = sql & "FlagIns = '0'"
						End If
						If Request("authHM2"&rs("ReferralID")) = 1 Then
							sql = sql & ",authHM2 = '1'"
						ElseIf Request("authHM2"&rs("ReferralID")) = 0 Then
							sql = sql & ",authHM2 = '0'"
						End If
						If Request("authHM3"&rs("ReferralID")) = 1 Then
							sql = sql & ",authHM3 = '1'"
						ElseIf Request("authHM3"&rs("ReferralID")) = 0 Then
							sql = sql & ",authHM3 = '0'"
						End If
						If Request("authHW"&rs("ReferralID")) = 1 Then
							sql = sql & ",authHW = '1'"
						ElseIf Request("authHW"&rs("ReferralID")) = 0 Then
							sql = sql & ",authHW = '0'"
						End If
						If Request("authTAH"&rs("ReferralID")) = 1 Then
							sql = sql & ",authTAH = '1'"
						ElseIf Request("authTAH"&rs("ReferralID")) = 0 Then
							sql = sql & ",authTAH = '0'"
						End If
						If Request("authTX"&rs("ReferralID")) = 1 Then
							sql = sql & ",authTX = '1'"
						ElseIf Request("authTX"&rs("ReferralID")) = 0 Then
							sql = sql & ",authTX = '0'"
						End If
						If Request("authWU"&rs("ReferralID")) = 1 Then
							sql = sql & ",authWU = '1'"
						ElseIf Request("authWU"&rs("ReferralID")) = 0 Then
							sql = sql & ",authWU = '0'"
						End If
						sql = sql & ",insStatus = '" & Request("insStatus"&rs("ReferralID")) & "'"
						If Request("insListRemoved"&rs("ReferralID")) = 1 Then
							sql = sql & ",InsListRemoved = '1'"
						ElseIf Request("insListRemoved"&rs("ReferralID")) = 0 Then
							sql = sql & ",InsListRemoved = '0'"
						End If
						sql = sql & " WHERE PatientID = " & rs("PatientID") & _
						" AND ReferralID = " & rs("ReferralID")
						max_conn.Execute(sql)
						rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
				End If%>
						<form action=finance.asp method=post>
						<b>Insurance Clearance</b>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
						<%If insAccess Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
						<input onclick = "window.print();" value="Print" type="button"/>
						<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
						<tr bgcolor=lightyellow>
						<td align=center><b>Remove</td>
						<td align=center><font color=red><b>Urgent</font></td>
						<td align=center><b>Name</td>
						<td align=center><b>MRN</td>
						<td align=center nowrap><b>Entered By</td>
						<td align=center><b>Auth Needed</td>
						<td align=center><b>Status</td>
						<td align=center><b>Coverage</td>
						</tr>
						<%Set rs = max_conn.Execute(sqli)
						Do While Not rs.EOF
						  If rs("PatientID") <> pPatientId Then%>
							</TD></TR><TR valign=top>
							<td align=center><input type=checkbox name="insListRemoved<%=rs("ReferralID")%>" value=1></TD>
							<td align=center><input type=checkbox name="FlagIns<%=rs("ReferralID")%>" value=1 <% If rs("FlagIns") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
							<td nowrap><%=rs("LastName")%>, <%=rs("FirstName")%></TD>
							<TD><a target=_blank href=<%=Session("max2Url")%>heart/default.aspx?tab=insur&page=vbs/heart/patient/insurance1.asp&ID=<%=rs("PatientID")%>&MRN=<%=rs("MRN")%>><%=rs("MRN")%></a></TD>
							<td nowrap><%=rs("LastChangeAuthor")%>&nbsp;</TD>
							<td nowrap>
							<%If Len(rs("VerifyInsByDate")) > 0 Then%>
							  &nbsp;by <%=rs("VerifyInsByDate")%><br>
							<%End If%>
							<input type=checkbox name="authHM2<%=rs("ReferralID")%>" value=1 <% If rs("authHM2") Then Response.Write "CHECKED"%>>HM II
							<br><input type=checkbox name="authHM3<%=rs("ReferralID")%>" value=1 <% If rs("authHM3") Then Response.Write "CHECKED"%>>HM 3
							<br><input type=checkbox name="authHW<%=rs("ReferralID")%>" value=1 <% If rs("authHW") Then Response.Write "CHECKED"%>>HW
							<br><input type=checkbox name="authTAH<%=rs("ReferralID")%>" value=1 <% If rs("authTAH") Then Response.Write "CHECKED"%>>TAH
							<br><input type=checkbox name="authTX<%=rs("ReferralID")%>" value=1 <% If rs("authTX") Then Response.Write "CHECKED"%>>Transplant
							<br><input type=checkbox name="authWU<%=rs("ReferralID")%>" value=1 <% If rs("authWU") Then Response.Write "CHECKED"%>>Tx Workup
							</TD>
							<TD><select name=insStatus<%=rs("ReferralID")%> style='font:8pt Arial'>
							<option></option>
							<option <%If rs("insStatus") = "Approved" Then Response.Write "selected"%>>Approved</option>
							<option <%If rs("insStatus") = "Hold" Then Response.Write "selected"%>>Hold</option>
							<option <%If rs("insStatus") = "Turned Down" Then Response.Write "selected"%>>Turned Down</option>
							</select></TD>
							<TD>
							<%If rs("OrderNum") = 1 Then%>
						  		<a target=_blank href=<%=Session("max2Url")%>heart/default.aspx?tab=insur&page=vbs/heart/patient/insurance1.asp&ID=<%=rs("PatientID")%>&MRN=<%=rs("MRN")%>>Primary: <%=rs("GroupName")%></a>
						  	<%Else%>
						  		<a target=_blank href=<%=Session("max2Url")%>heart/default.aspx?tab=insur&page=vbs/heart/patient/insurance2.asp&ID=<%=rs("PatientID")%>&MRN=<%=rs("MRN")%>>Secondary: <%=rs("GroupName")%></a>
						  	<%End If
						  Else%>
						  	<br><a target=_blank href=<%=Session("max2Url")%>heart/default.aspx?tab=insur&page=vbs/heart/patient/insurance2.asp&ID=<%=rs("PatientID")%>&MRN=<%=rs("MRN")%>>Secondary: <%=rs("GroupName")%></a>
						  <%End If
						  If Len(rs("VerifiedOn")) > 0 Then%>
						    <br><font color=green>Verified on <%=rs("VerifiedOn")%> by <%=rs("VerifiedBy")%></font>
						  <%Else%>
						    <br><font color=red><b>Unverified</b></font>
						  <%End If
						  Set rs1 = max_conn.Execute("SELECT TOP 2 * FROM max_adm.InsuranceNotes WHERE InsID = " & rs("InsID") & " ORDER BY notedate DESC")
						  Do While Not rs1.EOF
							  Response.Write "<br><i>"&rs1("NoteDate")&" comment by "&rs1("EnteredBy")&": </i><br>"&Replace(rs1("Note"),vbcrlf,"<br>")
							  rs1.MoveNext
						  Loop
						  rs1.Close
						  Set rs1 = Nothing
						  pPatientId = rs("PatientID")
						  rs.MoveNext
						Loop%>
						</TD></TR></TABLE>
						<%If insAccess Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
						</form>
						<%rs.Close
						Set rs = Nothing
						max_conn.Close
						Set max_conn = Nothing%>
	</body>
</html>