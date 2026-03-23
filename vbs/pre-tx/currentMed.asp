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
					Dim objRS3
					Dim objRS4
					Dim objRS5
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
					Dim myMail
					Dim PercentValue
					PercentValue = ""


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					Dim MRN
					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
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
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >

						<tr align="right">
						<td align="left" width="30%">
							<Font color="#191995"  size=3>
								<b>Age: <%=objRS2("PatientAge")%> years</b></Font></td>
							<td align="left" width="30%">
							<Font color="#191995"  size=3>
								<b>Race: <%=objRS2("Race")%></b></Font></td>
							<td align="left" width="40%">
							<Font color="#191995"  size=3>
								<b>Gender: <%=objRS2("Gender")%></b></Font></td>
							</tr>


					<%adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm3 = Server.CreateObject("ADODB.Parameter")
					Set objRS3 = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qProviders"
					objCmd3.CommandType = adCmdStoredProc

					objParm3.Name = "ID"
					objParm3.Type = adInteger
					objParm3.Direction = adParamInput
					objParm3.Value = Request.QueryString("ID")
					objCmd3.Parameters.Append objParm3

					Set objRS3 = objCmd3.Execute%>

					<tr align="right">
						<td  align="left">
							<Font color="#191995"  size=3>
								<b>Referring Physicians: </b></Font></td>
						<td colspan="2" align="left" width="30%">
							<Font color="#191995"  size=3>
								<b><%Do While Not objRS3.EOF
								If objRS3("Inactive")="False" Then Response.Write objRS3("FName")&" "&objRS3("LName")&", "&objRS3("Prefixe")&" ; "
								objRS3.MoveNext

								Loop%></b></Font></td>

					</tr>
					</table>
					<%
					objRS3.Close
					Set objRS3 = Nothing
					Set objParm3 = Nothing
					Set objCmd3 = Nothing	%>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")



' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If ( objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx" or objRS2("PatientType")="Liver Tumor") and objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
                    strSQL = strSQL & ", TypeMalignancyDetail  = '" &Cstr(newstr(Request.Form("txtTypeMalignancyDetail"))) & "'"

					strSQL = strSQL & ", MedUrgency = '"& Cstr(Request.Form("txtMedUrgency")) & "'"
					If Request.Form("txtBoneDisease") = 1 Then
					strSQL = strSQL & ", BoneDisease = 1 "
					Else
					strSQL = strSQL & ", BoneDisease = 0 "
					End If
					If Request.Form("txtPulmDisease") = 1 Then
					strSQL = strSQL & ", PulmDisease = 1 "
					Else
					strSQL = strSQL & ", PulmDisease = 0 "
					End If
					If Request.Form("txtCDVDisease") = 1 Then
					strSQL = strSQL & ", CDVDisease = 1 "
					Else
					strSQL = strSQL & ", CDVDisease = 0 "
					End If
					If Request.Form("txtRenalDisease") = 1 Then
					strSQL = strSQL & ", RenalDisease = 1 "
					Else
					strSQL = strSQL & ", RenalDisease = 0 "
					End If
					strSQL = strSQL & ", OtherComplication = '" &Cstr(newstr(Request.Form("txtOtherComplication"))) & "'"


					strSQL = strSQL & ", DialysisType = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "' "
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", COPD = '" &Cstr(Request.Form("txtCOPD")) & "'"
					strSQL = strSQL & ", PE6months = '" &Cstr(Request.Form("txtPE")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					strSQL = strSQL & ", Allergies = '" &Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"
					strSQL = strSQL & ", HxIllness = '" &Cstr(newstr(Request.Form("txtHxIllness"))) & "'"
					If Request.Form("txtHxIllness") <> Request.Form("oldHxIllness") Then
						strSQL = strSQL & ",HxIllnessUpdBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If
					strSQL = strSQL & ", Medications = '" &Cstr(newstr(Request.Form("txtMedications"))) & "'"
					If Request.Form("txtMedications") <> Request.Form("oldMedications") Then
						strSQL = strSQL & ",MedicationsUpdBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PrimDx = '" &Cstr(Request.Form("txtPrimDx")) & "'"
					strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", SecDx = '" &Cstr(Request.Form("txtSecDx")) & "'"
					strSQL = strSQL & ", SecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
                    If Request.Form("txtHCCIncidental") = 1 Then
					strSQL = strSQL & ", HCCIncidental = 1 "
					Else
					strSQL = strSQL & ", HCCIncidental = 0 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3




					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from PreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

								'Start building the SQL string
								strInsert = "Insert into PreTxLClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute
								'Close and dereference database objects
								Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing

					objRS.Requery
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="currentMed.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td width="20%"><font face="Arial Black">Diagnosis</font></td>
								<td width="35%" bgcolor="#dbdbdb">Patient Medical Urgency Status:</td>
								<td  width="45%"><Select name=txtMedUrgency >
											<Option <% If objRS("MedUrgency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedUrgency")="Status 1" Then Response.Write "Selected"%>>Status 1
											<Option <% If objRS("MedUrgency")="MELD/PELD" Then Response.Write "Selected"%>>MELD/PELD
											<Option <% If objRS("MedUrgency")="Temporarily Inactive" Then Response.Write "Selected"%>>Temporarily Inactive
											</Select></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Primary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PrimDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PrimDxSpecify")%>"></td>
						</tr>

						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Secondary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtSecDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("SecDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtSecDxSpecify maxlength=50 size=44 value="<%=objRS("SecDxSpecify")%>"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td colspan="2"><input type=text name="txtOtherDx" maxlength=50 size=44 value="<%=objRS("OtherLiverDx")%>">
									HCC incidental on explant<input type=checkbox name="txtHCCIncidental" value=1 <%if objRS("HCCIncidental") then Response.Write "CHECKED"%>>
									</td>
						</tr>
						<tr ><td >&nbsp;</td></tr>
						<tr valign=top>
									<td align="right" bgcolor="#dbdbdb" nowrap>Hx of Present Illness:</td>
									<td colspan="2"><textarea rows=15 cols=100 style="font:8pt Arial" name="txtHxIllness"><%=objRS("HxIllness")%></textarea>
									<input type=hidden name="oldHxIllness" value="<%=objRS("HxIllness")%>">
									<%If Len(objRS("HxIllnessUpdBy")) > 0 Then Response.Write "<br><font size=1>entered by: "&objRS("HxIllnessUpdBy")%>
									</td>
						</tr>
						</Table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><font face="Arial Black">Co-morbidities</font></td>
							<td  align="right"><input type=checkbox name="txtBoneDisease" value=1 <%if objRS("BoneDisease") then Response.Write "CHECKED"%>></td>
							<td  align="left">Bone Disease</td>
							<td align="right"><input type=checkbox name="txtPulmDisease" value=1 <%if objRS("PulmDisease") then Response.Write "CHECKED"%>></td>
							<td align="left">Pulmonary Disease</td>
							<td  align="right"><input type=checkbox name="txtCDVDisease" value=1 <%if objRS("CDVDisease") then Response.Write "CHECKED"%>></td>
							<td align="left">Cardiovascular Disease</td>
						</tr>
						<tr><td></td>
							<td  align="right"><input type=checkbox name="txtRenalDisease" value=1 <%if objRS("RenalDisease") then Response.Write "CHECKED"%>></td>
							<td  align="left">Renal Disease</td>
							<td bgcolor="#dbdbdb">Other:</td>
									<td colspan="3"><input type=text name=txtOtherComplication maxlength=50 size=44 value="<%=objRS("OtherComplication")%>"></td>
					</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Diabetes</font></td>
							<td ><Select name=txtDiabetes >
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
						</tr>
						<tr>	<td bgcolor="#dbdbdb"><font color="Purple">Dialysis</td>
								<td><Select name=txtDialysis ID="Select1">
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="CAVH: Continuous ArteriovenoHemofiltrationus" <% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "Selected"%>>CAVH
											<Option value="CV VH: Continuous Venous/Venous Hemofiltration"<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "Selected"%>>CV/VH
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb" width="40%"><font color="Purple">Peptic Ulcer Disease</td>
									<td width="60%"><Select name=txtUlcer ID="Select2">
											<Option <% If objRS("PepticUlcer")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PepticUlcer")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "Selected"%>>Yes, active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "Selected"%>>Yes, not active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" or objRS("PepticUlcer")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Angina/Coronary Artery Disease</td>
									<td><Select name=txtAngina ID="Select3">
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" or objRS("AnginaCAD")="Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>
						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Drug Treated Systemic Hypertension</td>
							<td width="55%"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%> ID="Radio3"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Symptomatic Cerebrovascular Disease</td>
							<td ><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio4"> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%> ID="Radio5"> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio6"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Symptomatic Peripheral Vascular Disease</td>
							<td ><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio9"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Drug Treated COPD</td>
							<td><input type=radio name=txtCOPD value="Yes" <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%> ID="Radio10"> Yes
								<input type=radio name=txtCOPD value="No" <% If objRS("COPD")="No" Then Response.Write "CHECKED"%> ID="Radio11"> No
								<input type=radio name=txtCOPD value="Unk" <% If objRS("COPD")="Unk" Then Response.Write "CHECKED"%> ID="Radio12"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Pulmonary Embolism</td>
							<td ><input type=radio name=txtPE value="Yes" <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%> ID="Radio16"> Yes
								<input type=radio name=txtPE value="No" <% If objRS("PE6months")="No" Then Response.Write "CHECKED"%> ID="Radio17"> No
								<input type=radio name=txtPE value="Unk" <% If objRS("PE6months")="Unk" Then Response.Write "CHECKED"%> ID="Radio18"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio42"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio49"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio50"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select11">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="MGUS/Myeloma" Then Response.Write "Selected"%>>MGUS/Myeloma
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							<br>Other Malignancy: <input type=text name=txtTypeMalignancyDetail maxlength=500 size=35 value="<%=objRS("TypeMalignancyDetail")%>" >				
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio22"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio23"> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%> ID="Radio24"> Unk</td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr></tr>
						<tr><td width="6%"></td>
							<td width="34%" bgcolor="#dbdbdb" align="right">If Yes, Abdominal Surgery Details <br /><font size="-1">(specify if procedure is open or lap.)</font>:</td>
							<td width="60%"><input type=text name=txtPrevAbdSurgDetail maxlength=500 size=44 value="<%=objRS("PrevAbdSurgDetail")%>" ID="Text1"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="83%" ><input type=text name=txtAllergies maxlength=500 size=64 value="<%=objRS("Allergies")%>" ID="Text2">
							<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a>
					</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text3"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Smoking History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio25"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio26"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio27"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text4"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td><br /></td></tr>
						<tr valign=top>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=10 cols=90 style="font:8pt Arial" name=txtOtherMed ID="Textarea1"  ><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
						<tr><td><br /></td></tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
						<tr valign=top>
							<td width="16%"  bgcolor="#dbdbdb">Medications:</td>
							<td width="84%" ><textarea rows=10 cols=90 style="font:8pt Arial" name=txtMedications ID="Textarea2"  ><%=objRS("Medications")%></textarea>
						    <input type=hidden name="oldMedications" value="<%=objRS("Medications")%>">
									<%If Len(objRS("MedicationsUpdBy")) > 0 Then Response.Write "<br><font size=1>entered by: "&objRS("MedicationsUpdBy")%></td>
						</tr>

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

					objRS.Close
					Set objRS = Nothing
					'Set objParm = Nothing
					'Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the Lab data of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			elseIf ( objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx" ) and objRS2("Organ")="Intestine" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
                    strSQL = strSQL & ", TypeMalignancyDetail  = '" &Cstr(newstr(Request.Form("txtTypeMalignancyDetail"))) & "'"

					If Request.Form("txtBoneDisease") = 1 Then
					strSQL = strSQL & ", BoneDisease = 1 "
					Else
					strSQL = strSQL & ", BoneDisease = 0 "
					End If
					If Request.Form("txtPulmDisease") = 1 Then
					strSQL = strSQL & ", PulmDisease = 1 "
					Else
					strSQL = strSQL & ", PulmDisease = 0 "
					End If
					If Request.Form("txtCDVDisease") = 1 Then
					strSQL = strSQL & ", CDVDisease = 1 "
					Else
					strSQL = strSQL & ", CDVDisease = 0 "
					End If
					If Request.Form("txtRenalDisease") = 1 Then
					strSQL = strSQL & ", RenalDisease = 1 "
					Else
					strSQL = strSQL & ", RenalDisease = 0 "
					End If
					strSQL = strSQL & ", OtherComplication = '" &Cstr(newstr(Request.Form("txtOtherComplication"))) & "'"


					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					strSQL = strSQL & ", Allergies = '" &Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.PreTxIntestineClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PrimDx = '" &Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", SecDx = '" &Cstr(newstr(Request.Form("txtSecDx"))) & "'"
					strSQL = strSQL & ", SecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
					strSQL = strSQL & ", VaricealBleed = '" &Cstr(Request.Form("txtVaricealBleed")) & "'"
					strSQL = strSQL & ", RecSepsis = '" &Cstr(Request.Form("txtRecSepsis")) & "'"
					strSQL = strSQL & ", fungalSepsis = '" &Cstr(Request.Form("txtfungalSepsis")) & "'"
					strSQL = strSQL & ", ElectrolyteLoss = '" &Cstr(Request.Form("txtElectrolyteLoss")) & "'"
					strSQL = strSQL & ", NoGITract = '" &Cstr(Request.Form("txtNoGITract")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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



					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from PreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

								'Start building the SQL string
								strInsert = "Insert into max_adm.PreTxIntestineClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute
								'Close and dereference database objects
								Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qIPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr>
							<td><form action="currentMed.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table17">
						<tr>	<td width="20%"></td>
								<td width="35%"></td>
								<td  width="45%"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Primary Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPrimDx ID="Select15">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Diagnosis")%>" <% If objRS("PrimDx") = objRS1("Diagnosis") Then Response.Write "Selected"%>>
							<%=objRS1("Diagnosis")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PrimDxSpecify")%>" ID="Text16"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Secondary Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtSecDx ID="Select16">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("IDxCode")&" - "& objRS1("IDx")%>" <% If objRS("SecDx")=objRS1("IDxCode")&" - "& objRS1("IDx") Then Response.Write "Selected"%>>
							<%=objRS1("IDxCode")&" - "& objRS1("IDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtSecDxSpecify maxlength=50 size=44 value="<%=objRS("SecDxSpecify")%>" ID="Text17"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td colspan="2"><input type=text name="txtOtherDx" maxlength=50 size=44 value="<%=objRS("OtherDx")%>" ID="Text18"></td>
						</tr>
						</Table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr>
							<td ><font face="Arial Black">Co-morbidities</font></td>
							<td  align="right"><input type=checkbox name="txtBoneDisease" value=1 <%if objRS("BoneDisease") then Response.Write "CHECKED"%> ID="Checkbox25"></td>
							<td  align="left">Bone Disease</td>
							<td align="right"><input type=checkbox name="txtPulmDisease" value=1 <%if objRS("PulmDisease") then Response.Write "CHECKED"%> ID="Checkbox26"></td>
							<td align="left">Pulmonary Disease</td>
							<td  align="right"><input type=checkbox name="txtCDVDisease" value=1 <%if objRS("CDVDisease") then Response.Write "CHECKED"%> ID="Checkbox27"></td>
							<td align="left">Cardiovascular Disease</td>
						</tr>
						<tr><td></td>
							<td  align="right"><input type=checkbox name="txtRenalDisease" value=1 <%if objRS("RenalDisease") then Response.Write "CHECKED"%> ID="Checkbox28"></td>
							<td  align="left">Renal Disease</td>
							<td bgcolor="#dbdbdb">Other:</td>
									<td colspan="3"><input type=text name=txtOtherComplication maxlength=50 size=44 value="<%=objRS("OtherComplication")%>" ID="Text19"></td>
					</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Diabetes</font></td>
							<td ><Select name=txtDiabetes ID="Select17">
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
						</tr>


						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table20">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Variceal bleeding within last 2 weeks</td>
							<td width="55%"><input type=radio name=txtVaricealBleed value="Yes" <% If objRS("VaricealBleed")="Yes" Then Response.Write "CHECKED"%> ID="Radio57"> Yes
								<input type=radio name=txtVaricealBleed value="No" <% If objRS("VaricealBleed")="No" Then Response.Write "CHECKED"%> ID="Radio58"> No
								<input type=radio name=txtVaricealBleed value="Unk" <% If objRS("VaricealBleed")="Unk" Then Response.Write "CHECKED"%> ID="Radio59"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Recurrent sepsis</td>
							<td ><input type=radio name=txtRecSepsis value="Yes" <% If objRS("RecSepsis")="Yes" Then Response.Write "CHECKED"%> ID="Radio60"> Yes
								<input type=radio name=txtRecSepsis value="No" <% If objRS("RecSepsis")="No" Then Response.Write "CHECKED"%> ID="Radio61"> No
								<input type=radio name=txtRecSepsis value="Unk" <% If objRS("RecSepsis")="Unk" Then Response.Write "CHECKED"%> ID="Radio62"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Fungal sepsis</td>
							<td ><input type=radio name=txtfungalSepsis value="Yes" <% If objRS("fungalSepsis")="Yes" Then Response.Write "CHECKED"%> ID="Radio63"> Yes
								<input type=radio name=txtfungalSepsis value="No" <% If objRS("fungalSepsis")="No" Then Response.Write "CHECKED"%> ID="Radio64"> No
								<input type=radio name=txtfungalSepsis value="Unk" <% If objRS("fungalSepsis")="Unk" Then Response.Write "CHECKED"%> ID="Radio65"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Unmanageable fluid-electrolyte losses</td>
							<td><input type=radio name=txtElectrolyteLoss value="Yes" <% If objRS("ElectrolyteLoss")="Yes" Then Response.Write "CHECKED"%> ID="Radio66"> Yes
								<input type=radio name=txtElectrolyteLoss value="No" <% If objRS("ElectrolyteLoss")="No" Then Response.Write "CHECKED"%> ID="Radio67"> No
								<input type=radio name=txtElectrolyteLoss value="Unk" <% If objRS("ElectrolyteLoss")="Unk" Then Response.Write "CHECKED"%> ID="Radio68"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Non-reconstructible GI tract</td>
							<td ><input type=radio name=txtNoGITract value="Yes" <% If objRS("NoGITract")="Yes" Then Response.Write "CHECKED"%> ID="Radio69"> Yes
								<input type=radio name=txtNoGITract value="No" <% If objRS("NoGITract")="No" Then Response.Write "CHECKED"%> ID="Radio70"> No
								<input type=radio name=txtNoGITract value="Unk" <% If objRS("NoGITract")="Unk" Then Response.Write "CHECKED"%> ID="Radio71"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio72"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio73"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio74"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select21">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="MGUS/Myeloma" Then Response.Write "Selected"%>>MGUS/Myeloma
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Hepatocellular Carcinoma" Then Response.Write "Selected"%>>Hepatocellular Carcinoma
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							<br>Other Malignancy: <input type=text name=txtTypeMalignancyDetail maxlength=500 size=35 value="<%=objRS("TypeMalignancyDetail")%>" >					
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio75"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio76"> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%> ID="Radio77"> Unk</td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table21">
						<tr></tr>
						<tr><td width="6%"></td>
							<td width="34%" bgcolor="#dbdbdb" align="right">If Yes, Abdominal Surgery Details <br /><font size="-1">(specify if procedure is open or lap.)</font>:</td>
							<td width="60%"><input type=text name=txtPrevAbdSurgDetail maxlength=500 size=44 value="<%=objRS("PrevAbdSurgDetail")%>" ID="Text20"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
						<tr></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="83%" ><input type=text name=txtAllergies maxlength=500 size=64 value="<%=objRS("Allergies")%>" ID="Text21">
							<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text22"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Smoking History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table23">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio78"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio79"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio80"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text23"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table24">
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=2 cols=55 name=txtOtherMed ID="Textarea3"><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
					</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table25">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End If%>
							</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step3: Display the Lab data of a selected K/P Recipient from scroll bar
' *******************************************************************************************************
			ElseIf (objRS2("PatientType")="Tx Patient" or objRS2("PatientType")="Outside Tx") and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedUrgency = '"& Cstr(Request.Form("txtMedUrgency")) & "'"

					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancyDetail  = '" &Cstr(newstr(Request.Form("txtTypeMalignancyDetail"))) & "'"

					If Request.Form("txtBoneDisease") = 1 Then
					strSQL = strSQL & ", BoneDisease = 1 "
					Else
					strSQL = strSQL & ", BoneDisease = 0 "
					End If
					If Request.Form("txtPulmDisease") = 1 Then
					strSQL = strSQL & ", PulmDisease = 1 "
					Else
					strSQL = strSQL & ", PulmDisease = 0 "
					End If
					If Request.Form("txtCDVDisease") = 1 Then
					strSQL = strSQL & ", CDVDisease = 1 "
					Else
					strSQL = strSQL & ", CDVDisease = 0 "
					End If
					strSQL = strSQL & ", OtherComplication = '" &Cstr(newstr(Request.Form("txtOtherComplication"))) & "'"

					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DialysisType = '" &Cstr(Request.Form("txtDialysis")) & "'"

					strSQL = strSQL & ", PepticUlcer = '" &Cstr(Request.Form("txtUlcer")) & "' "
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", COPD = '" &Cstr(Request.Form("txtCOPD")) & "'"
					strSQL = strSQL & ", PE6months = '" &Cstr(Request.Form("txtPE")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					strSQL = strSQL & ", Allergies = '" &Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", DrugHx = '" &Cstr(newstr(Request.Form("txtDrugHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					If Len(Request.Form("txtFirstDialysis"))>0 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Dialysis Initiated CMS Form','"&Request.Form("txtFirstDialysis")&"', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing


					    'Email Post KP team when patient goes on dialysis if post tx patient

					                    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				    	                objRS4.Open "Select KidneyType, ReferralID from Transplants where  PatientID =" & Request.QueryString("ID")&" and KidneyType is not NULL order by TxDate desc", oConn, 1, 3

						                If not objRS4.EOF then

					                    Set myMail=CreateObject("CDO.Message")
							            myMail.Subject="MAX: Kidney Transplant Dialysis "
							            myMail.From=Session("user_id")&"@u.washington.edu"
							            myMail.Cc=Session("user_id")&"@u.washington.edu"

							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							            'Name or IP of Remote SMTP Server
							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							            'Server port (typically 25)
							            myMail.Configuration.Fields.Item _
							            ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							            myMail.Configuration.Fields.Update

							            myMail.HTMLBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" started dialysis on "&Request.Form("txtFirstDialysis")&"<br>"

							            'find the post tx nurse to email to
							            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				    	                objRS3.Open "Select Email from qNurseEmail where  ReferralID =" &objRS4("ReferralID")&" and Status='Transplanted' ", oConn, 1, 3

							            If not objRS3.EOF then
            							    myMail.To=objRS3("Email")&"; chavilan@u.washington.edu; mpeccoud@uw.edu"
            							    myMail.Send
            							    
            							 Set objRS5 =  Server.CreateObject("ADODB.Recordset")
					                    objRS5.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3
            							'Start building the SQL string
					                        strInsert = "Insert into Communication (PatientID "
					                        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					                        'Add the value if present
					                        strInsert = strInsert & ", ComDate"
					                        strValues = strValues &", '"&Date() & "' "
                        					
					                        strInsert = strInsert & ", EmployeeID"
					                        strValues = strValues &", '"& Cstr(objRS5("EmployeeID")) & "' "
                        				
					                        strInsert = strInsert & ", Type"
					                        strValues = strValues &", 'Action' "
                        					
					                        strInsert = strInsert & ", Message"
					                        strValues = strValues &", 'Form 2728 received, emailed post NC about patient starting dialysis.' "
                        				

					                        'Create the command object
					                        Set objCmd1 = Server.CreateObject("ADODB.Command")

					                        'Set the command object properties
					                        Set objCmd1.ActiveConnection = oConn
					                        objCmd1.CommandText = strInsert &") "& strValues &")"
					                        objCmd1.CommandType = adCmdText

					                        'Execute the command
					                        objCmd1.Execute

					                        'Close and dereference database objects
					                        Set objCmd1 = Nothing 
            							     objRS5.Close
					                          Set objRS5 = Nothing  
            							    
							            End If

							            objRS3.Close
					                    Set objRS3 = Nothing

							            set myMail=nothing
							            
							            							            						            

							            End If
							            objRS4.Close
					                    Set objRS4 = Nothing



					End If



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", KPrimDx = '" &Cstr(Request.Form("txtKPrimDx")) & "'"
					strSQL = strSQL & ", KPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtKPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PPrimDx = '" &Cstr(Request.Form("txtPPrimDx")) & "'"
					strSQL = strSQL & ", PPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
					If Len(Request.Form("txtFirstDialysis"))>0 Then
						strSQL = strSQL & ", FirstDialysis = '"& Cstr(Request.Form("txtFirstDialysis"))&"'"
					End If
					strSQL = strSQL & ", DialysisCenter = '"& Cstr(newstr(Request.Form("txtDialysisCenter")))&"' "
					strSQL = strSQL & ", DialysisSchedule = '"& Cstr(newstr(Request.Form("txtDialysisSchedule")))&"' "
					strSQL = strSQL & ", DialysisComment = '"& Cstr(newstr(Request.Form("txtDialysisComment")))&"' "
					strSQL = strSQL & ", DialysisAccess = '"& Cstr(newstr(Request.Form("txtDialysisAccess")))&"' "
					strSQL = strSQL & ", DialysisAccessOther = '"& Cstr(newstr(Request.Form("txtDialysisAccessOther")))&"' "
					If Len(Request.Form("txtAgeOnset"))=0 Then
						strSQL = strSQL & ", AgeOnset = Null"
					Else
						strSQL = strSQL & ", AgeOnset = "& CLng(Request.Form("txtAgeOnset"))
					End If

					strSQL = strSQL & ", AgeOnsetST = '"& Cstr(Request.Form("txtAgeOnsetST"))& "'"

					If Len(Request.Form("txtInsulin"))=0 Then
						strSQL = strSQL & ", Insulin = Null"
					Else
						strSQL = strSQL & ", Insulin = "& CLng(Request.Form("txtInsulin"))
					End If
					strSQL = strSQL & ", InsulinST = '"& Cstr(Request.Form("txtInsulinST")) & "'"
					strSQL = strSQL & ", Pregnancies = '"& Cstr(Request.Form("txtPregnancies"))& "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from PreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into PreTxClinical (PatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

							'Start building the SQL string
								strInsert = "Insert into PreTxKPClinical (ReferralID) Values (" &CStr(Request.QueryString("Referral")) & ")"

								'Create the command object
								Set objCmd = Server.CreateObject("ADODB.Command")

								'Set the command object properties
								Set objCmd.ActiveConnection = oConn
								objCmd.CommandText = strInsert
								objCmd.CommandType = adCmdText

								'Execute the command
								objCmd.Execute
								'Close and dereference database objects
								Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing



					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="currentMed.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td width="38%"><font face="Arial Black">Diagnosis</font></td>
								<td width="24%" bgcolor="#dbdbdb">Patient Medical Urgency Status:</td>
								<td  width="38%"><Select name=txtMedUrgency >
											<Option <% If objRS("MedUrgency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedUrgency")="Active" Then Response.Write "Selected"%>>Active
											<Option <% If objRS("MedUrgency")="Active-Medically urgent" Then Response.Write "Selected"%>>Active-Medically urgent
											<Option <% If objRS("MedUrgency")="Active-Critical Status" Then Response.Write "Selected"%>>Active-Critical Status
											<Option <% If objRS("MedUrgency")="Temporarily Inactive" Then Response.Write "Selected"%>>Temporarily Inactive
											</Select></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Kidney Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from KDiagnosis order by KDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtKPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("KDxCode")&" - "& objRS1("KDx")%>" <% If objRS("KPrimDx")=objRS1("KDxCode")&" - "& objRS1("KDx") Then Response.Write "Selected"%>>
							<%=objRS1("KDxCode")&" - "& objRS1("KDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtKPrimDxSpecify maxlength=100 size=44 value="<%=objRS("KPrimDxSpecify")%>"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Pancreas Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from PDiagnosis order by PDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("PDxCode")&" - "& objRS1("PDx")%>" <% If objRS("PPrimDx")=objRS1("PDxCode")&" - "& objRS1("PDx") Then Response.Write "Selected"%>>
							<%=objRS1("PDxCode")&" - "& objRS1("PDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PPrimDxSpecify")%>"></td>
						</tr>

						</Table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><font face="Arial Black">Co-morbidities</font></td>
							<td  align="right"><input type=checkbox name="txtBoneDisease" value=1 <%if objRS("BoneDisease") then Response.Write "CHECKED"%>></td>
							<td  align="left">Bone Disease</td>
							<td align="right"><input type=checkbox name="txtPulmDisease" value=1 <%if objRS("PulmDisease") then Response.Write "CHECKED"%>></td>
							<td align="left">Pulmonary Disease</td>
							<td  align="right"><input type=checkbox name="txtCDVDisease" value=1 <%if objRS("CDVDisease") then Response.Write "CHECKED"%>></td>
							<td align="left">Cardiovascular Disease</td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Other:</td>
									<td colspan="5"><input type=text name=txtOtherComplication maxlength=50 size=44 value="<%=objRS("OtherComplication")%>"></td>
					</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font face="Arial Black"><font color="Purple">Diabetes</font></td>
							<td ><Select name=txtDiabetes >
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Age of diabetes onset</td>
							<td ><input type=text name=txtAgeOnset maxlength=3 onBlur="checkNumeric(this,0,200,'','','');" size=2 value="<%=objRS("AgeOnset")%>">yrs</td>
							<td bgcolor="#dbdbdb">ST=</td>
							<td ><Select name=txtAgeOnsetST >
											<Option <% If objRS("AgeOnsetST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AgeOnsetST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("AgeOnsetST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("AgeOnsetST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("AgeOnsetST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
					</tr>
					<tr></tr>
					<tr>	<td  bgcolor="#dbdbdb"><font color="Purple">Average daily insulin</td>
							<td ><input type=text name=txtInsulin maxlength=10 size=2 value="<%=objRS("Insulin")%>">units</td>
							<td bgcolor="#dbdbdb">ST=</td>
							<td ><Select name=txtInsulinST >
											<Option <% If objRS("InsulinST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("InsulinST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("InsulinST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("InsulinST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("InsulinST")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("InsulinST")="Sliding Scale" Then Response.Write "Selected"%>>Sliding Scale
											</Select></td>
							<td></td>
							<td></td>
					</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
							<td bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Dialysis</font></td>
							<td><Select name=txtDialysis >
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select>

							<br />Comment:<input type=text name=txtDialysisComment maxlength=1000 size=50 value="<%=objRS("DialysisComment")%>">
							</td>
							<td colspan="3" bgcolor="#dbdbdb"><font color="Purple">Date first dialyzed or re-initiated (per Medicare form #2728 or other document)</td>
							<td >
							<%If Len(objRS("FirstDialysis"))>0 then %>
							<%=objRS("FirstDialysis") %>
							<%else %>
							<input type=text name=txtFirstDialysis size=8 onBlur="validate_date(this,'First Dialyzed Date')" maxlength=10 value="<%=objRS("FirstDialysis")%>">
							<%end If %>
							</td>

					</tr>
					<tr></tr>
					<tr>
							<td  bgcolor="#dbdbdb">Center</td>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from DialysisCenters order by ShortName", Oconn, 1, 3
								%>
							<td ><select name=txtDialysisCenter>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("ShortName")%>" <% If objRS("DialysisCenter")=objRS1("ShortName") Then Response.Write "Selected"%>>
							<%=objRS1("ShortName")&" ("&objRS1("City")&", "&objRS1("State")&")"%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td bgcolor="#dbdbdb" colspan="2">Schedule
							<input type=text name=txtDialysisSchedule maxlength=50 size=10 value="<%=objRS("DialysisSchedule")%>"></td>
							<td bgcolor="#dbdbdb">Access</td>
							<td ><Select name=txtDialysisAccess >
											<Option <% If objRS("DialysisAccess")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisAccess")="Tunneled Catheter" Then Response.Write "Selected"%>>Tunneled Catheter
											<Option <% If objRS("DialysisAccess")="Hickman" Then Response.Write "Selected"%>>Hickman
											<Option <% If objRS("DialysisAccess")="L arm" Then Response.Write "Selected"%>>L arm
											<Option <% If objRS("DialysisAccess")="L arm fistula" Then Response.Write "Selected"%>>L arm fistula
											<Option <% If objRS("DialysisAccess")="L arm graft" Then Response.Write "Selected"%>>L arm graft
											<Option <% If objRS("DialysisAccess")="L fistula" Then Response.Write "Selected"%>>L fistula
											<Option <% If objRS("DialysisAccess")="L forearm" Then Response.Write "Selected"%>>L forearm
											<Option <% If objRS("DialysisAccess")="L forearm fistula" Then Response.Write "Selected"%>>L forearm fistula
											<Option <% If objRS("DialysisAccess")="L forearm graft" Then Response.Write "Selected"%>>L forearm graft
											<Option <% If objRS("DialysisAccess")="L upper arm" Then Response.Write "Selected"%>>L upper arm
											<Option <% If objRS("DialysisAccess")="L upper arm fistula" Then Response.Write "Selected"%>>L upper arm fistula
											<Option <% If objRS("DialysisAccess")="L upper arm graft" Then Response.Write "Selected"%>>L upper arm graft
											<Option <% If objRS("DialysisAccess")="R arm" Then Response.Write "Selected"%>>R arm
											<Option <% If objRS("DialysisAccess")="R arm fistula" Then Response.Write "Selected"%>>R arm fistula
											<Option <% If objRS("DialysisAccess")="R arm graft" Then Response.Write "Selected"%>>R arm graft
											<Option <% If objRS("DialysisAccess")="R fistula" Then Response.Write "Selected"%>>R fistula
											<Option <% If objRS("DialysisAccess")="R forearm" Then Response.Write "Selected"%>>R forearm
											<Option <% If objRS("DialysisAccess")="R forearm fistula" Then Response.Write "Selected"%>>R forearm fistula
											<Option <% If objRS("DialysisAccess")="R forearm graft" Then Response.Write "Selected"%>>R forearm graft
											<Option <% If objRS("DialysisAccess")="R upper arm" Then Response.Write "Selected"%>>R upper arm
											<Option <% If objRS("DialysisAccess")="R upper arm fistula" Then Response.Write "Selected"%>>R upper arm fistula
											<Option <% If objRS("DialysisAccess")="R upper arm graft" Then Response.Write "Selected"%>>R upper arm graft
											<Option <% If objRS("DialysisAccess")="PD cath" Then Response.Write "Selected"%>>PD cath
											</Select></td>
					</tr>
					<tr></tr>
					<tr>
					<%If FullAccess then%>
					<td colspan="2"><a href="updateDialysis.asp" target="_blank">Update Dialysis Centers</a></td>
					<td></td>
					<%Else%>
					<td colspan="3"></td>
					<%End If%>
					<td colspan="2" bgcolor="#dbdbdb">Other Access</td>
					<td><input type=text name=txtDialysisAccessOther maxlength=50 size=17 value="<%=objRS("DialysisAccessOther")%>"></td>
							</td>
					</tr>
					</table>
					<hr>

					<table>
					<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb" width="40%"><font color="Purple">Peptic Ulcer Disease</td>
									<td width="60%"><Select name=txtUlcer ID="Select4">
											<Option <% If objRS("PepticUlcer")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PepticUlcer")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "Selected"%>>Yes, active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "Selected"%>>Yes, not active within the last year
											<Option <% If objRS("PepticUlcer")="Yes, Drug Treated" or objRS("PepticUlcer")="Yes, Not Drug Treated" or objRS("PepticUlcer")="Yes, Treatment Unknown" or objRS("PepticUlcer")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Angina/Coronary Artery Disease</td>
									<td><Select name=txtAngina ID="Select5">
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" or objRS("AnginaCAD")="Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>
						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Drug Treated Systemic Hypertension</td>
							<td width="55%"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%> ID="Radio15"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Symptomatic Cerebrovascular Disease</td>
							<td ><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio21"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Symptomatic Peripheral Vascular Disease</td>
							<td ><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio28"> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%> ID="Radio29"> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio30"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Drug Treated COPD</td>
							<td><input type=radio name=txtCOPD value="Yes" <% If objRS("COPD")="Yes" Then Response.Write "CHECKED"%> ID="Radio31"> Yes
								<input type=radio name=txtCOPD value="No" <% If objRS("COPD")="No" Then Response.Write "CHECKED"%> ID="Radio32"> No
								<input type=radio name=txtCOPD value="Unk" <% If objRS("COPD")="Unk" Then Response.Write "CHECKED"%> ID="Radio33"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Pulmonary Embolism</td>
							<td ><input type=radio name=txtPE value="Yes" <% If objRS("PE6months")="Yes" Then Response.Write "CHECKED"%> ID="Radio37"> Yes
								<input type=radio name=txtPE value="No" <% If objRS("PE6months")="No" Then Response.Write "CHECKED"%> ID="Radio38"> No
								<input type=radio name=txtPE value="Unk" <% If objRS("PE6months")="Unk" Then Response.Write "CHECKED"%> ID="Radio39"> Unk</td>
						</tr>

						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio51"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio52"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio53"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select12">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="MGUS/Myeloma" Then Response.Write "Selected"%>>MGUS/Myeloma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							<br>Other Malignancy: <input type=text name=txtTypeMalignancyDetail maxlength=500 size=35 value="<%=objRS("TypeMalignancyDetail")%>" >					
						</td>

					</tr>
					<tr></tr>
					<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Pregnancies</td>
							<td ><Select name=txtPregnancies ID="Select6">
											<Option <% If objRS("Pregnancies")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Pregnancies")="No Pregnancy" Then Response.Write "Selected"%>>No Pregnancy
											<Option <% If objRS("Pregnancies")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("Pregnancies")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("Pregnancies")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("Pregnancies")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("Pregnancies")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("Pregnancies")="More than 5" Then Response.Write "Selected"%>>More than 5
											<Option <% If objRS("Pregnancies")="N/A: Male" Then Response.Write "Selected"%>>N/A: Male
											<Option <% If objRS("Pregnancies")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio43"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio44"> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%> ID="Radio45"> Unk</td>
						</tr>


						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr></tr>
						<tr><td width="6%"></td>
							<td width="34%" bgcolor="#dbdbdb" align="right">If Yes, Abdominal Surgery Details <br /><font size="-1">(specify if procedure is open or lap.)</font>:</td>
							<td width="60%"><input type=text name=txtPrevAbdSurgDetail maxlength=500 size=44 value="<%=objRS("PrevAbdSurgDetail")%>" ID="Text5"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="83%" ><input type=text name=txtAllergies maxlength=500 size=64 value="<%=objRS("Allergies")%>" ID="Text6">
							<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text7"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Illicit Drug History:</td>
							<td  ><input type=text name=txtDrugHx maxlength=200 size=64 value="<%=objRS("DrugHx")%>" ID="Text31"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Smoking History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio46"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio47"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio48"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text8"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=25 cols=50 name=txtOtherMed ><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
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

					objRS.Close
					Set objRS = Nothing



' *******************************************************************************************************
' * Step3: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then
				Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select DonorPatientID from DonorClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into DonorClinical (DonorPatientID, ReferralID) Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					oRS1.Close
					Set oRS1 = Nothing

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", HasInsurance = '" &Cstr(Request.Form("txtHasInsurance")) & "'"
					strSQL = strSQL & ", GestDiabetes = '"& Cstr(newstr(Request.Form("txtGestDiabetes"))) & "'"

					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"

					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					If Request.Form("txtTreatInsulin") = 1 Then
					strSQL = strSQL & ", TreatInsulin = 1 "
					Else
					strSQL = strSQL & ", TreatInsulin = 0 "
					End If
					If Request.Form("txtTreatOralHypogly") = 1 Then
					strSQL = strSQL & ", TreatOralHypogly = 1 "
					Else
					strSQL = strSQL & ", TreatOralHypogly = 0 "
					End If
					If Request.Form("txtTreatDiet") = 1 Then
					strSQL = strSQL & ", TreatDiet = 1 "
					Else
					strSQL = strSQL & ", TreatDiet = 0 "
					End If
					strSQL = strSQL & ", LiverBx = '" &Cstr(Request.Form("txtLiverBx")) & "'"
					strSQL = strSQL & ", MacroVesicularFat = '" &Cstr(Request.Form("txtMacroVesicularFat")) & "'"
					strSQL = strSQL & ", MicroVesicularFat = '" &Cstr(Request.Form("txtMicroVesicularFat")) & "'"
					strSQL = strSQL & ", KidneyBx = '" &Cstr(Request.Form("txtKidneyBx")) & "'"
					strSQL = strSQL & ", Glomerulos = '" &Cstr(Request.Form("txtGlomerulos")) & "'"
					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.20462262185)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					If Len(Request.Form("txtCmWaist"))=0 Then
						strSQL = strSQL & ", cmWaist = Null"
						strSQL = strSQL & ", WCPercentile = ''"
					Else

					                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							        objRS1.Open "Select Percentiles from max_adm.WCPercentile Where Age =" &objRS2("PatientAge")&" and Gender ='" &objRS2("Gender")&"' and Startcm <= '" &Request.Form("txtCmWaist")&"' and Endcm >= '" &Request.Form("txtCmWaist")&"' ", Oconn, 1, 3

                                    If not objRS1.EOF then
                                        strSQL = strSQL & ", WCPercentile = '"&Cstr(objRS1("Percentiles"))&"' "
                                    End If

					                objRS1.Close
					                Set objRS1 = Nothing



						strSQL = strSQL & ", cmWaist = "& CDbl(Request.Form("txtCmWaist"))
					End If

					If Len(Request.Form("txtBPSystolic"))=0 Then
						strSQL = strSQL & ", BPSystolic = Null"
					Else
						strSQL = strSQL & ", BPSystolic = "& CInt(Request.Form("txtBPSystolic"))
					End If
					If Len(Request.Form("txtBPDiastolic"))=0 Then
						strSQL = strSQL & ", BPDiastolic = Null"
					Else
						strSQL = strSQL & ", BPDiastolic = "& CInt(Request.Form("txtBPDiastolic"))
					End If
					strSQL = strSQL & ", Allergies = '"& Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", Surgeries = '"& Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", PsySocial = '"& Cstr(newstr(Request.Form("txtPsySocial"))) & "'"
					strSQL = strSQL & ", PastCancer = '"& Cstr(Request.Form("txtPastCancer")) & "'"
					strSQL = strSQL & ", PastCancerSpecify = '"& Cstr(newstr(Request.Form("txtPastCancerSpecify"))) & "'"
					strSQL = strSQL & ", CancerFreeYears = '"& Cstr(Request.Form("txtCancerFreeYears")) & "'"
                    strSQL = strSQL & ", AlcoholDrinks = '" &Cstr(newstr(Request.Form("txtAlcoholDrinks"))) & "'"

					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", PackSmoked = '" &Cstr(Request.Form("txtPackSmoked")) & "'"
					strSQL = strSQL & ", Abstinence = '" &Cstr(Request.Form("txtAbstinence")) & "'"
					strSQL = strSQL & ", Tobacco = '" &Cstr(Request.Form("txtTobacco")) & "'"
					strSQL = strSQL & ", PastHypertension = '" &Cstr(Request.Form("txtPastHypertension")) & "'"
					If Request.Form("txtControlDiet") = 1 Then
					strSQL = strSQL & ", ControlDiet = 1 "
					Else
					strSQL = strSQL & ", ControlDiet = 0 "
					End If
					If Request.Form("txtControlDiuretics") = 1 Then
					strSQL = strSQL & ", ControlDiuretics = 1 "
					Else
					strSQL = strSQL & ", ControlDiuretics = 0 "
					End If
					If Request.Form("txtControlMed") = 1 Then
					strSQL = strSQL & ", ControlMed = 1 "
					Else
					strSQL = strSQL & ", ControlMed = 0 "
					End If


					If Request.Form("txtFDiabetes") = 1 Then
					strSQL = strSQL & ", FDiabetes = 1 "
					Else
					strSQL = strSQL & ", FDiabetes = 0 "
					End If
					If Request.Form("txtMDiabetes") = 1 Then
					strSQL = strSQL & ", MDiabetes = 1 "
					Else
					strSQL = strSQL & ", MDiabetes = 0 "
					End If
					If Request.Form("txtODiabetes") = 1 Then
					strSQL = strSQL & ", ODiabetes = 1 "
					Else
					strSQL = strSQL & ", ODiabetes = 0 "
					End If

					If Request.Form("txtFCancer") = 1 Then
					strSQL = strSQL & ", FCancer = 1 "
					Else
					strSQL = strSQL & ", FCancer = 0 "
					End If
					If Request.Form("txtMCancer") = 1 Then
					strSQL = strSQL & ", MCancer = 1 "
					Else
					strSQL = strSQL & ", MCancer = 0 "
					End If
					If Request.Form("txtOCancer") = 1 Then
					strSQL = strSQL & ", OCancer = 1 "
					Else
					strSQL = strSQL & ", OCancer = 0 "
					End If

					If Request.Form("txtFHypertension") = 1 Then
					strSQL = strSQL & ", FHypertension = 1 "
					Else
					strSQL = strSQL & ", FHypertension = 0 "
					End If
					If Request.Form("txtMHypertension") = 1 Then
					strSQL = strSQL & ", MHypertension = 1 "
					Else
					strSQL = strSQL & ", MHypertension = 0 "
					End If
					If Request.Form("txtOHypertension") = 1 Then
					strSQL = strSQL & ", OHypertension = 1 "
					Else
					strSQL = strSQL & ", OHypertension = 0 "
					End If
					
					If Request.Form("txtFRenal") = 1 Then
					strSQL = strSQL & ", FRenal = 1 "
					Else
					strSQL = strSQL & ", FRenal = 0 "
					End If
					If Request.Form("txtMRenal") = 1 Then
					strSQL = strSQL & ", MRenal = 1 "
					Else
					strSQL = strSQL & ", MRenal = 0 "
					End If
					If Request.Form("txtORenal") = 1 Then
					strSQL = strSQL & ", ORenal = 1 "
					Else
					strSQL = strSQL & ", ORenal = 0 "
					End If
					
					
					If Request.Form("txtFLiver") = 1 Then
					strSQL = strSQL & ", FLiver = 1 "
					Else
					strSQL = strSQL & ", FLiver = 0 "
					End If
					If Request.Form("txtMLiver") = 1 Then
					strSQL = strSQL & ", MLiver = 1 "
					Else
					strSQL = strSQL & ", MLiver = 0 "
					End If
					If Request.Form("txtOLiver") = 1 Then
					strSQL = strSQL & ", OLiver = 1 "
					Else
					strSQL = strSQL & ", OLiver = 0 "
					End If
					
					
					If Request.Form("txtOArthritis") = 1 Then
					strSQL = strSQL & ", OArthritis = 1 "
					Else
					strSQL = strSQL & ", OArthritis = 0 "
					End If

					If Request.Form("txtFArthritis") = 1 Then
					strSQL = strSQL & ", FArthritis = 1 "
					Else
					strSQL = strSQL & ", FArthritis = 0 "
					End If
					If Request.Form("txtMArthritis") = 1 Then
					strSQL = strSQL & ", MArthritis = 1 "
					Else
					strSQL = strSQL & ", MArthritis = 0 "
					End If

					If Request.Form("txtFCardiac") = 1 Then
					strSQL = strSQL & ", FCardiac = 1 "
					Else
					strSQL = strSQL & ", FCardiac = 0 "
					End If
					If Request.Form("txtMCardiac") = 1 Then
					strSQL = strSQL & ", MCardiac = 1 "
					Else
					strSQL = strSQL & ", MCardiac = 0 "
					End If
					If Request.Form("txtOCardiac") = 1 Then
					strSQL = strSQL & ", OCardiac = 1 "
					Else
					strSQL = strSQL & ", OCardiac = 0 "
					End If

					If Request.Form("txtOAutoimmune") = 1 Then
					strSQL = strSQL & ", OAutoimmune = 1 "
					Else
					strSQL = strSQL & ", OAutoimmune = 0 "
					End If
					If Request.Form("txtFAutoimmune") = 1 Then
					strSQL = strSQL & ", FAutoimmune = 1 "
					Else
					strSQL = strSQL & ", FAutoimmune = 0 "
					End If
					If Request.Form("txtMAutoimmune") = 1 Then
					strSQL = strSQL & ", MAutoimmune = 1 "
					Else
					strSQL = strSQL & ", MAutoimmune = 0 "
					End If
					
					
					If Request.Form("txtOClotting") = 1 Then
					strSQL = strSQL & ", OClotting = 1 "
					Else
					strSQL = strSQL & ", OClotting = 0 "
					End If

					If Request.Form("txtFClotting") = 1 Then
					strSQL = strSQL & ", FClotting = 1 "
					Else
					strSQL = strSQL & ", FClotting = 0 "
					End If
					If Request.Form("txtMClotting") = 1 Then
					strSQL = strSQL & ", MClotting = 1 "
					Else
					strSQL = strSQL & ", MClotting = 0 "
					End If
					
					If Request.Form("txtOBleeding") = 1 Then
					strSQL = strSQL & ", OBleeding = 1 "
					Else
					strSQL = strSQL & ", OBleeding = 0 "
					End If
					If Request.Form("txtFBleeding") = 1 Then
					strSQL = strSQL & ", FBleeding = 1 "
					Else
					strSQL = strSQL & ", FBleeding = 0 "
					End If
					If Request.Form("txtMBleeding") = 1 Then
					strSQL = strSQL & ", MBleeding = 1 "
					Else
					strSQL = strSQL & ", MBleeding = 0 "
					End If
					strSQL = strSQL & ", FamMedHx = '" &Cstr(newstr(Request.Form("txtFamMedHx"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute


			%>
				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="currentMed.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Vital Signs</font></p></td>
							<td width="10%" bgcolor="#dbdbdb">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=6 size=5 value="<%=objRS("cmHeight")%>">cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>

							<td width="30%" >Waist <input type=text name=txtCmWaist maxlength=5 size=1 value="<%=objRS("cmWaist")%>" >cm.
							<%if len(objRS("WCPercentile"))>0 then response.write objRS("WCPercentile")&" perc." %>
							</td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<%if len(objRS("kgWeight"))>0 then %>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=Round(objRS("kgWeight"),2)%>" ID="Text25">kg.</td>
							<%else%>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 >kg.</td>

							<%End If %>
							<td></td>
							<td ><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td><%If objRS("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS("BMI"),1)
								End If%></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Blood Pressure:</td>
							<td colspan="3">
							Systolic<input type=text name=txtBPSystolic maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 value=<%=objRS("BPSystolic")%>>mmHg /
							Diastolic<input type=text name=txtBPDiastolic maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 value=<%=objRS("BPDiastolic")%>>mmHg
							</td>
						</tr>

					</table>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="65%">Functional Status <font size="-2" bgcolor="#dbdbdb"><i>(How does the patient perform activities of daily living?)</i></font>
						</td>
						<td width="35%"></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr ></tr>
						<tr>	<td colspan="2"><Select name=txtFunctionStatus >
											<Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
					</tr>
					<tr ></tr>
					<tr><td bgcolor="#dbdbdb" width="30%">Physical Capacity</td>
						<td width="70%"><Select name=txtPhyCapacity >
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						<tr ></tr>
					<tr>	<td width="34%" bgcolor="#dbdbdb" >Has the Donor Health Insurance?</td>
								<td><input type=radio name=txtHasInsurance value="Yes" <% If objRS("HasInsurance")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHasInsurance value="No" <% If objRS("HasInsurance")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtHasInsurance value="Unk" <% If objRS("HasInsurance")="Unk" Then Response.Write "CHECKED"%>> Unk
								</td>
						</tr>
					<tr></tr>
					<tr>

							<td bgcolor="#dbdbdb">Diabetes:</td>
							<td><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtDiabetes value="Unk" <% If objRS("Diabetes")="Unk" Then Response.Write "CHECKED"%>> Unk
								</td>

						</tr>
					<tr></tr>
						<tr>

							<td></td>
							<td>Treatment: Insulin<input type=checkbox name="txtTreatInsulin" value=1 <%if objRS("TreatInsulin") then Response.Write "CHECKED"%>>
									Oral Hypoglycemic Agent<input type=checkbox name="txtTreatOralHypogly" value=1 <%if objRS("TreatOralHypogly") then Response.Write "CHECKED"%>>
							           Diet<input type=checkbox name="txtTreatDiet" value=1 <%if objRS("TreatDiet") then Response.Write "CHECKED"%>></td>
						</tr>

					<tr></tr>
						<tr>

							<td></td>
							<td>Gestional Diabetes:<input type=text name="txtGestDiabetes" maxlength=250 size=40 value="<%=objRS("GestDiabetes")%>">
							</td>
						</tr>
					<%if objRS("Organ")="Liver" then%>
						<tr></tr>
					<tr>

							<td bgcolor="#dbdbdb">Liver Biopsy:</td>
							<td><input type=radio name=txtLiverBx value="Yes" <% If objRS("LiverBx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLiverBx value="No" <% If objRS("LiverBx")="No" Then Response.Write "CHECKED"%>> No
								</td>

						</tr>
						<tr>

							<td></td>
							<td>%Macro vesicular fat:<input type=text name="txtMacroVesicularFat" maxlength=50 size=14 value="<%=objRS("MacroVesicularFat")%>">%
							</td>
						</tr>
						<tr>

							<td></td>
							<td>%Micro vesicular fat:<input type=text name="txtMicroVesicularFat" maxlength=50 size=15 value="<%=objRS("MicroVesicularFat")%>">%
							</td>
						</tr>

					<%End If%>
					<%if objRS("Organ")="Kidney" then%>
						<tr></tr>
					<tr>

							<td bgcolor="#dbdbdb">Kidney Biopsy:</td>
							<td><input type=radio name=txtKidneyBx value="Yes" <% If objRS("KidneyBx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtKidneyBx value="No" <% If objRS("KidneyBx")="No" Then Response.Write "CHECKED"%>> No
								</td>

						</tr>
						<tr>

							<td></td>
							<td>Glomerulosclerosis<Select name=txtGlomerulos>
									<Option <% If objRS("Glomerulos")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Glomerulos")="0-5" Then Response.Write "Selected"%>>0-5
									<Option <% If objRS("Glomerulos")="6-10" Then Response.Write "Selected"%>>6-10
									<Option <% If objRS("Glomerulos")="11-15" Then Response.Write "Selected"%>>11-15
									<Option <% If objRS("Glomerulos")="16-20" Then Response.Write "Selected"%>>16-20
									<Option <% If objRS("Glomerulos")="20+" Then Response.Write "Selected"%>>20+
									<Option <% If objRS("Glomerulos")="Indeterminate" Then Response.Write "Selected"%>>Indeterminate
								</Select>
							</td>
						</tr>
					<%End If%>
						<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio54"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio55"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio56"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select13">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>
					</table>

				<hr>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Alcohol consumption per week:</td>
							<td ><input type=text name=txtAlcoholDrinks maxlength=200 size=44 value="<%=objRS("AlcoholDrinks")%>" ID="Text26"></td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr>
							<td width="17%" bgcolor="#dbdbdb">Smoking History:</td>
							<td width="83%"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio34"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio35"> No
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Check # pack years:</td>
							<td ><Select name=txtPackSmoked ID="Select7">
									<Option <% If objRS("PackSmoked")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PackSmoked")="0-10" Then Response.Write "Selected"%>>0-10
									<Option <% If objRS("PackSmoked")="11-20" Then Response.Write "Selected"%>>11-20
									<Option <% If objRS("PackSmoked")="21-30" Then Response.Write "Selected"%>>21-30
									<Option <% If objRS("PackSmoked")="31-40" Then Response.Write "Selected"%>>31-40
									<Option <% If objRS("PackSmoked")="41-50" Then Response.Write "Selected"%>>41-50
									<Option <% If objRS("PackSmoked")=">50" Then Response.Write "Selected"%>>>50
									<Option <% If objRS("PackSmoked")="Unknown pack years" Then Response.Write "Selected"%>>Unknown pack years
								</Select></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Duration of Abstinence:</td>
							<td ><Select name=txtAbstinence ID="Select8">
									<Option <% If objRS("Abstinence")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abstinence")="0-2 months" Then Response.Write "Selected"%>>0-2 months
									<Option <% If objRS("Abstinence")="3-12 months" Then Response.Write "Selected"%>>3-12 months
									<Option <% If objRS("Abstinence")="13-24 months" Then Response.Write "Selected"%>>13-24 months
									<Option <% If objRS("Abstinence")="25-36 months" Then Response.Write "Selected"%>>25-36 months
									<Option <% If objRS("Abstinence")="37-48 months" Then Response.Write "Selected"%>>37-48 months
									<Option <% If objRS("Abstinence")="49-60 months" Then Response.Write "Selected"%>>49-60 months
									<Option <% If objRS("Abstinence")=">60 months" Then Response.Write "Selected"%>>>60 months
									<Option <% If objRS("Abstinence")="Continues To Smoke" Then Response.Write "Selected"%>>Continues To Smoke
									<Option <% If objRS("Abstinence")="Unknown duration" Then Response.Write "Selected"%>>Unknown duration
								</Select></td>
						</tr>

						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text9"></td>
						</tr>
						<tr></tr>
						<tr>	<td></td>
								<td  bgcolor="#dbdbdb" >Other Tobacco Used:</td>
								<td ><input type=radio name=txtTobacco value="Yes" <% If objRS("Tobacco")="Yes" Then Response.Write "CHECKED"%> ID="Radio36">Yes
								<input type=radio name=txtTobacco value="No" <% If objRS("Tobacco")="No" Then Response.Write "CHECKED"%> ID="Radio40">No
								<input type=radio name=txtTobacco value="Unk" <% If objRS("Tobacco")="Unk" Then Response.Write "CHECKED"%> ID="Radio41">Unk
								</td>
						</tr>

						</table>
						<hr />
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr></tr>
						<tr>
							<td width="30%" bgcolor="#dbdbdb">Family Medical History:</td>
							<td width="70%"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="1"  width="100%" ID="Table14">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%"></td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Father's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Mother's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Other</td>
						</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Diabetes</td>
								<td align="center"><input type=checkbox name="txtFDiabetes" value=1 <%if objRS("FDiabetes") then Response.Write "CHECKED"%> ID="Checkbox1"></td>
								<td align="center"><input type=checkbox name="txtMDiabetes" value=1 <%if objRS("MDiabetes") then Response.Write "CHECKED"%> ID="Checkbox2"></td>
								<td align="center"><input type=checkbox name="txtODiabetes" value=1 <%if objRS("ODiabetes") then Response.Write "CHECKED"%> ID="Checkbox3"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cancer</td>
								<td align="center"><input type=checkbox name="txtFCancer" value=1 <%if objRS("FCancer") then Response.Write "CHECKED"%> ID="Checkbox4"></td>
								<td align="center"><input type=checkbox name="txtMCancer" value=1 <%if objRS("MCancer") then Response.Write "CHECKED"%> ID="Checkbox5"></td>
								<td align="center"><input type=checkbox name="txtOCancer" value=1 <%if objRS("OCancer") then Response.Write "CHECKED"%> ID="Checkbox6"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Hypertension</td>
								<td align="center"><input type=checkbox name="txtFHypertension" value=1 <%if objRS("FHypertension") then Response.Write "CHECKED"%> ID="Checkbox7"></td>
								<td align="center"><input type=checkbox name="txtMHypertension" value=1 <%if objRS("MHypertension") then Response.Write "CHECKED"%> ID="Checkbox8"></td>
								<td align="center"><input type=checkbox name="txtOHypertension" value=1 <%if objRS("OHypertension") then Response.Write "CHECKED"%> ID="Checkbox9"></td>
									</tr>
						
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Renal Disease</td>
								<td align="center"><input type=checkbox name="txtFRenal" value=1 <%if objRS("FRenal") then Response.Write "CHECKED"%> ID="Checkbox29"></td>
								<td align="center"><input type=checkbox name="txtMRenal" value=1 <%if objRS("MRenal") then Response.Write "CHECKED"%> ID="Checkbox30"></td>
								<td align="center"><input type=checkbox name="txtORenal" value=1 <%if objRS("ORenal") then Response.Write "CHECKED"%> ID="Checkbox31"></td>
									</tr>			
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Rheumatoid Arthritis</td>
								<td align="center"><input type=checkbox name="txtFArthritis" value=1 <%if objRS("FArthritis") then Response.Write "CHECKED"%> ID="Checkbox13"></td>
								<td align="center"><input type=checkbox name="txtMArthritis" value=1 <%if objRS("MArthritis") then Response.Write "CHECKED"%> ID="Checkbox14"></td>
								<td align="center"><input type=checkbox name="txtOArthritis" value=1 <%if objRS("OArthritis") then Response.Write "CHECKED"%> ID="Checkbox15"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cardiac Disease</td>
								<td align="center"><input type=checkbox name="txtFCardiac" value=1 <%if objRS("FCardiac") then Response.Write "CHECKED"%> ID="Checkbox16"></td>
								<td align="center"><input type=checkbox name="txtMCardiac" value=1 <%if objRS("MCardiac") then Response.Write "CHECKED"%> ID="Checkbox17"></td>
								<td align="center"><input type=checkbox name="txtOCardiac" value=1 <%if objRS("OCardiac") then Response.Write "CHECKED"%> ID="Checkbox18"></td>
								</tr>

						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Autoimmune Disease</td>
								<td align="center"><input type=checkbox name="txtFAutoimmune" value=1 <%if objRS("FAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox19"></td>
								<td align="center"><input type=checkbox name="txtMAutoimmune" value=1 <%if objRS("MAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox20"></td>
								<td align="center"><input type=checkbox name="txtOAutoimmune" value=1 <%if objRS("OAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox21"></td>
								</tr>
						<%if objRS("Organ")="Liver" then%>	
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Liver Disease</td>
								<td align="center"><input type=checkbox name="txtFLiver" value=1 <%if objRS("FLiver") then Response.Write "CHECKED"%> ID="Checkbox10"></td>
								<td align="center"><input type=checkbox name="txtMLiver" value=1 <%if objRS("MLiver") then Response.Write "CHECKED"%> ID="Checkbox11"></td>
								<td align="center"><input type=checkbox name="txtOLiver" value=1 <%if objRS("OLiver") then Response.Write "CHECKED"%> ID="Checkbox12"></td>
									</tr>	
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Bleeding Disorder</td>
								<td align="center"><input type=checkbox name="txtFBleeding" value=1 <%if objRS("FBleeding") then Response.Write "CHECKED"%> ID="Checkbox32"></td>
								<td align="center"><input type=checkbox name="txtMBleeding" value=1 <%if objRS("MBleeding") then Response.Write "CHECKED"%> ID="Checkbox33"></td>
								<td align="center"><input type=checkbox name="txtOBleeding" value=1 <%if objRS("OBleeding") then Response.Write "CHECKED"%> ID="Checkbox34"></td>
								</tr>		
                        <tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Clotting Disorder</td>
								<td align="center"><input type=checkbox name="txtFClotting" value=1 <%if objRS("FClotting") then Response.Write "CHECKED"%> ID="Checkbox35"></td>
								<td align="center"><input type=checkbox name="txtMClotting" value=1 <%if objRS("MClotting") then Response.Write "CHECKED"%> ID="Checkbox36"></td>
								<td align="center"><input type=checkbox name="txtOClotting" value=1 <%if objRS("OClotting") then Response.Write "CHECKED"%> ID="Checkbox37"></td>
						</tr>
						<%end if %>
						<tr></tr>
						<tr>	
						<td colspan="2" bgcolor="#dbdbdb" >Other Family Medical Hx:</td>	
						<td colspan="3"><textarea rows=3 cols=70 style="font:8pt Arial" name="txtFamMedHx"><%=objRS("FamMedHx")%></textarea></td>
						</tr>					
									
						</table>

                    <hr />
					<Table border=0 cellpadding="0" cellspacing="1"  width="100%" ID="Table15">
							<tr></tr>
						<tr>

							<td width="20%" bgcolor="#dbdbdb">Allergies:</td>
							<td width="80%"><input type=text name="txtAllergies" maxlength=250 size=60 value="<%=objRS("Allergies")%>" ID="Text10">
							<a href=<%=Session("max2Url")%>processMsc.aspx?page=allergy/allergy.jsp|personMRN=<%=MRN%>|hospCode=U target=mindscapeFrame>See Allergies</a>
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">Surgical History:</td>
							<td><input type=text name="txtSurgeries" maxlength=250 size=60 value="<%=objRS("Surgeries")%>" ID="Text11">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">Psychosocial History:</td>
							<td><input type=text name="txtPsySocial" maxlength=250 size=60 value="<%=objRS("PsySocial")%>" ID="Text12">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb">History of Cancer:</td>
							<td><Select name=txtPastCancer ID="Select9">
									<Option <% If objRS("PastCancer")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PastCancer")="No" Then Response.Write "Selected"%>>No
									<Option <% If objRS("PastCancer")="Skin - Squamous, Basal Cell" Then Response.Write "Selected"%>>Skin - Squamous, Basal Cell
									<Option <% If objRS("PastCancer")="Skin - Melanoma" Then Response.Write "Selected"%>>Skin - Melanoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Astrocytoma" Then Response.Write "Selected"%>>CNS Tumor - Astrocytoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Glioblastoma Multiforme" Then Response.Write "Selected"%>>CNS Tumor - Glioblastoma Multiforme
									<Option <% If objRS("PastCancer")="CNS Tumor - Medulloblastoma" Then Response.Write "Selected"%>>CNS Tumor - Medulloblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Neuroblastoma" Then Response.Write "Selected"%>>CNS Tumor - Neuroblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Angioblastoma" Then Response.Write "Selected"%>>CNS Tumor - Angioblastoma
									<Option <% If objRS("PastCancer")="CNS Tumor - Meningioma" Then Response.Write "Selected"%>>CNS Tumor - Meningioma
									<Option <% If objRS("PastCancer")="CNS Tumor - Other" Then Response.Write "Selected"%>>CNS Tumor - Other
									<Option <% If objRS("PastCancer")="Genitourinary - Bladder" Then Response.Write "Selected"%>>Genitourinary - Bladder
									<Option <% If objRS("PastCancer")="Genitourinary - Uterine Cervix" Then Response.Write "Selected"%>>Genitourinary - Uterine Cervix
									<Option <% If objRS("PastCancer")="Genitourinary - Uterine Body Endometrial" Then Response.Write "Selected"%>>Genitourinary - Uterine Body Endometrial
									<Option <% If objRS("PastCancer")="Genitourinary - Unterine Body Choriocarcinoma" Then Response.Write "Selected"%>>Genitourinary - Unterine Body Choriocarcinoma
									<Option <% If objRS("PastCancer")="Genitourinary - Vulva" Then Response.Write "Selected"%>>Genitourinary - Vulva
									<Option <% If objRS("PastCancer")="Genitourinary - Ovarian" Then Response.Write "Selected"%>>Genitourinary - Ovarian
									<Option <% If objRS("PastCancer")="Genitourinary - Penis, Testicular" Then Response.Write "Selected"%>>Genitourinary - Penis, Testicular
									<Option <% If objRS("PastCancer")="Genitourinary - Prostate" Then Response.Write "Selected"%>>Genitourinary - Prostate
									<Option <% If objRS("PastCancer")="Genitourinary - Kidney" Then Response.Write "Selected"%>>Genitourinary - Kidney
									<Option <% If objRS("PastCancer")="Genitourinary - Unknown" Then Response.Write "Selected"%>>Genitourinary - Unknown
									<Option <% If objRS("PastCancer")="Gastrointestinal - Esophageal" Then Response.Write "Selected"%>>Gastrointestinal - Esophageal
									<Option <% If objRS("PastCancer")="Gastrointestinal - Stomach" Then Response.Write "Selected"%>>Gastrointestinal - Stomach
									<Option <% If objRS("PastCancer")="Gastrointestinal - Samll Intestine" Then Response.Write "Selected"%>>Gastrointestinal - Samll Intestine
									<Option <% If objRS("PastCancer")="Gastrointestinal - Colo-Rectal" Then Response.Write "Selected"%>>Gastrointestinal - Colo-Rectal
									<Option <% If objRS("PastCancer")="Gastrointestinal - Liver & Biliary Tract" Then Response.Write "Selected"%>>Gastrointestinal - Liver & Biliary Tract
									<Option <% If objRS("PastCancer")="Gastrointestinal - Pancreas" Then Response.Write "Selected"%>>Gastrointestinal - Pancreas
									<Option <% If objRS("PastCancer")="Breast" Then Response.Write "Selected"%>>Breast
									<Option <% If objRS("PastCancer")="Thyroid" Then Response.Write "Selected"%>>Thyroid
									<Option <% If objRS("PastCancer")="Tongue/Throat" Then Response.Write "Selected"%>>Tongue/Throat
									<Option <% If objRS("PastCancer")="Larynx" Then Response.Write "Selected"%>>Larynx
									<Option <% If objRS("PastCancer")="Lung (include broncial)" Then Response.Write "Selected"%>>Lung (include broncial)
									<Option <% If objRS("PastCancer")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
									<Option <% If objRS("PastCancer")="Unknown" Then Response.Write "Selected"%>>Unknown
									<Option <% If objRS("PastCancer")="Other, Specify" Then Response.Write "Selected"%>>Other, Specify
									</Select></td>

						</tr>
						<tr></tr>
						<tr>

							<td></td>
							<td>Specify:<input type=text name="txtPastCancerSpecify" maxlength=250 size=60 value="<%=objRS("PastCancerSpecify")%>" ID="Text13">
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td></td>
							<td>Cancer Free Interval:<input type=text name="txtCancerFreeYears" maxlength=250 size=20 value="<%=objRS("CancerFreeYears")%>" ID="Text14">years
							</td>
						</tr>

						<tr>

							<td bgcolor="#dbdbdb">History of Hypertension:</td>
							<td><Select name=txtPastHypertension ID="Select10">
									<Option <% If objRS("PastHypertension")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PastHypertension")="No" Then Response.Write "Selected"%>>No
									<Option <% If objRS("PastHypertension")="Yes, 0-5 Years" Then Response.Write "Selected"%>>Yes, 0-5 Years
									<Option <% If objRS("PastHypertension")="Yes, 6-10 Years" Then Response.Write "Selected"%>>Yes, 6-10 Years
									<Option <% If objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "Selected"%>>Yes, >10 Years
									<Option <% If objRS("PastHypertension")="Yes, Unknown Duration" Then Response.Write "Selected"%>>Yes, Unknown Duration
									<Option <% If objRS("PastHypertension")="Unknown" Then Response.Write "Selected"%>>Unknown
									</Select></td>

						</tr>
						<tr>

							<td></td>
							<td>If Yes, Method of Control: Diet<input type=checkbox name="txtControlDiet" value=1 <%if objRS("ControlDiet") then Response.Write "CHECKED"%> ID="Checkbox22">
									Diuretics<input type=checkbox name="txtControlDiuretics" value=1 <%if objRS("ControlDiuretics") then Response.Write "CHECKED"%> ID="Checkbox23">
							           Other Medication<input type=checkbox name="txtControlMed" value=1 <%if objRS("ControlMed") then Response.Write "CHECKED"%> ID="Checkbox24"></td>
						</tr>


						<tr>

							<td bgcolor="#dbdbdb">Medications:</td>
							<td><input type=text name="txtMedications" maxlength=250 size=60 value="<%=objRS("Medications")%>" ID="Text15">
							</td>
						</tr>


					</Table>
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

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If

                UserRS.Close
					Set UserRS=Nothing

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

