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
					Dim UNOSID
					UNOSID=""
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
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

					FullAccess= UserRS("FullAccess")
					

' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
					
					'Start building the SQL string to insert regulation of form signed
					If Request.Form("txtNotifyExpandForm") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Expanded Donor Consent Form','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					End If
				
			

					'Set required variables
					adCmdText = 1
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", HCCCriteria = '" &Cstr(Request.Form("txtHCCCriteria")) & "'"
					If Len(Request.Form("txtTumor1Size"))=0 Then
						strSQL = strSQL & ", Tumor1Size = Null"
					Else
						strSQL = strSQL & ", Tumor1Size = "& CDbl(Request.Form("txtTumor1Size"))
					End If
					If Len(Request.Form("txtTumor2Size"))=0 Then
						strSQL = strSQL & ", Tumor2Size = Null"
					Else
						strSQL = strSQL & ", Tumor2Size = "& CDbl(Request.Form("txtTumor2Size"))
					End If
					If Len(Request.Form("txtTumor3Size"))=0 Then
						strSQL = strSQL & ", Tumor3Size = Null"
					Else
						strSQL = strSQL & ", Tumor3Size = "& CDbl(Request.Form("txtTumor3Size"))
					End If
					strSQL = strSQL & ", HCCComment = '" &Cstr(newstr(Request.Form("txtHCCComment"))) & "'"
					strSQL = strSQL & ", ExceptionDx = '" &Cstr(Request.Form("txtExceptionDx")) & "'"
					strSQL = strSQL & ", OtherExceptionDx = '" &Cstr(newstr(Request.Form("txtOtherExceptionDx"))) & "'"
					If Request.Form("txtExceptionReminder") = 1 Then
					strSQL = strSQL & ", ExceptionReminder = 1 "
					Else
					strSQL = strSQL & ", ExceptionReminder = 0 "
					End If
					If Len(Request.Form("txtRequestMELD"))=0 Then
						strSQL = strSQL & ", RequestMELD = Null"
					Else
						strSQL = strSQL & ", RequestMELD = "& Int(Request.Form("txtRequestMELD"))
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


					Set objRS= Server.CreateObject("ADODB.recordset")
					objRS.Open "Select * from max_adm.qLiverTransplants Where PatientID =" & Request.QueryString ("ID") &" order by TxDate desc ", Oconn, 1, 3
					

			
		%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="pathologyForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

					
					<font face="Arial Black">Lier Recipient Explant</font>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
							<td colspan="3" bgcolor="#dbdbdb">Was evidence of HCC found in the explant?</td>
							<td ><input type=radio name=txtExplantHCC value="Yes" <% If objRS("ExplantHCC")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExplantHCC value="No" <% If objRS("ExplantHCC")="No" Then Response.Write "CHECKED"%>> No
								</td>
							<td  bgcolor="#dbdbdb">Number of Tumors:</td>	
							<td><Select name=txtExplantTumors >
											<Option <% If objRS("ExplantTumors")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ExplantTumors")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("ExplantTumors")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("ExplantTumors")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("ExplantTumors")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("ExplantTumors")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("ExplantTumors")=">5" Then Response.Write "Selected"%>>>5
											<Option <% If objRS("ExplantTumors")="Infiltrative" Then Response.Write "Selected"%>>Infiltrative
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="19%"  bgcolor="#dbdbdb">Tumor 1 size:</td>
							<td width="14%"><input type=text name="txtTumor1Size" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor1Size")%>">cm.</td>
							<td width="15%" bgcolor="#dbdbdb">Location:</td>
							<td width="20%"><input type=text name="txtTumor1Location" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor2Size")%>">cm.</td>
							<td width="16%" bgcolor="#dbdbdb">Necrosis:</td>
							<td width="16%"><input type=text name="txtTumor1Necrosis" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("Tumor3Size")%>">cm.</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">MELD Exception Comments</td>
							<td colspan="4"><input type=text name="txtHCCComment" maxlength=250 size=55 value="<%=objRS("HCCComment")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Other Special Cases</td>
							<td colspan="4"><Select name=txtExceptionDx >
											<Option <% If objRS("ExceptionDx")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ExceptionDx")="Familial amyloidosis" Then Response.Write "Selected"%>>Familial amyloidosis
											<Option <% If objRS("ExceptionDx")="HCC (not meeting 3.6.4.4 criteria)" Then Response.Write "Selected"%>>HCC (not meeting 3.6.4.4 criteria)
											<Option <% If objRS("ExceptionDx")="Hepatopulmonary syndrome" Then Response.Write "Selected"%>>Hepatopulmonary syndrome
											<Option <% If objRS("ExceptionDx")="Portopulmonary hypertension" Then Response.Write "Selected"%>>Portopulmonary hypertension
											<Option <% If objRS("ExceptionDx")="Primary oxaluria" Then Response.Write "Selected"%>>Primary oxaluria
											<Option <% If objRS("ExceptionDx")="Other specify" Then Response.Write "Selected"%>>Other Specify
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Other special diagnosis</td>
							<td colspan="4"><input type=text name="txtOtherExceptionDx" size=55 maxlength=250 value="<%=objRS("OtherExceptionDx")%>"></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Request MELD</td>
							<td ><input type=text name="txtRequestMELD" size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=5 value="<%=objRS("RequestMELD")%>"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="right">Check for a reminder every 3 months for MELD/PELD Score Exception Application Form</td>
							<td ><input type=checkbox name=txtExceptionReminder value=1 <%if objRS("ExceptionReminder") then Response.Write "CHECKED"%>></td>
						</tr>
						</table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>

						</tr><hr>
					</table>
				
				<%	'Close and dereference database objects
				
					objRS.Close
					Set objRS = Nothing
' *******************************************************************************************************
' * Step2: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" or objRS2("PatientType")="Outside Tx" Then%>
			<p>Not available</p>
		<%End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
				UserRS.Close
					Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

