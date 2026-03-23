<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
			<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%


' *******************************************************************************************************
' * Step1: Display the Med History data of a selected patient
' *******************************************************************************************************
			
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalInitial SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", MedHx = '"& Cstr(newstr(Replace(Request.form("txtMedHx"),vbCrLf,"<BR>"))) & "'"
					strSQL = strSQL & ", SurgHX = '"& Cstr(newstr(Replace(Request.form("txtSurgHx"),vbCrLf,"<BR>"))) & "'"
					strSQL = strSQL & ", Daughters = '"& Cstr(newstr(Request.Form("txtDaughters"))) & "'"
					strSQL = strSQL & ", Sons = '"& Cstr(newstr(Request.Form("txtSons"))) & "'"
					strSQL = strSQL & ", Grandchildren = '"& Cstr(newstr(Request.Form("txtGrandchildren"))) & "'"
					strSQL = strSQL & ", Father = '"& Cstr(newstr(Request.Form("txtFather"))) & "'"
					strSQL = strSQL & ", Mother = '"& Cstr(newstr(Request.Form("txtMother"))) & "'"
					strSQL = strSQL & ", Sisters = '"& Cstr(newstr(Request.Form("txtSisters"))) & "'"
					strSQL = strSQL & ", Brothers = '" &Cstr(newstr(Request.Form("txtBrothers"))) & "'"
					strSQL = strSQL & ", UnclesAunts = '" &Cstr(newstr(Request.Form("txtUnclesAunts"))) & "'"
					strSQL = strSQL & ", GrandParentsMat = '" &Cstr(newstr(Request.Form("txtGrandParentsMat"))) & "'"
					strSQL = strSQL & ", GrandParentsPat = '" &Cstr(newstr(Request.Form("txtGrandParentsPat"))) & "'"
					strSQL = strSQL & ", EmployStatus = '" &Cstr(Request.Form("txtEmployStatus")) & "'"
					strSQL = strSQL & ", Occupation = '" &Cstr(newstr(Request.Form("txtOccupation"))) & "'"
					strSQL = strSQL & ", MaritalStatus = '" &Cstr(Request.Form("txtMaritalStatus")) & "'"
					strSQL = strSQL & ", Wine = '"& Cstr(newstr(Request.Form("txtWine"))) & "'"
					strSQL = strSQL & ", WinePer = '"& Cstr(newstr(Request.Form("txtWinePer"))) & "'"
					strSQL = strSQL & ", Beer = '"& Cstr(newstr(Request.Form("txtBeer"))) & "'"
					strSQL = strSQL & ", BeerPer = '"& Cstr(newstr(Request.Form("txtBeerPer"))) & "'"
					strSQL = strSQL & ", HardLiquor = '"& Cstr(newstr(Request.Form("txtHardLiquor"))) & "'"
					strSQL = strSQL & ", HardLiquorPer = '"& Cstr(newstr(Request.Form("txtHardLiquorPer"))) & "'"
					strSQL = strSQL & ", Tobacco = '"& Cstr(newstr(Request.Form("txtTobacco"))) & "'"
					strSQL = strSQL & ", Drugs = '"& Cstr(newstr(Request.Form("txtDrugs"))) & "'"
					strSQL = strSQL & ", Coffee = '"& Cstr(newstr(Request.Form("txtCoffee"))) & "'"
					strSQL = strSQL & ", Tea = '"& Cstr(newstr(Request.Form("txtTea"))) & "'"
					strSQL = strSQL & ", Cola = '"& Cstr(newstr(Request.Form("txtCola"))) & "'"
					strSQL = strSQL & ", Pop = '"& Cstr(newstr(Request.Form("txtPop"))) & "'"
					strSQL = strSQL & ", Juice = '"& Cstr(newstr(Request.Form("txtJuice"))) & "'"
					strSQL = strSQL & ", DietSodium = '"& Cstr(newstr(Request.Form("txtDietSodium"))) & "'"
					strSQL = strSQL & ", DietSodiumOther = '"& Cstr(newstr(Request.Form("txtDietSodiumOther"))) & "'"
					strSQL = strSQL & ", CannedFoods = '"& Cstr(newstr(Request.Form("txtCannedFoods"))) & "'"
					strSQL = strSQL & ", FastFoods = '"& Cstr(newstr(Request.Form("txtFastFoods"))) & "'"
					strSQL = strSQL & ", EatingOut = '"& Cstr(newstr(Request.Form("txtEatingOut"))) & "'"
					strSQL = strSQL & ", Exercise = '"& Cstr(newstr(Request.Form("txtExercise"))) & "'"
					strSQL = strSQL & ", Hysterectomy = '"& Cstr(newstr(Request.Form("txtHysterectomy"))) & "'"
					strSQL = strSQL & ", HysterDate = '"& Cstr(newstr(Request.Form("txtHysterdate"))) & "'"
					strSQL = strSQL & ", Oophorectomy = '"& Cstr(newstr(Request.Form("txtOophorectomy"))) & "'"
					strSQL = strSQL & ", OophorDate = '"& Cstr(newstr(Request.Form("txtOophorDate"))) & "'"
					strSQL = strSQL & ", Salpingectomy = '"& Cstr(newstr(Request.Form("txtSalpingectomy"))) & "'"
					strSQL = strSQL & ", SalpingDate = '"& Cstr(newstr(Request.Form("txtSalpingdate"))) & "'"
					strSQL = strSQL & ", ProblemList = '" &Cstr(newstr(Request.Form("txtProblemList"))) & "'"
					strSQL = strSQL & ", PO4Intake = '" &Cstr(Request.Form("txtPO4Intake")) & "'"
					strSQL = strSQL & ", SaltIntake = '" &Cstr(Request.Form("txtSaltIntake")) & "'"
					strSQL = strSQL & ", IDWG = '" &Cstr(Request.Form("txtIDWG")) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
				End If

				If Request.Form("Action") = "UpdateAuthenticated" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalInitial SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", EmployStatus = '" &Cstr(Request.Form("txtEmployStatus")) & "'"
					strSQL = strSQL & ", Occupation = '" &Cstr(newstr(Request.Form("txtOccupation"))) & "'"
					strSQL = strSQL & ", MaritalStatus = '" &Cstr(Request.Form("txtMaritalStatus")) & "'"
					strSQL = strSQL & ", Wine = '"& Cstr(newstr(Request.Form("txtWine"))) & "'"
					strSQL = strSQL & ", WinePer = '"& Cstr(newstr(Request.Form("txtWinePer"))) & "'"
					strSQL = strSQL & ", Beer = '"& Cstr(newstr(Request.Form("txtBeer"))) & "'"
					strSQL = strSQL & ", BeerPer = '"& Cstr(newstr(Request.Form("txtBeerPer"))) & "'"
					strSQL = strSQL & ", HardLiquor = '"& Cstr(newstr(Request.Form("txtHardLiquor"))) & "'"
					strSQL = strSQL & ", HardLiquorPer = '"& Cstr(newstr(Request.Form("txtHardLiquorPer"))) & "'"
					strSQL = strSQL & ", Tobacco = '"& Cstr(newstr(Request.Form("txtTobacco"))) & "'"
					strSQL = strSQL & ", Drugs = '"& Cstr(newstr(Request.Form("txtDrugs"))) & "'"
					strSQL = strSQL & ", Coffee = '"& Cstr(newstr(Request.Form("txtCoffee"))) & "'"
					strSQL = strSQL & ", Tea = '"& Cstr(newstr(Request.Form("txtTea"))) & "'"
					strSQL = strSQL & ", Cola = '"& Cstr(newstr(Request.Form("txtCola"))) & "'"
					strSQL = strSQL & ", Pop = '"& Cstr(newstr(Request.Form("txtPop"))) & "'"
					strSQL = strSQL & ", Juice = '"& Cstr(newstr(Request.Form("txtJuice"))) & "'"
					strSQL = strSQL & ", DietSodium = '"& Cstr(newstr(Request.Form("txtDietSodium"))) & "'"
					strSQL = strSQL & ", DietSodiumOther = '"& Cstr(newstr(Request.Form("txtDietSodiumOther"))) & "'"
					strSQL = strSQL & ", CannedFoods = '"& Cstr(newstr(Request.Form("txtCannedFoods"))) & "'"
					strSQL = strSQL & ", FastFoods = '"& Cstr(newstr(Request.Form("txtFastFoods"))) & "'"
					strSQL = strSQL & ", EatingOut = '"& Cstr(newstr(Request.Form("txtEatingOut"))) & "'"
					strSQL = strSQL & ", Exercise = '"& Cstr(newstr(Request.Form("txtExercise"))) & "'"
					strSQL = strSQL & ", Hysterectomy = '"& Cstr(newstr(Request.Form("txtHysterectomy"))) & "'"
					strSQL = strSQL & ", HysterDate = '"& Cstr(newstr(Request.Form("txtHysterdate"))) & "'"
					strSQL = strSQL & ", Oophorectomy = '"& Cstr(newstr(Request.Form("txtOophorectomy"))) & "'"
					strSQL = strSQL & ", OophorDate = '"& Cstr(newstr(Request.Form("txtOophorDate"))) & "'"
					strSQL = strSQL & ", Salpingectomy = '"& Cstr(newstr(Request.Form("txtSalpingectomy"))) & "'"
					strSQL = strSQL & ", SalpingDate = '"& Cstr(newstr(Request.Form("txtSalpingdate"))) & "'"
					strSQL = strSQL & ", ProblemList = '" &Cstr(newstr(Request.Form("txtProblemList"))) & "'"
					strSQL = strSQL & ", PO4Intake = '" &Cstr(Request.Form("txtPO4Intake")) & "'"
					strSQL = strSQL & ", SaltIntake = '" &Cstr(Request.Form("txtSaltIntake")) & "'"
					strSQL = strSQL & ", IDWG = '" &Cstr(Request.Form("txtIDWG")) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
				End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from RenalInitial Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					
					If ISNULL(objRS("AuthenticatedBy")) then %>

								
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="history.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
						</tr>
						<tr>	<td  ><p><font face="Arial Black">Medical History</font></p></td>
							<td><textarea rows=3 cols=60 name=txtMedHx><%If Len(objRS("MedHx"))>0 then response.Write Replace(objRS("MedHx"),"<BR>",vbCrLf)%></textarea></td>
						</tr>
					
						<tr><td></td>
							<td><input type=checkbox name="txtHysterectomy"  value="Yes" <% If objRS("Hysterectomy")="Yes" Then Response.Write "CHECKED"%> >Hysterectomy, Date : <input type=text name=txtHysterDate maxlength=50 size=40 value="<%=objRS("HysterDate")%>" ID="Text13">
								 </td>
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtOophorectomy"  value="Yes" <% If objRS("Oophorectomy")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox1">Oophorectomy, Date : <input type=text name=txtOophorDate maxlength=50 size=40 value="<%=objRS("OophorDate")%>" ID="Text14">
								 </td>
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtSalpingectomy"  value="Yes" <% If objRS("Salpingectomy")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox2">Salpingectomy, Date : <input type=text name=txtSalpingDate maxlength=50 size=40 value="<%=objRS("SalpingDate")%>" ID="Text16">
								 </td>
						</tr>
						<tr>	<td ><p><font face="Arial Black">Surgical History</font></p></td>
							<td><textarea rows=3 cols=60 name=txtSurgHx><%If Len(objRS("SurgHx"))>0 then response.Write Replace(objRS("SurgHx"),"<BR>",vbCrLf)%></textarea></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr><td width="15%"><p><font face="Arial Black">Family</font></p></td>
							<td width="25%" bgcolor="#dbdbdb">Daughters:</td>
							<td width="60%"><input type=text name=txtDaughters maxlength=500 size=55 value="<%=objRS("Daughters")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD><p><font face="Arial Black">History</font></p></td>
							<td bgcolor="#dbdbdb">Sons:</td>
							<td ><input type=text name=txtSons maxlength=500 size=55 value="<%=objRS("Sons")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand children:</td>
							<td ><input type=text name=txtGrandchildren maxlength=500 size=55 value="<%=objRS("Grandchildren")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Father:</td>
							<td ><input type=text name=txtFather maxlength=500 size=55 value="<%=objRS("Father")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Mother:</td>
							<td ><input type=text name=txtMother maxlength=500 size=55 value="<%=objRS("Mother")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Sisters:</td>
							<td ><input type=text name=txtSisters maxlength=500 size=55 value="<%=objRS("Sisters")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Brothers:</td>
							<td ><input type=text name=txtBrothers maxlength=500 size=55 value="<%=objRS("Brothers")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Uncles/Aunts:</td>
							<td ><input type=text name=txtUnclesAunts maxlength=500 size=55 value="<%=objRS("UnclesAunts")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand parents maternal:</td>
							<td ><input type=text name=txtGrandParentsMat maxlength=500 size=55 value="<%=objRS("GrandParentsMat")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand parents paternal:</td>
							<td ><input type=text name=txtGrandParentsPat maxlength=500 size=55 value="<%=objRS("GrandParentsPat")%>"></td>

						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr><td width="15%"><p><font face="Arial Black">Social</font></p></td>
							<td width="20%" bgcolor="#dbdbdb">Employment status:</td>
							<td width="65%"><Select name=txtEmployStatus >
									<Option <% If objRS("EmployStatus")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("EmployStatus")="currently employed" Then Response.Write "Selected"%>>currently employed
									<Option <% If objRS("EmployStatus")="unemployed" Then Response.Write "Selected"%>>unemployed
									<Option <% If objRS("EmployStatus")="retired" Then Response.Write "Selected"%>>retired
									<Option <% If objRS("EmployStatus")="student" Then Response.Write "Selected"%>>student
									</Select>
								as <input type=text name=txtOccupation maxlength=50 size=20 value="<%=objRS("Occupation")%>"></td>

						</tr>
						<tr></tr>
						<tr><tD><p><font face="Arial Black">History</font></p></td>
							<td bgcolor="#dbdbdb">Marital status:</td>
							<td><Select name=txtMaritalStatus >
									<Option <% If objRS("MaritalStatus")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("MaritalStatus")="married" Then Response.Write "Selected"%>>married
									<Option <% If objRS("MaritalStatus")="separated" Then Response.Write "Selected"%>>separated
									<Option <% If objRS("MaritalStatus")="divorced" Then Response.Write "Selected"%>>divorced
									<Option <% If objRS("MaritalStatus")="widowed" Then Response.Write "Selected"%>>widowed
									<Option <% If objRS("MaritalStatus")="single" Then Response.Write "Selected"%>>single
								</Select></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Alcohol intake:</td>
							<td >Wine: glasses<input type=text name=txtWine maxlength=5 size=2 value="<%=objRS("Wine")%>">/
										<Select name=txtWinePer>
									<Option <% If objRS("WinePer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("WinePer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("WinePer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("WinePer")="month" Then Response.Write "Selected"%>>month
								</Select>
								Beer: cans<input type=text name=txtBeer maxlength=5 size=2 value="<%=objRS("Beer")%>">/
									<Select name=txtBeerPer >
									<Option <% If objRS("BeerPer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("BeerPer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("BeerPer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("BeerPer")="month" Then Response.Write "Selected"%>>month
								</Select>
								<br>Hard Liquor: <input type=text name=txtHardLiquor maxlength=50 size=10 value="<%=objRS("HardLiquor")%>">/
									<Select name=txtHardLiquorPer >
									<Option <% If objRS("HardLiquorPer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("HardLiquorPer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("HardLiquorPer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("HardLiquorPer")="month" Then Response.Write "Selected"%>>month
								</Select>
								</td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Smoking history:</td>
							<td >Tobacco:<input type=text name=txtTobacco maxlength=50 size=50 value="<%=objRS("Tobacco")%>"><br>
							Illicit Drugs:<input type=text name=txtDrugs maxlength=50 size=48 value="<%=objRS("Drugs")%>"></td>	
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Food intake:</td>
							<td>Coffee: cups<input type=text name=txtCoffee maxlength=50 size=10 value="<%=objRS("Coffee")%>">
								Tea: cups<input type=text name=txtTea maxlength=50 size=10 value="<%=objRS("Tea")%>">
								Colas:<input type=text name=txtCola maxlength=50 size=20 value="<%=objRS("Cola")%>">

							</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>Pop:<input type=text name=txtPop maxlength=50 size=20 value="<%=objRS("Pop")%>">
								Juices: glasses<input type=text name=txtJuice maxlength=50 size=10 value="<%=objRS("Juice")%>">/day
								<br>Diet-sodium intake:<Select name=txtDietSodium >
									<Option <% If objRS("DietSodium")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DietSodium")="<2gm" Then Response.Write "Selected"%>><2gm
									<Option <% If objRS("DietSodium")="no added salt" Then Response.Write "Selected"%>>no added salt
									<Option <% If objRS("DietSodium")="unlimited" Then Response.Write "Selected"%>>unlimited
									<Option <% If objRS("DietSodium")="other" Then Response.Write "Selected"%>>other
									</Select>specify <input type=text name=txtDietSodiumOther maxlength=50 size=15 value="<%=objRS("DietSodiumOther")%>" >
							</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>Canned foods:<input type=text name=txtCannedFoods maxlength=50 size=45 value="<%=objRS("CannedFoods")%>">
								Fast foods:<input type=text name=txtFastFoods maxlength=50 size=50 value="<%=objRS("FastFoods")%>">
								Eating out:<input type=text name=txtEatingOut maxlength=50 size=50 value="<%=objRS("EatingOut")%>" >
								</td>	
						</tr>
                        <tr><tD></td>
							<td></td>
							<td>PO4 intake:<Select name=txtPO4Intake ID="Select10">
									<Option <% If objRS("PO4Intake")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PO4Intake")="compliant" Then Response.Write "Selected"%>>compliant
									<Option <% If objRS("PO4Intake")="noncompliant" Then Response.Write "Selected"%>>noncompliant
									</Select>
								Salt intake:<Select name=txtSaltIntake ID="Select11">
									<Option <% If objRS("SaltIntake")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("SaltIntake")="compliant" Then Response.Write "Selected"%>>compliant
									<Option <% If objRS("SaltIntake")="noncompliant" Then Response.Write "Selected"%>>noncompliant
									</Select>
								</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>IDWG:<Select name=txtIDWG ID="Select12">
									<Option <% If objRS("IDWG")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("IDWG")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("IDWG")="excessive" Then Response.Write "Selected"%>>excessive
									</Select>
								</td>	
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Exercise:</td>
							<td ><input type=text name=txtExercise maxlength=500 size=60 value="<%=objRS("Exercise")%>"></td>

						</tr>
						</Table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						
						<tr><td width="18%"><p><font face="Arial Black">Problem List </font></p></td>
							<td ><textarea rows=4 cols=60 name="txtProblemList" ><%=objRS("ProblemList")%></textarea></td>
						</tr>	
						</table>	
					
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
								</form></td>
						</tr>
					</table>
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><form action="history.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="UpdateAuthenticated" >
						</tr>
						<tr>	<td  ><p><font face="Arial Black">Medical History</font></p></td>
							<td><%If Len(objRS("MedHx"))>0 then response.Write Replace(objRS("MedHx"),"<BR>",vbCrLf)%></td>
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtHysterectomy"  value="Yes" <% If objRS("Hysterectomy")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox3">Hysterectomy, Date : <input type=text name=txtHysterDate maxlength=50 size=40 value="<%=objRS("HysterDate")%>" ID="Text17">
								 </td>
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtOophorectomy"  value="Yes" <% If objRS("Oophorectomy")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox4">Oophorectomy, Date : <input type=text name=txtOophorDate maxlength=50 size=40 value="<%=objRS("OophorDate")%>" ID="Text18">
								 </td>
						</tr>
						<tr><td></td>
							<td><input type=checkbox name="txtSalpingectomy"  value="Yes" <% If objRS("Salpingectomy")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox5">Salpingectomy, Date : <input type=text name=txtSalpingDate maxlength=50 size=40 value="<%=objRS("SalpingDate")%>" ID="Text19">
								 </td>
						</tr>
						<tr>	<td ><p><font face="Arial Black">Surgical History</font></p></td>
							<td><%If Len(objRS("SurgHx"))>0 then response.Write Replace(objRS("SurgHx"),"<BR>",vbCrLf)%></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr><td width="15%"><p><font face="Arial Black">Family</font></p></td>
							<td width="25%" bgcolor="#dbdbdb">Daughters:</td>
							<td width="60%"><%=objRS("Daughters")%></td>

						</tr>
						<tr></tr>
						<tr><tD><p><font face="Arial Black">History</font></p></td>
							<td bgcolor="#dbdbdb">Sons:</td>
							<td ><%=objRS("Sons")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand children:</td>
							<td ><%=objRS("Grandchildren")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Father:</td>
							<td ><%=objRS("Father")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Mother:</td>
							<td ><%=objRS("Mother")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Sisters:</td>
							<td ><%=objRS("Sisters")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Brothers:</td>
							<td ><%=objRS("Brothers")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Uncles/Aunts:</td>
							<td ><%=objRS("UnclesAunts")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand parents maternal:</td>
							<td ><%=objRS("GrandParentsMat")%></td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Grand parents paternal:</td>
							<td ><%=objRS("GrandParentsPat")%></td>

						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="15%"><p><font face="Arial Black">Social</font></p></td>
							<td width="20%" bgcolor="#dbdbdb">Employment status:</td>
							<td width="65%"><Select name=txtEmployStatus ID="Select1">
									<Option <% If objRS("EmployStatus")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("EmployStatus")="currently employed" Then Response.Write "Selected"%>>currently employed
									<Option <% If objRS("EmployStatus")="unemployed" Then Response.Write "Selected"%>>unemployed
									<Option <% If objRS("EmployStatus")="retired" Then Response.Write "Selected"%>>retired
									<Option <% If objRS("EmployStatus")="student" Then Response.Write "Selected"%>>student
									</Select>
								as <input type=text name=txtOccupation maxlength=50 size=20 value="<%=objRS("Occupation")%>" ID="Text1"></td>

						</tr>
						<tr></tr>
						<tr><tD><p><font face="Arial Black">History</font></p></td>
							<td bgcolor="#dbdbdb">Marital status:</td>
							<td><Select name=txtMaritalStatus ID="Select2">
									<Option <% If objRS("MaritalStatus")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("MaritalStatus")="married" Then Response.Write "Selected"%>>married
									<Option <% If objRS("MaritalStatus")="separated" Then Response.Write "Selected"%>>separated
									<Option <% If objRS("MaritalStatus")="divorced" Then Response.Write "Selected"%>>divorced
									<Option <% If objRS("MaritalStatus")="widowed" Then Response.Write "Selected"%>>widowed
									<Option <% If objRS("MaritalStatus")="single" Then Response.Write "Selected"%>>single
								</Select></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Alcohol intake:</td>
							<td >Wine: glasses<input type=text name=txtWine maxlength=5 size=2 value="<%=objRS("Wine")%>" ID="Text2">/
										<Select name=txtWinePer ID="Select3">
									<Option <% If objRS("WinePer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("WinePer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("WinePer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("WinePer")="month" Then Response.Write "Selected"%>>month
								</Select>
								Beer: cans<input type=text name=txtBeer maxlength=5 size=2 value="<%=objRS("Beer")%>" ID="Text3">/
									<Select name=txtBeerPer ID="Select4">
									<Option <% If objRS("BeerPer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("BeerPer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("BeerPer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("BeerPer")="month" Then Response.Write "Selected"%>>month
								</Select>
								<br>Hard Liquor: <input type=text name=txtHardLiquor maxlength=50 size=10 value="<%=objRS("HardLiquor")%>" ID="Text4">/
									<Select name=txtHardLiquorPer ID="Select5">
									<Option <% If objRS("HardLiquorPer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("HardLiquorPer")="day" Then Response.Write "Selected"%>>day
									<Option <% If objRS("HardLiquorPer")="week" Then Response.Write "Selected"%>>week
									<Option <% If objRS("HardLiquorPer")="month" Then Response.Write "Selected"%>>month
								</Select>
								</td>

						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Smoking history:</td>
							<td >Tobacco:<input type=text name=txtTobacco maxlength=50 size=50 value="<%=objRS("Tobacco")%>" ID="Text5"><br>
							Illicit Drugs:<input type=text name=txtDrugs maxlength=50 size=48 value="<%=objRS("Drugs")%>" ID="Text6"></td>	
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Food intake:</td>
							<td>Coffee: cups<input type=text name=txtCoffee maxlength=50 size=10 value="<%=objRS("Coffee")%>" ID="Text7">
								Tea: cups<input type=text name=txtTea maxlength=50 size=10 value="<%=objRS("Tea")%>" ID="Text8">
								Colas:<input type=text name=txtCola maxlength=50 size=20 value="<%=objRS("Cola")%>" ID="Text9">

							</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>Pop:<input type=text name=txtPop maxlength=50 size=20 value="<%=objRS("Pop")%>" ID="Text10">
								Juices: glasses<input type=text name=txtJuice maxlength=50 size=10 value="<%=objRS("Juice")%>" ID="Text11">/day
								<br>Diet-sodium intake:<Select name=txtDietSodium ID="Select6">
									<Option <% If objRS("DietSodium")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("DietSodium")="<2gm" Then Response.Write "Selected"%>><2gm
									<Option <% If objRS("DietSodium")="no added salt" Then Response.Write "Selected"%>>no added salt
									<Option <% If objRS("DietSodium")="unlimited" Then Response.Write "Selected"%>>unlimited
									<Option <% If objRS("DietSodium")="other" Then Response.Write "Selected"%>>other
									</Select>specify <input type=text name=txtDietSodiumOther maxlength=50 size=15 value="<%=objRS("DietSodiumOther")%>" ID="Text12">
							</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>Canned foods:<input type=text name=txtCannedFoods maxlength=50 size=45 value="<%=objRS("CannedFoods")%>" >
								Fast foods:<input type=text name=txtFastFoods maxlength=50 size=45 value="<%=objRS("FastFoods")%>" >
								Eating out:<input type=text name=txtEatingOut maxlength=50 size=45 value="<%=objRS("EatingOut")%>" >
								</td>	
						</tr>
                       <tr><tD></td>
							<td></td>
							<td>PO4 intake:<Select name=txtPO4Intake ID="Select7">
									<Option <% If objRS("PO4Intake")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PO4Intake")="compliant" Then Response.Write "Selected"%>>compliant
									<Option <% If objRS("PO4Intake")="noncompliant" Then Response.Write "Selected"%>>noncompliant
									</Select>
								Salt intake:<Select name=txtSaltIntake ID="Select8">
									<Option <% If objRS("SaltIntake")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("SaltIntake")="compliant" Then Response.Write "Selected"%>>compliant
									<Option <% If objRS("SaltIntake")="noncompliant" Then Response.Write "Selected"%>>noncompliant
									</Select>
								</td>	
						</tr>
						<tr><tD></td>
							<td></td>
							<td>IDWG:<Select name=txtIDWG ID="Select9">
									<Option <% If objRS("IDWG")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("IDWG")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("IDWG")="excessive" Then Response.Write "Selected"%>>excessive
									</Select>
								</td>	
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Exercise:</td>
							<td ><input type=text name=txtExercise maxlength=500 size=60 value="<%=objRS("Exercise")%>" ID="Text15"></td>

						</tr>
						</Table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						
						<tr><td width="18%"><p><font face="Arial Black">Problem List </font></p></td>
							<td ><textarea rows=4 cols=60 name="txtProblemList" ID="Textarea1"><%=objRS("ProblemList")%></textarea></td>
						</tr>	
						</table>
					
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td>
								
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								
								</form></td>
						</tr>
					</table>

				<%End If%>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					
	

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

