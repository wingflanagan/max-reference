<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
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
					Dim objConn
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

 If Request.Form("Action") = "Add" Then
' *
' *******************************************************************************************************
' * Step1: Display the Add Procedure data of a new patient from addPatient.asp
' *******************************************************************************************************
%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>


	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtServiceDate,"The Service Date is empty")==false) {txtServiceDate.focus(); return false;};
		}
		}





	</SCRIPT>



					<p>
					<%

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")



					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&_
								"','" &CStr(Request.Form("txtHospitalNum1") )&"-"&CStr(Request.Form("txtHospitalNum2") )&"-"&CStr(Request.Form("txtHospitalNum3") )&"-"&CStr(Request.Form("txtHospitalNum4") )& "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					strInsert = strInsert & ", KPLPatient"
					strValues = strValues &", '1'"

					'Add the value if present
					If Len(Request.Form("txtMaidenName"))>0 Then
					strInsert = strInsert & ", MaidenName"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtMaidenName"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtType"))>0 Then
					strInsert = strInsert & ", PatientType"
					strValues = strValues &", '"& Cstr(Request.Form("txtType")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAKA"))>0 Then
					strInsert = strInsert & ", AKA"
					strValues = strValues &", '"& Cstr(Request.Form("txtAKA")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAddress"))>0 Then
					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(Request.Form("txtAddress")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtSSN#"))>0 Then
					strInsert = strInsert & ", SSN"
					strValues = strValues &", '"& Cstr(Request.Form("txtSSN#")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtGender"))>0 Then
					strInsert = strInsert & ", Gender"
					strValues = strValues &", '"& Cstr(Request.Form("txtGender")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCity"))>0 Then
					strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(Request.Form("txtCity")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtTravelTime"))>0 Then
					strInsert = strInsert & ", TravelTime"
					strValues = strValues &", '"& Cstr(Request.Form("txtTravelTime")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtState"))>0 Then
					strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZip"))>0 Then
					strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtZipExt"))>0 Then
					strInsert = strInsert & ", Zipext"
					strValues = strValues &", '"& Cstr(Request.Form("txtZipExt")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtRace"))>0 Then
					strInsert = strInsert & ", Race"
					strValues = strValues &", '"& Cstr(Request.Form("txtRace")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEthni"))>0 Then
					strInsert = strInsert & ", Ethnicity"
					strValues = strValues &", '"& Cstr(Request.Form("txtEthni")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCountry"))>0 Then
					strInsert = strInsert & ", Country"
					strValues = strValues &", '"& Cstr(Request.Form("txtCountry")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtAPhone"))>0 Then
					strInsert = strInsert & ", AltPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtAPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCitizenship"))>0 Then
					strInsert = strInsert & ", Citizenship"
					strValues = strValues &", '"& Cstr(Request.Form("txtCitizenship")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtEducation"))>0 Then
					strInsert = strInsert & ", Education"
					strValues = strValues &", '"& Cstr(Request.Form("txtEducation")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtHomeCountry"))>0 Then
					strInsert = strInsert & ", HomeCountry"
					strValues = strValues &", '"& Cstr(Request.Form("txtHomeCountry")) & "'"
					End If

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing

					%>

					
				<td valign="top" width="597">

					<%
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
					objParm2.Value = maxnum
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="Procedure.asp?ID=<%=maxnum%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Add">
							</td>

							<td><p>Service Date <font color="Red">*</font>: <input type=text name=txtServiceDate size=10></p></td>

					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="10%"><p><font face="Arial Black">Attendings</font></p></td>
							<td width="8%" bgcolor="#dbdbdb">MD #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>">
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="8%" bgcolor="#dbdbdb">MD #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td width="8%" bgcolor="#dbdbdb">MD #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name=cboUPIN3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>


						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">Fellow:
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees where Job='Fellow'", Oconn, 1, 3
								%>
							<select name=cboFellow>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployLName")%>" >
							<%=objRS3("EmployLName")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td bgcolor="#dbdbdb" colspan="4">Residents:
							<input type=text name=txtResidents size=37></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Other:</td>
							<td colspan="5">
							<input type=text name=txtAssistant size=35></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Diagnosis</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Primary diagnosis:</td>
							<td width="65%"><input type=text name=txtPrimDx size=40 ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Secondary diagnosis:</td>
							<td ><input type=text name=txtSecDx size=40 ></td>
						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"><p><font face="Arial Black">Procedures</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td width="69%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY Code", Oconn, 1, 3
								%>
							<td><select name=txtProc4>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td colspan="2">Unusual services<input type=checkbox name=chkUnusual value=1
										>
							Multiple procedure<input type=checkbox name=chkMultiple value=1
										>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td><textarea rows=2 cols=40 name=txtOther></textarea></td>

						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Complication:</td>
							<td ><textarea rows=2 cols=40 name=txtComplication></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Instructions:</td>
							<td ><textarea rows=2 cols=40 name=txtInstruction></textarea></td>
						</tr>
						<tr></tr>

						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >Location:</td>
							<td>
							<input type=radio name=txtLocation value=UWMC >UWMC
										<input type=radio name=txtLocation value=CHMC >CHMC
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb" >In/Out patient:</td>
							<td>
							<input type=radio name=txtInOut value=In>In
										<input type=radio name=txtInOut value=Out >Out
							</td>
						</tr>
					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset"></form></td>

						</tr>
					</table>

<%
		'Close and dereference database objects
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		objRS1.Close
		Set objRS1 = Nothing


		oConn.Close
		Set oConn = Nothing
			%>
					</p>

<%Else
' *
' *******************************************************************************************************
' * Step2: Display the Add Patient data of a new patient
' *******************************************************************************************************
%>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" background="../images/template/bg.gif">
		<table border="0" cellpadding="0" cellspacing="0">
			<tr>
				<td colspan="2" valign="top"><img src="../images/template/top.gif" border="0" width="737" height="57"></td>
			</tr>
			<tr>
				
				<td valign="top" width="597">
	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
		if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
		if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
		if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		}
		}


		function SSNValidation(num) {
		var ssn = num.value;
		var matchArr = ssn.match(/^(\d{3})-?\d{2}-?\d{4}$/);
		var numDashes = ssn.split('-').length - 1;
		if (!ssn)
  		return true;
		if (matchArr == null || numDashes == 1) {

		alert('Invalid SSN. Must be 9 digits or in the form NNN-NN-NNNN.');
		num.focus();

		}
		else
		if (parseInt(matchArr[1],10)==0) {
		alert("Invalid SSN: SSN's can't start with 000.");
		num.focus();
		}
		}

	</SCRIPT>


					<%Set oConn = Server.CreateObject("ADODB.connection")
						oConn.open Session("conn_max")%>

					<p>Add a new patient for a procedure other than recipient or donor</p>
					<form onsubmit="return formvalidation(this)" action="addPatient.asp" method="post" name="frmAdd">
						<input type="hidden" name="Action" value="Add">
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Middle Name</td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=30  maxlength=50 ></td>
							<td width="2%"></td>
							<td colspan="2"><input type=text name=txtFName size=29 maxlength=50 ></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtMName size=16 maxlength=50 ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Patient Type <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Maiden Name</td>
						</tr>
						<tr>
							<td><Select name=txtType >
											<Option value="Other">Other
											<Option value="Hepatology">Hepatology
											<Option value="Liver Tumor">Liver Tumor
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Donor">Donor

											</Select></td>
							<td width="2%"></td>
							<td colspan="2"><input type=text name=txtAKA size=29 maxlength=50></td>
							<td width="2%"></td>
							<td width="19%" ><input type=text name=txtMaidenName size=16 maxlength=50></td>
						</tr>
						<tr>
							<td width="38%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Birth Date <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td width="38%">U<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=#>-<input type=text name=txtHospitalNum2  maxlength=2 size=2 value=##>-<input type=text  maxlength=2 name=txtHospitalNum3 size=2 value=##>-<input type=text name=txtHospitalNum4  maxlength=2 size=2 value=##></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtSSN# maxlength=11 size=14></td>
							<td width="19%"><input type=text name=txtDOBNum size=13  maxlength=10></td>
							<td width="2%"></td>
							<td width="19%"><input type=radio name=txtGender
									value=F > Female
											<input type=radio name=txtGender
									value=M > Male
							</td>
						</tr>

					</table>
					<hr color="#191995" >

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Race</td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=2 cols=23 name=txtAddress></textarea></td>
							<td ></td>
							<td ><input type=text name=txtHPhone size=13 maxlength=17></td>
							<td ></td>
							<td ><Select name=txtRace >
											<Option>
											<Option>White
											<Option >African American
											<Option>American Indian/Alaska Native
											<Option>Asian
											<Option>Native Hawaiian or Other Pacific Islander
											<Option >Mid-east/Arabian
											<Option >Indian Sub-continent
											</Select>
							</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Work Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Ethnicity</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtCity size=28 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtWPhone size=13 maxlength=17></td>
							<td ></td>
							<td ><Select name=txtEthni>
											<Option>
											<Option >Non-Hispanic/Non-Latino
											<Option>Hispanic/Latino
										
										</Select>
							</td>
						</tr>
						<tr>
							<td width="14%" bgcolor="#dbdbdb">State</td>
							<td width="19%" bgcolor="#dbdbdb">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="17%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="26%" bgcolor="#dbdbdb">Citizenship</td>
						</tr>
						<tr>
							<td ><input type=text name=txtState size=10 maxlength=50></td>
							<td ><input type=text name=txtZip size=5  maxlength=5> -
											<input type=text name=txtZipExt size=5  maxlength=4></td>
							<td width="2%"></td>
							<td ><input type=text name=txtCellPhone size=13 maxlength=17></td>
							<td width="2%"></td>
							<td ><Select name=txtCitizenship>
											<Option>
											<Option>U.S. Citizen
											<Option>Resident Alien
											<Option value="Non-Resident Alien">Non-Resident Alien
										
										</Select></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Home Country</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtCountry size=28 value=US maxlength=50></td>
							<td></td>
							<td ><input type=text name=txtAPhone size=13 maxlength=17></td>
							<td></td>
							<td><input type=text name=txtHomeCountry size=20 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Travel Time</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Pager</td>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtTravelTime size=28 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtPager size=13 maxlength=17></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Education</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtemail size=28 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtFax size=13 maxlength=17></td>
							<td ></td>
							<td ><Select name=txtEducation>
											<Option>
											<Option>None
											<Option>Grade School (0-8)
											<Option>High School (9-12)
											<Option>Attended College/Technical School
											<Option>Associate/Bachelor Degree
											<Option>Post-College Graduate Degree
											<Option>N/A (<5 yrs old)
											<Option>Unknown
										</Select></td>
						</tr>
					</table>
					<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset"></p>
					</Form>
					<%oConn.Close
					Set oConn = Nothing

	End If				%>


					</td>
			</tr>
		</table>
	</body>

</html>

