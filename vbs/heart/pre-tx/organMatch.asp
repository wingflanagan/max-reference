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

function VCrossMatchRqedChanged(objValue,objField1,objField2) {
  if (objValue == "Yes") {
    document.getElementById(objField1).checked = false;
    document.getElementById(objField2).checked = false;
  }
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
					Dim oRSDR
					Dim oRSDRSec
					Dim sqltextDR
					Dim oRSCW
					Dim oRSCWSec
					Dim sqltextCW
					Dim oRSDPB1
					Dim oRSDPB1Sec
					Dim sqltextDPB1
					Dim oRSDQA1
					Dim oRSDQA1Sec
					Dim sqltextDQA1
					Dim oRSDQB1
					Dim oRSDQB1Sec
					Dim sqltextDQB1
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
					Dim adParamInput,rs
					Function sqlStr(str)
					  sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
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
					objCmd2.CommandText = "qHeartPagePatientInfoReferral"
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

					FullAccess= UserRS("HeartFullAccess")



' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Heart Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxHeartClinical SET "

					'Add the value to the SQL string

					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABO = '" & Request.Form("txtABO") & "'"
					If Len(Request.Form("txtABODate")) > 0 Then
						strSQL = strSQL & ", ABODate = '" & Request.Form("txtABODate") & "'"
					Else
						strSQL = strSQL & ", ABODate = null"
					End If
					strSQL = strSQL & ", ABOAgain = '" & Request.Form("txtABOAgain") & "'"
					If Len(Request.Form("txtABODateAgain")) > 0 Then
						strSQL = strSQL & ", ABODateAgain = '" & Request.Form("txtABODateAgain") & "'"
					Else
						strSQL = strSQL & ", ABODateAgain = null"
					End If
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
					strSQL = strSQL & ", HLADR51 = '"& Cstr(Request.Form("txtHLADR51")) & "' "
					strSQL = strSQL & ", HLADR52 = '" &Cstr(Request.Form("txtHLADR52")) & "' "
					strSQL = strSQL & ", HLADR53 = '"& Cstr(Request.Form("txtHLADR53")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", PSBCAccount = '" &sqlStr(Request.Form("txtPSBCAccount")) & "' "
					If Request.Form("txtVCrossMatchRqed") = "Yes" Then
					  strSQL = strSQL & ", CrossMatchRqed = ''"
					Else
					  strSQL = strSQL & ", CrossMatchRqed = '" &Cstr(Request.Form("txtCrossMatchRqed")) & "' "
					End If
					strSQL = strSQL & ", VCrossMatchRqed = '" &Cstr(Request.Form("txtVCrossMatchRqed")) & "' "
					strSQL = strSQL & ", C1q = '" &sqlStr(Request.Form("txtC1q")) & "' "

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

					saveUA 1,"A",Request("ua1A")
					saveUA 1,"B",Request("ua1B")
					saveUA 1,"BW",Request("ua1BW")
					saveUA 1,"C",Request("ua1C")
					saveUA 1,"DPB1",Request("ua1DPB1")
					saveUA 1,"DQA1",Request("ua1DQA1")
					saveUA 1,"DQB1",Request("ua1DQB1")
					saveUA 1,"DR",Request("ua1DR")
					saveUA 2,"A",Request("ua2A")
					saveUA 2,"B",Request("ua2B")
					saveUA 2,"BW",Request("ua2BW")
					saveUA 2,"C",Request("ua2C")
					saveUA 2,"DPB1",Request("ua2DPB1")
					saveUA 2,"DQA1",Request("ua2DQA1")
					saveUA 2,"DQB1",Request("ua2DQB1")
					saveUA 2,"DR",Request("ua2DR")

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from HeartPRA where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF
					  If Len(Request.Form("txtPRADate"&objRS1("PRAID"))) = 0 Then
					    oConn.Execute("DELETE FROM HeartPRA WHERE PRAID = " & objRS1("PRAID"))
					  Else
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE HeartPRA SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PRADate = '"& Request.Form("txtPRADate"&objRS1("PRAID"))&"'"

						strSQL = strSQL & ", C = '"& sqlStr(Request.Form("txtC"&objRS1("PRAID")))&"'"
						strSQL = strSQL & ", C1q = '"& sqlStr(Request.Form("txtC1q"&objRS1("PRAID")))&"'"
						strSQL = strSQL & ", Desen = '"& sqlStr(Request.Form("txtDesen"&objRS1("PRAID")))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (PRAID =" & objRS1("PRAID")&") "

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
					  objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing


					If Len(Request.Form("txtNewPRADate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into HeartPRA (ReferralID, PRADate"
						strValues = "Values (" &Request.QueryString("Referral") & ", '" & Request.Form("txtNewPRADate")&"' "
						strInsert = strInsert & ", C"
						strValues = strValues &", '" & sqlStr(Request.Form("txtNewC"))&"' "
						strInsert = strInsert & ", C1q"
						strValues = strValues &", '" & sqlStr(Request.Form("txtNewC1q"))&"' "
						strInsert = strInsert & ", Desen"
						strValues = strValues &", '" & sqlStr(Request.Form("txtNewDesen"))&"' "

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
					End If



			End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qHeartPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="670">
						<tr>
							<td><form action="organMatch.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="1" width="670" ID="Table1">
						<tr>
							<td width=125><p><font face="Arial Black">Blood Work</font></p></td>
							<td bgcolor="#dbdbdb" width=37%><font color="Purple">ABO:</font>
							<Select name=txtABO ID="Select1">
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABO")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABO")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABO")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABO")="A2B" Then Response.Write "Selected"%>>A2B
											</Select>
							&nbsp;Drawn: <input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>" ID="Text1"></td>
							</tr><tr><td></td>
							<td bgcolor="#dbdbdb" width=37%><font color="Purple">ABO:</font>
							<Select name=txtABOAgain ID="Select1">
											<Option <% If objRS("ABOAgain")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABOAgain")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABOAgain")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABOAgain")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABOAgain")="AB" Then Response.Write "Selected"%>>AB
											<Option <% If objRS("ABOAgain")="A1" Then Response.Write "Selected"%>>A1
											<Option <% If objRS("ABOAgain")="A2" Then Response.Write "Selected"%>>A2
											<Option <% If objRS("ABOAgain")="A1B" Then Response.Write "Selected"%>>A1B
											<Option <% If objRS("ABOAgain")="A2B" Then Response.Write "Selected"%>>A2B
											</Select>
							&nbsp;Drawn: <input type=text name="txtABODateAgain" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODateAgain")%>" ID="Text1"></td>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">Crossmatch Required:</td>
								<td><input type=radio name=txtCrossMatchRqed id=CrossMatchRqedYes value=Yes <%If objRS("CrossMatchRqed")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtCrossMatchRqed id=CrossMatchRqedNo value=No <%If objRS("CrossMatchRqed")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">Virtual Crossmatch Required:</td>
								<td><input type=radio name=txtVCrossMatchRqed value=Yes <%If objRS("VCrossMatchRqed")="Yes" Then Response.Write "CHECKED"%> onchange="VCrossMatchRqedChanged(this.value,'CrossMatchRqedYes','CrossMatchRqedNo')">Yes
								<input type=radio name=txtVCrossMatchRqed value=No <%If objRS("VCrossMatchRqed")="No" Then Response.Write "CHECKED"%>>No</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb">Rhesus:</td>
							<td ><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%>>POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%>>NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%>>UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb" nowrap>Puget Sound Blood Center Acct #:</td>
								<td><input type=text name="txtPSBCAccount" maxlength=50 size=20 value="<%=objRS("PSBCAccount")%>"></td>
							</tr>
							</table>
							<hr width=670 align=left>
							<table border=0 cellpadding="1" cellspacing="1">
							<tr><td width=125><font face="Arial Black">UAs</td>
							<td bgcolor="#dbdbdb" nowrap>A:</td>
							<td><input type=text name=ua1A value="<%=getUA(1,"A")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>B:</td>
							<td><input type=text name=ua1B value="<%=getUA(1,"B")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>BW:</td>
							<td><input type=text name=ua1BW value="<%=getUA(1,"BW")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>C:</td>
							<td><input type=text name=ua1C value="<%=getUA(1,"C")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DPB1:</td>
							<td><input type=text name=ua1DPB1 value="<%=getUA(1,"DPB1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DQA1:</td>
							<td><input type=text name=ua1DQA1 value="<%=getUA(1,"DQA1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DQB1:</td>
							<td><input type=text name=ua1DQB1 value="<%=getUA(1,"DQB1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DR:</td>
							<td><input type=text name=ua1DR value="<%=getUA(1,"DR")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							</table>
							<table border=0 cellpadding="1" cellspacing="1">
							<tr><td width=125><font face="Arial Black">Weak UAs</td>
							<td bgcolor="#dbdbdb" nowrap>A:</td>
							<td><input type=text name=ua2A value="<%=getUA(2,"A")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>B:</td>
							<td><input type=text name=ua2B value="<%=getUA(2,"B")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>BW:</td>
							<td><input type=text name=ua2BW value="<%=getUA(2,"BW")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>C:</td>
							<td><input type=text name=ua2C value="<%=getUA(2,"C")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DPB1:</td>
							<td><input type=text name=ua2DPB1 value="<%=getUA(2,"DPB1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DQA1:</td>
							<td><input type=text name=ua2DQA1 value="<%=getUA(2,"DQA1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DQB1:</td>
							<td><input type=text name=ua2DQB1 value="<%=getUA(2,"DQB1")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb" nowrap>DR:</td>
							<td><input type=text name=ua2DR value="<%=getUA(2,"DR")%>" size=110 style="font:8pt Arial"></td>
							</tr>
							</table>
							<hr width=670 align=left>
							<Table cellpadding="0" cellspacing="0">
							<tr valign=top>
								<td width=125><p><font face="Arial Black">PRA</font></p></td>
								<td>
								<Table border=1 cellpadding="0" cellspacing="0">
								<tr>
								<td bgcolor="#dbdbdb" align="center">Date</td>
								<td bgcolor="#dbdbdb" align="center">CPRA</td>
								<td bgcolor="#dbdbdb" align="center">C1q</td>
								<td bgcolor="#dbdbdb" align="center">Desensitization</td>
								</tr>
								<tr>
								<td align="center"><input type=text name=txtNewPRADate onBlur="validate_date(this,'PRA Date')" maxlength=10 size=10></td>
								<td><input type=text name=txtNewC maxlength=50 size=8 >%</td>
								<td><input type=text name=txtNewC1q maxlength=50 size=8 >%</td>
								<td align=center><input type=text name=txtNewDesen maxlength=50 size=8 ></td>
								</tr>
								<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * from HeartPRA Where ReferralID ="&Request.QueryString ("Referral")&" order by PRADate desc", oConn,1,3
								Do While not objRS1.EOF%>
									<tr>
									<td align="center"><input type=text name="txtPRADate<%=objRS1("PRAID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("PRADate")%>"></td>
									<td><input type=text name="txtC<%=objRS1("PRAID")%>" maxlength=50 size=8 value="<%=objRS1("C")%>">%</td>
									<td><input type=text name="txtC1q<%=objRS1("PRAID")%>" maxlength=50 size=8 value="<%=objRS1("C1q")%>">%</td>
									<td align=center><input type=text name="txtDesen<%=objRS1("PRAID")%>" maxlength=50 size=8 value="<%=objRS1("Desen")%>"></td>
									</tr>
								<%objRS1.MoveNext
								Loop%>
								</table>
								<%objRS1.Close
								Set objRS1 = Nothing%>
								</table>
								</td>
							</tr>
							</table>
							<hr width=670 align=left>
							<Table border=0 cellpadding="0" cellspacing="1" width="670" ID="Table1">
							<tr valign=top>
							<td width=125><font face="Arial Black">C1q</td>
								<td colspan=2><textarea rows=4 cols=90 maxlength=4000 style="font:10pt Arial" name=txtC1q><%=objRS("C1q")%></textarea></td>
							</tr>
							</table>
							<hr width=670 align=left>
							<table border=0 cellpadding="0" cellspacing="0" width="670">
							<tr>
							<td>
								<%If FullAccess then%>
									<input type=submit name=btnSubmit value="Save">
									<Input Type="reset" Value="Reset">
								<%End If%>
								</form>
							</td>
							</tr>
							</table>
					<%
					Function getUA(AntigenTier,AntigenType)
						Set rs = oConn.Execute("SELECT Antigens FROM HeartUA" & _
						" WHERE ReferralID = " & Request.QueryString("Referral") & _
						" AND AntigenTier = " & AntigenTier & _
						" AND AntigenType = '" & AntigenType & "'")
						If Not rs.EOF Then getUA = rs(0)
						rs.Close
						Set rs = Nothing
					End Function

					Function saveUA(AntigenTier,AntigenType,Antigens)
						oConn.Execute("DELETE FROM HeartUA" & _
						" WHERE ReferralID = " & Request.QueryString("Referral") & _
						" AND AntigenTier = " & AntigenTier & _
						" AND AntigenType = '" & AntigenType & "'")
						oConn.Execute("INSERT INTO HeartUA VALUES (" & Request.QueryString("Referral") & "," & AntigenTier & ",'" & AntigenType & "','" & sqlStr(Antigens) & "')")
					End Function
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
	</body>
</html>