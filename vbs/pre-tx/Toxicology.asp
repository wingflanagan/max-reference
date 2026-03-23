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
					Dim sql
					Dim mindRS
					Dim resultAmphet
					Dim resultNicotine
					Dim resultDate
					Dim resultCotinine
					Dim resultBarbiturate
					Dim resultBenzodiazepines
					Dim resultCocaine
					Dim resultAlcohol
					Dim resultMethadone
					Dim resultOpiates
					Dim resultPeth
					Dim resultPhencyclidine
					Dim resultCannabinoids
					Dim resultTricyclicAntidep
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mind
					Dim MRN
					Dim conn_mindh
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")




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

					'Start building the SQL string to update insurance table
						strSQL = "UPDATE Workup SET "

					If Request.Form("txtToxScreening")=1 Then
					    strSQL = strSQL & " ToxScreening = 1"
					Else
					    strSQL = strSQL & " ToxScreening = 0"
					End If

					If Request.Form("txtTHCScreen")=1 Then
					    strSQL = strSQL & ", THCScreen = 1"
					Else
					    strSQL = strSQL & ", THCScreen = 0"
					End If

					If Request.Form("txtAlcoholScreen")=1 Then
					    strSQL = strSQL & ", AlcoholScreen = 1"
					Else
					    strSQL = strSQL & ", AlcoholScreen = 0"
					End If

					If Request.Form("txtNicoCotScreen")=1 Then
					    strSQL = strSQL & ", NicoCotScreen = 1"
					Else
					    strSQL = strSQL & ", NicoCotScreen = 0"
					End If

					    'Set the Where clause
					    strSQL = strSQL & " Where ReferralID =" & Request.QueryString("Referral") &" "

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


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from ToxicologyList where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE ToxicologyList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " RequestedDate = '"& Cstr(Request.Form("txtRequestedDate"&objRS1("ToxID")))&"'"

						If Len(Request.Form("txtShipDate"&objRS1("ToxID")))=0 Then
							strSQL = strSQL & ", ShipDate = Null"
						Else
							strSQL = strSQL & ", ShipDate = '"& Cstr(Request.Form("txtShipDate"&objRS1("ToxID")))&"'"
						End If
						If Len(Request.Form("txtResultDate"&objRS1("ToxID")))>0 Then
						    strSQL = strSQL & ", ResultDate = '"& Cstr(Request.Form("txtResultDate"&objRS1("ToxID")))&"'"
						Else
						    strSQL = strSQL & ", ResultDate = Null"
						End If

						If Len(Request.Form("txtUWResultDate"&objRS1("ToxID")))>0 Then
							strSQL = strSQL & ", UWResultDate = '"& Cstr(Request.Form("txtUWResultDate"&objRS1("ToxID")))&"'"
						Else
						    strSQL = strSQL & ", UWResultDate = Null"
						End If
						strSQL = strSQL & ", Amphet = '"& Cstr(Request.Form("txtAmphet"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Nicotine = '"& Cstr(Request.Form("txtNicotine"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Cotinine = '"& Cstr(Request.Form("txtCotinine"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Barbiturate = '"& Cstr(Request.Form("txtBarbiturate"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Benzodiazepines = '"& Cstr(Request.Form("txtBenzodiazepines"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Cocaine = '"& Cstr(Request.Form("txtCocaine"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Alcohol = '"& Cstr(Request.Form("txtAlcohol"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Methadone = '"& Cstr(Request.Form("txtMethadone"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Opiates = '"& Cstr(Request.Form("txtOpiates"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Phencyclidine = '"& Cstr(Request.Form("txtPhencyclidine"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", Cannabinoids = '"& Cstr(Request.Form("txtCannabinoids"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", TricyclicAntidep = '"& Cstr(Request.Form("txtTricyclicAntidep"&objRS1("ToxID")))&"'"
						strSQL = strSQL & ", LabPlace = '"& Cstr(newstr(Request.Form("txtLabPlace"&objRS1("ToxID"))))&"'"
                        strSQL = strSQL & ", PEth = '"& Cstr(newstr(Request.Form("txtPEth"&objRS1("ToxID"))))&"'"

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("ToxID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ToxID =" & objRS1("ToxID")&") "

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



					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewRequestedDate"))>0 Then



						'Start building the SQL string
						strInsert = "Insert into ToxicologyList (ReferralID, RequestedDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewRequestedDate"))&"' "

						If Len(Request.Form("txtNewShipDate"))>0 Then
						strInsert = strInsert & ", ShipDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewShipDate"))&"' "
						End If

						If Len(Request.Form("txtNewResultDate"))>0 Then
						strInsert = strInsert & ", ResultDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewResultDate"))&"' "
						End If

						If len(objRS2("Laboratory"))>0 then
						strInsert = strInsert & ", LabPlace"
						strValues = strValues &", '" & Cstr(objRS2("Laboratory"))&"' "
						End If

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

					objRS1.Close
					Set objRS1 = Nothing


				End If






' *******************************************************************************************************
' * Step2: Display the UNOSActiv list of a selected patient from scrollbar
' *******************************************************************************************************




					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3



		%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qToxicologyList"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute


					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

				    If FullAccess then%>
				    <Table border=0 cellpadding="0" cellspacing="0" width="100%">
				    <tr><td><form target="report"  action="../reports/letterToxicology.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						       <input type=submit name=btnSubmit value="Tox Screen Request Letter" >
				            </form></td>
				        <td><form target="report"  action="../reports/letterToxicologySelf.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						       <input type=submit name=btnSubmit value="Tox Screen Self-report Letter" >
				             </form></td>
				    </tr>
				    </Table>


					<%End If%>



					<form action="Toxicology.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td><font face="Arial Black"><input type=checkbox name="txtToxScreening" value=1 <%if objRS("ToxScreening") then Response.Write "CHECKED"%>> Toxicology Screenings</font> <i>(Check if currently screened for toxicology)</i></td>
					    <td>Screened for:
					    <br /><input type=checkbox name="txtTHCScreen" value=1 <%if objRS("THCScreen") then Response.Write "CHECKED"%>> THC
					    <br /><input type=checkbox name="txtAlcoholScreen" value=1 <%if objRS("AlcoholScreen") then Response.Write "CHECKED"%>> Alcohol
					    <br /><input type=checkbox name="txtNicoCotScreen" value=1 <%if objRS("NicoCotScreen") then Response.Write "CHECKED"%>> Nicotine/Cotinine</td>
					</tr>
					</Table>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="10%" align="center"><font size="-2">Shipped Date</td>
							    <td bgcolor="#dbdbdb" width="10%" align="center"><font size="-2">Requested Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="10%" align="center"><font size="-2">External Result Date</td>
								<td bgcolor="#dbdbdb" width="10%" align="center"><font size="-2">UW Result Date</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Amphet</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Nicotine</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Cotinine</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Barbiturate</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Benzodia.</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Cocaine</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Alcohol</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Methadone</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Opiates</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Phencyclidine</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Cannabinoids</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">Tricyclic Antidepres.</td>
								<td bgcolor="#dbdbdb" width="5%" align="center"><font size="-2">PEth</td>
								<td bgcolor="#dbdbdb" width="10%" align="center"><font size="-2">Outside Lab</td>
								<td bgcolor="#dbdbdb" width="20%" align="center"><font size="-2">Comments</td>

							</tr>
							<tr>
								<td align="center"><font size="-2"><input type=text name=txtNewShipDate onBlur="validate_date(this,'Shipped Date')" maxlength=10 size=10 ></td>
								<td align="center"><font size="-2"><input type=text name=txtNewRequestedDate onBlur="validate_date(this,'Requested Date')" maxlength=10 size=10 ID="Text3"></td>
								<td align="center"><font size="-2"><input type=text name=txtNewResultDate onBlur="validate_date(this,'Result Date')" maxlength=10 size=10 ID="Text1"></td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>
								<td align="center"><font size="-2">&nbsp;</td>

							</tr>
							<%Do While not objRS4.EOF
							resultAmphet = ""
							resultNicotine = ""
							resultCotinine = ""
							resultDate = ""
							resultBarbiturate= ""
					        resultBenzodiazepines= ""
					        resultCocaine= ""
					        resultAlcohol= ""
					        resultMethadone= ""
					        resultOpiates= ""
					        resultPhencyclidine= ""
					        resultCannabinoids= ""
					        resultTricyclicAntidep= ""
					        resultPeth= ""

	'If tox result has not been entered


				 sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm < dateadd(d,15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.collect_dttm > dateadd(d,-15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UNICQL','UCOTQL')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm"

            		Set MindRS = conn_mind.Execute(sql)
            		Do While not MindRS.EOF
            		resultDate = MindRS("collect_dttm")
            		If MindRS("code")="UNICQL" and Len(MindRS("result_txt")) > 0 Then
					     resultNicotine = MindRS("result_txt")
					End If
	                If MindRS("code")="UCOTQL" and Len(MindRS("result_txt")) > 0 Then
					     resultCotinine = MindRS("result_txt")
	                End If
					MindRS.MoveNext
				    Loop

					mindRS.Close
					Set mindRS = Nothing

            		If resultNicotine="" then
            		        Set MindRS = conn_mindh.Execute(sql)
            		        Do While not MindRS.EOF
            		        resultDate = MindRS("collect_dttm")
            		        If MindRS("code")="UNICQL" and Len(MindRS("result_txt")) > 0 Then
					             resultNicotine = MindRS("result_txt")
					        End If
					        If MindRS("code")="UCOTQL" and Len(MindRS("result_txt")) > 0 Then
					             resultCotinine = MindRS("result_txt")
					        End If
					        MindRS.MoveNext
				            Loop

					        mindRS.Close
					        Set mindRS = Nothing
					End If




					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm < dateadd(d,15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.collect_dttm > dateadd(d,-15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UBRBQL','UBNZQL','UCOCQL','UETOH','UMDNQL','UOPIQL','UPCPQL','UTHCQL','UTRIQL','UAMTQL')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm"

            		Set MindRS = conn_mind.Execute(sql)
            		Do While not MindRS.EOF
            		resultDate = MindRS("collect_dttm")
            		If MindRS("code")="UBRBQL" and Len(MindRS("result_txt")) > 0 Then
					     resultBarbiturate = MindRS("result_txt")
					End If
	                If MindRS("code")="UBNZQL" and Len(MindRS("result_txt")) > 0 Then
					     resultBenzodiazepines = MindRS("result_txt")
	                End If
	                If MindRS("code")="UCOCQL" and Len(MindRS("result_txt")) > 0 Then
					     resultCocaine = MindRS("result_txt")
	                End If
	                If MindRS("code")="UETOH" and Len(MindRS("result_txt")) > 0 Then
					     resultAlcohol = MindRS("result")&" "&MindRS("result_txt")
	                End If
	                If MindRS("code")="UMDNQL" and Len(MindRS("result_txt")) > 0 Then
					     resultMethadone = MindRS("result_txt")
	                End If
	                If MindRS("code")="UOPIQL" and Len(MindRS("result_txt")) > 0 Then
					     resultOpiates = MindRS("result_txt")
	                End If
	                If MindRS("code")="UPCPQL" and Len(MindRS("result_txt")) > 0 Then
					     resultPhencyclidine = MindRS("result_txt")
	                End If
	                If MindRS("code")="UTHCQL" and Len(MindRS("result_txt")) > 0 Then
					     resultCannabinoids = MindRS("result_txt")
	                End If
	                If MindRS("code")="UTRIQL" and Len(MindRS("result_txt")) > 0 Then
					     resultTricyclicAntidep = MindRS("result_txt")
	                End If
	                If MindRS("code")="UAMTQL" and Len(MindRS("result_txt")) > 0 Then
					     resultAmphet = MindRS("result_txt")
	                End If
					MindRS.MoveNext
				    Loop

					mindRS.Close
					Set mindRS = Nothing

            		If resultBarbiturate="" then
            		        Set MindRS = conn_mindh.Execute(sql)
            		        Do While not MindRS.EOF
            		        resultDate = MindRS("collect_dttm")
            		        If MindRS("code")="UBRBQL" and Len(MindRS("result_txt")) > 0 Then
					             resultBarbiturate = MindRS("result_txt")
					        End If
	                        If MindRS("code")="UBNZQL" and Len(MindRS("result_txt")) > 0 Then
					             resultBenzodiazepines = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UCOCQL" and Len(MindRS("result_txt")) > 0 Then
					             resultCocaine = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UETOH" and Len(MindRS("result_txt")) > 0 Then
					             resultAlcohol = MindRS("result")&" "&MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UMDNQL" and Len(MindRS("result_txt")) > 0 Then
					             resultMethadone = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UOPIQL" and Len(MindRS("result_txt")) > 0 Then
					             resultOpiates = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UPCPQL" and Len(MindRS("result_txt")) > 0 Then
					             resultPhencyclidine = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UTHCQL" and Len(MindRS("result_txt")) > 0 Then
					             resultCannabinoids = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UTRIQL" and Len(MindRS("result_txt")) > 0 Then
					             resultTricyclicAntidep = MindRS("result_txt")
	                        End If
	                        If MindRS("code")="UAMTQL" and Len(MindRS("result_txt")) > 0 Then
					             resultAmphet = MindRS("result_txt")
	                        End If
					        MindRS.MoveNext
				            Loop

					        mindRS.Close
					        Set mindRS = Nothing
			End If

			sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm < dateadd(d,15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.collect_dttm > dateadd(d,-15,'"&objRS4("RequestedDate")&"')" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('RPETHR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm"

            		Set MindRS = conn_mind.Execute(sql)
            		Do While not MindRS.EOF
            		resultDate = MindRS("collect_dttm")
            		If  Len(MindRS("result")) > 0 Then
					     resultPeth = MindRS("result")
					End If

					MindRS.MoveNext
				    Loop

					mindRS.Close
					Set mindRS = Nothing



							%>
							<tr>
								<td align="center"><font size="-2"><input type=text name="txtShipDate<%=objRS4("ToxID")%>" size=10 onBlur="validate_date(this,'Shipped Date')" maxlength=10 value="<%=objRS4("ShipDate")%>"></td>
								<td align="center"><font size="-2"><input type=text name="txtRequestedDate<%=objRS4("ToxID")%>" size=10 onBlur="validate_date(this,'Requested Date')" maxlength=10 value="<%=objRS4("RequestedDate")%>" ID="Text4"></td>

								<td align="left"><font size="-2"><input type=text name="txtResultDate<%=objRS4("ToxID")%>" size=10 onBlur="validate_date(this,'Result Date')" maxlength=10 value="<%=objRS4("ResultDate")%>"></td>

								<%if ISNULL(objRS4("ResultDate")) and len(resultDate)>0 then %>
								<td align="left"><font size="-2"><%=resultDate%></td>
								<input type="hidden" name="txtUWResultDate<%=objRS4("ToxID")%>" value="<%=resultDate%>" >
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultAmphet)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultAmphet,50)%></td>
								<input type="hidden" name="txtAmphet<%=objRS4("ToxID")%>" value="<%=Left(resultAmphet,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtAmphet<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Amphet")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultNicotine)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultNicotine,50)%></td>
								<input type="hidden" name="txtNicotine<%=objRS4("ToxID")%>" value="<%=Left(resultNicotine,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtNicotine<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Nicotine")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultCotinine)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultCotinine,50)%></td>
								<input type="hidden" name="txtCotinine<%=objRS4("ToxID")%>" value="<%=Left(resultCotinine,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtCotinine<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Cotinine")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>


								<%If ISNULL(objRS4("ResultDate")) and len(resultBarbiturate)>0  then%>
								<td align="left"><font size="-2"><%=Left(resultBarbiturate,50)%></td>
								<input type="hidden" name="txtBarbiturate<%=objRS4("ToxID")%>" value="<%=Left(resultBarbiturate,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtBarbiturate<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Barbiturate")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultBenzodiazepines)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultBenzodiazepines,50)%></td>
								<input type="hidden" name="txtBenzodiazepines<%=objRS4("ToxID")%>" value="<%=Left(resultBenzodiazepines,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtBenzodiazepines<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Benzodiazepines")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultCocaine)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultCocaine,50)%></td>
								<input type="hidden" name="txtCocaine<%=objRS4("ToxID")%>" value="<%=Left(resultCocaine,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtCocaine<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Cocaine")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultAlcohol)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultAlcohol,50)%></td>
								<input type="hidden" name="txtAlcohol<%=objRS4("ToxID")%>" value="<%=Left(resultAlcohol,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtAlcohol<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Alcohol")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultMethadone)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultMethadone,50)%></td>
								<input type="hidden" name="txtMethadone<%=objRS4("ToxID")%>" value="<%=Left(resultMethadone,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtMethadone<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Methadone")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultOpiates)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultOpiates,50)%></td>
								<input type="hidden" name="txtOpiates<%=objRS4("ToxID")%>" value="<%=Left(resultOpiates,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtOpiates<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Opiates")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultPhencyclidine)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultPhencyclidine,50)%></td>
								<input type="hidden" name="txtPhencyclidine<%=objRS4("ToxID")%>" value="<%=Left(resultPhencyclidine,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtPhencyclidine<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Phencyclidine")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>

								<%If ISNULL(objRS4("ResultDate")) and len(resultCannabinoids)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultCannabinoids,50)%></td>
								<input type="hidden" name="txtCannabinoids<%=objRS4("ToxID")%>" value="<%=Left(resultCannabinoids,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtCannabinoids<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Cannabinoids")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>


								<%If ISNULL(objRS4("ResultDate")) and len(resultTricyclicAntidep)>0 then%>
								<td align="left"><font size="-2"><%=Left(resultTricyclicAntidep,50)%></td>
								<input type="hidden" name="txtTricyclicAntidep<%=objRS4("ToxID")%>" value="<%=Left(resultTricyclicAntidep,50)%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtTricyclicAntidep<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("TricyclicAntidep")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>


								<%If ISNULL(objRS4("ResultDate")) and len(resultPeth)>0 then%>
								<td align="left"><font size="-2"><%=resultPeth%></td>
								<input type="hidden" name="txtPeth<%=objRS4("ToxID")%>" value="<%=resultPeth%>" >
								<%elseif Len(objRS4("ResultDate"))>0 then %>
								<td align="left"><font size="-2"><input type=text name="txtPeth<%=objRS4("ToxID")%>" size=5 maxlength=50 value="<%=objRS4("Peth")%>"></td>
								<%else %>
								<td align="center"><font size="-2">&nbsp;</td>
								<%end if %>


								<td align="center"><font size="-2"><textarea rows=2 cols=20 name="txtLabPlace<%=objRS4("ToxID")%>" ><%=objRS4("LabPlace")%></textarea>
                               </td>
								<td align="center"><font size="-2"><textarea rows=2 cols=20 name="txtComments<%=objRS4("ToxID")%>" ><%=objRS4("Comments")%></textarea>
                               </td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>

						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>

					<hr>


						<table border=0 cellpadding="0" cellspacing="0" width="100%">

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

		conn_mind.Close
					Set conn_mind = Nothing

					conn_mindh.Close
					Set conn_mindh = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

