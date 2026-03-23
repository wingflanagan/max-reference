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
					Dim oRSA
					Dim oRSASec
					Dim sqltextA
					Dim oRSB
					Dim oRSBSec
					Dim sqltextB
					Dim oRSBW
					Dim oRSBWSec
					Dim sqltextBW
					Dim oRSDPA
					Dim oRSDPASec
					Dim sqltextDPA
					Dim oRSDP
					Dim oRSDPSec
					Dim sqltextDP
					Dim oRSDR
					Dim oRSDRSec
					Dim sqltextDR
					Dim oRSDR51
					Dim oRSDR51Sec
					Dim sqltextDR51
					Dim oRSDR52
					Dim oRSDR52Sec
					Dim sqltextDR52
					Dim oRSDR53
					Dim oRSDR53Sec
					Dim sqltextDR53
					Dim oRSCW
					Dim oRSCWSec
					Dim sqltextCW
					Dim oRSDQ
					Dim oRSDQSec
					Dim oRSDQA1
					Dim oRSDQA1Sec
					Dim sqltextDQA1
					Dim sqltextDQ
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
					Dim adParamInput,rs,userId,nowDt
					userId = Session("user_id")
					nowDt = Now()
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
					<table border="0" cellpadding="0" cellspacing="0" width="670" bgcolor="#dbdbdb" >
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
					<hr width=670 align=left>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")



' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Lung Recipient from scroll bar
' *******************************************************************************************************
			If objRS2("PatientType")="Tx Patient" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string

					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
						strSQL = strSQL & ", ABOEntered = '"& Cstr(UserRS("UserName"))&"'"
					End If
					If Len(Request.Form("txtABODate"))>0 then
					strSQL = strSQL & ", ABODate = '" & Cstr(Request.Form("txtABODate")) & "'"
					End IF
					If Len(Request.Form("txtABOagain"))>0  then
						strSQL = strSQL & ", ABOagain = '" & Cstr(Request.Form("txtABOAgain")) & "'"
						strSQL = strSQL & ", ABOEnteredAgain = '"& Cstr(UserRS("UserName"))&"'"
					End If
					If Len(Request.Form("txtABODateAgain"))>0 then
					strSQL = strSQL & ", ABODateAgain = '" & Cstr(Request.Form("txtABODateAgain")) & "'"
					End IF
					strSQL = strSQL & ", Rh = '"& Cstr(Request.Form("txtRh")) & "'"
					strSQL = strSQL & ", HLAA1 = '" &Cstr(Request.Form("txtHLAA1"))& "' "
					strSQL = strSQL & ", HLAA2 = '" &Cstr(Request.Form("txtHLAA2")) & "' "
					strSQL = strSQL & ", HLAB1 = '"&Cstr(Request.Form("txtHLAB1")) & "' "
					strSQL = strSQL & ", HLAB2 = '" &Cstr(Request.Form("txtHLAB2")) & "' "
					strSQL = strSQL & ", HLADR1 = '"& Cstr(Request.Form("txtHLADR1")) & "' "
					strSQL = strSQL & ", HLADR2 = '" &Cstr(Request.Form("txtHLADR2")) & "' "
					strSQL = strSQL & ", HLABW4 = '"& Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					strSQL = strSQL & ", HLACW1 = '"& Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLADP1 = '" &Cstr(Request.Form("txtHLADP1")) & "' "
					strSQL = strSQL & ", HLADP2 = '" &Cstr(Request.Form("txtHLADP2")) & "' "
					strSQL = strSQL & ", HLADR51 = '"& Cstr(Request.Form("txtHLADR51")) & "' "
					strSQL = strSQL & ", HLADR52 = '" &Cstr(Request.Form("txtHLADR52")) & "' "
					strSQL = strSQL & ", HLADR53 = '"& Cstr(Request.Form("txtHLADR53")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", PSBCAccount = '" &Cstr(Request.Form("txtPSBCAccount")) & "' "
					strSQL = strSQL & ", AntigenCmt = '" &Replace(Request.Form("txtAntigenCmt"),"'","''") & "' "
					strSQL = strSQL & ", PRADrawCycle = '" &Cstr(Request.Form("txtPRADrawCycle")) & "' "
					strSQL = strSQL & ", CrossMatchRqed = '" &Cstr(Request.Form("txtCrossMatchRqed")) & "' "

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

					If Len(Request.Form("txtUnacceptA")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'A','" & Request.Form("txtUnacceptA") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'A','" & Request.Form("txtUnacceptA") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptB")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'B','" & Request.Form("txtUnacceptB") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'B','" & Request.Form("txtUnacceptB") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR','" & Request.Form("txtUnacceptDR") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DR','" & Request.Form("txtUnacceptDR") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR51")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR51','" & Request.Form("txtUnacceptDR51") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DR51','" & Request.Form("txtUnacceptDR51") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR52")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR52','" & Request.Form("txtUnacceptDR52") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DR52','" & Request.Form("txtUnacceptDR52") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR53")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR53','" & Request.Form("txtUnacceptDR53") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DR53','" & Request.Form("txtUnacceptDR53") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptBW")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'BW','" & Request.Form("txtUnacceptBW") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'BW','" & Request.Form("txtUnacceptBW") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptCW")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'C','" & Request.Form("txtUnacceptCW") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'C','" & Request.Form("txtUnacceptCW") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDPA")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DPA1','" & Request.Form("txtUnacceptDPA") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DPA1','" & Request.Form("txtUnacceptDPA") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDP")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DPB1','" & Request.Form("txtUnacceptDP") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DPB1','" & Request.Form("txtUnacceptDP") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDQA1")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DQA1','" & Request.Form("txtUnacceptDQA1") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DQA1','" & Request.Form("txtUnacceptDQA1") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDQ")) > 0 Then
						oConn.Execute("INSERT INTO LungUnacceptableAg (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DQB1','" & Request.Form("txtUnacceptDQ") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",1,'DQB1','" & Request.Form("txtUnacceptDQ") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptASec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'A','" & Request.Form("txtUnacceptASec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'A','" & Request.Form("txtUnacceptASec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptBSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'B','" & Request.Form("txtUnacceptBSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'B','" & Request.Form("txtUnacceptBSec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDRSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR','" & Request.Form("txtUnacceptDRSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DR','" & Request.Form("txtUnacceptDRSec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR51Sec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR51','" & Request.Form("txtUnacceptDR51Sec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DR51','" & Request.Form("txtUnacceptDR51Sec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR52Sec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR52','" & Request.Form("txtUnacceptDR52Sec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DR52','" & Request.Form("txtUnacceptDR52Sec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDR53Sec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DR53','" & Request.Form("txtUnacceptDR53Sec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DR53','" & Request.Form("txtUnacceptDR53Sec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptBWSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'BW','" & Request.Form("txtUnacceptBWSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'BW','" & Request.Form("txtUnacceptBWSec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptCWSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'C','" & Request.Form("txtUnacceptCWSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'C','" & Request.Form("txtUnacceptCWSec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDPASec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DPA1','" & Request.Form("txtUnacceptDPASec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DPA1','" & Request.Form("txtUnacceptDPASec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDPSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DPB1','" & Request.Form("txtUnacceptDPSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DPB1','" & Request.Form("txtUnacceptDPSec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDQA1Sec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DQA1','" & Request.Form("txtUnacceptDQA1Sec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DQA1','" & Request.Form("txtUnacceptDQA1Sec") & "','" & userId & "','A','" & nowDt & "')")
					End If
					If Len(Request.Form("txtUnacceptDQSec")) > 0 Then
						oConn.Execute("INSERT INTO max_adm.LungUnacceptableAgSecTier (ReferralID,AntigenType,AgValue)" & _
						" VALUES (" & Request.QueryString("Referral") & ",'DQB1','" & Request.Form("txtUnacceptDQSec") & "')")
						oConn.Execute("INSERT INTO LungUnacceptableAgLog (ReferralID,Tier,AntigenType,AgValue,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & ",2,'DQB1','" & Request.Form("txtUnacceptDQSec") & "','" & userId & "','A','" & nowDt & "')")
					End If

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungPRA where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
					Do While not objRS1.EOF
					  If Len(Request.Form("txtPRADate"&objRS1("PRAID"))) = 0 Then
						oConn.Execute("INSERT INTO LungPRALog (ReferralID,PRAID,PRADate,C,UserLogin,Action,LogDate)" & _
						" VALUES (" & Request.QueryString("Referral") & "," & objRS1("PRAID") & ",'" & Request.Form("oldPRADate"&objRS1("PRAID")) & "','" & Request.Form("oldC"&objRS1("PRAID")) & "','" & Session("user_id") & "','D','" & Now() & "')")
					    oConn.Execute("DELETE FROM LungPRA WHERE PRAID = " & objRS1("PRAID") & " AND PRADate = '" & Request.Form("oldPRADate"&objRS1("PRAID")) & "'")
					  Else
						oConn.Execute("UPDATE LungPRA SET PRADate = '" & Request.Form("txtPRADate"&objRS1("PRAID")) & "',C = '" & Request.Form("txtC"&objRS1("PRAID")) & "' WHERE PRAID = " & objRS1("PRAID"))
						If Request.Form("txtPRADate"&objRS1("PRAID")) <> Request.Form("oldPRADate"&objRS1("PRAID")) Or Request.Form("txtC"&objRS1("PRAID")) <> Request.Form("oldC"&objRS1("PRAID")) Then
						  oConn.Execute("INSERT INTO LungPRALog (ReferralID,PRAID,PRADate,C,UserLogin,Action,LogDate)" & _
						  " VALUES (" & Request.QueryString("Referral") & "," & objRS1("PRAID") & ",'" & Request.Form("txtPRADate"&objRS1("PRAID")) & "','" & Request.Form("txtC"&objRS1("PRAID")) & "','" & Session("user_id") & "','C','" & Now() & "')")
					    End If
					  End If
					  objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing
					If Len(Request.Form("txtNewPRADate")) > 0 Then
					  oConn.Execute("INSERT INTO LungPRA (ReferralID,PRADate,C) VALUES (" & Request.QueryString("Referral") & ",'" & Request.Form("txtNewPRADate") & "','" & Request.Form("txtNewC") & "')")
					  Set rs = oConn.Execute("SELECT MAX(PRAID) FROM LungPRA" & _
					  " WHERE ReferralID = " & Request.QueryString("Referral") & _
					  " AND PRADate = '" & Request.Form("txtNewPRADate") & "'" & _
					  " AND C = '" & Request.Form("txtNewC") & "'")
					  oConn.Execute("INSERT INTO LungPRALog (ReferralID,PRAID,PRADate,C,UserLogin,Action,LogDate)" & _
					  " VALUES (" & Request.QueryString("Referral") & "," & rs(0) & ",'" & Request.Form("txtNewPRADate") & "','" & Request.Form("txtNewC") & "','" & Session("user_id") & "','A','" & Now() & "')")
					  rs.Close
					  Set rs = Nothing
					End If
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

					Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from LungUnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY cast(AgValue as float) "
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from LungUnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY cast(AgValue as float)"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSDR51 = Server.CreateObject("ADODB.recordset")
					sqltextDR51="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR51'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR51.open sqltextDR51, oConn, 1, 3

					Set oRSDR52 = Server.CreateObject("ADODB.recordset")
					sqltextDR52="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR52'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR52.open sqltextDR52, oConn, 1, 3

					Set oRSDR53 = Server.CreateObject("ADODB.recordset")
					sqltextDR53="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR53'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR53.open sqltextDR53, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW'  ORDER BY cast(AgValue as float)"
					oRSBW.open sqltextBW, oConn, 1, 3

					Set oRSDPA = Server.CreateObject("ADODB.recordset")
					sqltextDPA = "Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DPA1'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDPA.open sqltextDPA, oConn, 1, 3

					Set oRSDP = Server.CreateObject("ADODB.recordset")
					sqltextDP="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DPB1'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDP.open sqltextDP, oConn, 1, 3

					Set oRSDQA1 = Server.CreateObject("ADODB.recordset")
					sqltextDQA1="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQA1'  ORDER BY cast(replace(replace(AgValue,'N',''),':','.') as float)"
					oRSDQA1.open sqltextDQA1, oConn, 1, 3

					Set oRSDQ = Server.CreateObject("ADODB.recordset")
					sqltextDQ="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQB1'  ORDER BY cast(AgValue as float)"
					oRSDQ.open sqltextDQ, oConn, 1, 3

					Set oRSCW = Server.CreateObject("ADODB.recordset")
					sqltextCW="Select * from LungUnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='C'  ORDER BY cast(AgValue as float)"
					oRSCW.open sqltextCW, oConn, 1, 3

					Set oRSASec = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from max_adm.LungUnacceptableAgSecTier where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY cast(AgValue as float) "
					oRSASec.open sqltextA, oConn, 1, 3

					Set oRSBSec = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from max_adm.LungUnacceptableAgSecTier where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY cast(AgValue as float)"
					oRSBSec.open sqltextB, oConn, 1, 3

					Set oRSDRSec = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDRSec.open sqltextDR, oConn, 1, 3

					Set oRSDR51Sec = Server.CreateObject("ADODB.recordset")
					sqltextDR51="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR51'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR51Sec.open sqltextDR51, oConn, 1, 3

					Set oRSDR52Sec = Server.CreateObject("ADODB.recordset")
					sqltextDR52="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR52'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR52Sec.open sqltextDR52, oConn, 1, 3

					Set oRSDR53Sec = Server.CreateObject("ADODB.recordset")
					sqltextDR53="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR53'  ORDER BY cast(replace(replace(AgValue,'*',''),':','.') as float)"
					oRSDR53Sec.open sqltextDR53, oConn, 1, 3

					Set oRSBWSec = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW'  ORDER BY cast(AgValue as float)"
					oRSBWSec.open sqltextBW, oConn, 1, 3

					Set oRSDPASec = Server.CreateObject("ADODB.recordset")
					sqltextDPA = "Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DPA1'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDPASec.open sqltextDPA, oConn, 1, 3

					Set oRSDPSec = Server.CreateObject("ADODB.recordset")
					sqltextDP="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DPB1'  ORDER BY cast(replace(AgValue,':','.') as float)"
					oRSDPSec.open sqltextDP, oConn, 1, 3

					Set oRSDQA1Sec = Server.CreateObject("ADODB.recordset")
					sqltextDQA1="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQA1'  ORDER BY cast(replace(replace(AgValue,'N',''),':','.') as float)"
					oRSDQA1Sec.open sqltextDQA1, oConn, 1, 3

					Set oRSDQSec = Server.CreateObject("ADODB.recordset")
					sqltextDQ="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQB1'  ORDER BY cast(AgValue as float)"
					oRSDQSec.open sqltextDQ, oConn, 1, 3

					Set oRSCWSec = Server.CreateObject("ADODB.recordset")
					sqltextCW="Select * from max_adm.LungUnacceptableAgSecTier where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='C'  ORDER BY cast(AgValue as float)"
					oRSCWSec.open sqltextCW, oConn, 1, 3
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="670">
						<tr>
							<td><form action="organMatch.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr width=670 align=left>
						<Table border=0 cellpadding="0" cellspacing="1" width="670" ID="Table1">
						<tr>
							<td width="20%"><p><font face="Arial Black">Blood Type</font></p></td>
							<td width="7%" bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<td width="8%"><Select name=txtABO ID="Select1">
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td colspan="2" nowrap>&nbsp;draw on <input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>" ID="Text1">
							<%docUpload objRS("ABO"),"ABO 1"%></td>
							</tr>
							<tr></tr>
							<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<td ><Select name=txtABOagain ID="Select2">
											<Option <% If objRS("ABOAgain")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABOAgain")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABOAgain")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABOAgain")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABOAgain")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABOAgain")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABOAgain")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABOAgain")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABOAgain")="A2B" Then Response.Write "Selected"%>>A2B
											</Select></td>
							<td colspan="2" nowrap>&nbsp;draw on <input type=text name="txtABODateagain" maxlength=10 onBlur="validate_date(this,'2nd ABO Date')" size=8 value="<%=objRS("ABODateagain")%>" ID="Text2">
							<%docUpload objRS("ABOAgain"),"ABO 2"%></td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Rhesus:</td>
							<td ><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
							</tr>

							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Puget Sound Blood Center Acct #</td>
								<td><input type=text name="txtPSBCAccount" maxlength=50 size=20 value="<%=objRS("PSBCAccount")%>"></td>
							</tr>
							</table>
							<%If FullAccess Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
							<hr width=670 align=left>
							<Table border=0 cellpadding="0" cellspacing="0" width="670">
							<tr><td width="20%"></td>
								<td width="10%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="20%">DR</td>
							</tr>
							<tr><td><p><font face="Arial Black">HLA</font></p></td>
								<td bgcolor="#dbdbdb">Class I:</td>
								<td><Select name=txtHLAA1 >
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("HLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("HLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("HLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("HLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("HLAA1")="2403" Then Response.Write "Selected"%>>2403
											<Option <% If objRS("HLAA1")="6601" Then Response.Write "Selected"%>>6601
											<Option <% If objRS("HLAA1")="6602" Then Response.Write "Selected"%>>6602
											</Select> </td>
								<td><Select name=txtHLAA2 >
											<Option <% If objRS("HLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("HLAA2")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("HLAA2")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("HLAA2")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("HLAA2")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("HLAA2")="2403" Then Response.Write "Selected"%>>2403
											<Option <% If objRS("HLAA2")="6601" Then Response.Write "Selected"%>>6601
											<Option <% If objRS("HLAA2")="6602" Then Response.Write "Selected"%>>6602
											</Select> </td>
								<td><Select name=txtHLAB1 >
											<Option <% If objRS("HLAB1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("HLAB1")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("HLAB1")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("HLAB1")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("HLAB1")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("HLAB1")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("HLAB1")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("HLAB1")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("HLAB1")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("HLAB1")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("HLAB1")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("HLAB1")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("HLAB1")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("HLAB1")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("HLAB1")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("HLAB1")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("HLAB1")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("HLAB1")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("HLAB1")="82" Then Response.Write "Selected"%>>82
											<Option <% If objRS("HLAB1")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("HLAB1")="804" Then Response.Write "Selected"%>>804
											<Option <% If objRS("HLAB1")="1304" Then Response.Write "Selected"%>>1304
											<Option <% If objRS("HLAB1")="2708" Then Response.Write "Selected"%>>2708
											<Option <% If objRS("HLAB1")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("HLAB1")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("HLAB1")="3905" Then Response.Write "Selected"%>>3905
											<Option <% If objRS("HLAB1")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("HLAB1")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("HLAB1")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="58" Then Response.Write "Selected"%>>58
											<Option <% If objRS("HLAB2")="59" Then Response.Write "Selected"%>>59
											<Option <% If objRS("HLAB2")="60" Then Response.Write "Selected"%>>60
											<Option <% If objRS("HLAB2")="61" Then Response.Write "Selected"%>>61
											<Option <% If objRS("HLAB2")="62" Then Response.Write "Selected"%>>62
											<Option <% If objRS("HLAB2")="63" Then Response.Write "Selected"%>>63
											<Option <% If objRS("HLAB2")="64" Then Response.Write "Selected"%>>64
											<Option <% If objRS("HLAB2")="65" Then Response.Write "Selected"%>>65
											<Option <% If objRS("HLAB2")="67" Then Response.Write "Selected"%>>67
											<Option <% If objRS("HLAB2")="70" Then Response.Write "Selected"%>>70
											<Option <% If objRS("HLAB2")="71" Then Response.Write "Selected"%>>71
											<Option <% If objRS("HLAB2")="72" Then Response.Write "Selected"%>>72
											<Option <% If objRS("HLAB2")="73" Then Response.Write "Selected"%>>73
											<Option <% If objRS("HLAB2")="75" Then Response.Write "Selected"%>>75
											<Option <% If objRS("HLAB2")="76" Then Response.Write "Selected"%>>76
											<Option <% If objRS("HLAB2")="77" Then Response.Write "Selected"%>>77
											<Option <% If objRS("HLAB2")="78" Then Response.Write "Selected"%>>78
											<Option <% If objRS("HLAB2")="81" Then Response.Write "Selected"%>>81
											<Option <% If objRS("HLAB2")="82" Then Response.Write "Selected"%>>82
											<Option <% If objRS("HLAB2")="703" Then Response.Write "Selected"%>>703
											<Option <% If objRS("HLAB2")="804" Then Response.Write "Selected"%>>804
											<Option <% If objRS("HLAB2")="1304" Then Response.Write "Selected"%>>1304
											<Option <% If objRS("HLAB2")="2708" Then Response.Write "Selected"%>>2708
											<Option <% If objRS("HLAB2")="3901" Then Response.Write "Selected"%>>3901
											<Option <% If objRS("HLAB2")="3902" Then Response.Write "Selected"%>>3902
											<Option <% If objRS("HLAB2")="3905" Then Response.Write "Selected"%>>3905
											<Option <% If objRS("HLAB2")="4005" Then Response.Write "Selected"%>>4005
											<Option <% If objRS("HLAB2")="5102" Then Response.Write "Selected"%>>5102
											<Option <% If objRS("HLAB2")="5103" Then Response.Write "Selected"%>>5103
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								</td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											</Select>
								</td>

							</tr>
							<tr><td ></td>
								<td></td>
								<td colspan="2">BW4</td>
								<td colspan="2">BW6</td>
								<td ></td>
								<td></td>
							</tr>
							<tr><td></td>
								<td></td>
								<td colspan="2"><Select name=txtHLABW4 >
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P-Positive" Then Response.Write "Selected"%>>P-Positive
											<Option <% If objRS("HLABW4")="N-Negative" Then Response.Write "Selected"%>>N-Negative
											<Option <% If objRS("HLABW4")="NT-Not Tested" Then Response.Write "Selected"%>>NT-Not Tested
											</Select> </td>
								<td colspan="2"><Select name=txtHLABW6 >
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P-Positive" Then Response.Write "Selected"%>>P-Positive
											<Option <% If objRS("HLABW6")="N-Negative" Then Response.Write "Selected"%>>N-Negative
											<Option <% If objRS("HLABW6")="NT-Not Tested" Then Response.Write "Selected"%>>NT-Not Tested
											</Select> </td>

								<td ></td>
								<td></td>
							</tr>
							<tr><td></td>
								<td></td>
								<td>DP</td>
								<td>DP</td>
								<td>DR</td>
								<td>DR</td>
								<td>DQ</td>
								<td>DQ</td>
								<td></td>
								<td></td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">Class II:</td>

								<td><Select name=txtHLADP1 >
											<Option <% If objRS("HLADP1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADP1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADP1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADP1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADP1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADP1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADP1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADP1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADP1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADP1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADP1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADP1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADP1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADP1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADP1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADP1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLADP1")="20" Then Response.Write "Selected"%>>20
											<Option <% If objRS("HLADP1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLADP1")="28" Then Response.Write "Selected"%>>28
											</Select> </td>
								<td><Select name=txtHLADP2 >
											<Option <% If objRS("HLADP2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADP2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADP2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADP2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADP2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADP2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADP2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADP2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADP2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADP2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADP2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADP2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADP2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADP2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADP2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADP2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLADP2")="20" Then Response.Write "Selected"%>>20
											<Option <% If objRS("HLADP2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLADP2")="28" Then Response.Write "Selected"%>>28
											</Select>
								</td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select>
								</td>
								<td></td>
								<td ></td>

							</tr>
							<tr><td ></td>
								<td></td>
								<td colspan="2">DR51</td>
								<td colspan="2">DR52</td>
								<td colspan="2">DR53</td>
							</tr>
							<tr><td></td>
								<td></td>
								<td colspan="2"><Select name=txtHLADR51 >
											<Option <% If objRS("HLADR51")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR51")="P-Positive" Then Response.Write "Selected"%>>P-Positive
											<Option <% If objRS("HLADR51")="N-Negative" Then Response.Write "Selected"%>>N-Negative
											<Option <% If objRS("HLADR51")="NT-Not Tested" Then Response.Write "Selected"%>>NT-Not Tested
											</Select> </td>
								<td colspan="2"><Select name=txtHLADR52 >
											<Option <% If objRS("HLADR52")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR52")="P-Positive" Then Response.Write "Selected"%>>P-Positive
											<Option <% If objRS("HLADR52")="N-Negative" Then Response.Write "Selected"%>>N-Negative
											<Option <% If objRS("HLADR52")="NT-Not Tested" Then Response.Write "Selected"%>>NT-Not Tested
											</Select> </td>

								<td colspan="2"><Select name=txtHLADR53>
											<Option <% If objRS("HLADR53")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR53")="P-Positive" Then Response.Write "Selected"%>>P-Positive
											<Option <% If objRS("HLADR53")="N-Negative" Then Response.Write "Selected"%>>N-Negative
											<Option <% If objRS("HLADR53")="NT-Not Tested" Then Response.Write "Selected"%>>NT-Not Tested
											</Select> </td>

							</tr>

							</table>
							<%If FullAccess Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
							<hr width=670 align=left>
							<Table border=0 cellpadding="0" cellspacing="1">
							<tr><td width=50><p><font face="Arial Black">UAs</font></p></td>
								<td bgcolor="#dbdbdb">List all A: </td>
								<td><% Do While Not oRSA.EOF%><%=oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%>
										<Select name=txtUnacceptA>
											<Option>
											<Option>1<Option>2<Option>3<Option>9<Option>10<Option>11<Option>19<Option>23<Option>24
											<Option>25<Option>26<Option>28<Option>29<Option>30<Option>31<Option>32<Option>33<Option>34
											<Option>36<Option>43<Option>66<Option>68<Option>69<Option>74<Option>80<Option>203
											<Option>210<Option>2403<Option>6601<Option>6602
											</Select>
									<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=A&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier A: </td>
								<td><% Do While Not oRSASec.EOF%><%=oRSASec("AgValue")%> - <%oRSASec.MoveNext
										Loop%>
										<Select name=txtUnacceptASec ID="Select3">
											<Option>
											<Option>1<Option>2<Option>3<Option>9<Option>10<Option>11<Option>19<Option>23<Option>24
											<Option>25<Option>26<Option>28<Option>29<Option>30<Option>31<Option>32<Option>33<Option>34
											<Option>36<Option>43<Option>66<Option>68<Option>69<Option>74<Option>80<Option>203
											<Option>210<Option>2403<Option>6601<Option>6602
											</Select>
									<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=A&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>

								<td bgcolor="#dbdbdb">List all B: </td>
										<td ><% Do While Not oRSB.EOF%><%=oRSB("AgValue")%> - <%oRSB.MoveNext
										Loop%>
										<Select name=txtUnacceptB>
											<Option>
											<Option>5<Option>7<Option>8<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18
											<Option>21<Option>22<Option>27<Option>35<Option>37<Option>38<Option>39<Option>40<Option>41<Option>42
											<Option>44<Option>45<Option>46<Option>47<Option>48<Option>49<Option>50<Option>51<Option>52
											<Option>53<Option>54<Option>55<Option>56<Option>57<Option>58<Option>59<Option>60<Option>61<Option>62
											<Option>63<Option>64
											<Option>65<Option>67<Option>70<Option>71<Option>72<Option>73<Option>75<Option>76<Option>77<Option>78
											<Option>81<Option>82<Option>703<Option>804<Option>1304<Option>2708<Option>3901<Option>3902<Option>3905
											<Option>4005<Option>5102<Option>5103<Option>8201
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=B&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier B: </td>
										<td ><% Do While Not oRSBSec.EOF%><%=oRSBSec("AgValue")%> - <%oRSBSec.MoveNext
										Loop%>
										<Select name=txtUnacceptBSec>
											<Option>
											<Option>5<Option>7<Option>8<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18
											<Option>21<Option>22<Option>27<Option>35<Option>37<Option>38<Option>39<Option>40<Option>41<Option>42
											<Option>44<Option>45<Option>46<Option>47<Option>48<Option>49<Option>50<Option>51<Option>52
											<Option>53<Option>54<Option>55<Option>56<Option>57<Option>58<Option>59<Option>60<Option>61<Option>62
											<Option>63<Option>64
											<Option>65<Option>67<Option>70<Option>71<Option>72<Option>73<Option>75<Option>76<Option>77<Option>78
											<Option>81<Option>82<Option>703<Option>804<Option>1304<Option>2708<Option>3901<Option>3902<Option>3905
											<Option>4005<Option>5102<Option>5103<Option>8201
											</Select>
										<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=B&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all BW: </td>
								<td ><% Do While Not oRSBW.EOF%><%=oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%>
										<Select name=txtUnacceptBW>
											<Option>
											<Option>4<Option>6
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=BW&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
								</td>
								<td bgcolor="#dbdbdb">2nd tier BW: </td>
								<td ><% Do While Not oRSBWSec.EOF%><%=oRSBWSec("AgValue")%> - <%oRSBWSec.MoveNext
										Loop%>
										<Select name=txtUnacceptBWSec >
											<Option>
											<Option>4<Option>6
											</Select>
								<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=BW&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
								</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all C: </td>
								<td ><% Do While Not oRSCW.EOF%><%=oRSCW("AgValue")%> - <%oRSCW.MoveNext
										Loop%>
										<Select name=txtUnacceptCW>
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9<Option>10
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=C&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier C: </td>
								<td ><% Do While Not oRSCWSec.EOF%><%=oRSCWSec("AgValue")%> - <%oRSCWSec.MoveNext
										Loop%>
										<Select name=txtUnacceptCWSec ID="Select4">
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9<Option>10
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=C&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DPA1: </td>
								<td ><% Do While Not oRSDPA.EOF%><%=oRSDPA("AgValue")%> - <%oRSDPA.MoveNext
										Loop%>
										<Select name=txtUnacceptDPA>
											<option>
											<option>01
											<option>02
											<option>03
											<option>04
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DPA1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DPA1: </td>
								<td ><% Do While Not oRSDPASec.EOF%><%=oRSDPASec("AgValue")%> - <%oRSDPASec.MoveNext
										Loop%>
										<Select name=txtUnacceptDPASec >
											<option>
											<option>01
											<option>02
											<option>03
											<option>04
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DPA1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DPB1: </td>
								<td ><% Do While Not oRSDP.EOF%><%=oRSDP("AgValue")%> - <%oRSDP.MoveNext
										Loop%>
										<Select name=txtUnacceptDP>
											<option>
											<option>01:01
											<option>02:01
											<option>02:02
											<option>03:01
											<option>04:01
											<option>04:02
											<option>05:01
											<option>06:01
											<option>09:01
											<option>10:01
											<option>11:01
											<option>13:01
											<option>14:01
											<option>15:01
											<option>16:01
											<option>17:01
											<option>18:01
											<option>19:01
											<option>20:01
											<option>21:01
											<option>22:01
											<option>23:01
											<option>24:01
											<option>26:01
											<option>27:01
											<option>28:01
											<option>31:01
											<option>35:01
											<option>39:01
											<option>40:01
											<option>104:01
											<option>105:01
											<option>107:01
											<option>131:01
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DPB1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DPB1: </td>
								<td ><% Do While Not oRSDPSec.EOF%><%=oRSDPSec("AgValue")%> - <%oRSDPSec.MoveNext
										Loop%>
										<Select name=txtUnacceptDPSec >
											<option>
											<option>01:01
											<option>02:01
											<option>02:02
											<option>03:01
											<option>04:01
											<option>04:02
											<option>05:01
											<option>06:01
											<option>09:01
											<option>10:01
											<option>11:01
											<option>13:01
											<option>14:01
											<option>15:01
											<option>16:01
											<option>17:01
											<option>18:01
											<option>19:01
											<option>20:01
											<option>21:01
											<option>22:01
											<option>23:01
											<option>24:01
											<option>26:01
											<option>27:01
											<option>28:01
											<option>31:01
											<option>35:01
											<option>39:01
											<option>40:01
											<option>104:01
											<option>105:01
											<option>107:01
											<option>131:01
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DPB1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" nowrap>List all DQA1:</td>
								<td ><% Do While Not oRSDQA1.EOF%><%=oRSDQA1("AgValue")%> - <%oRSDQA1.MoveNext
										Loop%>
										<Select name=txtUnacceptDQA1>
											<Option>
											<option>01
											<option>01:01
											<option>01:02
											<option>01:03
											<option>01:04
											<option>01:05
											<option>01:06
											<option>01:07
											<option>01:08
											<option>01:09
											<option>01:10
											<option>01:11
											<option>01:12
											<option>02
											<option>02:01
											<option>03
											<option>03:01
											<option>03:02
											<option>03:03
											<option>04
											<option>04:01
											<option>04:02
											<option>04:03N
											<option>04:04
											<option>05
											<option>05:01
											<option>05:02
											<option>05:03
											<option>05:04
											<option>05:05
											<option>05:06
											<option>05:07
											<option>05:08
											<option>05:09
											<option>05:10
											<option>05:11
											<option>06
											<option>06:01
											<option>06:02
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DQA1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb" nowrap>2nd tier DQA1:</td>
								<td ><% Do While Not oRSDQA1Sec.EOF%><%=oRSDQA1Sec("AgValue")%> - <%oRSDQA1Sec.MoveNext
										Loop%>
										<Select name=txtUnacceptDQA1Sec >
											<Option>
											<option>01
											<option>01:01
											<option>01:02
											<option>01:03
											<option>01:04
											<option>01:05
											<option>01:06
											<option>01:07
											<option>01:08
											<option>01:09
											<option>01:10
											<option>01:11
											<option>01:12
											<option>02
											<option>02:01
											<option>03
											<option>03:01
											<option>03:02
											<option>03:03
											<option>04
											<option>04:01
											<option>04:02
											<option>04:03N
											<option>04:04
											<option>05
											<option>05:01
											<option>05:02
											<option>05:03
											<option>05:04
											<option>05:05
											<option>05:06
											<option>05:07
											<option>05:08
											<option>05:09
											<option>05:10
											<option>05:11
											<option>06
											<option>06:01
											<option>06:02
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DQA1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DQB1: </td>
								<td ><% Do While Not oRSDQ.EOF%><%=oRSDQ("AgValue")%> - <%oRSDQ.MoveNext
										Loop%>
										<Select name=txtUnacceptDQ>
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DQB1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DQB1: </td>
								<td ><% Do While Not oRSDQSec.EOF%><%=oRSDQSec("AgValue")%> - <%oRSDQSec.MoveNext
										Loop%>
										<Select name=txtUnacceptDQSec >
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DQB1&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DR: </td>
								<td ><% Do While Not oRSDR.EOF%><%=oRSDR("AgValue")%> - <%oRSDR.MoveNext
										Loop%>
										<Select name=txtUnacceptDR>
											<option>
											<option>01<option>01:01<option>01:02<option>01:03<option>02<option>03<option>03:01<option>03:02<option>03:03
											<option>04<option>04:01<option>04:02<option>04:03<option>04:04<option>04:05<option>04:06<option>04:07<option>04:10<option>04:11
											<option>05<option>06<option>07<option>08<option>08:01<option>08:02<option>06:03<option>08:07
											<option>09<option>09:01<option>09:02<option>10<option>11<option>11:01<option>11:03<option>11:04
											<option>12<option>12:01<option>12:02<option>13<option>13:01<option>13:02<option>13:03<option>13:05
											<option>14<option>14:01<option>14:02<option>14:03<option>14:04<option>14:05<option>14:06<option>14:54
											<option>15<option>15:01<option>15:02<option>15:03<option>16<option>16:01<option>16:02<option>17<option>18
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DR: </td>
								<td ><% Do While Not oRSDRSec.EOF%><%=oRSDRSec("AgValue")%> - <%oRSDRSec.MoveNext
										Loop%>
										<Select name=txtUnacceptDRSec >
											<option>
											<option>01<option>01:01<option>01:02<option>01:03<option>02<option>03<option>03:01<option>03:02<option>03:03
											<option>04<option>04:01<option>04:02<option>04:03<option>04:04<option>04:05<option>04:06<option>04:07<option>04:10<option>04:11
											<option>05<option>06<option>07<option>08<option>08:01<option>08:02<option>06:03<option>08:07
											<option>09<option>09:01<option>09:02<option>10<option>11<option>11:01<option>11:03<option>11:04
											<option>12<option>12:01<option>12:02<option>13<option>13:01<option>13:02<option>13:03<option>13:05
											<option>14<option>14:01<option>14:02<option>14:03<option>14:04<option>14:05<option>14:06<option>14:54
											<option>15<option>15:01<option>15:02<option>15:03<option>16<option>16:01<option>16:02<option>17<option>18
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DR&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DR51: </td>
								<td ><% Do While Not oRSDR51.EOF%><%=oRSDR51("AgValue")%> - <%oRSDR51.MoveNext
										Loop%>
										<Select name=txtUnacceptDR51>
											<option>
											<option>51<option>5*01<option>5*01:01<option>5*01:02<option>5*02<option>5*02:02
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR51&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DR51: </td>
								<td ><% Do While Not oRSDR51Sec.EOF%><%=oRSDR51Sec("AgValue")%> - <%oRSDR51Sec.MoveNext
										Loop%>
										<Select name=txtUnacceptDR51Sec >
											<option>
											<option>51<option>5*01<option>5*01:01<option>5*01:02<option>5*02<option>5*02:02
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DR51&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DR52: </td>
								<td ><% Do While Not oRSDR52.EOF%><%=oRSDR52("AgValue")%> - <%oRSDR52.MoveNext
										Loop%>
										<Select name=txtUnacceptDR52>
											<option>
											<option>52<option>3*01<option>3*01:01<option>3*02<option>3*02:01<option>3*02:02<option>3*03<option>3*03:01
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR52&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DR52: </td>
								<td ><% Do While Not oRSDR52Sec.EOF%><%=oRSDR52Sec("AgValue")%> - <%oRSDR52Sec.MoveNext
										Loop%>
										<Select name=txtUnacceptDR52Sec >
											<option>
											<option>52<option>3*01<option>3*01:01<option>3*02<option>3*02:01<option>3*02:02<option>3*03<option>3*03:01
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DR52&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">List all DR53: </td>
								<td ><% Do While Not oRSDR53.EOF%><%=oRSDR53("AgValue")%> - <%oRSDR53.MoveNext
										Loop%>
										<Select name=txtUnacceptDR53>
											<option>
											<option>53<option>4*01<option>4*01:01<option>4*01:03
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR53&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
								<td bgcolor="#dbdbdb">2nd tier DR53: </td>
								<td ><% Do While Not oRSDR53Sec.EOF%><%=oRSDR53Sec("AgValue")%> - <%oRSDR53Sec.MoveNext
										Loop%>
										<Select name=txtUnacceptDR53Sec >
											<option>
											<option>53<option>4*01<option>4*01:01<option>4*01:03
											</Select>
											<%If FullAccess then%><a href="deleteAntigenSec.asp?Antigen=DR53&ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>">Delete</a><%End If%>
										</td>
							</tr>
							<tr></tr>
							<tr><td ></td>
								<td colspan="5">Comment:<br><textarea rows=8 cols=80 name=txtAntigenCmt style="font:10pt Arial"><%=objRS("AntigenCmt")%></textarea></td>
							</tr>
							<tr><td></td>
								<td colspan="5">Crossmatch:
								<Select name=txtCrossMatchRqed>
								<Option>
								<Option Value="Yes" <%If objRS("CrossMatchRqed")="Yes" Then Response.Write "Selected"%>>Required
								<Option Value="VXM" <%If objRS("CrossMatchRqed")="VXM" Then Response.Write "Selected"%>>Virtual Crossmatch
								<Option Value="No" <%If objRS("CrossMatchRqed")="No" Then Response.Write "Selected"%>>No Crossmatch
								</Select>
							</tr>
							<tr><td></td>
								<td colspan="5">Draw Cycle:
								<Select name=txtPRADrawCycle>
								<Option <% If objRS("PRADrawCycle")="" Then Response.Write "Selected"%>>
								<Option <% If objRS("PRADrawCycle")="Monthly" Then Response.Write "Selected"%>>Monthly
								<Option <% If objRS("PRADrawCycle")="Quarterly" Then Response.Write "Selected"%>>Quarterly
								</Select>
							</tr>
							</table>
							<%If FullAccess Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
							<hr width=670 align=left>
							<Table border=0 cellpadding="0" cellspacing="0" width="670">
							<tr valign=top><td rowspan="2"><p><font face="Arial Black">CPRA</font></p></td>
								<td colspan="5"></td>
							</tr>

							<tr>
								<td colspan="2">

								<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * from LungPRA Where ReferralID ="&Request.QueryString ("Referral")&" order by PRADate desc", oConn,1,3
								%>
								<Table border=1 cellpadding="0" cellspacing="0">
								<tr><td bgcolor="#dbdbdb"  align="center">Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">%</td>
							</tr>
							<tr><td align="center"><input type=text name=txtNewPRADate onBlur="validate_date(this,'PRA Date')" maxlength=10 size=10></td>
								<td><input type=text name=txtNewC maxlength=50 size=3></td>
							</tr>
							<%Do While not objRS1.EOF%>
							<tr><td align="center"><input type=text name="txtPRADate<%=objRS1("PRAID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("PRADate")%>">
							<input type=hidden name="oldPRADate<%=objRS1("PRAID")%>" value="<%=objRS1("PRADate")%>"></td>
							<td><input type=text name="txtC<%=objRS1("PRAID")%>" maxlength=50 size=3 value="<%=objRS1("C")%>">
							<input type=hidden name="oldC<%=objRS1("PRAID")%>" value="<%=objRS1("C")%>"></td>
							</tr>
							<%objRS1.MoveNext
						Loop%>
						</table>
						<%objRS1.Close
						Set objRS1 = Nothing%>
						</td>
						</tr>
					</table>
					<%If FullAccess Then Response.Write "<input type=submit name=btnSubmit value=Save><hr width=670 align=left>"

					Set oRSA = Nothing
					oRSB.Close
					Set oRSB = Nothing
					oRSDP.Close
					Set oRSDP = Nothing
					oRSDR.Close
					Set oRSDR = Nothing
					oRSBW.Close
					Set oRSBW = Nothing
					oRSDQA1.Close
					Set oRSDQA1 = Nothing
					oRSDQ.Close
					Set oRSDQ = Nothing
					oRSCW.Close
					Set oRSCW = Nothing
					oRSASec.Close
					Set oRSASec = Nothing
					oRSBSec.Close
					Set oRSBSec = Nothing
					oRSDRSec.Close
					Set oRSDRSec = Nothing
					oRSBWSec.Close
					Set oRSBWSec = Nothing
					oRSDQSec.Close
					Set oRSDQSec = Nothing
					oRSDQA1Sec.Close
					Set oRSDQA1Sec = Nothing
					oRSCWSec.Close
					Set oRSCWSec = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
		End If

		Sub docUpload(received,docType)
		  If Len(received) > 0 Then
			Set rs = oConn.Execute("SELECT DocID,DocSrc,DocDt,updDt,updBy" & _
			" FROM Docs" & _
			" WHERE PatientID = " & Request.QueryString("ID") & _
			" AND DocType = '" & docType & "'" & _
			" ORDER BY updDt desc")
			If Not rs.EOF Then
				Response.Write "&nbsp;&nbsp;<a href=" & Session("max2url") & "lung/docDownload.aspx?ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & " target=doc><u>Doc uploaded " & rs("updDt") & " by " & rs("updBy") & "</u></a>" & _
				"&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=" & rs("DocID") & "&DocDt=" & rs("DocDt") & "&docType=" & docType & "&docSrc=" & rs("DocSrc") & "'><font size=1 color=black><u>amend</u></font></a>"
			Else
				Response.Write "&nbsp;&nbsp;<a href='" & Session("max2url") & "lung/docUpload.aspx?refUpload=1&ID=" & Request.QueryString("ID") & "&docId=&DocDt=" & Date & "&docType=" & docType & "&docSrc='><font size=1><u>upload doc</u></font></a>"
			End If
			rs.Close
			Set rs = Nothing
		  End If
		End Sub
		UserRS.Close
		Set UserRS=Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		oConn.Close
		Set oConn = Nothing
		%>
	</body>
</html>