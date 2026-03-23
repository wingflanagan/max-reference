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

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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
					Dim conn_mind
					Dim race
					Dim objRS3
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Set objRS3 = conn_mind.Execute("SELECT * FROM vw_pat_addr_phone WHERE pat_no = 'U"&Replace(objRS("HospitalNum"),"-","")&"' ")


			If Len(Request.QueryString ("Referral"))>0 then		%>
			<tr>

				<td valign="top" width="597">
			<%else%>
			<tr>

				<td valign="top" width="597">
				<%End If%>
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">

<%If Request.Form("Action") = "Update" Then

					adCmdText = 1

					'Start building the SQL string to update PatientDemo table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " Race ='"&Cstr(Request.Form("txtRace")) & "' "
					strSQL = strSQL & ", Ethnicity = '" &Cstr(Request.Form("txtEthnicity")) & "' "
					strSQL = strSQL & ", PrimLanguage ='"&Cstr(Request.Form("txtPrimLanguage")) & "' "
					strSQL = strSQL & ", Citizenship ='"&Cstr(Request.Form("txtCitizenship")) & "' "
					strSQL = strSQL & ", YearEntrytoUS ='"&Cstr(Request.Form("txtYearEntrytoUS")) & "' "
					strSQL = strSQL & ", Education ='"&Cstr(Request.Form("txtEducation")) & "' "
					strSQL = strSQL & ", Working ='"&Cstr(Request.Form("txtWorking")) & "' "
					strSQL = strSQL & ", MaritalStatus ='"&Cstr(Request.Form("txtMaritalStatus")) & "' "
					strSQL = strSQL & ", EmploymentStatus ='"&Cstr(Request.Form("txtEmplStatus")) & "' "
					strSQL = strSQL & ", AcadProgress ='"&Cstr(Request.Form("txtAcadProgress")) & "' "
					strSQL = strSQL & ", AcadLevel ='"&Cstr(Request.Form("txtAcadLevel")) & "' "
					If Request.Form("chkInterpreter")=1 Then
					strSQL = strSQL & ", Interpreter = 1"
					Else
					strSQL = strSQL & ", Interpreter = 0"
					End If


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

					Set objRS = objCmd.Execute

			End If%>
			</table>
					<hr>
					<table><form action=socialWork.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString ("Referral")%> method=post name=frmDisplay >
					<input type=hidden name=Action value=Update >
						<tr><td><font face="Arial Black" color="purple">Race</td>
							<td><%
							If Not objRS3.EOF Then
							  race = Trim(objRS3("Race"))
							  If race = "C" Then race = "White"
							  If race = "B" Then race = "Black or African American"
							  If race = "A" Then race = "American Indian/Alaska Native"
							  If race = "O" Then race = "Asian"
							  If race = "F" Then race = "Asian Indian"
							  If race = "S" Then race = "Hispanic/Latino"
							  If race = "V" Then race = "Vietnamese"
							  If race = "W" Then race = "Laotian"
							  If race = "N" Then race = "Korean"
							  If race = "M" Then race = "Japanese"
							  If race = "T" Then race = "Puerto Rican"
							  If race = "K" Then race = "Filipino"
							  If race = "G" Then race = "Asian other"
							  If race = "I" Then race = "Chinese"
							  If race = "E" Then race = "Asian"
							  If race = "D" Then race = "Declined to Answer"
							  If race = "P" Then race = "Mexican, Mexican-American or Chicano"
							  If race = "Q" Then race = "Middle Eastern"
							  If race = "R" Then race = "Samoan, Native Hawaiian or Pacific Islander"
							  If race = "X" Then race = ""
							  If race = "Y" Then race = ""
							  Response.Write "<input type=hidden name=txtRace ID=Select9 value='" & race & "'><font color=red>" & race
							Else
							  %>
							  <Select name=txtRace ID="Select9">
											<Option <% If objRS("Race")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Race")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Race")="Black or African American" Then Response.Write "Selected"%>>Black or African American
											<Option <% If objRS("Race")="American Indian/Alaska Native" Then Response.Write "Selected"%>>American Indian/Alaska Native
											<Option <% If objRS("Race")="Asian" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS("Race")="Native Hawaiian or Other Pacific Islander" Then Response.Write "Selected"%>>Native Hawaiian or Other Pacific Islander
											<Option <% If objRS("Race")="Hispanic/Latino" Then Response.Write "Selected"%>>Hispanic/Latino
							  </Select>
							  <%
							End If%></td>
							<td><font color="purple">Ethnicity</td>
							<td><Select name=txtEthnicity >
											<Option <% If objRS("Ethnicity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Ethnicity")="African American" Then Response.Write "Selected"%>>African American
											<Option <% If objRS("Ethnicity")="African (Continental)" Then Response.Write "Selected"%>>African (Continental)
											<Option <% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "Selected"%>>Alaska Indian
											<Option <% If objRS("Ethnicity")="Aleutian" Then Response.Write "Selected"%>>Aleutian
											<Option <% If objRS("Ethnicity")="American Indian" Then Response.Write "Selected"%>>American Indian
											<Option <% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "Selected"%>>Arab or Middle Eastern
											<Option <% If objRS("Ethnicity")="Asian" Then Response.Write "Selected"%>>Asian
											<Option <% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "Selected"%>>Asian Indian/Indian Sub-Continent
											<Option <% If objRS("Ethnicity")="Chinese" Then Response.Write "Selected"%>>Chinese
											<Option <% If objRS("Ethnicity")="Cuban" Then Response.Write "Selected"%>>Cuban
											<Option <% If objRS("Ethnicity")="Eskimo" Then Response.Write "Selected"%>>Eskimo
											<Option <% If objRS("Ethnicity")="European Descent" Then Response.Write "Selected"%>>European Descent
											<Option <% If objRS("Ethnicity")="Filipino" Then Response.Write "Selected"%>>Filipino
											<Option <% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "Selected"%>>Guamanian or Chamorro
											<Option <% If objRS("Ethnicity")="Hispanic" Then Response.Write "Selected"%>>Hispanic
											<Option <% If objRS("Ethnicity")="Haitian" Then Response.Write "Selected"%>>Haitian
											<Option <% If objRS("Ethnicity")="Japanese" Then Response.Write "Selected"%>>Japanese
											<Option <% If objRS("Ethnicity")="Korean" Then Response.Write "Selected"%>>Korean
											<Option <% If objRS("Ethnicity")="Mexican" Then Response.Write "Selected"%>>Mexican
											<Option <% If objRS("Ethnicity")="Native Hawaiian" Then Response.Write "Selected"%>>Native Hawaiian
											<Option <% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "Selected"%>>North African (non-Black)
											<Option <% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "Selected"%>>Puerto Rican (Island)
											<Option <% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "Selected"%>>Puerto Rican (Mainland)
											<Option <% If objRS("Ethnicity")="Samoan" Then Response.Write "Selected"%>>Samoan
											<Option <% If objRS("Ethnicity")="Vietnamese" Then Response.Write "Selected"%>>Vietnamese
											<Option <% If objRS("Ethnicity")="West Indian" Then Response.Write "Selected"%>>West Indian
											<Option <% If objRS("Ethnicity")="White" Then Response.Write "Selected"%>>White
											<Option <% If objRS("Ethnicity")="Other" Then Response.Write "Selected"%>>Other
										</Select></td>
						</tr>
						<tr><td><font face="Arial Black" color="purple">Language</td>
							<td colspan="3"><input type=text name=txtPrimLanguage size=20 maxlength=50
									value="<%=objRS("PrimLanguage")%>"> <font color="Purple">Interpreter  needed?</font>
							<input type=checkbox name=chkInterpreter value=1
										<% If objRS("Interpreter")=True then Response.Write "Checked"%> ></td>


						</tr>
						<tr><td><font face="Arial Black" color="purple">Citizenship</td>
							<td colspan="3"><Select name=txtCitizenship ID="Select1">
											<Option <% If objRS("Citizenship")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Citizenship")="U.S. Citizen" Then Response.Write "Selected"%>>U.S. Citizen
											<Option <% If objRS("Citizenship")="Resident Alien" Then Response.Write "Selected"%>>Resident Alien
											<Option <% If objRS("Citizenship")="Non-Resident Alien" Then Response.Write "Selected"%> value="Non-Resident Alien">Non-Resident Alien
										</Select><font color="Purple">Year entered US:</font>
							<input type=text name=txtYearEntrytoUS size=5 maxlength=50
									value="<%=objRS("YearEntrytoUS")%>" ID="Text1"></td>

						</tr>
						<tr><td colspan="4"><font face="Arial Black" color="purple">Marital Status
							<Select name="txtMaritalStatus" ID="Select4">
											<Option <% If objRS("MaritalStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MaritalStatus")="Single" Then Response.Write "Selected"%>>Single
											<Option <% If objRS("MaritalStatus")="Married" Then Response.Write "Selected"%>>Married
											<Option <% If objRS("MaritalStatus")="Divorced" Then Response.Write "Selected"%>>Divorced
											<Option <% If objRS("MaritalStatus")="Separated" Then Response.Write "Selected"%>>Separated
											<Option <% If objRS("MaritalStatus")="Life Partner" Then Response.Write "Selected"%>>Life Partner
											<Option <% If objRS("MaritalStatus")="Widowed" Then Response.Write "Selected"%>>Widowed
											<Option <% If objRS("MaritalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
										</Select></td>

						</tr>

						<tr><td colspan="4"><font face="Arial Black" color="purple">Highest Education Level
							<Select name=txtEducation ID="Select2">
											<Option <% If objRS("Education")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Education")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("Education")="Grade School (0-8)" Then Response.Write "Selected"%>>Grade School (0-8)
											<Option <% If objRS("Education")="High School (9-12)" Then Response.Write "Selected"%>>High School (9-12)
											<Option <% If objRS("Education")="Attended College/Technical School" Then Response.Write "Selected"%>>Attended College/Technical School
											<Option <% If objRS("Education")="Associate/Bachelor Degree" Then Response.Write "Selected"%>>Associate/Bachelor Degree
											<Option <% If objRS("Education")="Post-College Graduate Degree" Then Response.Write "Selected"%>>Post-College Graduate Degree
											<Option <% If objRS("Education")="N/A (<5 yrs old)" Then Response.Write "Selected"%>>N/A (<5 yrs old)
											<Option <% If objRS("Education")="Unknown" Then Response.Write "Selected"%>>Unknown
										</Select></td>

						</tr>
						<tr><td colspan="4"><font face="Arial Black" color="purple">Working for Income?</font>
							<input type=radio name=txtWorking value=Yes <% If objRS("Working")="Yes" Then Response.Write "CHECKED"%> ID="Radio1">Yes
							<input type=radio name=txtWorking value=No <% If objRS("Working")="No" Then Response.Write "CHECKED"%> ID="Radio2">No
							<input type=radio name=txtWorking value=Unk <% If objRS("Working")="Unk" Then Response.Write "CHECKED"%> ID="Radio3">Unk
							<font color="Purple"><br>Employment status
							<Select name=txtEmplStatus ID="Select3">
											<Option <% If objRS("EmploymentStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EmploymentStatus")="Working Full Time" Then Response.Write "Selected"%>>Working Full Time
											<Option <% If objRS("EmploymentStatus")="Working Part Time by Choice" or objRS("EmploymentStatus")="Working Part Time due to Patient Choice" Then Response.Write "Selected"%>>Working Part Time due to Patient Choice
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disease" or objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" Then Response.Write "Selected"%>>Working Part Time due to Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Disability" Then Response.Write "Selected"%>>Working Part Time due to Disability
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Insurance Conflict" Then Response.Write "Selected"%>>Working Part Time due to Insurance Conflict
											<Option <% If objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" Then Response.Write "Selected"%>>Working Part Time due to Inability to Find Full Time Work
											<Option <% If objRS("EmploymentStatus")="Working Part Time Reason Unknown" Then Response.Write "Selected"%>>Working Part Time Reason Unknown
											<Option <% If objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" Then Response.Write "Selected"%>>Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" <% If objRS("EmploymentStatus")="Insurance Conflict" Then Response.Write "Selected"%>>Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS("EmploymentStatus")="Patient Choice - Homemaker" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" <% If objRS("EmploymentStatus")="Not Working due to Disease" or objRS("EmploymentStatus")="Demands of Treatment" Then Response.Write "Selected"%>>Not Working Demands of Treatment
											<Option <% If objRS("EmploymentStatus")="Not Working Unable to find Employment" or objRS("EmploymentStatus")="Inability to Find Work" Then Response.Write "Selected"%>>Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS("EmploymentStatus")="Not Working by Choice" or objRS("EmploymentStatus")="Patient Choice - Other" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS("EmploymentStatus")="Disability" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS("EmploymentStatus")="Retired" or objRS("EmploymentStatus")="Patient Choice - Retired" Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option <% If objRS("EmploymentStatus")="Not Applicable - Hospitalized" Then Response.Write "Selected"%>>Not Applicable - Hospitalized
											<Option <% If objRS("EmploymentStatus")="Unknown" or objRS("EmploymentStatus")="Not Working Reason Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						<%If objRS("PatientAge")<18 then%>
						<tr><td><font face="Arial Black" color="purple">Academic Progress</td>
							<td><Select name=txtAcadProgress >
											<Option <% If objRS("AcadProgress")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AcadProgress")="Whitin One Grade Level of Peers" Then Response.Write "Selected"%>>Whitin One Grade Level of Peers
											<Option <% If objRS("AcadProgress")="Delayed Grade Level" Then Response.Write "Selected"%>>Delayed Grade Level
											<Option <% If objRS("AcadProgress")="Special Education" Then Response.Write "Selected"%>>Special Education
											<Option <% If objRS("AcadProgress")="Not Applicable < 5 years old" Then Response.Write "Selected"%>>Not Applicable < 5 years old
											<Option <% If objRS("AcadProgress")="Status Unknown" Then Response.Write "Selected"%>>Status Unknown
											</select></td>
							<td><font color="Purple">Academic Activity Level</td>
							<td><Select name=txtAcadLevel >
											<Option <% If objRS("AcadLevel")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AcadLevel")="Full academic load" Then Response.Write "Selected"%>>Full academic load
											<Option <% If objRS("AcadLevel")="Reduced academic load" Then Response.Write "Selected"%>>Reduced academic load
											<Option <% If objRS("AcadLevel")="Unable to participate in academics due to disease or condition" Then Response.Write "Selected"%>>Unable to participate in academics due to disease or condition
											<Option <% If objRS("AcadLevel")="Not Applicable < 5 years old/ High School graduate" Then Response.Write "Selected"%>>Not Applicable < 5 years old/ High School graduate
											<Option <% If objRS("AcadLevel")="Status Unknown" Then Response.Write "Selected"%>>Status Unknown
											</select></td>
						</tr>
						<%End If%>


					</table>
					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
					<%end If%>
					</form>
					<hr>

			<%
' *******************************************************************************************************
' * Step1: Display the list of TERS of a selected Patient from scroll bar
' *******************************************************************************************************
	If Len(Request.QueryString("Message")) = 0 Then
			If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into TERS (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtTERSDate"))>0 Then
					strInsert = strInsert & ", TERSDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtTERSDate")) & "' "
					End If

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(Request.Form("cboEmployeeID")) & "' "
					End If

					If Len(Request.Form("txtPriorPsych1"))>0 Then
					strInsert = strInsert & ", PriorPsych1"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych1")) & "' "
					End If

					If Len(Request.Form("txtPriorPsych2"))>0 Then
					strInsert = strInsert & ", PriorPsych2"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych2"))& "' "
					End If

					If Len(Request.Form("txtSubsUse"))>0 Then
					strInsert = strInsert & ", SubsUse"
					strValues = strValues &", '"& Cstr(Request.Form("txtSubsUse")) & "' "
					End If

					If Len(Request.Form("txtCompliance"))>0 Then
					strInsert = strInsert & ", Compliance"
					strValues = strValues &", '"& Cstr(Request.Form("txtCompliance")) & "' "
					End If

					If Len(Request.Form("txtHealthBehav"))>0 Then
					strInsert = strInsert & ", HealthBehav"
					strValues = strValues &", '"& Cstr(Request.Form("txtHealthBehav")) & "' "
					End If

					If Len(Request.Form("txtFamQuality"))>0 Then
					strInsert = strInsert & ", FamQuality"
					strValues = strValues &", '"& Cstr(Request.Form("txtFamQuality")) & "' "
					End If

					If Len(Request.Form("txtHxCoping"))>0 Then
					strInsert = strInsert & ", HxCoping"
					strValues = strValues &", '"& Cstr(Request.Form("txtHxCoping")) & "' "
					End If

					If Len(Request.Form("txtCopingDisease"))>0 Then
					strInsert = strInsert & ", CopingDisease"
					strValues = strValues &", '"& Cstr(Request.Form("txtCopingDisease")) & "' "
					End If

					If Len(Request.Form("txtAffectQuality"))>0 Then
					strInsert = strInsert & ", AffectQuality"
					strValues = strValues &", '"& Cstr(Request.Form("txtAffectQuality")) & "' "
					End If

					If Len(Request.Form("txtMentalStatus"))>0 Then
					strInsert = strInsert & ", MentalStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtMentalStatus")) & "' "
					End If

					strInsert = strInsert & ", Score"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych1")*4+Request.Form("txtPriorPsych2")*4+Request.Form("txtSubsUse")*3+Request.Form("txtCompliance")*3+Request.Form("txtHealthBehav")*2.5+Request.Form("txtFamQuality")*2.5+Request.Form("txtHxCoping")*2.5+Request.Form("txtCopingDisease")*2.5+Request.Form("txtAffectQuality")*1.5+Request.Form("txtMentalStatus")*1) & "' "

					strInsert = strInsert & ", ShortScore"
					strValues = strValues &", '"& Cstr(Request.Form("txtSubsUse")*3+Request.Form("txtCompliance")*3+Request.Form("txtHealthBehav")*2.5+Request.Form("txtFamQuality")*2.5+Request.Form("txtHxCoping")*2.5+Request.Form("txtCopingDisease")*2.5+Request.Form("txtAffectQuality")*1.5+Request.Form("txtMentalStatus")*1) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				End If

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qTERS"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute	%>
					<font face="Arial Black">Transplant Evaluation Rating Scale TERS</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Prior psych hx Axis I</td>
						<td  bgcolor="#dbdbdb" align="center">Prior psych hx Axis II</td>
						<td  bgcolor="#dbdbdb" align="center">Subs Use/Abuse</td>
						<td  bgcolor="#dbdbdb" align="center">Compliance</td>
						<td  bgcolor="#dbdbdb" align="center">Health Behaviors</td>
						<td  bgcolor="#dbdbdb" align="center">Quality Fam/social support</td>
						<td  bgcolor="#dbdbdb" align="center">Prior hx of coping</td>
						<td  bgcolor="#dbdbdb" align="center">Coping w/disease/treatment</td>
						<td  bgcolor="#dbdbdb" align="center">Quality of affect</td>
						<td  bgcolor="#dbdbdb" align="center">Mental Status</td>
						<td  bgcolor="#dbdbdb" align="center">Short Score</td>
						<td  bgcolor="#dbdbdb" align="center">Score</td>
						</tr>

			<%If FullAccess  then
					%>


					<form action=socialWork.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<tr>
						<td width="13%" ><input type=text name=txtTERSDate size=8 value="<%=Date%>" onBlur="validate_date(this,'Date')" maxlength=10></td>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from Employees where Inactive=0 and EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

							%>
							<td width="15%" >
							<input type=hidden name=cboEmployeeID value="<%=objRS2("EmployeeID")%>" >
							<%=objRS2("EmployLName")&", "& objRS2("EmployFName")%>
							<%

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select></td>
						<td ><Select name="txtPriorPsych1" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtPriorPsych2" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtSubsUse" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtCompliance" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtHealthBehav" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtFamQuality" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtHxCoping" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtCopingDisease" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtAffectQuality" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtMentalStatus" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>

						<td colspan="2"width="9%" ><input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							</form></td>
					</tr>
				<%End If%>
						<%Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("TERSDate")%></td>

							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%if objRS1("PriorPsych1")=1 then response.write "Level 1"%>
									<%if objRS1("PriorPsych1")=2 then response.write "Level 2"%>
									<%if objRS1("PriorPsych1")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("PriorPsych2")=1 then response.write "Level 1"%>
									<%if objRS1("PriorPsych2")=2 then response.write "Level 2"%>
									<%if objRS1("PriorPsych2")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("SubsUse")=1 then response.write "Level 1"%>
									<%if objRS1("SubsUse")=2 then response.write "Level 2"%>
									<%if objRS1("SubsUse")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("Compliance")=1 then response.write "Level 1"%>
									<%if objRS1("Compliance")=2 then response.write "Level 2"%>
									<%if objRS1("Compliance")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("HealthBehav")=1 then response.write "Level 1"%>
									<%if objRS1("HealthBehav")=2 then response.write "Level 2"%>
									<%if objRS1("HealthBehav")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("FamQuality")=1 then response.write "Level 1"%>
									<%if objRS1("FamQuality")=2 then response.write "Level 2"%>
									<%if objRS1("FamQuality")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("HxCoping")=1 then response.write "Level 1"%>
									<%if objRS1("HxCoping")=2 then response.write "Level 2"%>
									<%if objRS1("HxCoping")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("CopingDisease")=1 then response.write "Level 1"%>
									<%if objRS1("CopingDisease")=2 then response.write "Level 2"%>
									<%if objRS1("CopingDisease")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("AffectQuality")=1 then response.write "Level 1"%>
									<%if objRS1("AffectQuality")=2 then response.write "Level 2"%>
									<%if objRS1("AffectQuality")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("MentalStatus")=1 then response.write "Level 1"%>
									<%if objRS1("MentalStatus")=2 then response.write "Level 2"%>
									<%if objRS1("MentalStatus")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%=objRS1("ShortSCore")%>&nbsp;</td>
							<td align="center"><%=objRS1("SCore")%>&nbsp;</td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing	%>


					</table>

			<form target="report" action="../reports/TERSForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Printable TERS Detail Form"></form>

			<%End If


					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing

						UserRS.Close
					Set UserRS=Nothing

						objRS3.Close
						Set objRS3 = Nothing

						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing
						conn_mind.Close
					Set conn_mind = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

