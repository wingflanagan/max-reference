<%Option Explicit%>
<html>
	<head>
		<title>MAX</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
	<body bgcolor=white>
					<%
					Dim oConn
					Dim UserRS
					Dim objRS
					Dim objRSNurse
					Dim FullAccess,i,dt,yr,mth

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")

					UserRS.Close
					Set UserRS=Nothing
					%>
					<TABLE BORDER=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
						<tr><td colspan=4><hr></td></tr>
						<tr><form action="<%=Session("max2Url")%>rpt/lungQAI.aspx" method=post>
							<td><b>QAI</td>
							<td colspan="2" align="center"></td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form action="CMS.asp" method=post name=frmDisplay ID="Form5">
							<td><b>CMS</td>
							<td colspan="2" align="center"></td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form action="Finance.asp" method=post name=frmDisplay ID="Form5">
							<td><b>Financial</td>
							<td colspan="2" align="center"></td>
							<td>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr valign=top><form target=report action=PatWorkflow.asp method=post>
							<td colspan=3 nowrap>
							<b>Pre-Tx Patient Workflow List</b>&nbsp;&nbsp;&nbsp;
							Type:<select name=rpt>
							<option>Referred
							<option>Presented
							<option>Listed
							</select>&nbsp;&nbsp;&nbsp;
							From:<select name=yearBeg>
							<%dt = Date
							For yr = DatePart("yyyy",dt)-1 to 1992 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select>
							to <select name=yearEnd>
							<%dt = Date
							For yr = DatePart("yyyy",dt) to 1992 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select>
							<br>&nbsp;&nbsp;&nbsp;Names:<select name=nameBeg>
							<option>A
							<option>B
							<option>C
							<option>D
							<option>E
							<option>F
							<option>G
							<option>H
							<option>I
							<option>J
							<option>K
							<option>L
							<option>M
							<option>N
							<option>O
							<option>P
							<option>Q
							<option>R
							<option>S
							<option>T
							<option>U
							<option>V
							<option>W
							<option>X
							<option>Y
							<option>Z
							</select>
							to <select name=nameEnd>
							<option>A
							<option>B
							<option>C
							<option>D
							<option>E
							<option>F
							<option>G
							<option>H
							<option>I
							<option>J
							<option>K
							<option>L
							<option>M
							<option>N
							<option>O
							<option>P
							<option>Q
							<option>R
							<option>S
							<option>T
							<option>U
							<option>V
							<option>W
							<option>X
							<option>Y
							<option selected>Z
							</select>&nbsp;&nbsp;&nbsp;
							Tx Progress:<select name=txp>
							<option>
							<option value="Y">To Appt
							<option value="N">No Appt
							</select>&nbsp;&nbsp;&nbsp;
							Sort:<select name=sortBy>
							<option value="PatName">Name
							<option value="p.PrimDx,PatName">Dx
							<option value="w.ReferralDate,PatName">Referred
							<option value="c.Committee,PatName">Presented
							<option value="f.FirstListed,PatName">Listed
							<option value="d.LungPatientStatus,PatName">Patient Status
							</select>
							<br>&nbsp;&nbsp;&nbsp;Diagnoses:
							<br>&nbsp;&nbsp;&nbsp;<select name=primDx style="font:10pt Arial" size=7 multiple>
						    <%Set objRS = oConn.Execute("Select * from LungDiagnosis")
							Do While Not objRS.EOF%>
								<option value="<%=objRS("LDx")%>"><%=objRS("LDx")%></option>
								<%objRS.MoveNext
							Loop%>
							</select>
							<br>&nbsp;&nbsp;&nbsp;(To select multiple, hold down 'Ctrl' and click each diagnosis.)
							</td>
							<td>
							<%If FullAccess then%>
								<input type=submit value="View">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listNewReferrals.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form5">
							<td><b>New Referral List</td>
							<td colspan="2"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listClinicFUOnly.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
							<td><b>Clinic F/U Only List</td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="dcdDonors.asp" method=post name=frmDisplay ID="Form4">
							<td><b>DCD Donors List</td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listPending.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
							<td><b>Workup on Hold List</td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit3">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listWorkup.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<td><b>Workup in Progress List</td>
							<td colspan="2" ></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit4">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listWaitingHG.asp" method=post name=frmDisplay ID="Form9">
							<td colspan=3><b>Waiting List Sorted by Dx Height Group<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listWaitingABO.asp" method=post name=frmDisplay ID="Form9">
							<td colspan=3><b>Waiting List Sorted by ABO/Height/LAS</b>&nbsp;&nbsp;&nbsp;
							Status:<Select name=txtStatus ID="Select3">
							<Option value="Activated">Activated (All)
							<Option value="Status 7">Activated (Status 7)
							<Option value="Died">Died
							<Option value="In Workup">In Workup
							<Option value="Inactive">Inactive
							</select><td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listReviewDue.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td colspan=3><b>Waiting List Review Due
							<select name=dueMY>
							<%dt = Date
							For i = 1 to 12
								mth = DatePart("m",dt)
								yr = DatePart("yyyy",dt)
								Response.Write "<option value='"&mth&"/"&yr&"'>"&mth&"/"&yr
								dt = DateAdd("m",1,dt)
							Next%>
							<option value=''>All</select></td>
							<td><input type=submit name=btnSubmit value="View"></form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<%Set objRS =  Server.CreateObject("ADODB.Recordset")
						objRS.Open "Select * from max_adm.LungWaitListComment ", Oconn, 1, 3
						%>
						<tr valign=top><form target="report" action="listWait.asp" method=post>
							<td colspan=3><b>Waiting List</b>&nbsp;&nbsp;&nbsp;
							Status:<Select name=txtStatus ID="Select3">
							<Option value="Activated">Activated (All)
							<Option value="Status 7">Activated (Status 7)
							<Option value="Active">Active
							<Option value="Died">Died
							<Option value="In Workup">In Workup
							<Option value="Inactive">Inactive
							</select>&nbsp;&nbsp;&nbsp;
							Sort by:<Select name=txtSort ID="Select3">
											<Option value="LASScore">LAS Score
											<Option value="PatientName">Patient
											<Option value="ABO">ABO
											<Option value="MD">MD
											</Select>
							<br>&nbsp;&nbsp;&nbsp;On Bottom:
							<br>&nbsp;&nbsp;&nbsp;<textarea rows=4 cols=50 name=txtcomment ID="Textarea1"><%=objRS("Comment")%></textarea></td>
							<td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="<%=Session("max2Url")%>lung/emailWaitListNotif.aspx" method=post>
							<td><b>Waiting List Notification</td>
							<td colspan="2" ></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="waitListHist.asp" method=post>
							<td colspan=3 nowrap><b>Waiting List Notification History&nbsp;&nbsp;
							<select name=listDate style="font:10pt Arial">
						    <%Set objRS = oConn.Execute("SELECT ListDate FROM LungWaitListHist ORDER BY ListDate desc")
							Do While Not objRS.EOF%>
								<option value="<%=objRS("ListDate")%>"><%=objRS("ListDate")%></option>
								<%objRS.MoveNext
							Loop
							objRS.Close
							Set objRS = Nothing%>
							</select>
							</td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listCommittee.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<td colspan=3 nowrap><b>Committee Decision List</b>&nbsp;&nbsp;&nbsp;
							Decision:<Select name=Decision>
							<option value="Denied">Denied
							<option value="Deferred">Deferred
							<option value="Approved Pending">Approved Pending
							<option value="">All
							</select>&nbsp;&nbsp;&nbsp;
							<input type=text name=ComBegDt size=9 onBlur="validate_date(this,'From Date')" maxlength=10 value=<%=DateAdd("yyyy",-1,Date)%>> to
							<input type=text name=ComEndDt size=9 onBlur="validate_date(this,'To Date')" maxlength=10 value=<%=Date%>>
							</td>
							<td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listInactives.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form6">
							<td><b>Inactive and Died List</td>
							<td colspan="2" align="center"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit12">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listReferringMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form11">
							<td colspan=3><b>Referring Providers List</b>&nbsp;&nbsp;&nbsp;
							Sort by:<Select name=txtSort ID="Select4">
											<Option>
											<Option value="PatientName">Patient
											<Option value="Provider">Provider
											<Option value="RefDate">Referral Date
											</Select></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit9">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listTxHepC.asp" method=post>
							<td colspan=3 nowrap><b>Post-Tx Hep C Antibody Donor POS</td>
							<td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr><form target="report" action="listTxEBV.asp" method=post>
							<td colspan=3 nowrap><b>Post-Tx EBV Donor POS/Recipient NEG List</b>&nbsp;&nbsp;&nbsp;
							<input type=text name=begTxDt size=9 onBlur="validate_date(this,'From Date')" maxlength=10 value=<%=DateAdd("yyyy",-1,Date)%>> to
							<input type=text name=endTxDt size=9 onBlur="validate_date(this,'To Date')" maxlength=10 value=<%=Date%>>
							</td>
							<td>
							<%If FullAccess then%>
								<input type=submit name=btnSubmit value="View" ID="Submit11">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
						<tr valign=top><form target=report action=listLungTx.asp method=post>
							<td colspan=3 nowrap><b>Post-Tx List</b>&nbsp;&nbsp;&nbsp;
							From:<select name=txYearBeg>
							<option value=></option>
							<%dt = Date
							For yr = DatePart("yyyy",dt) to 1992 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select>&nbsp;
							To:<select name=txYearEnd>
							<option value=></option>
							<%dt = Date
							For yr = DatePart("yyyy",dt) to 1992 step -1
								Response.Write "<option value="&yr&">"&yr
								dt = DateAdd("yyyy",-1,dt)
							Next%>
							</select>&nbsp;&nbsp;&nbsp;
							Patient Type:<select name=patientType>
							<option>
							<option value="Following">Following
							<option value="Died">Died
							<option value="UW Medicine Tx">UW Medicine Tx
							<option value="Outside Tx">Outside Tx
							<option value="VA">VA
							<option value="Multi-organ">Multi-organ
							</select>&nbsp;&nbsp;&nbsp;
							Age:<select name=age>
							<option>
							<option value="Adult">Adult
							<option value="Pediatric">Pediatric
							</select>&nbsp;&nbsp;&nbsp;
							Sort:<select name=sortBy>
							<option value="PatName">Name
							<option value="t.TxDate,PatName">Tx Date
							</select>
							<br>&nbsp;&nbsp;&nbsp;Diagnoses:
							<br>&nbsp;&nbsp;&nbsp;<select name=primDx style="font:10pt Arial" size=7 multiple>
						    <%Set objRS = oConn.Execute("SELECT distinct p.PrimDx FROM PreTxLungClinical p,LungTransplants t WHERE Len(p.PrimDx) > 0 AND p.ReferralID = t.ReferralID ORDER BY p.PrimDx")
							Do While Not objRS.EOF%>
								<option value="<%=objRS("PrimDx")%>"><%=objRS("PrimDx")%></option>
								<%objRS.MoveNext
							Loop%>
							</select>
							<br>&nbsp;&nbsp;&nbsp;(To select multiple, hold down 'Ctrl' and click each diagnosis.)
							</td>
							<td>
							<%If FullAccess then%>
								<input type=submit value="View">
							<%end If%>
							</form></td></tr><tr><td colspan=4><hr></td>
						</tr>
					</table>
					<%
					objRS.Close
					Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing%>
	</body>
</html>