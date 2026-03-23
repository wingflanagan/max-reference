<%Option Explicit%>
<html>
	<head>
		<title>MAX Heart Reports</title>
	</head>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<body bgcolor=white>
					<%
					Dim conn_max,rs,UserName,dt,yr

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					Set rs = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					UserName = rs("UserName")
					rs.Close
					Set rs=Nothing
					%>
					<TABLE BORDER=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
						<tr><td colspan=4><hr></td></tr>
						<tr><form action="CMS.asp" method=post name=frmDisplay ID="Form5">
							<td nowrap colspan=3><b>CMS</td>
							<td width=50>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							</td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form action="Finance.asp" method=post name=frmDisplay ID="Form5">
							<td nowrap colspan=3><b>Financial</td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							</td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form action="<%=Session("max2Url")%>rpt/heartCareLine.aspx" method=post>
							<td nowrap colspan=3><b>Care Line</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listDT.asp" method=post name=frmDisplay ID="Form2">
							<td nowrap colspan=3><b>Destination Therapy List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit4"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="HepConsent.asp" method=post name=frmDisplay ID="Form2">
							<td nowrap colspan=3><b>First Consent Hep C List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listOnContract.asp" method=post name=frmDisplay ID="Form3">
							<td nowrap colspan=3><b>On Contract List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listBiopsyCellRej.asp" method=post name=frmDisplay ID="Form3">
							<td><b>Biopsy Cellular Rejection List&nbsp;</td>
							<td colspan="2"><input type=text name=begDt size=9 onBlur="validate_date(this,'From Date')" value=<%=DateAdd("yyyy",-2,Date)%>> to
							<input type=text name=endDt size=9 onBlur="validate_date(this,'To Date')" value=<%=Date%>></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listBiopsyIFPos.asp" method=post name=frmDisplay ID="Form3">
							<td><b>Positive Biopsy by IF List&nbsp;</td>
							<td colspan="2"><input type=text name=begDt size=9 onBlur="validate_date(this,'From Date')" value=<%=DateAdd("yyyy",-2,Date)%>> to
							<input type=text name=endDt size=9 onBlur="validate_date(this,'To Date')" value=<%=Date%>></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form action="<%=Session("max2Url")%>rpt/heartMMRVZV.aspx?process=1" target=_blank method=post>
							<td nowrap colspan=3><b>MMR VZV List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listPending.asp" method=post name=frmDisplay ID="Form3">
							<td nowrap colspan=3><b>Workups On Hold List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form action="<%=Session("max2Url")%>rpt/heartMCS.aspx?process=1&sortBy=PatName" target=_blank method=post>
							<td nowrap colspan=3><b>Active MCS List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listWorkup.asp" method=post name=frmDisplay ID="Form2">
							<td><b>Workups List</td>
							<td colspan=2>Type:<Select name=type>
							<Option value="A">All Workups
							<Option value="W">Workup in Progress
							<Option value="R">New Referral
							<Option value="C">Congenital
							<Option value="N">Noncongenital
							<Option value="D">Deferred
							<Option value="7">Status 7
							<Option value="L">Active - Heart List
							</Select>&nbsp;
							Attending:<Select name=att>
							<option>All</option>
							<%Set rs = conn_max.Execute("SELECT distinct w.SurgeonUPIN,a.Name" & _
							" FROM WorkupHeart w,HeartAttendings a" & _
							" WHERE w.SurgeonUPIN = a.UPIN AND a.Inactive = 0" & _
							" ORDER BY a.Name")
							Do Until rs.EOF
							  Response.Write "<option value='" & rs("SurgeonUPIN") & "'>" & rs("Name")
							  rs.MoveNext
							Loop
							rs.Close%>
							</select><td><input type=submit name=btnSubmit value="View" ID="Submit4"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listWait.asp" method=post name=frmDisplay ID="Form1">
							<td><b>Waiting List</td>
							<td colspan="2">Sort by:<Select name=sortBy>
											<Option value="">Status 1A/ABO/Name
											<Option value="wl.UNOSStatus desc,PatientName">Status 7 to 1
											<Option value="Replace(Replace(p.ABO,'O','1'),'AB','Z'),f.FirstListed,PatientName">ABO/Listed
											<Option value="Replace(Replace(p.ABO,'O','1'),'AB','Z'),PatientName">ABO/Name
											<Option value="PatientName">Name
											</Select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="<%=Session("max2Url")%>heart/emailWaitListNotif.aspx" method=post>
							<td nowrap colspan=3><b>Waiting List Notification</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listWaitRisk.asp" method=post name=frmDisplay ID="Form1">
							<td><b>Waiting List Risks</td>
							<td colspan="2">Type:<Select name=rtype>
							<Option value="s">Summary
							<Option value="d">Detail
							</Select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listInactives.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td nowrap colspan=3><b>Inactives List</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listTxPathway.asp" method=post>
							<td><b>Tx Pathway Tracking</td>
							<td colspan="2">
							Year:<select name=txYear>
							<%dt = Date
							For yr = DatePart("yyyy",dt) to 1985 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="heartPostTx.asp" method=post>
							<td><b>Active Post Tx List</td>
							<td colspan="2">
							Year:<select name=txYear>
							<option value=>All</option>
							<%dt = Date
							For yr = DatePart("yyyy",dt) to 1985 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select>
							Sort by:<Select name=sortBy>
							<Option value="t.TxDate desc,PatientName">Tx Date
							<Option value="PatientName">Name
							</Select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listPostTxAtt.asp" method=post>
							<td><b>Active Post Tx List by Attending</td>
							<td colspan="2"><select name=att>
							<option></option>
							<%Set rs = conn_max.Execute("SELECT distinct a.Name" & _
							" FROM WorkupHeart w,HeartAttendings a,HeartTransplants t" & _
							" WHERE w.SurgeonUPIN = a.UPIN" & _
							" AND w.ReferralID = t.ReferralID" & _
							" ORDER BY a.Name")
							Do Until rs.EOF
							  Response.Write "<option value='" & rs("Name") & "'>" & rs("Name")
							  rs.MoveNext
							Loop
							rs.Close%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listPostTxNC.asp" method=post>
							<td><b>Active Post Tx List by Nurse Coord</td>
							<td colspan="2"><select name=rn>
							<option></option>
							<option value="Wei Chou">Wei Chou
							<option value="Lexi Dubois">Lexi Dubois
							<option value="Daron Edwards">Daron Edwards
							<option value="Hannah Kim">Hannah Kim
							<option value="Grace Park">Grace Park
							<option value="Noelle Perry">Noelle Perry
							<option value="Coral Olaveson">Coral Olaveson
							<option value="Rebekah Holman">Rebekah Holman
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="txCnt.asp" method=post>
							<td nowrap colspan=3><b>Post Tx Counts</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listPostTxAppts.asp" method=post name=frmDisplay ID="Form1">
							<td><b>Post Tx Future Appts</td>
							<td colspan="2">Attending:<select name=attending>
							<option value="">--- Select ---
							<%Set rs = conn_max.Execute("SELECT distinct a.Name" & _
							" FROM WorkupHeart w,HeartAttendings a,HeartTransplants t" & _
							" WHERE w.SurgeonUPIN = a.UPIN" & _
							" AND w.ReferralID = t.ReferralID" & _
							" ORDER BY a.Name")
							Do Until rs.EOF
							  Response.Write "<option value='" & rs("Name") & "'>" & rs("Name")
							  rs.MoveNext
							Loop
							rs.Close%>
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="ListTxHepCAntNat.asp" method=post>
							<td colspan=3 nowrap><b>Post-Tx Donor Hep C Antibody POS / NAT POS</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit9"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
						<tr><form target="report" action="listReminders.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
							<td><b>Reminders</td>
							<td colspan="2"><select name=cboNurse>
							<option></option>
							<%Set rs = conn_max.Execute("SELECT * FROM HeartEmployees WHERE Inactive=0 ORDER BY EmployLName,EmployFName")
							Do While Not rs.EOF%>
								<option value="<%=rs("EmployFName")&" "&rs("EmployLName")%>" <%If UserName = rs("EmployFName")&" "&rs("EmployLName") Then Response.Write "Selected"%>>
								<%=rs("EmployLName")&", "&rs("EmployFName")%></option>
								<%rs.MoveNext
							Loop
							rs.Close
							Set rs = Nothing%>
							</select>
							Sort by:<Select name=txtSort ID="Select3">
							<Option value="ReminderDate">Date
							<Option value="PatientName">Name
							</Select></td>
							<td><input type=submit name=btnSubmit value="View"></td>
						</form></tr><tr><td colspan=4><hr></td></tr>
					</table>
					<%
					conn_max.Close
					Set conn_max = Nothing%>
	</body>
</html>