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
		if (emptyvalidation(txtAdmitDate,"The Admit Date is empty")==false) {txtAdmitDate.focus(); return false;};
		if (txtProgram.selectedIndex == 0) {alert('The Program is empty');txtProgram.focus(); return false;};
		if (cboUPIN.selectedIndex == 0) {alert('The Admit attending is empty');cboUPIN.focus(); return false;};

		if (txtReason.selectedIndex == 0) {alert('The Reason is empty'); txtReason.focus(); return false;};
		if (Action.value=="AddExisting")
			{
			if (cboPatientID.selectedIndex == 0) {alert('The Patient Name is empty'); cboPatientID.focus(); return false;}};
		if (Action.value=="AddNew")
			{
			if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
			if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
			if (txtType.selectedIndex == 0) {alert('The Patient Type is empty'); txtType.focus(); return false;};
			if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
			if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
			if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
			if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
			if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;}};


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

<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->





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
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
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
					Dim objRS4
					Dim objRS3
					Dim oConn
					%>

				<p>	Is this an established patient?
					<%Set oConn = Server.CreateObject("ADODB.connection")
						oConn.open Session("conn_max")%>
					<form onsubmit="return formvalidation(this)" action="lists.asp" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="AddExisting">

					<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Patient Name <font color="Red">*</font>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select* from qAlivePatients", oConn, 1, 3%>
							<select name=cboPatientID>
							<option></option>
							<%
							'Loop through the recordset adding each donor to the combo box
							Do While Not objRS4.EOF
							%>
							<option value="<%=objRS4("PatientID")%>" >
							<%=objRS4("LastName")%>, <%=objRS4("FirstName")%>, U#<%=objRS4("HospitalNum")%>, DOB <%=objRS4("DOB")%></option>
							<%
							objRS4.MoveNext
							Loop
							'Close and dereference database objects
								objRS4.Close
								Set objRS4 = Nothing
							%>
							</select></td>
							<td bgcolor="#dbdbdb"></td>
							<td bgcolor="#dbdbdb"></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="40%" bgcolor="#dbdbdb">Admit Date <font color="Red">*</font> <input type=text name=txtAdmitDate onBlur="validate_date(this,'Admit Date')" maxlength=10 size=15></td>
							<td width="35%" bgcolor="#dbdbdb">Program <font color="Red">*</font> <Select name=txtProgram>
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></td>
							<td width="25%" bgcolor="#dbdbdb"></td>
						</tr>

						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb">Reason Admitted <font color="Red">*</font>
							<Select name=txtReason>
											<Option value="">
											<Option value="Pre-transplant complication">Pre-transplant complication
											<Option value="Transplant">Transplant
											<Option value="Post-transplant complication">Post-transplant complication
											<Option value="Donor">Donor
											<Option value="Urology">Urology
											<Option value="General Surgery">General Surgery
											<Option value="Vascular Access">Vascular Access
											<Option value="Consult">Consult
											</Select>
							Admit Attending	<font color="Red">*</font>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
							<select name=cboUPIN>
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
							</select>
							</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">--Complete only if NOT Transplant or Donor--</td>

						</tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb">Indication
							<textarea rows=2 cols=50 name=txtIndication></textarea></td>

						</tr>
					</table>

					<p height=60><Input type="submit" name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset"></p>
					</Form>

					</p>
					<hr>
					<p>Add a new patient</p>
					<form onsubmit="return formvalidation(this)" action="lists.asp" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="AddNew">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Last Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Middle Name</td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=30 maxlength=50></td>
							<td width="2%"></td>
							<td colspan="2"><input type=text name=txtFName size=29 maxlength=50></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtMName size=16 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Patient Type <font color="Red">*</font></td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" colspan="2">AKA</td>
							<td width="2%"></td>
							<td bgcolor="#dbdbdb" width="19%">Maiden Name</td>
						</tr>
						<tr>
							<td ><Select name=txtType >
											<Option value="">
											<Option value="Tx Patient">Tx Patient
											<Option value="Outside Tx">Outside Tx
											<Option value="Donor">Donor
											<Option value="Other">Other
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
							<td width="38%">U<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=#>-<input type=text name=txtHospitalNum2 size=2 maxlength=2 value=##>-<input type=text name=txtHospitalNum3 maxlength=2 size=2 value=##>-<input type=text name=txtHospitalNum4 maxlength=2 size=2 value=##></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtSSN# size=14 maxlength=11></td>
							<td width="19%"><input type=text name=txtDOBNum size=13 maxlength=10></td>
							<td width="2%"></td>
							<td width="19%"><input type=radio name=txtGender
									value=F > F
											<input type=radio name=txtGender
									value=M > M
							</td>
						</tr>

					</table>
					<hr color="#191995" >
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="30%" bgcolor="#dbdbdb">Admit Date <font color="Red">*</font> <input type=text name=txtAdmitDate onBlur="validate_date(this,'Admit Date')" maxlength=10 size=10></td>
							<td width="40%" bgcolor="#dbdbdb">Program <font color="Red">*</font> <Select name=txtProgram>
											<Option value="">
											<Option value="Liver">Liver
											<Option value="Kidney/Pancreas">Kidney/Pancreas
											</Select></td>
							<td width="30%" bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb">Reason Admitted <font color="Red">*</font>
									<Select name=txtReason>
											<Option value="">
											<Option value="Pre-transplant complication">Pre-transplant complication
											<Option value="Transplant">Transplant
											<Option value="Post-transplant complication">Post-transplant complication
											<Option value="Donor">Donor
											<Option value="Urology">Urology
											<Option value="General Surgery">General Surgery
											<Option value="Vascular Access">Vascular Access
											<Option value="Consult">Consult
											</Select>
								Admit Attending	<font color="Red">*</font>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
									%>
								<select name=cboUPIN>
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
								</select>
								</td>

						</tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">--Complete only if NOT Transplant or Donor--</td>

						</tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">Indication
							<textarea rows=2 cols=50 name=txtIndication></textarea></td>
						</tr>
					</table>
					<hr color="#191995">
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">Permanent Address</td>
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
											<Option >Black or African American
											<Option>American Indian/Alaska Native
											<Option>Asian
											<Option>Native Hawaiian or Other Pacific Islander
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
							<td colspan="2"><input type=text name=txtCity size=28 maxlength=50></td>
							<td ></td>
							<td ><input type=text name=txtWPhone size=13 maxlength=17></td>
							<td ></td>
							<td ><Select name=txtEthni>
											<Option >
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
							<td width="14%" bgcolor="#dbdbdb">State</td>
							<td width="19%" bgcolor="#dbdbdb">Zip Code - Ext</td>
							<td width="2%"></td>
							<td width="17%" bgcolor="#dbdbdb">Cell Phone</td>
							<td width="2%"></td>
							<td width="26%" bgcolor="#dbdbdb">Citizenship</td>
						</tr>
						<tr>
							<td ><input type=text name=txtState size=10 maxlength=50></td>
							<td ><input type=text name=txtZip size=5 onBlur="checkNumeric(this,0,100000,'','','');" maxlength=5> -
											<input type=text name=txtZipExt size=5 onBlur="checkNumeric(this,0,10000,'','','');" maxlength=4></td>
							<td width="2%"></td>
							<td ><input type=text name=txtCellPhone size=13 maxlength=17></td>
							<td width="2%"></td>
							<td ><Select name=txtCitizenship>
											<Option>U.S. Citizen
											<Option>Resident Alien
											<Option value="Non-Resident Alien">Non-Resident Alien, Specify Country
											<Option>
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
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

