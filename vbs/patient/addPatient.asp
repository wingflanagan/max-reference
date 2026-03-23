<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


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
			</head>
	<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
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
					Dim conn_mind
					Dim adInteger
					Dim adParamInput
					Dim hospNum,MRN
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function ProperWriting(str)
					if Len(str)>0 then
					ProperWriting = UCase(Left(str,1))&LCase(Right(str,Len(str)-1))
					else
					ProperWriting = str
					end if
					End Function


' *
' *******************************************************************************************************
' * Step2: Display the Add Patient data of a new patient
' *******************************************************************************************************
%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">



					<%Set oConn = Server.CreateObject("ADODB.connection")
						oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					%>

					<%If Len(Request.Form("Action"))=0 then%>

					<form  action="addPatient.asp?U=<%=Request.querystring("U")%>" method="post" name="frmDisplay" ID="Form1">
						<input type="hidden" name="Action" value="Get Data" ID="Hidden1">
						<input type="hidden" name="Type" value=<%=Request.querystring("Type")%> ID="Hidden4">
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td bgcolor="#dbdbdb">Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Middle Name</td>
						</tr>
						<tr>
							<td ></td>
							<td width="2%"></td>
							<td colspan="2"></td>
							<td width="2%"></td>
							<td width="19%"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Patient Type</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Maiden Name</td>
						</tr>
						<tr>
							<td></td>
							<td width="2%"></td>
							<td colspan="2"></td>
							<td width="2%"></td>
							<td width="19%" ></td>
						</tr>
						<tr>
							<td width="38%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Birth Date </td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td width="38%">U<input type=text name=txtHospitalNum size=10  maxlength=7 value=<%=Request.QueryString ("U")%> ></td>
							<td width="2%"></td>
							<td width="19%"></td>
							<td width="19%"></td>
							<td width="2%"></td>
							<td width="19%">	</td>
						</tr>

					</table>
					<hr color="#191995" >

					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Race</td>
						</tr>
						<tr>
							<td colspan="2"></td>
							<td ></td>
							<td ></td>
							<td ></td>
							<td >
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
							<td colspan="2"></td>
							<td ></td>
							<td ></td>
							<td ></td>
							<td >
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
							<td ></td>
							<td ></td>
							<td width="2%"></td>
							<td ></td>
							<td width="2%"></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Home Country</td>
						</tr>
						<tr>
							<td colspan="2"></td>
							<td></td>
							<td ></td>
							<td></td>
							<td></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Education</td>
						</tr>
						<tr>
							<td colspan="2"></td>
							<td ></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>

					</table>
					<p height=60><Input type="submit" name=btnSubmit value="Get Data" ID="Submit1">
								</p>
					</Form>
					<%end If

					If Request.Form("Action")="Get Data" and Len(Request.Form("txtHospitalNum"))>0 then

					Set objRS2 = conn_mind.Execute("SELECT i2.id " & _
					"FROM pat_id i1,pat_id i2 " & _
					"WHERE i1.id = 'U"&Request.Form("txtHospitalNum")&"' " & _
					"AND i1.ent_id = i2.ent_id " & _
					"AND i2.id_status = 'CURRENT' " & _
					"AND i2.id_domain = 'UWMC'")
					If Not objRS2.EOF Then
						hospNum = Mid(objRS2("id"),2,7)
					Else
						hospNum = Request.Form("txtHospitalNum")
					End If
					objRS2.Close
					Set objRS2 = Nothing

					Set objRS = oConn.Execute("select PatientID from PatientDemographic where Replace(HospitalNum,'-','') in ('"&hospNum&"','"&Request.Form("txtHospitalNum")&"')")
					If Not objRS.EOF Then
					    oConn.Execute("update PatientDemographic set KPLPatient = 1 where PatientID = "&objRS("PatientID"))
					    %>
				  		<script language=javascript>
				    	  top.location.href='<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=hospNum%>&page=vbs/patient/demographic.asp&ID=<%=objRS("PatientID")%>';
				  		</script>
				  		<%
					End If
					objRS.Close
					Set objRS = Nothing

					Set objRS2 = conn_mind.Execute("SELECT a.pat_no " & _
					"FROM pat_id i1,pat_id i2,pat_addr a " & _
					"WHERE i1.id = 'U"&hospNum&"' " & _
					"AND i1.ent_id = i2.ent_id " & _
					"AND i2.id_status = 'CURRENT' " & _
					"AND i2.id = a.pat_no " & _
					"ORDER BY a.upd_dttm desc")
					If Not objRS2.EOF Then MRN = objRS2("pat_no")
					objRS2.Close
					Set objRS2 = Nothing

					Set objRS3 = conn_mind.Execute("SELECT * FROM vw_pat_addr_phone WHERE pat_no = '"&MRN&"'")

					Set objRS4 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='h' and ph_subtype in ('PRN','ZTM','ZTN') and phone<>'0000000' ORDER BY ph_subtype")

					Set objRS5 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='w' and ph_subtype='PRN' and phone<>'0000000' ORDER BY ph_subtype")

					Set objRS6 = conn_mind.Execute("SELECT * FROM pat_phone WHERE pat_no='"&MRN&"' and ph_type='h' and ph_subtype in ('MOB','ZMB') and phone<>'0000000' ORDER BY ph_subtype")

					if objRS3.EOF then%>

						<p>Add a new patient</p>

					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table9">
					<form onsubmit="return formvalidation(this)" action="demographic.asp" method="post" name="frmUpdate" ID="Form4">
					<input type="hidden" name="Action" value="Add" ID="Hidden8">
					 <input type="hidden" name="ID" value=<%=Request.Form("ID")%> ID="Hidden9">


						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="2"><input  type="text" name=txtLName size=22 maxlength=50
									 ID="Text10"></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=22 maxlength=50
									 ID="Text11"></td>
							<td></td>
							<td><input type=text name=txtMName size=14 maxlength=50
									 ID="Text14"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Type <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Maiden Name</td>
						</tr>

						<tr>
						<%if Request.Form("Type")="LT" then %>
						    <td colspan="2"><Select name=txtType ID="Select19">
											<Option value="Liver Tumor">Liver Tumor
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Hepatology">Hepatology
											<Option value="NWH Hepatology">NWH Hepatology
											<Option>General Nephrology
											<Option value="Donor">Donor
											<Option value="Other">Other
											</Select>
											<br><input type=checkbox name=chkSpokane value=1>Seen in Spokane
										</td>
						<%else %>
							<td colspan="2"><Select name=txtType ID="Select13">
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Hepatology">Hepatology
											<Option value="Liver Tumor">Liver Tumor
											<Option value="NWH Hepatology">NWH Hepatology
											<Option>General Nephrology
											<Option value="Donor">Donor
											<Option value="Other">Other
											</Select>
											<br><input type=checkbox name=chkSpokane value=1>Seen in Spokane
										</td>
						 <%end if %>
							<td></td>
							<td colspan="2"><input type=text name=txtAKA size=22 maxlength=50
									 ID="Text21"></td>
							<td></td>
							<td ><input type=text name=txtMaidenName size=14 maxlength=50
									ID="Text22"></td>
						</tr>
						<tr>
							<td colspan="2" width="33%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Birth Date <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="25%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td colspan="2"> U
							<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=<%=Left(Request.Form("txtHospitalNum"),1)%> ID="Text6">-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=<%=Mid(Request.Form("txtHospitalNum"),2,2)%> ID="Text23">-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=<%=Mid(Request.Form("txtHospitalNum"),4,2)%> ID="Text24">-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=<%=Right(Request.Form("txtHospitalNum"),2)%> ID="Text25">
							</td>
							<td ></td>
							<td >
							<input type=text name=txtSSN#  size=10>

							</td>
							<td ><input type=text name=txtDOBNum  maxlength=10 size=10
									 ID="Text32"></td>
							<td></td>
							<td ><input type=radio name=txtGender
									value=F  ID="Radio4"> Female
											<input type=radio name=txtGender
									value=M ID="Radio11"> Male
							</td>
						</tr>

					</table>


					<hr color="#191995">
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Race</td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=2 cols=20 name=txtAddress ID="Textarea3"></textarea></td>
							<td ></td>

							<td ><input type=text maxlength=23 name=txtHPhone size=11 ID="Text43"></td>
							<td ></td>
							<td ><Select name=txtRace ID="Select14">
											<Option >
											<Option >White
											<Option >Black or African American
											<Option >American Indian/Alaska Native
											<Option >Asian
											<Option >Hispanic/Latino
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
							<td colspan="2"><input type=text name=txtCity size=21 maxlength=50
									 ID="Text44">
							</td>
							<td ></td>

							<td ><input type=text maxlength=23 name=txtWPhone size=11 ID="Text45"></td>
							<td ></td>
							<td ><Select name=txtEthni ID="Select15">
											<Option>
											<Option >African American
											<Option >African (Continental)
											<Option >Alaska Indian
											<Option >Aleutian
											<Option >American Indian
											<Option >Arab or Middle Eastern
											<Option >Asian Indian/Indian Sub-Continent
											<Option>Chinese
											<Option >Cuban
											<Option >Eskimo
											<Option >European Descent
											<Option >Filipino
											<Option >Guamanian or Chamorro
											<Option >Haitian
											<Option >Japanese
											<Option >Korean
											<Option >Mexican
											<Option >North African (non-Black)
											<Option >Puerto Rican (Island)
											<Option >Puerto Rican (Mainland)
											<Option >Samoan
											<Option >Vietnamese
											<Option>West Indian
											<Option>Other

										</Select>
							</td>
						</tr>
						<tr>
							<td width="8%" bgcolor="#dbdbdb">State</td>
							<td width="12%" bgcolor="#dbdbdb">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="10%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="66%" bgcolor="#dbdbdb">Language</td>
						</tr>
						<tr>
							<td width="10%"><input type=text name=txtState size=5 maxlength=2
									 ID="Text46"></td>
							<td width="10%"><input type=text name=txtZip size=5 maxlength=5
									 ID="Text47"> -
											<input type=text name=txtZipExt size=3 maxlength=4
									 ID="Text48"></td>
							<td width="2%"></td>
							<td width="10%"><input type=text name=txtCellPhone size=11 maxlength=17
									 ID="Text49"></td>
							<td width="2%"></td>
							<td width="66%"><input type=text name=txtPrimLanguage size=20 maxlength=50 ID="Text50"> Interpreter  needed?
										<input type=checkbox name=chkInterpreter value=1 ID="Checkbox2"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Citizenship</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtCountry size=21 maxlength=50 ID="Text51"></td>
							<td></td>
							<td ><input type=text name=txtAPhone size=11 maxlength=17 ID="Text52"></td>
							<td></td>
							<td><Select name=txtCitizenship ID="Select16">
												<Option>
												<Option>U.S. Citizen
											<Option>Non-U.S. Citizen/U.S. Resident
											<Option>Non-U.S. Citizen/Non-U.S. Resident

										</Select>
							<br>Traveled to U.S. for reason other than transplant, year entered US:<input type=text name=txtYearEntrytoUS size=5 maxlength=50 ID="Text53"></td>
							</td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtemail size=21 maxlength=50 ID="Text54"></td>
							<td ></td>
							<td ><input type=text name=txtFax size=11 maxlength=17 ID="Text55"></td>
							<td ></td>
							<td ><Select name=txtEducation ID="Select17">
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Working for income?</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Employment status</td>

						</tr>
						<tr>
							<td colspan="2"><input type=radio name=txtWorking value=Yes  ID="Radio12">Yes
							<input type=radio name=txtWorking value=No ID="Radio13">No
							<input type=radio name=txtWorking value=Unk ID="Radio14">Unk</td>


							<td></td>
							<td colspan="3"><Select name=txtEmplStatus ID="Select18">
											<Option >
											<Option >Working Full Time
											<Option >Working Part Time due to Patient Choice
											<Option >Working Part Time due to Demands of Treatment
											<Option >Working Part Time due to Disability
											<Option >Working Part Time due to Insurance Conflict
											<Option >Working Part Time due to Inability to Find Full Time Work
											<Option >Working Part Time Reason Unknown
											<Option >Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" >Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" >Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" >Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" >Not Working Demands of Treatment
											<Option >Inability to Find Work
											<Option value="Patient Choice - Other" >Not Working Patient Choice - Other
											<Option >Disability
											<Option >Patient Choice - Retired
											<Option >Not Applicable - Hospitalized
											<Option >Unknown
											</Select></td>

						</tr>
					</table>
					<p height=60><Input type="submit" name=btnSubmit value=Save ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1"></p>
					</Form>

					<%else%>

					<p>Add a new patient</p>

					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					<form onsubmit="return formvalidation(this)" action="demographic.asp" method="post" name="frmUpdate" ID="Form2">
					<input type="hidden" name="Action" value="Add" ID="Hidden2">
					 <input type="hidden" name="ID" value=<%=Request.Form("ID")%> ID="Hidden3">


						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="2"><input  type="text" name=txtLName size=22 maxlength=50
									value="<%=ProperWriting(objRS3("pat_lname"))%>" ID="Text1"></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=22 maxlength=50
									value="<%=ProperWriting(objRS3("pat_fname"))%>" ID="Text2"></td>
							<td></td>
							<td><input type=text name=txtMName size=14 maxlength=50
									value="<%=ProperWriting(objRS3("pat_mname"))%>" ID="Text3"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Type <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Maiden Name</td>
						</tr>
						<tr>
						<%if Request.Form("Type")="LT" then %>
						    <td colspan="2"><Select name=txtType ID="Select20">
											<Option value="Liver Tumor">Liver Tumor
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Hepatology">Hepatology
											<Option value="NWH Hepatology">NWH Hepatology
											<Option>General Nephrology
											<Option value="Donor">Donor
											<Option value="Other">Other
											</Select>
											<br><input type=checkbox name=chkSpokane value=1>Seen in Spokane
										</td>
						<%else %>
						    <td colspan="2"><Select name=txtType ID="Select1">
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Hepatology">Hepatology
											<Option value="Liver Tumor">Liver Tumor
											<Option value="NWH Hepatology">NWH Hepatology
											<Option>General Nephrology
											<Option value="Donor">Donor
											<Option value="Other">Other
											</Select>
											<br><input type=checkbox name=chkSpokane value=1>Seen in Spokane
										</td>
						<%end if %>

							<td></td>
							<td colspan="2"><input type=text name=txtAKA size=22 maxlength=50
									 ID="Text4"></td>
							<td></td>
							<td ><input type=text name=txtMaidenName size=14 maxlength=50
									ID="Text5"></td>
						</tr>
						<tr>
							<td colspan="2" width="33%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Birth Date <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="25%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td colspan="2"> U
							<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=<%=Left(Request.Form("txtHospitalNum"),1)%> >-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=<%=Mid(Request.Form("txtHospitalNum"),2,2)%> >-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=<%=Mid(Request.Form("txtHospitalNum"),4,2)%> >-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=<%=Right(Request.Form("txtHospitalNum"),2)%> >
							</td>
							<td ></td>
							<td >
							<input type=text name=txtSSN# value="<%=objRS3("soc_sec_no_dsp")%>" size=10 ID="Text56">

							</td>
							<td ><input type=text name=txtDOBNum  maxlength=10 size=10
									value="<%=objRS3("birth_dt")%>" ID="Text8"></td>
							<td></td>
							<td ><input type=radio name=txtGender
									value=F <% If objRS3("sex")="F" Then Response.Write "CHECKED"%> ID="Radio1"> Female
											<input type=radio name=txtGender
									value=M <% If objRS3("sex")="M" Then Response.Write "CHECKED"%> ID="Radio2"> Male
							</td>
						</tr>

					</table>


					<hr color="#191995">
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Race</td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=2 cols=20 name=txtAddress ID="Textarea1"><%=objRS3("addr_1")&" "&objRS3("addr_2")%></textarea></td>
							<td ></td>
							<%if  not objRS4.EOF then%>
							<td ><input  type=text name=txtHPhone size=11 maxlength=17
									value="<%=objRS4("area_cd")&"-"&Left(objRS4("phone"),3)&"-"&Right(objRS4("phone"),4) %>" ID="Text7"></td>
							<%Else%>
							<td ><input type=text name=txtHPhone size=11 maxlength=17 ></td>
							<%end if%>
							<td ></td>

							<td ><Select name=txtRace ID="Select4">

							  <Option <% If Trim(objRS3("Race"))="C" Then Response.Write "Selected"%>>White
							  <Option <% If Trim(objRS3("Race"))="B" Then Response.Write "Selected"%>>Black or African American
							  <Option <% If Trim(objRS3("Race"))="A" Then Response.Write "Selected"%>>American Indian/Alaska Native
							  <Option <% If Trim(objRS3("Race"))="O" Then Response.Write "Selected"%>>Asian
							  <Option <% If Trim(objRS3("Race"))="F" Then Response.Write "Selected"%>>Asian Indian
							  <Option <% If Trim(objRS3("Race"))="S" Then Response.Write "Selected"%>>Hispanic/Latino
							  <Option <% If Trim(objRS3("Race"))="V" Then Response.Write "Selected"%>>Vietnamese
							  <Option <% If Trim(objRS3("Race"))="N" Then Response.Write "Selected"%>>Korean
							  <Option <% If Trim(objRS3("Race"))="W" Then Response.Write "Selected"%>>Laotian
							  <Option <% If Trim(objRS3("Race"))="M" Then Response.Write "Selected"%>>Japanese
							  <Option <% If Trim(objRS3("Race"))="T" Then Response.Write "Selected"%>>Puerto Rican
							  <Option <% If Trim(objRS3("Race"))="K" Then Response.Write "Selected"%>>Filipino
							  <Option <% If Trim(objRS3("Race"))="G" Then Response.Write "Selected"%>>Asian other
							  <Option <% If Trim(objRS3("Race"))="I" Then Response.Write "Selected"%>>Chinese
							  <Option <% If Trim(objRS3("Race"))="E" Then Response.Write "Selected"%>>Asian
							  <Option <% If Trim(objRS3("Race"))="D" Then Response.Write "Selected"%>>Declined to Answer
							  <Option <% If Trim(objRS3("Race"))="P" Then Response.Write "Selected"%>>Mexican, Mexican-American or Chicano
							  <Option <% If Trim(objRS3("Race"))="Q" Then Response.Write "Selected"%>>Middle Eastern
							  <Option <% If Trim(objRS3("Race"))="R" Then Response.Write "Selected"%>>Samoan, Native Hawaiian or Pacific Islander
							  <Option <% If Trim(objRS3("Race"))="X" Then Response.Write "Selected"%>>
							  <Option <% If Trim(objRS3("Race"))="Y" Then Response.Write "Selected"%>>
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
							<td colspan="2"><input type=text name=txtCity size=21 maxlength=50
									value="<%=ProperWriting(objRS3("City"))%>" ID="Text12">
							</td>
							<td ></td>
							<%if not objRS5.EOF then%>
							<td ><input  type=text maxlength=23 name=txtWPhone size=11 value="<%=objRS5("area_cd")&"-"&Left(objRS5("phone"),3)&"-"&Right(objRS5("phone"),4) %>" ID="Text29">

							</td>
							<%else%>
							<td ><input type=text maxlength=23 name=txtWPhone size=11 ></td>
							<%end If%>
							<td ></td>
							<td ><Select name=txtEthni ID="Select2">
											<Option>
											<Option >African American
											<Option >African (Continental)
											<Option >Alaska Indian
											<Option >Aleutian
											<Option >American Indian
											<Option >Arab or Middle Eastern
											<Option >Asian
											<Option >Asian Indian/Indian Sub-Continent
											<Option>Chinese
											<Option >Cuban
											<Option >Eskimo
											<Option >European Descent
											<Option >Filipino
											<Option >Guamanian or Chamorro
											<Option >Haitian
											<Option >Hispanic
											<Option >Japanese
											<Option >Korean
											<Option >Mexican
											<Option >Native Hawaiian
											<Option >North African (non-Black)
											<Option >Puerto Rican (Island)
											<Option >Puerto Rican (Mainland)
											<Option >Samoan
											<Option >Vietnamese
											<Option>West Indian
											<Option >White
											<Option>Other

										</Select>
							</td>
						</tr>
						<tr>
							<td width="8%" bgcolor="#dbdbdb">State</td>
							<td width="12%" bgcolor="#dbdbdb">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="10%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="66%" bgcolor="#dbdbdb">Language</td>
						</tr>
						<tr>
							<td width="10%"><input type=text name=txtState size=5 maxlength=2
									value="<%=objRS3("State")%>" ></td>
							<td width="10%"><input type=text name=txtZip size=5 maxlength=5
									value=<%=objRS3("Zip")%> > -
											<input type=text name=txtZipExt size=3 maxlength=4
									 ></td>
							<td width="2%"></td>
							<%if not objRS6.EOF then%>
							<td width="10%"><input  type=text maxlength=17 name=txtCellPhone size=11 value="<%=objRS6("area_cd")&"-"&Left(objRS6("phone"),3)&"-"&Right(objRS6("phone"),4) %>" ID="Text9">
							</td>
							<%else%>
							<td width="10%"><input type=text name=txtCellPhone size=11 maxlength=17 ></td>
							<%end If%>
							<td width="2%"></td>
							<td width="66%"><input type=text name=txtPrimLanguage size=20 maxlength=50> Interpreter  needed?
										<input type=checkbox name=chkInterpreter value=1 ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Citizenship</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtCountry size=21 maxlength=50 ></td>
							<td></td>
							<td ><input type=text name=txtAPhone size=11 maxlength=17></td>
							<td></td>
							<td><Select name=txtCitizenship ID="Select3">
												<Option>
												<Option>U.S. Citizen
											<Option>Non-U.S. Citizen/U.S. Resident
											<Option>Non-U.S. Citizen/Non-U.S. Resident

										</Select>
							<br>Traveled to U.S. for reason other than transplant, year entered US:<input type=text name=txtYearEntrytoUS size=5 maxlength=50 ></td>
							</td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtemail size=21 maxlength=50 ></td>
							<td ></td>
							<td ><input type=text name=txtFax size=11 maxlength=17 ></td>
							<td ></td>
							<td ><Select name=txtEducation ID="Select5">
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Working for income?</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Employment status</td>

						</tr>
						<tr>
							<td colspan="2"><input type=radio name=txtWorking value=Yes  ID="Radio6">Yes
							<input type=radio name=txtWorking value=No ID="Radio7">No
							<input type=radio name=txtWorking value=Unk ID="Radio8">Unk</td>


							<td></td>
							<td colspan="3"><Select name=txtEmplStatus ID="Select8">
											<Option >
											<Option >Working Full Time
											<Option >Working Part Time due to Patient Choice
											<Option >Working Part Time due to Demands of Treatment
											<Option >Working Part Time due to Disability
											<Option >Working Part Time due to Insurance Conflict
											<Option >Working Part Time due to Inability to Find Full Time Work
											<Option >Working Part Time Reason Unknown
											<Option >Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" >Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS3("occupation")="Homemaker" or objRS3("occupation")="Housewife" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS3("occupation")="student" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" >Not Working Demands of Treatment
											<Option >Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS3("occupation")="unemployed" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS3("Occupation")="Disabled" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS3("Occupation")="Retired"  Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option >Not Applicable - Hospitalized
											<Option <% If objRS3("occupation")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>

						</tr>
					</table>
					<p height=60><Input type="submit" name=btnSubmit value=Save>
								<Input Type="reset" Value="Reset"></p>
					</Form>
					<%End If

					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS5.Close
					Set objRS5 = Nothing
					objRS6.Close
					Set objRS6 = Nothing

					End If%>

					<%If Request.Form("Action")="Get Data" and Len(Request.Form("txtHospitalNum"))=0 then

					%>

					<p>Add a new patient</p>

					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table5">
					<form onsubmit="return formvalidation(this)" action="demographic.asp" method="post" name="frmUpdate" ID="Form3">
					<input type="hidden" name="Action" value="Add" ID="Hidden5">
					 <input type="hidden" name="ID" value=<%=Request.Form("ID")%> ID="Hidden6">


						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="2"><input  type="text" name=txtLName size=22 maxlength=50
									></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=22 maxlength=50
									></td>
							<td></td>
							<td><input type=text name=txtMName size=14 maxlength=50
									></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Type <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Maiden Name</td>
						</tr>
						<tr>
							<td colspan="2"><Select name=txtType ID="Select6">
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Hepatology">Hepatology
											<Option value="Liver Tumor">Liver Tumor
											<Option value="NWH Hepatology">NWH Hepatology
											<Option>General Nephrology
											<Option value="Donor">Donor
											<Option value="Other">Other
											</Select>
											<br><input type=checkbox name=chkSpokane value=1>Seen in Spokane
										</td>
							<td></td>
							<td colspan="2"><input type=text name=txtAKA size=22 maxlength=50
									 ID="Text15"></td>
							<td></td>
							<td ><input type=text name=txtMaidenName size=14 maxlength=50
									ID="Text16"></td>
						</tr>
						<tr>
							<td colspan="2" width="33%" bgcolor="#dbdbdb">Hospital Number <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="19%" bgcolor="#dbdbdb">Soc.Sec.Number</td>
							<td width="19%" bgcolor="#dbdbdb">Birth Date <font color="Red">*</font></td>
							<td width="2%"></td>
							<td width="25%" bgcolor="#dbdbdb">Gender</td>
						</tr>
						<tr>
							<td colspan="2"> U
							<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=N ID="Text18">-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=NN ID="Text19">-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=NN ID="Text20">-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=NN >
							</td>
							<td ></td>
							<td >
							<input type=text name=txtSSN#  size=10 ID="Text57">

							</td>
							<td ><input type=text name=txtDOBNum  maxlength=10 size=10
									></td>
							<td></td>
							<td ><input type=radio name=txtGender
									value=F  ID="Radio3"> Female
											<input type=radio name=txtGender
									value=M > Male
							</td>
						</tr>

					</table>


					<hr color="#191995">
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Race</td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=2 cols=20 name=txtAddress ID="Textarea2"></textarea></td>
							<td ></td>

							<td ><input type=text maxlength=23 name=txtHPhone size=11 ID="Text27"></td>
							<td ></td>
							<td ><Select name=txtRace ID="Select7">
											<Option >
											<Option >White
											<Option >Black or African American
											<Option >American Indian/Alaska Native
											<Option >Asian
											<Option >Hispanic/Latino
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
							<td colspan="2"><input type=text name=txtCity size=21 maxlength=50
									>
							</td>
							<td ></td>

							<td ><input type=text maxlength=23 name=txtWPhone size=11 ID="Text30"></td>
							<td ></td>
							<td ><Select name=txtEthni ID="Select9">
											<Option>
											<Option >African American
											<Option >African (Continental)
											<Option >Alaska Indian
											<Option >Aleutian
											<Option >American Indian
											<Option >Arab or Middle Eastern
											<Option >Asian
											<Option >Asian Indian/Indian Sub-Continent
											<Option>Chinese
											<Option >Cuban
											<Option >Eskimo
											<Option >European Descent
											<Option >Filipino
											<Option >Guamanian or Chamorro
											<Option >Haitian
											<Option >Hispanic
											<Option >Japanese
											<Option >Korean
											<Option >Mexican
											<Option >Native Hawaiian
											<Option >North African (non-Black)
											<Option >Puerto Rican (Island)
											<Option >Puerto Rican (Mainland)
											<Option >Samoan
											<Option >Vietnamese
											<Option>West Indian
											<Option >White
											<Option>Other

										</Select>
							</td>
						</tr>
						<tr>
							<td width="8%" bgcolor="#dbdbdb">State</td>
							<td width="12%" bgcolor="#dbdbdb">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="10%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="66%" bgcolor="#dbdbdb">Language</td>
						</tr>
						<tr>
							<td width="10%"><input type=text name=txtState size=5 maxlength=2
									></td>
							<td width="10%"><input type=text name=txtZip size=5 maxlength=5
									> -
											<input type=text name=txtZipExt size=3 maxlength=4
									></td>
							<td width="2%"></td>
							<td width="10%"><input type=text name=txtCellPhone size=11 maxlength=17
									 ID="Text34"></td>
							<td width="2%"></td>
							<td width="66%"><input type=text name=txtPrimLanguage size=20 maxlength=50 ID="Text35"> Interpreter  needed?
										<input type=checkbox name=chkInterpreter value=1 ID="Checkbox1"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td></td>
							<td bgcolor="#dbdbdb">Alt.Contact Phone</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Citizenship</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtCountry size=21 maxlength=50 ID="Text36"></td>
							<td></td>
							<td ><input type=text name=txtAPhone size=11 maxlength=17 ID="Text37"></td>
							<td></td>
							<td><Select name=txtCitizenship ID="Select10">
												<Option>
												<Option>U.S. Citizen
											<Option>Non-U.S. Citizen/U.S. Resident
											<Option>Non-U.S. Citizen/Non-U.S. Resident

										</Select>
							<br>Traveled to U.S. for reason other than transplant, year entered US:<input type=text name=txtYearEntrytoUS size=5 maxlength=50 ID="Text38"></td>
							</td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="2">E-mail</td>
							<td></td>
							<td bgcolor="#dbdbdb" >Fax</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Highest Education Level</td>
						</tr>
						<tr>
							<td colspan="2"><input type=text name=txtemail size=21 maxlength=50 ID="Text39"></td>
							<td ></td>
							<td ><input type=text name=txtFax size=11 maxlength=17 ID="Text40"></td>
							<td ></td>
							<td ><Select name=txtEducation ID="Select11">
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
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Working for income?</td>
							<td width="2%"></td>
							<td colspan="3" bgcolor="#dbdbdb">Employment status</td>

						</tr>
						<tr>
							<td colspan="2"><input type=radio name=txtWorking value=Yes  ID="Radio5">Yes
							<input type=radio name=txtWorking value=No ID="Radio9">No
							<input type=radio name=txtWorking value=Unk ID="Radio10">Unk</td>


							<td></td>
							<td colspan="3"><Select name=txtEmplStatus ID="Select12">
											<Option >
											<Option >Working Full Time
											<Option >Working Part Time due to Patient Choice
											<Option >Working Part Time due to Demands of Treatment
											<Option >Working Part Time due to Disability
											<Option >Working Part Time due to Insurance Conflict
											<Option >Working Part Time due to Inability to Find Full Time Work
											<Option >Working Part Time Reason Unknown
											<Option >Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" >Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" >Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" >Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" >Not Working Demands of Treatment
											<Option >Inability to Find Work
											<Option value="Patient Choice - Other" >Not Working Patient Choice - Other
											<Option >Disability
											<Option >Patient Choice - Retired
											<Option >Not Applicable - Hospitalized
											<Option >Unknown
											</Select></td>

						</tr>
					</table>
					<p height=60><Input type="submit" name=btnSubmit value=Save ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1"></p>
					</Form>
					<%


					End If%>

					<%conn_mind.Close
					Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing

			%>


					</td>
			</tr>
		</table>
	</body>

</html>

