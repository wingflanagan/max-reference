<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


<SCRIPT LANGUAGE="JavaScript">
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

					<form  action="addNephPatient.asp?U=<%=Request.querystring("U")%>" method="post" name="frmAdd" ID="Form1">
						<input type="hidden" name="Action" value="Get Data" ID="Hidden1">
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
					<%end If%>

					<%If Request.Form("Action")="Get Data" and Len(Request.Form("txtHospitalNum"))>0 then

					Set objRS3 = conn_mind.Execute("SELECT * FROM vw_pat_addr_phone WHERE pat_no = 'U"&Request.Form("txtHospitalNum")&"' ")

					if objRS3.EOF then%>

						<p>Add a new nephrology patient</p>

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
							<td colspan="2"><Select name=txtType ID="Select13">
											<Option>Nephrology
											</Select>
										</td>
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
							<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=N ID="Text26">-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=NN ID="Text28">-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=NN ID="Text29">-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=NN ID="Text31">
							</td>
							<td ></td>
							<td >
							<input type=hidden name=txtSSN#  ID="Hidden10">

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
					<hr color="#191995" >
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr>
							<td  bgcolor="#dbdbdb" >Date of Referral</td>
							<td ><input type=text  name=txtRefDate onBlur="validate_date(this,'Referral Date')" maxlength=10 size=9 ID="Text33"></td>

							<td  bgcolor="#dbdbdb" >Patient Status</td>
							<td ><input type=text name=txtPatientStatus value="New Referral" size=12 ID="Text41"></td>
						</tr>
						<tr>
							<td  bgcolor="#dbdbdb" >Comments</td>
							<td colspan="3"><input type=text  name="txtReason"  size=70 ID="Text42"></td>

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

					<p>Add a new nephrology patient</p>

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
							<td colspan="2"><Select name=txtType ID="Select1">
											<Option>Nephrology
											</Select>
										</td>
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
							<input type=hidden name=txtSSN#  ID="Hidden4">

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
					<hr color="#191995" >
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td  bgcolor="#dbdbdb" >Date of Referral</td>
							<td ><input type=text  name=txtRefDate onBlur="validate_date(this,'Referral Date')" maxlength=10 size=9 ></td>

							<td  bgcolor="#dbdbdb" >Patient Status</td>
							<td ><input type=text name=txtPatientStatus value="New Referral" size=12 ID="Text6"></td>
						</tr>
						<tr>
							<td  bgcolor="#dbdbdb" >Comments</td>
							<td colspan="3"><input type=text  name="txtReason"  size=70 ></td>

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
							<%if objRS3("ph_type")="h  " then%>
							<td ><input type=text maxlength=23 name=txtHPhone size=11 value="<%=objRS3("area_cd")&"-"&Left(objRS3("phone"),3)&"-"&Right(objRS3("phone"),4) %>" ID="Text7"></td>
							<%else%>
							<td ><input type=text maxlength=23 name=txtHPhone size=11 ID="Text9"></td>
							<%end if%>
							<td ></td>
							<td ><Select name=txtRace ID="Select4">
											<Option <% If objRS3("Race")="X" Then Response.Write "Selected"%>>
											<Option <% If objRS3("Race")="C" Then Response.Write "Selected"%>>White
											<Option <% If objRS3("Race")="B" Then Response.Write "Selected"%>>Black or African American
											<Option <% If objRS3("Race")="A" Then Response.Write "Selected"%>>American Indian/Alaska Native
											<Option <% If objRS3("Race")="O" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS3("Race")="S" Then Response.Write "Selected"%>>Hispanic/Latino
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
							<%if objRS3("ph_type")="w  " then%>
							<td ><input type=text maxlength=23 name=txtWPhone size=11 value="<%=objRS3("area_cd")&"-"&Left(objRS3("phone"),3)&"-"&Right(objRS3("phone"),4) %>" ID="Text13"></td>
							<%else%>
							<td ><input type=text maxlength=23 name=txtWPhone size=11 ></td>
							<%end if%>
							<td ></td>
							<td ><Select name=txtEthni ID="Select2">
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
									value="<%=objRS3("State")%>" ></td>
							<td width="10%"><input type=text name=txtZip size=5 maxlength=5
									value=<%=objRS3("Zip")%> > -
											<input type=text name=txtZipExt size=3 maxlength=4
									 ></td>
							<td width="2%"></td>
							<td width="10%"><input type=text name=txtCellPhone size=11 maxlength=17
									 ID="Text17"></td>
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

					End If%>

					<%If Request.Form("Action")="Get Data" and Len(Request.Form("txtHospitalNum"))=0 then

					%>

					<p>Add a new nephrology patient</p>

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
											<Option>Nephrology
											</Select>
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
							<input type=hidden name=txtSSN#  ID="Hidden7">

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
					<hr color="#191995" >
					<table border="1" cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
							<td  bgcolor="#dbdbdb" >Date of Referral</td>
							<td ><input type=text  name=txtRefDate onBlur="validate_date(this,'Referral Date')" maxlength=10 size=9 ID="Text23"></td>

							<td  bgcolor="#dbdbdb" >Patient Status</td>
							<td ><input type=text name=txtPatientStatus value="New Referral" size=12 ID="Text24"></td>
						</tr>
						<tr>
							<td  bgcolor="#dbdbdb" >Comments</td>
							<td colspan="3"><input type=text  name="txtReason"  size=70 ID="Text25"></td>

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

