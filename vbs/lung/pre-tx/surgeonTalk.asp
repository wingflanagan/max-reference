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
					Dim objParm4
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
					objCmd2.CommandText = "qLungpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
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
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" Then

			If Request.Form("Action") = "Update" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", MinDonorHeight = '" &Cstr(Request.Form("txtMinDonorHeight")) & "' "
					strSQL = strSQL & ", MaxDonorHeight = '" &Cstr(Request.Form("txtMaxDonorHeight")) & "' "
					
					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", AcceptHCV = " &Cstr(Request.Form("txtAcceptHCV")) & " "
					strSQL = strSQL & ", AcceptHBcAb = " &Cstr(Request.Form("txtAcceptHBcAb")) & " "
					If Len(Request.Form("txtAcceptHCVDate"))=0 Then
						strSQL = strSQL & ", AcceptHCVDate = Null"
					Else
						strSQL = strSQL & ", AcceptHCVDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAcceptHCVDate")) & "'"
					End If
					If Len(Request.Form("txtAcceptHBcAbDate"))=0 Then
						strSQL = strSQL & ", AcceptHBcAbDate = Null"
					Else
						strSQL = strSQL & ", AcceptHBcAbDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAcceptHBcAbDate")) & "'"
					End If
					strSQL = strSQL & ", Consented = '" &Cstr(Request.Form("txtConsented")) & "' "
					strSQL = strSQL & ", SurgeonTalk = '" &Cstr(Request.Form("txtSurgeonTalk")) & "' "
					strSQL = strSQL & ", ConsentComments = '" &Cstr(newstr(Request.Form("txtConsentComments"))) & "' "
					If Len(Request.Form("txtTalkDate"))=0 Then
						strSQL = strSQL & ", TalkDate = Null"
					Else
						strSQL = strSQL & ", TalkDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtTalkDate")) & "'"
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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungPreTxClinical"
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
							<td><form action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Research</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Is patient consented?</td>
								<td width="18%"><input type=radio name=txtConsented value="Yes" <% If objRS("Consented")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtConsented value="No" <% If objRS("Consented")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="12%" rowspan="3" bgcolor="#dbdbdb">Comments:</td>
								<td width="39%" rowspan="3"><textarea rows=2 cols=22 name=txtConsentComments><%=objRS("ConsentComments")%></textarea></td>
						</tr>

						</table>

					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><p><font face="Arial Black">Donor</font></p></td>
							<td bgcolor="#dbdbdb">Minimum acceptable Donor height:</td>
							<td><input type=text name=txtMinDonorHeight maxlength=10 size=10 value=<%=objRS("MinDonorHeight")%>>cm</td>

						</tr>
						<tr></tr>
						<tr>
							<td><font face="Arial Black">Acceptance</font></td>
							<td bgcolor="#dbdbdb">Maximum acceptable Donor height:</td>
							<td><input type=text name=txtMaxDonorHeight maxlength=10 size=10 value=<%=objRS("MaxDonorHeight")%>>cm</td>
						</tr>
						<tr></tr>
						<tr>
							<td width="15%"><font face="Arial Black">Criteria</font></td>
							<td width="47%" bgcolor="#dbdbdb">Accept an HCV antibody positive donor?</td>
							<td width="38%"><input type=radio name=txtAcceptHCV value=1 <% If objRS("AcceptHCV")="True" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtAcceptHCV value=0 <% If objRS("AcceptHCV")="False" Then Response.Write "CHECKED"%>> No
							Date <input type=text name=txtAcceptHCVDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("AcceptHCVDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Accept an Hep B core antibody positive donor?</td>
							<td ><input type=radio name=txtAcceptHBcAb value=1 <% If objRS("AcceptHBcAb")="True" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtAcceptHBcAb value=0 <% If objRS("AcceptHBcAb")="False" Then Response.Write "CHECKED"%>> No
						Date <input type=text name=txtAcceptHBcAbDate onBlur="validate_date(this,' Date')" maxlength=10 size=10 value=<%=objRS("AcceptHBcAbDate")%>></td>
						</tr>
						

					</Table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio name=txtSurgeonTalk value="Yes" <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtSurgeonTalk value="No" <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="12%"  bgcolor="#dbdbdb">Date of talk:</td>
								<td width="39%" ><input type=text name=txtTalkDate onBlur="validate_date(this,'Talk Date')" maxlength=10 size=10 value=<%=objRS("TalkDate")%>></td>
						</tr>

						</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td  ><textarea rows=2 cols=50 name=txtSpecConsider><%=objRS("SpecConsider")%></textarea></td>
						</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>

						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step2: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" or objRS2("PatientType")="Outside Tx"  Then%>
				<p>Not available</p>

		<%End If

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

