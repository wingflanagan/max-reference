<%Option Explicit%>
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0" ID="Table3">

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
		if (emptyvalidation(txtRefDate,"The Referral Date is empty")==false) {txtRefDate.focus(); return false;};
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
		if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
		if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
		if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		}
		}


<!-- Hide script from old browsers
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1920) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 19  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}

// End script hiding -->


	</SCRIPT>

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
					Dim objParm3
					Dim oRS1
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

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing



					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from max_adm.qLiverRecipients order by LastName, FirstName", oConn, 1, 3%>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr><form onsubmit="return formvalidation(this)" action="donorIntakeAddLiver.asp" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Add">
						<td width="30%">Date of referral<font color="Red">*</font>: <input type=text name=txtRefDate size=9 maxlength=10 onBlur="validate_date(this,'Referral Date')" ></td>
						<td width="35%">Date of initial screening: <input type=text name=txtDateScreening size=9 maxlength=10 onBlur="validate_date(this,'Screening Date')"></td>
						<td width="30%">Screening done by: <Select name="txtWhoScreening">
											<Option >
											<Option >Kay Zeiss
											<Option >Karisa Johnson
											</Select></td>
						
						</tr>
					</Table>
					<br>How did you learn about the UWMC Living Liver Donor Program?
					<br><input type=text name="txtFoundUWProgVia" size=80 >
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						    <td ><font face="Arial Black">Liver donation is to</font></td>
							<td colspan="2"><input type=checkbox name="txtDonorAgreeSCH" value=1 >SCH Recipient
						<input type=checkbox name="txtDonorAgreeDirected" value=1 > Specific individual
						   <input type=checkbox name="txtDonorAgreenonDirected" value=1 >Anyone in need</td>
						</tr>
						<tr>
							<td width="20%"></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="65%"><select name=cboRecipientID >
					<option></option>
					<option value="8082">Children's Recipient</option>
					<%
					'Loop through the recordset adding each recipient to the combo box
					Do While Not objRS3.EOF
					%>
					<option value="<%=objRS3("PatientID")%>">
					<%=objRS3("LastName")%>, <%=objRS3("FirstName")&" "&objRS3("MiddleName")%></option>
					<%
					objRS3.MoveNext
					Loop
					%>
					</select></td>
						</tr>

						<tr><td></td>
							<td colspan="2"><font color="Red"><b>Only enter if recipient not found in pick-list or Children's Recipient</b></font></td>

						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Recipient Name:</td>
							<td><input type=text name="txtChildRecName" size=30  maxlength=50 ID="Text4">
							Recipient Age:<input type=text name="txtChildRecAge" size=5  maxlength=5 ID="Text5"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<td><input type=text name="txtChildRecDiagnosis" size=60  maxlength=500 ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">ABO:<Select name=txtChildRecABO >
											<Option >
											<Option >O
											<Option >A
											<Option >B
											<Option >AB
									</Select></td>
						</tr>
						<tr>
						    <td></td>
						    <td colspan="2"><hr color="#191995"></td>
						</tr>
						<tr>
						    <td></td>
						    <td bgcolor="#dbdbdb">Relationship:</td>
						    <td><Select name=txtRelated >
											<Option >
							<Option >Parent
							<Option >Child
							<Option >Sibling
							<Option >Half Sibling
							<Option >Other blood relative
							<Option >Spouse/S.O.
							<Option >Non-blood relative
							<Option >Unrelated (friend/colleague)
							<Option >Non-directed
							<Option >Altruistic, directed
							<Option >Altruistic, non-directed
							</Select>
							Specify:<input type=text name=txtRelation size=21  maxlength=50 >
							</td>
						</tr>
						<tr><td></td>
						    <td bgcolor="#dbdbdb">Note:</td>
							<td ><input type=text name="txtRecipientNote" size=60 ></td>
						</tr>
					</table>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td width="20%"><p><font face="Arial Black">Donor Information</font></p></td>
							<td width="15%" ></td>
							<td ></td>
							<td ></td>
						</tr>
						
					</table>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" >

						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td  bgcolor="#dbdbdb" >First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtLName size=33 maxlength=50 ID="Text1"></td>
							<td ></td>
							<td ><input type=text name=txtFName size=22 maxlength=50 ID="Text2"></td>
							<td ></td>
							<td ><input type=text name=txtMName size=23 maxlength=50 ID="Text3"></td>
						</tr>
						<tr>
							<td width="24%" bgcolor="#dbdbdb" >Hospital Number<font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="20%" bgcolor="#dbdbdb" >Birth Date <font color="Red">*</font></td>
							<td width="2%" ></td>
							<td bgcolor="#dbdbdb" width="20%">Patient Type <font color="Red">*</font>: </td>
							<td width="2%" ></td>
							<td width="20%"  bgcolor="#dbdbdb" >Patient Status <font color="Red">*</font>: </td>
						</tr>
						<tr>
							<td >U<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=N >-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=NN >-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=NN >-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=NN ></td>
							<td ></td>
							<td ><input type=text name=txtDOBNum size=10  maxlength=10 onBlur="validate_date(this,'DOB Date')" ></td>
							<td ></td>
							<td ><Select name="txtType" >
											<Option value="Donor">Donor
											</Select></td>
							<td ></td>
							<td ><Select name=txtPatientStatus >
											<option>New Referral
											</select>
							</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Home Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Cell Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Work Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Email: </td>

						</tr>
						<tr>
							<td ><input type=text name=txtHPhone size=15  maxlength=17 ></td>
							<td ></td>
							<td ><input type=text name=txtCellPhone size=15 maxlength=17 ></td>
							<td ></td>
							<td ><input type=text name=txtWPhone size=15 maxlength=23 ></td>
							<td ></td>
							<td ><input type=text name=txtEmail size=23 maxlength=500 ></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Address: </td>

							<td ></td>
							<td bgcolor="#dbdbdb" >City: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >State/Zip: </td>

						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtAddress size=35  ></td>
							<td ></td>
							<td ><input type=text name=txtCity size=25 ></td>
							<td ></td>
							<td ><input type=text name=txtState size=10 ><input type=text name=txtZip size=5 ></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >SSN: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Preferred Language: </td>
							<td ></td>
							<td bgcolor="#dbdbdb">Gender<font color="Red">*</font>: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Other Gender/Preferred Pronoun: </td>

						</tr>
						<tr>
							<td ><input type=text name=txtSSN# size=10 ID="Text6"></td>
							
							<td ></td>
							<td ><input type=text name=txtPrimLanguage size=20 maxlength=50></td>
							<td ></td>
							<td><input type=radio name=txtGender value=F > Female
								<input type=radio name=txtGender value=M > Male</td>
							<td ></td>
							<td ><input type=text name=txtPreferredPronoun size=20 maxlength=50></td>	
						</tr>
						
						
						<tr>
							<td bgcolor="#dbdbdb" >Race: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Ethnicity: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="3">Other Origin: </td>

						</tr>
						<tr>
							<td ><Select name=txtRace >
											<Option >
											<Option >White
											<Option >Black or African American
											<Option >American Indian/Alaska Native
											<Option >Asian
											<Option >Native Hawaiian or Other Pacific Islander
											<Option >Hispanic/Latino
											</Select> </td>
							<td ></td>
							<td ><Select name=txtEthnicity ID="Select15">
											<Option>
											<Option>Afghani
											<Option >African American
											<Option >African (Continental)
											<Option >Alaska Indian
											<Option>Albanian
											<Option >Aleutian
											<Option >American Indian
											<Option >Arab or Middle Eastern
											<Option>Armenian
											<Option >Asian
											<Option >Asian Indian/Indian Sub-Continent
											<Option>Bangladeshi
											<Option>Bengali
											<Option>Bosnian
											<Option>Bulgarian
											<Option>Cambodian
											<Option>Chinese
											<Option>Costa Rican
											<Option>Croatian
											<Option >Cuban
											<Option >Eskimo
											<Option>Ethiopian
											<Option >European Descent
											<Option >Filipino
											<Option >Guamanian or Chamorro
											<Option >Haitian
											<Option >Hispanic
											<Option>Indian
											<Option>Indonesian
											<Option>Iraqi
											<Option>Israeli
											<Option >Japanese
											<Option >Korean
											<Option >Mexican
											<Option >Native Hawaiian
											<Option >North African (non-Black)
											<Option>Pakistani
											<Option>Persian
											<Option >Puerto Rican (Island)
											<Option >Puerto Rican (Mainland)
											<Option >Samoan
											<Option>Slovak
											<Option>South American
											<Option>Taiwanese
											<Option>Thai
											<Option>Ukrainian
											<Option >Vietnamese
											<Option>West Indian
											<Option>Other

										</Select> </td>
							<td ></td>
							<td colspan="3"><input type=text name=txtHomeCountry size=50 maxlength=50 > </td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Marital Status: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="3" >Employment Status: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Other Employment: </td>

						</tr>
						<tr>
							<td ><Select name="txtMaritalStatus" >
											<Option >
											<Option >Single
											<Option >Married
											<Option >Divorced
											<Option >Separated
											<Option >Life Partner
											<Option >Widowed
											<Option >Unknown
										</Select></td>
							<td ></td>
							<td colspan="3" ><Select name=txtEmplStatus >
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
											</Select> </td>
							<td ></td>
							<td ><input type=text name=txtEmployHx  size=23  ></td>

						</tr>
						</table>


            <%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>

				<table border="0" cellpadding="0" cellspacing="1"  width="80%" >
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">1. Does your work require lifting >10 lbs at a time: </td>
							<td ><input type=radio name=txtLiftingAtWork value="Yes" > Yes
								<input type=radio name=txtLiftingAtWork value="No" > No </td>
						</tr>
						<tr>		
							<td bgcolor="#dbdbdb" colspan="2" >2. Will you have time off (6-8 weeks) to recuperate: </td>
							<td  ><input type=radio name=txtTimeOffToDonate value="Yes" > Yes
								<input type=radio name=txtTimeOffToDonate value="No" > No </td>
						</tr>
						<tr>		
							<td bgcolor="#dbdbdb" colspan="2">3. Do you have health insurance: </td>
                            <td ><input type=radio name=txtHealthIns value="Yes" > Yes
								<input type=radio name=txtHealthIns value="No" > No
							Insurance co.: <input type=text name=txtHealthInsName  size=15 ></td>
						</tr>
						
								
						
						<tr>
							<td bgcolor="#dbdbdb" width="25%">4. Blood type:<Select name=txtABO >
											<Option >
											<Option >O
											<Option >A
											<Option >B
											<Option >AB
									</Select></td>

							<td bgcolor="#dbdbdb" width="25%">Blood type match:</td>
							<td width="50%"><input type=radio name=txtBloodTypeMatch value="Yes"  > Yes
								<input type=radio name=txtBloodTypeMatch value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">5. Height:</td>
							<td><input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 >ft.
							<input type=text name=txtInHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 >in.
							</td>

							<td bgcolor="#dbdbdb">Weight:<input type=text name=txtLbsWeightInterview maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 >lbs.

								</td>
						</tr>

						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you ever been told that you have high cholesterol?: </td>
							<td><input type=radio name=txtcholesterol value="Yes"  > Yes
								<input type=radio name=txtcholesterol value="No"  > No
							</td>
						</tr>
						
						
						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" > Yes
								<input type=radio name=txtPregnantDiabetes value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Have you ever been told you have pre-diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes"  > Yes
								<input type=radio name=txtDiabetes value="No"  > No
								<input type=text name=txtDiabetesDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Have you ever been told you have diabetes, or are you on treatment for diabetes? </td>
							<td><input type=radio name=txtDiabetesTreatmt value="Yes" > Yes
								<input type=radio name=txtDiabetesTreatmt value="No" > No
								<input type=text name=txtDiabetesTreatmtDetail  size=24 />
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you ever been told you have high blood pressure, or are you on treatment for high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes" > Yes
								<input type=radio name=txtPastHypertension value="No"  > No
							    <input type=text name=txtPastHypertensionDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" > Yes
								<input type=radio name=txtMalignancy value="No" > No
							If Yes what type<Select name=txtTypeMalignancy >
											<Option >
											<Option  >Breast
											<Option  >CNS Tumor
											<Option  >Genitourinary
											<Option  >Kidney
											<Option >Leukemia/Lymphoma
											<Option  >Liver
											<Option  >Lung
											<Option >Ovarian
											<Option >Pancreas
											<Option >Skin Melanoma
											<Option >Skin Non-Melanoma
											<Option >Thyroid
											<Option  >Tongue/Throat/Larynx
											<Option  >Other
											</Select>
											<br>detail: <input type=text name=txtWhenMalignancy  size=30  ></td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever undergone radiation or chemotherapy at any time in your life? </td>
							<td><input type=radio name=txtRadChemo value="Yes" >Yes
								<input type=radio name=txtRadChemo value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had lung disease (ie. emphysema, bronchitis)? </td>
							<td><input type=radio name=txtLungDisease value="Yes" > Yes
								<input type=radio name=txtLungDisease value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever had kidney disease, kidney stones, blood in your urine? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" > Yes
								<input type=radio name=txtKidneyStones value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever had autoimmune disease? </td>
							<td><input type=radio name=txtJointDisease value="Yes" > Yes
								<input type=radio name=txtJointDisease value="No" > No
								<input type=text name=txtJointDiseaseDetail size=24 >
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had any heart disease/coronary artery disease?</td>
							<td><input type=radio name=txtHeartDisease value="Yes" ID="Radio1"> Yes
								<input type=radio name=txtHeartDisease value="No" ID="Radio2"> No
							</td>
						</tr>
						
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes"> Yes
								<input type=radio name=txtStroke value="No" > No
							    <input type=text name=txtStrokeDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
				
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a blood clot (PE or DVT or other)? </td>
							<td><input type=radio name=txtBloodClot value="Yes" > Yes
								<input type=radio name=txtBloodClot value="No" > No
							    <input type=text name=txtBloodClotDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
				
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Do you have a bleeding disorder? </td>
							<td><input type=radio name=txtBleedingDisorder value="Yes" > Yes
								<input type=radio name=txtBleedingDisorder value="No" > No
							    <input type=text name=txtBleedingDisorderDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtHasHepatitis value="Yes" > Yes
								<input type=radio name=txtHasHepatitis value="No" > No
								<input type=text name=txtHasHepatitisDetail size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had  HIV? </td>
							<td><input type=radio name=txtHasHIV value="Yes" > Yes
								<input type=radio name=txtHasHIV value="No" > No
								<input type=text name=txtHasHIVDetail size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had any chronic infection? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" > Yes
								<input type=radio name=txtChronicInfect value="No" > No
								<input type=text name=txtChronicInfectDetail size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Have you ever had any liver disease? </td>
							<td><input type=radio name=txtLiverDisease value="Yes"  > Yes
								<input type=radio name=txtLiverDisease value="No"  > No
								<input type=text name=txtLiverDiseaseDetail size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Have you ever been jaundiced? </td>
							<td><input type=radio name=txtJaundice value="Yes" > Yes
								<input type=radio name=txtJaundice value="No"> No
								<input type=text name=txtJaundiceDetail size=24 >
							</td>
						</tr>
						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. Do you have chronic pain, or have you ever needed to use pain medications for a prolonged period of time? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" > Yes
								<input type=radio name=txtTakePainMeds value="No" > No
								<input type=text name=txtTakePainMedsDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. Do you have a history of or a current mental health diagnosis? </td>
							<td><input type=radio name=txtMentalHealthPb value="Yes"  > Yes
								<input type=radio name=txtMentalHealthPb value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. Have you ever been seen or evaluated by a psychiatrist? </td>
							<td>
							<textarea rows=2 cols=40 name="txtMentalHealthPbPsych" style="font:10pt Arial"></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. How many drinks of alcohol do you consume, on average, per week? </td>
							<td>
							<input type=text name=txtAlcoholDrinks  size=30 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Do you currently smoke cigarettes or cigars ? </td>
							<td><input type=radio name=txtSmoking value="Yes"  > Yes
								<input type=radio name=txtSmoking value="No" > No
								</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#cigarettes/cigars per day, on average:</td>
							<td><input type=text name=txtSmokingPerDay  size=37 >
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#years smoking:</td>
							<td><input type=text name=txtSmokingDetail  size=37 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Do you smoke, vape or otherwise use marijuana/THC products? </td>
							<td><input type=radio name=txtMarijuana value="Yes" > Yes
								<input type=radio name=txtMarijuana value="No"  > No
								<br>Currently using:<input type=text name=txtMarijuanaDetail  size=25 >
							</td>
						</tr>
						
						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. Do you actively use, or have a history of using, non-prescription or recreational drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" > Yes
								<input type=radio name=txtAlcoholDrugPb value="No" > No
							    <input type=text name=txtDrugPbDetail  size=24 >
							</td>
							
						</tr>
						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. Have you ever snorted or injected recreational drugs? </td>
							<td><input type=radio name=txtDrugInject value="Yes"  > Yes
								<input type=radio name=txtDrugInject value="No"  > No
								<input type=text name=txtDrugInjectDetail  size=24 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. Any other recreational drugs use information: </td>
							<td>
							<textarea rows=4 cols=40 name="txtDrugUsed" style="font:10pt Arial"></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. List any medications including vitamins and supplements (herbal and non-herbal): </td>
							<td><textarea rows=3 cols=40 name="txtMedications" style="font:10pt Arial"></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">35. Do you use, or have a history of using, oral contraceptive pills? </td>
							<td><input type=radio name=txtUsePills value="Yes" > Yes
								<input type=radio name=txtUsePills value="No" > No
								<br>Currently using:<input type=text name=txtUsePillsDetail  size=25 >
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">36. Have you ever had an operation or surgical procedure? </td>
							<td><textarea rows=3 cols=40 name="txtSurgeries" style="font:10pt Arial"></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">37. List any other medical problems: </td>
							<td><textarea rows=3 cols=40 name="txtSpecConsider" style="font:10pt Arial"></textarea>
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">38. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" > Yes
								<input type=radio name=txtBloodProducts value="No"  > No
							</td>
						</tr>
						<tr></tr>
						
						
						</tr>

					</Table>
					<hr color="#191995">

					<Table border=0 cellpadding="0" cellspacing="1"  width="100%" >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint>
											<Option >
											<Option >ASAP
											<Option >Not sure
											<Option  ><30 days
											<Option  >1-3 months
											</Select>
											</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" > Yes
								<input type=radio name=txtDoLocalTest value="No" > No
								</td>
						</tr>
						
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb"><input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox1">Informed patient of Donor Advocate role</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb"><input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox2">Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><textarea rows=3 cols=60 name=txtScreeningComments ></textarea></td>
						</tr>
						<tr></tr>
					</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing





		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

