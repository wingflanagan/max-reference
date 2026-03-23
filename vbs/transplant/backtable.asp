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
					Dim ColdMinutes
					Dim ColdRealMinutes
					Dim ColdHours
					Dim TotalMinutes
					Dim TotalRealMinutes
					Dim TotalHours
					Dim objParm1
					Dim objParm2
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
					FullAccess= False
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")
                    
                    If not UserRS.EOF then
                    FullAccess= True
                    End if
					UserRS.Close
					Set UserRS=Nothing
					
					If Session("user_id")="mpeccoud" or Session("user_id")="kamis"   then
					FullAccess= True
					End If

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", BacktableSurgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					
					If Len(Request.Form("txtBacktableDate"))=0 Then
						strSQL = strSQL & ", BacktableDate = Null"
					Else
						strSQL = strSQL & ", BacktableDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtBacktableDate")) & "'"
					End If
					
					If Request.Form("txtAttendingPresent") = 1 Then
					strSQL = strSQL & ", BacktableAttendingPresent = 1 "
					Else
					strSQL = strSQL & ", BacktableAttendingPresent = 0 "
					End If
					
					strSQL = strSQL & ", BacktableSurgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					If Request.Form("txtBacktableScrubbed1") = 1 Then
					strSQL = strSQL & ", BacktableScrubbed1 = 1 "
					Else
					strSQL = strSQL & ", BacktableScrubbed1 = 0 "
					End If
					strSQL = strSQL & ", BacktableSurgeon2ID2 = '" &Cstr(Request.Form("cboSurgeon2ID2")) & "'"
					If Request.Form("txtBacktableScrubbed2") = 1 Then
					strSQL = strSQL & ", BacktableScrubbed2 = 1 "
					Else
					strSQL = strSQL & ", BacktableScrubbed2 = 0 "
					End If
					strSQL = strSQL & ", BacktableSurgeon2ID3 = '" &Cstr(Request.Form("cboSurgeon2ID3")) & "'"
					If Request.Form("txtBacktableScrubbed3") = 1 Then
					strSQL = strSQL & ", BacktableScrubbed3 = 1 "
					Else
					strSQL = strSQL & ", BacktableScrubbed3 = 0 "
					End If
					strSQL = strSQL & ", BacktableResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", BacktableOtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"
					strSQL = strSQL & ", BacktableFindings = '"& Cstr(Request.Form("txtBacktableFindings")) & "'"
					strSQL = strSQL & ", BacktableNormalFindings = '"& Cstr(newstr(Request.Form("txtBacktableNormalFindings"))) & "'"
					strSQL = strSQL & ", BacktableFatExcess = '"& Cstr(Request.Form("txtBacktableFatExcess")) & "'"
					strSQL = strSQL & ", BacktableFatExcessComment = '"& Cstr(newstr(Request.Form("txtBacktableFatExcessComment"))) & "'"
					If Request.Form("chkBacktableInvestingPeriHep")=1 Then
						strSQL = strSQL & ", BacktableInvestingPeriHep = 1"
					Else
					strSQL = strSQL & ", BacktableInvestingPeriHep = 0"
					End If		
					strSQL = strSQL & ", BacktableDissectingHepArteryComment = '"& Cstr(newstr(Request.Form("txtBacktableDissectingHepArteryComment"))) & "'"
					If Request.Form("chkBacktableDissectingHepArtery")=1 Then
						strSQL = strSQL & ", BacktableDissectingHepArtery = 1"
					Else
					strSQL = strSQL & ", BacktableDissectingHepArtery = 0"
					End If				
					
					If Request.Form("chkBacktableInvestingPeriRenal")=1 Then
						strSQL = strSQL & ", BacktableInvestingPeriRenal = 1"
					Else
					strSQL = strSQL & ", BacktableInvestingPeriRenal = 0"
					End If	
					strSQL = strSQL & ", BacktableReconstVessel = '"& Cstr(Request.Form("txtBacktableReconstVessel")) & "'"
					strSQL = strSQL & ", BacktableWhatReconstructed = '"& Cstr(Request.Form("txtBacktableWhatReconstructed")) & "'"
					strSQL = strSQL & ", BacktableSewingHepArtery = '"& Cstr(Request.Form("txtBacktableSewingHepArtery")) & "'"
					strSQL = strSQL & ", BacktableInvestingPeriHepComment = '"& Cstr(newstr(Request.Form("txtBacktableInvestingPeriHepComment"))) & "'"
					strSQL = strSQL & ", BacktableInvestingPeriRenalComment = '"& Cstr(newstr(Request.Form("txtBacktableInvestingPeriRenalComment"))) & "'"
					
					
					strSQL = strSQL & ", BacktableExtendingRenalVeinComment = '"& Cstr(newstr(Request.Form("txtBacktableExtendingRenalVeinComment"))) & "'"
					If Request.Form("chkBacktableExtendingRenalVein")=1 Then
						strSQL = strSQL & ", BacktableExtendingRenalVein = 1"
					Else
					strSQL = strSQL & ", BacktableExtendingRenalVein = 0"
					End If
					
					strSQL = strSQL & ", BacktableSplitLiverComment = '"& Cstr(newstr(Request.Form("txtBacktableSplitLiverComment"))) & "'"
					If Request.Form("chkBacktableSplitLiver")=1 Then
						strSQL = strSQL & ", BacktableSplitLiver = 1"
					Else
					strSQL = strSQL & ", BacktableSplitLiver = 0"
					End If
					If Request.Form("chkBacktableTPA") = 1 Then
					strSQL = strSQL & ", BacktableTPA = 1 "
					Else
					strSQL = strSQL & ", BacktableTPA = 0 "
					End If
					
					strSQL = strSQL & ", BacktableRemovingSpleenComment = '"& Cstr(newstr(Request.Form("txtBacktableRemovingSpleenComment"))) & "'"
					If Request.Form("chkBacktableRemovingSpleen")=1 Then
						strSQL = strSQL & ", BacktableRemovingSpleen = 1"
					Else
					strSQL = strSQL & ", BacktableRemovingSpleen = 0"
					End If
					
					strSQL = strSQL & ", BacktableFlushml = '"& Cstr(Request.Form("txtBacktableFlushml")) & "'"
					strSQL = strSQL & ", BacktableFlush = '"& Cstr(Request.Form("txtBacktableFlush")) & "'"
					strSQL = strSQL & ", BacktableInfo = '"& Cstr(Request.Form("txtBacktableInfo")) & "'"
					strSQL = strSQL & ", BacktableProc1 = '"& Cstr(Request.Form("txtBacktableProc1")) & "'"
					strSQL = strSQL & ", BacktableProc2 = '"& Cstr(Request.Form("txtBacktableProc2")) & "'"
					strSQL = strSQL & ", BacktableProc3 = '"& Cstr(Request.Form("txtBacktableProc3")) & "'"
					strSQL = strSQL & ", BacktableProc4 = '"& Cstr(Request.Form("txtBacktableProc4")) & "'"
					strSQL = strSQL & ", BacktableProcOther = '"& Cstr(newstr(Request.Form("txtBacktableProcOther"))) & "'"
					If Request.Form("txtDxChanged")="Yes" then
					strSQL = strSQL & ", PostPrimDx = '" &Cstr(Request.Form("txtPostPrimDx")) & "'"
					strSQL = strSQL & ", PostPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPostPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PostSecDx = '" &Cstr(Request.Form("txtPostSecDx")) & "'"
					strSQL = strSQL & ", PostSecDxSpecify = '" &Cstr(newstr(Request.Form("txtPostSecDxSpecify"))) & "'"
					strSQL = strSQL & ", PostOtherDx = '" &Cstr(newstr(Request.Form("txtPostOtherDx"))) & "'"
					Else
					strSQL = strSQL & ", PostPrimDx = '" &Cstr(Request.Form("txtPrimDx")) & "'"
					strSQL = strSQL & ", PostPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PostSecDx = '" &Cstr(Request.Form("txtSecDx")) & "'"
					strSQL = strSQL & ", PostSecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					strSQL = strSQL & ", PostOtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
					End IF
					strSQL = strSQL & ", DxChanged = '" &Cstr(Request.Form("txtDxChanged")) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
					objCmd3.CommandText = "qTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="backtable.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>

				<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td colspan="5"><p><font face="Arial Black">Backtable Preparation of Donor Organs</font></p></td>
						</tr>
						<tr><td></td>
						    <td  bgcolor="#dbdbdb">Procedure Date</td>
							<td colspan="3" >
							<input type=text name=txtBacktableDate size=13 onBlur="validate_date(this,'Backtable')" maxlength=10 value=<%=objRS("BacktableDate")%>></td>
							
						</tr>
						<tr></tr>
						<tr>
							<td ><p><font face="Arial Black">Surgical Team</font></p></td>
							<td  bgcolor="#dbdbdb">Attending Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon1ID >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("BacktableSurgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2">
							<input type=radio name=txtAttendingPresent value=1 <% If objRS("BacktableAttendingPresent") Then Response.Write "CHECKED"%> > Present and
							<input type=radio name=txtAttendingPresent value=0 <% If objRS("BacktableAttendingPresent")=False Then Response.Write "CHECKED"%> > immediately available for this operation including the key and critical portions</td>
						
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							
							<td  bgcolor="#dbdbdb">Assistant Surgeons</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("BacktableSurgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtBacktableScrubbed1" value=1 <%if objRS("BacktableScrubbed1") then Response.Write "CHECKED"%> >Assisted due to lack of qualified resident</td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID2 ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("BacktableSurgeon2ID2")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtBacktableScrubbed2" value=1 <%if objRS("BacktableScrubbed2") then Response.Write "CHECKED"%>>Assisted due to lack of qualified resident</td>
						
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, UPIN from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID3 ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("BacktableSurgeon2ID3")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtBacktableScrubbed3" value=1 <%if objRS("BacktableScrubbed3") then Response.Write "CHECKED"%> >Assisted due to lack of qualified resident</td>
							</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Resident Name</td>
							<td width="20%"><input type=text name="txtResidentName" maxlength=50 size=15 value="<%=objRS("BacktableResidentName")%>" ID="Text1"></td>
							<td width="20%" bgcolor="#dbdbdb">Other Name</td>
							<td width="20%"><input type=text name="txtOtherSurgeon" maxlength=50 size=15 value="<%=objRS("BacktableOtherSurgeon")%>" ID="Text2"></td>
						</tr>

					</table>
					<hr color="#191995"> 
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
				<tr><td width="20%" ><p><font face="Arial Black">Procedure</font></p></td>
					<td width="20%" bgcolor="#dbdbdb" align="center">Proc 1</td>
					<td><Select name=txtBacktableProc1 >
											<Option <% If objRS("BacktableProc1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableProc1")="47143 Backbench prep, cadaver, whole liver; w/o trisegment or lobe split" or objRS("BacktableProc1")="47143 Liver backbench prep, cadaver; w/o trisegment or lobe split" Then Response.Write "Selected"%>>47143 Liver backbench prep, cadaver; w/o trisegment or lobe split
											<Option <% If objRS("BacktableProc1")="47144 Backbench prep, cadaver, whole liver; w/trisgement split into grafts" or objRS("BacktableProc1")="47144 Liver backbench prep, cadaver; w/trisgement split into grafts" Then Response.Write "Selected"%>>47144 Liver backbench prep, cadaver; w/trisgement split into grafts
											<Option <% If objRS("BacktableProc1")="47145 Backbench prep, cadaver, whole liver; w/lobe split into grafts" or objRS("BacktableProc1")="47145 Liver backbench prep, cadaver; w/lobe split into grafts" Then Response.Write "Selected"%>>47145 Liver backbench prep, cadaver; w/lobe split into grafts
											<Option <% If objRS("BacktableProc1")="47146 Backbench reconstruction, venous anastomosis" or objRS("BacktableProc1")="47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each" Then Response.Write "Selected"%>>47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each
											<Option <% If objRS("BacktableProc1")="47147 Backbench reconstruction, arterial anastomosis, each" or objRS("BacktableProc1")="47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each" Then Response.Write "Selected"%>>47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each
											<Option <% If objRS("BacktableProc1")="99999 Liver backbench, living donor" Then Response.Write "Selected"%>>99999 Liver backbench, living donor
											<Option <% If objRS("BacktableProc1")="48551 Backbench prep, cadaver pancreas" or objRS("BacktableProc1")="48551 Pancreas backbench prep, cadaveric donor" Then Response.Write "Selected"%>>48551 Pancreas backbench prep, cadaveric donor
											<Option <% If objRS("BacktableProc1")="48552 Backbench recon, venous anastomosis, ea" or objRS("BacktableProc1")="48552 Pancreas backbench reconstruction" Then Response.Write "Selected"%>>48552 Pancreas backbench reconstruction
											<Option <% If objRS("BacktableProc1")="50323 Backbench std prep, cadaver donor" or objRS("BacktableProc1")="50323 Kidney backbench, cadaveric donor" Then Response.Write "Selected"%>>50323 Kidney backbench, cadaveric donor
											<Option <% If objRS("BacktableProc1")="50325 Backbench std prep living donor" or objRS("BacktableProc1")="50325 Kidney backbench, living donor" Then Response.Write "Selected"%>>50325 Kidney backbench, living donor
											<Option <% If objRS("BacktableProc1")="50327 Backbench recon, venous anastomosis ea" or objRS("BacktableProc1")="50327 Kidney backbench reconstruction, venous anastomosis, each" Then Response.Write "Selected"%>>50327 Kidney backbench reconstruction, venous anastomosis, each
											<Option <% If objRS("BacktableProc1")="50328 Backbench recon, arterial anastomosis ea" or objRS("BacktableProc1")="50328 Kidney backbench reconstruction, arterial anastomosis, each" Then Response.Write "Selected"%>>50328 Kidney backbench reconstruction, arterial anastomosis, each
											<Option <% If objRS("BacktableProc1")="50329 Backbench recon, uteral anastomosis ea" or objRS("BacktableProc1")="50329 Kidney backbench reconstruction, uteral anastomosis" Then Response.Write "Selected"%>>50329 Kidney backbench reconstruction, uteral anastomosis
											<Option <% If objRS("BacktableProc1")="44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein" Then Response.Write "Selected"%>>44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein
											<Option <% If objRS("BacktableProc1")="44720 Backbench recon, cadaver, intestine, venous anastomosis ea" Then Response.Write "Selected"%>>44720 Backbench recon, cadaver, intestine, venous anastomosis ea
											<Option <% If objRS("BacktableProc1")="44721 Backbench recon, cadaver, intestine, arterial anastomosis ea" Then Response.Write "Selected"%>>44721 Backbench recon, cadaver, intestine, arterial anastomosis ea
											</Select></td>
				</tr>
				<tr></tr>
				<tr><td ></td>
					<td  bgcolor="#dbdbdb" align="center">Proc 2</td>
					<td><Select name=txtBacktableProc2 >
											<Option <% If objRS("BacktableProc2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableProc2")="47143 Backbench prep, cadaver, whole liver; w/o trisegment or lobe split" or objRS("BacktableProc2")="47143 Liver backbench prep, cadaver; w/o trisegment or lobe split" Then Response.Write "Selected"%>>47143 Liver backbench prep, cadaver; w/o trisegment or lobe split
											<Option <% If objRS("BacktableProc2")="47144 Backbench prep, cadaver, whole liver; w/trisgement split into grafts" or objRS("BacktableProc2")="47144 Liver backbench prep, cadaver; w/trisgement split into grafts" Then Response.Write "Selected"%>>47144 Liver backbench prep, cadaver; w/trisgement split into grafts
											<Option <% If objRS("BacktableProc2")="47145 Backbench prep, cadaver, whole liver; w/lobe split into grafts" or objRS("BacktableProc2")="47145 Liver backbench prep, cadaver; w/lobe split into grafts" Then Response.Write "Selected"%>>47145 Liver backbench prep, cadaver; w/lobe split into grafts
											<Option <% If objRS("BacktableProc2")="47146 Backbench reconstruction, venous anastomosis" or objRS("BacktableProc2")="47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each" Then Response.Write "Selected"%>>47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each
											<Option <% If objRS("BacktableProc2")="47147 Backbench reconstruction, arterial anastomosis, each" or objRS("BacktableProc2")="47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each" Then Response.Write "Selected"%>>47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each
											<Option <% If objRS("BacktableProc2")="99999 Liver backbench, living donor" Then Response.Write "Selected"%>>99999 Liver backbench, living donor
											<Option <% If objRS("BacktableProc2")="48551 Backbench prep, cadaver pancreas" or objRS("BacktableProc2")="48551 Pancreas backbench prep, cadaveric donor" Then Response.Write "Selected"%>>48551 Pancreas backbench prep, cadaveric donor
											<Option <% If objRS("BacktableProc2")="48552 Backbench recon, venous anastomosis, ea" or objRS("BacktableProc2")="48552 Pancreas backbench reconstruction" Then Response.Write "Selected"%>>48552 Pancreas backbench reconstruction
											<Option <% If objRS("BacktableProc2")="50323 Backbench std prep, cadaver donor" or objRS("BacktableProc2")="50323 Kidney backbench, cadaveric donor" Then Response.Write "Selected"%>>50323 Kidney backbench, cadaveric donor
											<Option <% If objRS("BacktableProc2")="50325 Backbench std prep living donor" or objRS("BacktableProc2")="50325 Kidney backbench, living donor" Then Response.Write "Selected"%>>50325 Kidney backbench, living donor
											<Option <% If objRS("BacktableProc2")="50327 Backbench recon, venous anastomosis ea" or objRS("BacktableProc2")="50327 Kidney backbench reconstruction, venous anastomosis, each" Then Response.Write "Selected"%>>50327 Kidney backbench reconstruction, venous anastomosis, each
											<Option <% If objRS("BacktableProc2")="50328 Backbench recon, arterial anastomosis ea" or objRS("BacktableProc2")="50328 Kidney backbench reconstruction, arterial anastomosis, each" Then Response.Write "Selected"%>>50328 Kidney backbench reconstruction, arterial anastomosis, each
											<Option <% If objRS("BacktableProc2")="50329 Backbench recon, uteral anastomosis ea" or objRS("BacktableProc2")="50329 Kidney backbench reconstruction, uteral anastomosis" Then Response.Write "Selected"%>>50329 Kidney backbench reconstruction, uteral anastomosis
											<Option <% If objRS("BacktableProc2")="44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein" Then Response.Write "Selected"%>>44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein
											<Option <% If objRS("BacktableProc2")="44720 Backbench recon, cadaver, intestine, venous anastomosis ea" Then Response.Write "Selected"%>>44720 Backbench recon, cadaver, intestine, venous anastomosis ea
											<Option <% If objRS("BacktableProc2")="44721 Backbench recon, cadaver, intestine, arterial anastomosis ea" Then Response.Write "Selected"%>>44721 Backbench recon, cadaver, intestine, arterial anastomosis ea
											</Select></td>
				</tr>
				<tr></tr>
				<tr><td ></td>
					<td  bgcolor="#dbdbdb" align="center">Proc 3</td>
					<td><Select name=txtBacktableProc3 >
											<Option <% If objRS("BacktableProc3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableProc3")="47143 Backbench prep, cadaver, whole liver; w/o trisegment or lobe split" or objRS("BacktableProc3")="47143 Liver backbench prep, cadaver; w/o trisegment or lobe split" Then Response.Write "Selected"%>>47143 Liver backbench prep, cadaver; w/o trisegment or lobe split
											<Option <% If objRS("BacktableProc3")="47144 Backbench prep, cadaver, whole liver; w/trisgement split into grafts" or objRS("BacktableProc3")="47144 Liver backbench prep, cadaver; w/trisgement split into grafts" Then Response.Write "Selected"%>>47144 Liver backbench prep, cadaver; w/trisgement split into grafts
											<Option <% If objRS("BacktableProc3")="47145 Backbench prep, cadaver, whole liver; w/lobe split into grafts" or objRS("BacktableProc3")="47145 Liver backbench prep, cadaver; w/lobe split into grafts" Then Response.Write "Selected"%>>47145 Liver backbench prep, cadaver; w/lobe split into grafts
											<Option <% If objRS("BacktableProc3")="47146 Backbench reconstruction, venous anastomosis" or objRS("BacktableProc3")="47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each" Then Response.Write "Selected"%>>47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each
											<Option <% If objRS("BacktableProc3")="47147 Backbench reconstruction, arterial anastomosis, each" or objRS("BacktableProc3")="47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each" Then Response.Write "Selected"%>>47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each
											<Option <% If objRS("BacktableProc3")="99999 Liver backbench, living donor" Then Response.Write "Selected"%>>99999 Liver backbench, living donor
											<Option <% If objRS("BacktableProc3")="48551 Backbench prep, cadaver pancreas" or objRS("BacktableProc3")="48551 Pancreas backbench prep, cadaveric donor" Then Response.Write "Selected"%>>48551 Pancreas backbench prep, cadaveric donor
											<Option <% If objRS("BacktableProc3")="48552 Backbench recon, venous anastomosis, ea" or objRS("BacktableProc3")="48552 Pancreas backbench reconstruction" Then Response.Write "Selected"%>>48552 Pancreas backbench reconstruction
											<Option <% If objRS("BacktableProc3")="50323 Backbench std prep, cadaver donor" or objRS("BacktableProc3")="50323 Kidney backbench, cadaveric donor" Then Response.Write "Selected"%>>50323 Kidney backbench, cadaveric donor
											<Option <% If objRS("BacktableProc3")="50325 Backbench std prep living donor" or objRS("BacktableProc3")="50325 Kidney backbench, living donor" Then Response.Write "Selected"%>>50325 Kidney backbench, living donor
											<Option <% If objRS("BacktableProc3")="50327 Backbench recon, venous anastomosis ea" or objRS("BacktableProc3")="50327 Kidney backbench reconstruction, venous anastomosis, each" Then Response.Write "Selected"%>>50327 Kidney backbench reconstruction, venous anastomosis, each
											<Option <% If objRS("BacktableProc3")="50328 Backbench recon, arterial anastomosis ea" or objRS("BacktableProc3")="50328 Kidney backbench reconstruction, arterial anastomosis, each" Then Response.Write "Selected"%>>50328 Kidney backbench reconstruction, arterial anastomosis, each
											<Option <% If objRS("BacktableProc3")="50329 Backbench recon, uteral anastomosis ea" or objRS("BacktableProc3")="50329 Kidney backbench reconstruction, uteral anastomosis" Then Response.Write "Selected"%>>50329 Kidney backbench reconstruction, uteral anastomosis
											<Option <% If objRS("BacktableProc3")="44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein" Then Response.Write "Selected"%>>44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein
											<Option <% If objRS("BacktableProc3")="44720 Backbench recon, cadaver, intestine, venous anastomosis ea" Then Response.Write "Selected"%>>44720 Backbench recon, cadaver, intestine, venous anastomosis ea
											<Option <% If objRS("BacktableProc3")="44721 Backbench recon, cadaver, intestine, arterial anastomosis ea" Then Response.Write "Selected"%>>44721 Backbench recon, cadaver, intestine, arterial anastomosis ea
											</Select></td>
				</tr>
				<tr></tr>
				<tr><td ></td>
					<td  bgcolor="#dbdbdb" align="center">Proc 4</td>
					<td><Select name=txtBacktableProc4 >
											<Option <% If objRS("BacktableProc4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableProc4")="47143 Backbench prep, cadaver, whole liver; w/o trisegment or lobe split" or objRS("BacktableProc4")="47143 Liver backbench prep, cadaver; w/o trisegment or lobe split" Then Response.Write "Selected"%>>47143 Liver backbench prep, cadaver; w/o trisegment or lobe split
											<Option <% If objRS("BacktableProc4")="47144 Backbench prep, cadaver, whole liver; w/trisgement split into grafts" or objRS("BacktableProc4")="47144 Liver backbench prep, cadaver; w/trisgement split into grafts" Then Response.Write "Selected"%>>47144 Liver backbench prep, cadaver; w/trisgement split into grafts
											<Option <% If objRS("BacktableProc4")="47145 Backbench prep, cadaver, whole liver; w/lobe split into grafts" or objRS("BacktableProc4")="47145 Liver backbench prep, cadaver; w/lobe split into grafts" Then Response.Write "Selected"%>>47145 Liver backbench prep, cadaver; w/lobe split into grafts
											<Option <% If objRS("BacktableProc4")="47146 Backbench reconstruction, venous anastomosis" or objRS("BacktableProc4")="47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each" Then Response.Write "Selected"%>>47146 Liver backbench reconstruction, cadaver or living donor, venous anastomosis, each
											<Option <% If objRS("BacktableProc4")="47147 Backbench reconstruction, arterial anastomosis, each" or objRS("BacktableProc4")="47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each" Then Response.Write "Selected"%>>47147 Liver backbench reconstruction, cadaver or living donor, arterial anastomosis, each
											<Option <% If objRS("BacktableProc4")="99999 Liver backbench, living donor" Then Response.Write "Selected"%>>99999 Liver backbench, living donor
											<Option <% If objRS("BacktableProc4")="48551 Backbench prep, cadaver pancreas" or objRS("BacktableProc4")="48551 Pancreas backbench prep, cadaveric donor" Then Response.Write "Selected"%>>48551 Pancreas backbench prep, cadaveric donor
											<Option <% If objRS("BacktableProc4")="48552 Backbench recon, venous anastomosis, ea" or objRS("BacktableProc4")="48552 Pancreas backbench reconstruction" Then Response.Write "Selected"%>>48552 Pancreas backbench reconstruction
											<Option <% If objRS("BacktableProc4")="50323 Backbench std prep, cadaver donor" or objRS("BacktableProc4")="50323 Kidney backbench, cadaveric donor" Then Response.Write "Selected"%>>50323 Kidney backbench, cadaveric donor
											<Option <% If objRS("BacktableProc4")="50325 Backbench std prep living donor" or objRS("BacktableProc4")="50325 Kidney backbench, living donor" Then Response.Write "Selected"%>>50325 Kidney backbench, living donor
											<Option <% If objRS("BacktableProc4")="50327 Backbench recon, venous anastomosis ea" or objRS("BacktableProc4")="50327 Kidney backbench reconstruction, venous anastomosis, each" Then Response.Write "Selected"%>>50327 Kidney backbench reconstruction, venous anastomosis, each
											<Option <% If objRS("BacktableProc4")="50328 Backbench recon, arterial anastomosis ea" or objRS("BacktableProc4")="50328 Kidney backbench reconstruction, arterial anastomosis, each" Then Response.Write "Selected"%>>50328 Kidney backbench reconstruction, arterial anastomosis, each
											<Option <% If objRS("BacktableProc4")="50329 Backbench recon, uteral anastomosis ea" or objRS("BacktableProc4")="50329 Kidney backbench reconstruction, uteral anastomosis" Then Response.Write "Selected"%>>50329 Kidney backbench reconstruction, uteral anastomosis
											<Option <% If objRS("BacktableProc4")="44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein" Then Response.Write "Selected"%>>44715 Backbench prep, cadaver, intestine; w/prep of the superior mesenteric artery and vein
											<Option <% If objRS("BacktableProc4")="44720 Backbench recon, cadaver, intestine, venous anastomosis ea" Then Response.Write "Selected"%>>44720 Backbench recon, cadaver, intestine, venous anastomosis ea
											<Option <% If objRS("BacktableProc4")="44721 Backbench recon, cadaver, intestine, arterial anastomosis ea" Then Response.Write "Selected"%>>44721 Backbench recon, cadaver, intestine, arterial anastomosis ea
											</Select></td>
				</tr>
				<tr></tr>
				<tr><td ></td>
					<td  bgcolor="#dbdbdb" align="center">Proc Other</td>
					<td><textarea rows=4 cols=55 name="txtBacktableProcOther"><%=objRS("BacktableProcOther")%></textarea></td>
				</tr>
				</table>
				<hr color="#191995"> 
				
				<%If  objRS("Organ")="Liver" Then
					
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "reportLOp"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDTx"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("Tx")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					
					
					%>
					
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
					<tr>	<td width="25%"><font face="Arial Black">Pre-Op Diagnosis</font></td>
						<td></td>
					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Primary Liver Dx</td>
						<td><%=objRS1("PrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS1("PrimDx")%>" ID="Hidden3">
									
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS1("PrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS1("PrimDxSpecify")%>" ID="Hidden5">
						
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Liver Dx</td>
									<td><%=objRS1("SecDx")%></td>
								<input type="hidden" name="txtSecDx" value="<%=objRS1("SecDx")%>" ID="Hidden6">
						
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS1("SecDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS1("SecDxSpecify")%>" ID="Hidden7">
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS1("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS1("OtherDx")%>" ID="Hidden8">
						</tr>
						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS1("DxChanged")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS1("DxChanged")="No" or IsNull(objRS1("DxChanged")) Then Response.Write "CHECKED"%> ID="Radio4"> No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>
						
					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Primary Liver Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("LDxCode")&" - "& objRS3("LDx")%>" <% If objRS1("PostPrimDx")=objRS3("LDxCode")&" - "& objRS3("LDx") Then Response.Write "Selected"%>>
							<%=objRS3("LDxCode")&" - "& objRS3("LDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=50 size=64 value="<%=objRS("PostPrimDxSpecify")%>" ID="Text3"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Liver Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("LDxCode")&" - "& objRS3("LDx")%>" <% If objRS1("PostSecDx")=objRS3("LDxCode")&" - "& objRS3("LDx") Then Response.Write "Selected"%>>
							<%=objRS3("LDxCode")&" - "& objRS3("LDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS1("PostSecDxSpecify")%>" ID="Text4"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS1("PostOtherDx")%>" ID="Text5"></td>
						
						</tr>
						</Table>
					
				
		<%ElseIf  objRS("Organ")="Intestine" Then
					
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "reportIOp"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDTx"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("Tx")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					
					
					%>
					
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr>	<td width="25%"><font face="Arial Black">Pre-Op Diagnosis</font></td>
						<td></td>
					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Primary Intestine Dx</td>
						<td><%=objRS1("PrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS1("PrimDx")%>" ID="Hidden1">
									
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS1("PrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS1("PrimDxSpecify")%>" ID="Hidden2">
						
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Intestine Dx</td>
									<td><%=objRS1("SecDx")%></td>
								<input type="hidden" name="txtSecDx" value="<%=objRS1("SecDx")%>" ID="Hidden4">
						
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS1("SecDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS1("SecDxSpecify")%>" ID="Hidden9">
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS1("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS1("OtherDx")%>" ID="Hidden10">
						</tr>
						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS1("DxChanged")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS1("DxChanged")="No" or IsNull(objRS1("DxChanged")) Then Response.Write "CHECKED"%> ID="Radio2"> No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>
						
					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Primary Intestine Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from IDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("IDxCode")&" - "& objRS3("IDx")%>" <% If objRS1("PostPrimDx")=objRS3("IDxCode")&" - "& objRS3("IDx") Then Response.Write "Selected"%>>
							<%=objRS3("IDxCode")&" - "& objRS3("IDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=50 size=64 value="<%=objRS("PostPrimDxSpecify")%>" ID="Text9"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Intestine Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from IDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("IDxCode")&" - "& objRS3("IDx")%>" <% If objRS1("PostSecDx")=objRS3("IDxCode")&" - "& objRS3("IDx") Then Response.Write "Selected"%>>
							<%=objRS3("IDxCode")&" - "& objRS3("IDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS1("PostSecDxSpecify")%>" ID="Text10"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS1("PostOtherDx")%>" ID="Text11"></td>
						
						</tr>
						</Table>
					
		<%				
		Else
					
				Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "reportKPOp"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDTx"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("Tx")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					
					
					%>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
					<tr>	<td colspan="2"><font face="Arial Black">Pre-Op Diagnosis</font></td>
						
					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Kidney Dx</td>
						<td><%=objRS1("KPrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS1("KPrimDx")%>" ID="Hidden14">
					
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS1("KPrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS1("KPrimDxSpecify")%>" ID="Hidden15">
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Pancreas Dx</td>
									<td><%=objRS1("PPrimDx")%></td>
						<input type="hidden" name="txtSecDx" value="<%=objRS1("PPrimDx")%>" ID="Hidden16">
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS1("PPrimDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS1("PPrimDxSpecify")%>" ID="Hidden17">
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS1("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS1("OtherDx")%>" ID="Hidden18">
						</tr>
						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS1("DxChanged")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS1("DxChanged")="No" or IsNull(objRS1("DxChanged")) Then Response.Write "CHECKED"%> ID="Radio6"> No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>
						
					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Kidney Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from KDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("KDxCode")&" - "& objRS3("KDx")%>" <% If objRS1("PostPrimDx")=objRS3("KDxCode")&" - "& objRS3("KDx") Then Response.Write "Selected"%>>
							<%=objRS3("KDxCode")&" - "& objRS3("KDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=50 size=64 value="<%=objRS1("PostPrimDxSpecify")%>" ID="Text6"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Pancreas Dx</td>
									<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from PDiagnosis", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("PDxCode")&" - "& objRS3("PDx")%>" <% If objRS1("PostSecDx")=objRS3("PDxCode")&" - "& objRS3("PDx") Then Response.Write "Selected"%>>
							<%=objRS3("PDxCode")&" - "& objRS3("PDx")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS1("PostSecDxSpecify")%>" ID="Text7"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS1("PostOtherDx")%>" ID="Text8"></td>
						
						</tr>
						</Table>
					
		<%		
		End IF%>
					<hr color="#191995"> 
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%"><p><font face="Arial Black">Donor Surgical Information</font></p></td>
							<td width="33%" colspan="2">The <%=objRS("Organ")%> was received and placed in an ice bath. It was inspected for injury incurred at procurement, injury from circumstances of donor's death and anatomical abnormalities.</td>
											
							</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="2"><input type=radio name=txtBacktableNormalFindings value="Yes" <% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "CHECKED"%>>
							No damage or abnormality was identified</td>
							
						</tr>
						<tr><td></td>
						    <td colspan="2"><input type=radio name=txtBacktableNormalFindings value="No" <% If objRS("BacktableNormalFindings")="No" Then Response.Write "CHECKED"%>>
							Damage or abnormality was identified</td>
					    </tr>
						<tr>
							
						<tr></tr>
						<tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableFindings" ><%=objRS("BacktableFindings")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td></td>
						    <td colspan="2">The excess <Select name=txtBacktableFatExcess>
											<Option <% If objRS("BacktableFatExcess")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableFatExcess")="peri-renal" Then Response.Write "Selected"%>>peri-renal
											<Option <% If objRS("BacktableFatExcess")="peri-hepatic" Then Response.Write "Selected"%>>peri-hepatic
											<Option <% If objRS("BacktableFatExcess")="peri-pancreatic" Then Response.Write "Selected"%>>peri-pancreatic
											<Option <% If objRS("BacktableFatExcess")="peri-renal and peri-pancreatic" Then Response.Write "Selected"%>>peri-renal and peri-pancreatic
											
											</Select> fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis.</td>
					    </tr>
					    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableFatExcessComment" ><%=objRS("BacktableFatExcessComment")%></textarea></td>
						</tr>
						<%If  objRS("Organ")="Liver" Then %>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableInvestingPeriHep value=1 <% If objRS("BacktableInvestingPeriHep") then Response.Write "Checked"%>>
						        The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully
						        removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks. 
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableInvestingPeriHepComment" ><%=objRS("BacktableInvestingPeriHepComment")%></textarea></td>
						    </tr>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=txtBacktableReconstVessel value="Yes" <% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "CHECKED"%> >
							    Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the  
						        <Select name=txtBacktableSewingHepArtery>
											<Option <% If objRS("BacktableSewingHepArtery")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableSewingHepArtery")="splenic artery" Then Response.Write "Selected"%>>splenic artery
											<Option <% If objRS("BacktableSewingHepArtery")="hepatic artery carrel patch" Then Response.Write "Selected"%>>hepatic artery carrel patch
											<Option <% If objRS("BacktableSewingHepArtery")="common hepatic artery" Then Response.Write "Selected"%>>common hepatic artery
											</Select>
						        <br /><textarea rows=3 cols=60 name="txtBacktableWhatReconstructed" ><%=objRS("BacktableWhatReconstructed")%></textarea></td>
						    </tr>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableDissectingHepArtery value=1 <% If objRS("BacktableDissectingHepArtery") then Response.Write "Checked"%>>
						        A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact.
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableDissectingHepArteryComment" ><%=objRS("BacktableDissectingHepArteryComment")%></textarea></td>
						    </tr>
						     <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableSplitLiver value=1 <% If objRS("BacktableSplitLiver") then Response.Write "Checked"%>>
						        The liver was split along a plane slightly medial to the falciform ligament separating liver segments 2/3 from the remainder of the graft.</td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableSplitLiverComment" ><%=objRS("BacktableSplitLiverComment")%></textarea></td>
						    </tr>
						<%elseIf  objRS("Organ")="Intestine" Then %>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableInvestingPeriHep value=1 <% If objRS("BacktableInvestingPeriHep") then Response.Write "Checked"%>>
						        The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully
						        removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks. 
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableInvestingPeriHepComment" ><%=objRS("BacktableInvestingPeriHepComment")%></textarea></td>
						    </tr>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=txtBacktableReconstVessel value="Yes" <% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "CHECKED"%> >
							    Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the  
						        <Select name=txtBacktableSewingHepArtery>
											<Option <% If objRS("BacktableSewingHepArtery")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableSewingHepArtery")="splenic artery" Then Response.Write "Selected"%>>splenic artery
											<Option <% If objRS("BacktableSewingHepArtery")="hepatic artery carrel patch" Then Response.Write "Selected"%>>hepatic artery carrel patch
											<Option <% If objRS("BacktableSewingHepArtery")="common hepatic artery" Then Response.Write "Selected"%>>common hepatic artery
											</Select>
						        <br /><textarea rows=3 cols=60 name="txtBacktableWhatReconstructed" ><%=objRS("BacktableWhatReconstructed")%></textarea></td>
						    </tr>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableDissectingHepArtery value=1 <% If objRS("BacktableDissectingHepArtery") then Response.Write "Checked"%>>
						        A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact.
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableDissectingHepArteryComment" ><%=objRS("BacktableDissectingHepArteryComment")%></textarea></td>
						    </tr>
						        
						<%else %>
						     <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableInvestingPeriRenal value=1 <% If objRS("BacktableInvestingPeriRenal") then Response.Write "Checked"%>>
						        The renal vein and artery were carefully cleared of their investing connective tissue. The side branches of the artery and vein were carefully ligated after
						        it was assured that they were not important branches to the kidney. The kidney was cleared of investing connective tissue, including Gerota's fascia. The ureter was prepared for transplantation.
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableInvestingPeriRenalComment" ><%=objRS("BacktableInvestingPeriRenalComment")%></textarea></td>
						    </tr>
						   
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableExtendingRenalVein value=1 <% If objRS("BacktableExtendingRenalVein") then Response.Write "Checked"%>>
						        The right renal vein was extended using the vena cava in continuity. The ends of the cava which required closure were stapled or sutured closed.
						        </td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableExtendingRenalVeinComment" ><%=objRS("BacktableExtendingRenalVeinComment")%></textarea></td>
						    </tr>
						     <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=txtBacktableReconstVessel value="Yes" <% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "CHECKED"%> >
							    Reconstruction of donor vessels required
						        <br /><textarea rows=3 cols=60 name="txtBacktableWhatReconstructed" ><%=objRS("BacktableWhatReconstructed")%></textarea></td>
						    </tr>
						    <tr><td></td>
						        <td colspan="2">
						        <input type=checkbox name=chkBacktableRemovingSpleen value=1 <% If objRS("BacktableRemovingSpleen") then Response.Write "Checked"%>>
						        The spleen was removed from the pancreas by carefully ligating the splenic arterial and venous branches.  The
                                duodenal pouch was prepared for transplantation by preparing its ends.  The portal vein was prepared for
                                transplantation, any side branches were ligated, and it was checked for leaks.   The donor iliac Y graft was
                                prepared by clearing it of its extraneous investing connective tissue and ligating side branches.  The Y graft
                                was carefully sewn onto the SMA and splenic arteries.   The pancreas was carefully inspected for unligated
                                arterial and vein branches such as the GDA and the IMV.  The mesentery was oversewn ligating the superior
                                mesenteric vessels and their branch.</td>
						    </tr>
						    <tr><td ></td>
							<td colspan="2"> <textarea rows=2 cols=60 name="txtBacktableRemovingSpleenComment" ><%=objRS("BacktableRemovingSpleenComment")%></textarea></td>
						    </tr>
						<%end If %>
						<tr><td></td>
						        <td colspan="2">
						        Use of TPA <input type=checkbox name=chkBacktableTPA value=1 <% If objRS("BacktableTPA") then Response.Write "Checked"%>>
						        </td>
						    </tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Organs was flushed with <input type=text name="txtBacktableFlushml" size=10 maxlength=50 value="<%=objRS("BacktableFlushml")%>" > ml of 
										<Select name=txtBacktableFlush>
											<Option <% If objRS("BacktableFlush")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BacktableFlush")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("BacktableFlush")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("BacktableFlush")="HTK" Then Response.Write "Selected"%>>HTK
											</Select></td>
							
						</tr>
						<tr><td></td>
							<td colspan="2"><p><font color="Red">Please indicate any surgical extra effort with time required and why</font></tr></td>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Other Information:
							<textarea rows=4 cols=46 name="txtBacktableInfo"><%=objRS("BacktableInfo")%></textarea></td>
						</tr>
					</tr>

					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
									<%If FullAccess  then%>
									<input type=submit name=btnSubmit value="Save">
									<Input Type="reset" Value="Reset">
									<%end If%>
								<%else%>
									<%If FullAccess  then%>
									<input type=submit name=btnSubmit value="Save">
									<Input Type="reset" Value="Reset" >
									<%end If%>
								<%End If%>	
							</form></td>
							<td align="right"><form action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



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

