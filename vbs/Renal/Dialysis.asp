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
					Dim nextRecord
					nextRecord = 0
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
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%


' *******************************************************************************************************
' * Step1: Display the Dialysis data of a selected patient
' *******************************************************************************************************
			
						
			
			If Request.Form("Action") = "Update" Then
			
			        Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from Dialysis Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					
					If objRS.EOF then
					    'Set required variables
				        adCmdText = 1

					    'Start building the SQL string
					    strInsert = "Insert into Dialysis (PatientID, Dialyzer, Frequency"
					    strValues = "Values ('" &CStr(Request.QueryString("ID")) & "', 'F180NR', '3 times a week'  "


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
					    
					End IF
					
					objRS.Close
					Set objRS = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update dialysis table
					strSQL = "UPDATE Dialysis SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Dialyzer = '"& Cstr(newstr(Request.Form("txtDialyzer"))) & "'"
					strSQL = strSQL & ", NKC# = '"& Cstr(Request.Form("txtNKC#")) & "'"
					strSQL = strSQL & ", DurationHours = '"& Cstr(newstr(Request.Form("txtDurationHours"))) & "'"
					strSQL = strSQL & ", Frequency = '"& Cstr(newstr(Request.Form("txtFrequency"))) & "'"
					strSQL = strSQL & ", FlowRunDate = '"& Cstr(newstr(Request.Form("txtFlowRunDate"))) & "'"
					strSQL = strSQL & ", BloodFlowQB = '"& Cstr(newstr(Request.Form("txtBloodFlowQB"))) & "'"
					strSQL = strSQL & ", DialysateFlowQD = '"& Cstr(newstr(Request.Form("txtDialysateFlowQD"))) & "'"
					strSQL = strSQL & ", UHeparinBolus = '"& Cstr(newstr(Request.Form("txtUHeparinBolus"))) & "'"
					strSQL = strSQL & ", UHourly = '"& Cstr(newstr(Request.Form("txtUHourly"))) & "'"
					strSQL = strSQL & ", CutoffMin = '"& Cstr(newstr(Request.Form("txtCutoffMin"))) & "'"
					strSQL = strSQL & ", KDialysate = '"& Cstr(newstr(Request.Form("txtKDialysate"))) & "'"
					strSQL = strSQL & ", CaDialysate = '"& Cstr(newstr(Request.Form("txtCaDialysate"))) & "'"
					strSQL = strSQL & ", HCO3Dialysate = '"& Cstr(newstr(Request.Form("txtHCO3Dialysate"))) & "'"
					strSQL = strSQL & ", VascularAccess = '"& Cstr(newstr(Request.Form("txtVascularAccess"))) & "'"
					strSQL = strSQL & ", AccessType = '"& Cstr(newstr(Request.Form("txtAccessType"))) & "'"
					strSQL = strSQL & ", AccessNeedle = '"& Cstr(newstr(Request.Form("txtAccessNeedle"))) & "'"
					strSQL = strSQL & ", TypePeritoneal = '"& Cstr(newstr(Request.Form("txtTypePeritoneal"))) & "'"
					strSQL = strSQL & ", UF = '"& Cstr(newstr(Request.Form("txtUF"))) & "'"
					strSQL = strSQL & ", DwellTime = '"& Cstr(newstr(Request.Form("txtDwellTime"))) & "'"
					strSQL = strSQL & ", TotalLperDay = '"& Cstr(newstr(Request.Form("txtTotalLperDay"))) & "'"
					strSQL = strSQL & ", LastInflow = '"& Cstr(newstr(Request.Form("txtLastInflow"))) & "'"
					strSQL = strSQL & ", FirstOutflow = '"& Cstr(newstr(Request.Form("txtFirstOutflow"))) & "'"
					strSQL = strSQL & ", NumCycle = '"& Cstr(newstr(Request.Form("txtNumCycle"))) & "'"
					strSQL = strSQL & ", PET = '"& Cstr(newstr(Request.Form("txtPET"))) & "'"
					strSQL = strSQL & ", OtherPeritoneal = '"& Cstr(newstr(Request.Form("txtOtherPeritoneal"))) & "'"
					strSQL = strSQL & ", FistulaGraft = '"& Cstr(newstr(Request.Form("txtFistulaGraft"))) & "'"
					strSQL = strSQL & ", FistulaGraftOther = '"& Cstr(newstr(Request.Form("txtFistulaGraftOther"))) & "'"
					strSQL = strSQL & ", Catheter = '"& Cstr(newstr(Request.Form("txtCatheter"))) & "'"
					strSQL = strSQL & ", WeeklyKTV = '"& Cstr(newstr(Request.Form("txtWeeklyKTV"))) & "'"
					strSQL = strSQL & ", CatheterOther = '"& Cstr(newstr(Request.Form("txtCatheterOther"))) & "'"
					strSQL = strSQL & ", PDLocation = '"& Cstr(newstr(Request.Form("txtPDLocation"))) & "'"
					strSQL = strSQL & ", PDLocationOther = '"& Cstr(newstr(Request.Form("txtPDLocationOther"))) & "'"
					strSQL = strSQL & ", PDExitSite = '"& Cstr(newstr(Request.Form("txtPDExitSite"))) & "'"
					strSQL = strSQL & ", PDTunnel = '"& Cstr(newstr(Request.Form("txtPDTunnel"))) & "'"
					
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
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from DialysisSession Where (PatientID =" & Request.QueryString("ID")&") order by BPDate desc", oConn, 1, 3
					if not objRS1.EOF then
					nextRecord = 0
					Do While not objRS1.EOF and nextRecord < 3 
					
					        'Start building the SQL string to update insurance table
						    strSQL = "UPDATE DialysisSession SET "

						    'Add the value to the SQL string
						    strSQL = strSQL & " BPDate = '"& Cstr(Request.Form("txtBPDate"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", PreDialysisBP = '"& Cstr(Request.Form("txtPreDialysisBP"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", PostDialysisBP = '"& Cstr(Request.Form("txtPostDialysisBP"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", DryWeight = '"& Cstr(Request.Form("txtDryWeight"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", PreDialysisWeight = '"& Cstr(Request.Form("txtPreDialysisWeight"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", PostDialysisWeight = '"& Cstr(Request.Form("txtPostDialysisWeight"&objRS1("SessionID")))&"'"
                            strSQL = strSQL & ", VP@QB200 = '"& Cstr(Request.Form("txtVP@QB200"&objRS1("SessionID")))&"'"

						
						    'Set the Where clause
						    strSQL = strSQL & " Where (SessionID =" & objRS1("SessionID")&") "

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
					
													
					nextRecord = nextRecord + 1
					objRS1.MoveNext
					Loop
					End If
					objRS1.Close
					Set objRS1 = Nothing
					
					'Insert new DialysisSession data
					If Len(Request.Form("txtnewBPDate"))>0 then
					
					    'Start building the SQL string
						strInsert = "Insert into DialysisSession (PatientID, BPDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewBPDate"))&"' "

						If Len(Request.Form("txtNewPreDialysisBP"))>0 Then
						strInsert = strInsert & ", PreDialysisBP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPreDialysisBP"))&"' "
						End If
						
						If Len(Request.Form("txtNewPostDialysisBP"))>0 Then
						strInsert = strInsert & ", PostDialysisBP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPostDialysisBP"))&"' "
						End If
						
						If Len(Request.Form("txtNewDryWeight"))>0 Then
						strInsert = strInsert & ", DryWeight"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDryWeight"))&"' "
						End If
						
						If Len(Request.Form("txtNewPreDialysisWeight"))>0 Then
						strInsert = strInsert & ", PreDialysisWeight"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPreDialysisWeight"))&"' "
						End If
						
						If Len(Request.Form("txtNewPostDialysisWeight"))>0 Then
						strInsert = strInsert & ", PostDialysisWeight"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPostDialysisWeight"))&"' "
						End If
						
			            If Len(Request.Form("txtNewVP@QB200"))>0 Then
						strInsert = strInsert & ", VP@QB200"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewVP@QB200"))&"' "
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
					
					
				End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from qRenalClinic Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					
						 %>
                                <form action="dialysis.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									                <input type="hidden" name="Action" value="Update">
									       NKC# <input type=text name=txtNKC# maxlength=10 size=10 value="<%=objRS("NKC#")%>">
								<hr />
						                <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						                
						                <tr><td width="18%"><p><font face="Arial Black">Hemodialysis</font></p></td>
							                <td width="18%" bgcolor="#dbdbdb">Dialyzer:</td>
							                <td width="64%"><input type=text name=txtDialyzer maxlength=50 size=20 value="<%=objRS("Dialyzer")%>" ID="Text1">
							               
							                </td>

						                </tr>
						                <tr></tr>
						                <tr><tD><p><font face="Arial Black">Procedure</font></p></td>
							                <td bgcolor="#dbdbdb">Duration:</td>
							                <td><Select name=txtDurationHours ID="Select2">
									                <Option <% If objRS("DurationHours")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("DurationHours")="3" Then Response.Write "Selected"%>>3
									                <Option <% If objRS("DurationHours")="3.25" Then Response.Write "Selected"%>>3.25
									                <Option <% If objRS("DurationHours")="3.5" Then Response.Write "Selected"%>>3.5
									                <Option <% If objRS("DurationHours")="3.75" Then Response.Write "Selected"%>>3.75
									                <Option <% If objRS("DurationHours")="4" Then Response.Write "Selected"%>>4
									                <Option <% If objRS("DurationHours")="4.25" Then Response.Write "Selected"%>>4.25
									                <Option <% If objRS("DurationHours")="4.5" Then Response.Write "Selected"%>>4.5
								                </Select>hours</td>
						                </tr>
						                <tr></tr>
						                <tr><tD></td>
							                <td bgcolor="#dbdbdb">Frequency:</td>
							                <td ><input type=text name=txtFrequency maxlength=50 size=20 value="<%=objRS("Frequency")%>" ></td>

                								

						                </tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Dialysate:</td>
							<td >K:<Select name=txtKDialysate ID="Select1">
									<Option <% If objRS("KDialysate")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("KDialysate")="0" Then Response.Write "Selected"%>>0
									<Option <% If objRS("KDialysate")="1" Then Response.Write "Selected"%>>1
									<Option <% If objRS("KDialysate")="2" Then Response.Write "Selected"%>>2
									<Option <% If objRS("KDialysate")="3" Then Response.Write "Selected"%>>3
									<Option <% If objRS("KDialysate")="4" Then Response.Write "Selected"%>>4
								</Select>
							Ca:<Select name=txtCaDialysate ID="Select3">
									<Option <% If objRS("CaDialysate")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CaDialysate")="2" Then Response.Write "Selected"%>>2
									<Option <% If objRS("CaDialysate")="2.5" Then Response.Write "Selected"%>>2.5
									<Option <% If objRS("CaDialysate")="3" Then Response.Write "Selected"%>>3
									<Option <% If objRS("CaDialysate")="3.5" Then Response.Write "Selected"%>>3.5
								</Select>
							HCO3:<Select name=txtHCO3Dialysate ID="Select4">
									<Option <% If objRS("HCO3Dialysate")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("HCO3Dialysate")="32" Then Response.Write "Selected"%>>32
									<Option <% If objRS("HCO3Dialysate")="35" Then Response.Write "Selected"%>>35
									<Option <% If objRS("HCO3Dialysate")="37" Then Response.Write "Selected"%>>37
									<Option <% If objRS("HCO3Dialysate")="40" Then Response.Write "Selected"%>>40
								</Select>	</td>	
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="18%"></td>
						    <td width="18%"></td>
						    <td></td>
						    <td></td>
						    <td></td>
						    <td></td>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb" rowspan="2">Flows:</td>
							<td>Run date: </td>
							<td><input type=text name=txtFlowRunDate maxlength=10 size=10 value="<%=objRS("FlowRunDate")%>" ID="Text3"></td>
							<td></td>
							<td></td>
						<tr>
						    <td></td>	
						    <td>Blood: </td>
						    <td><input type=text name=txtBloodFlowQB maxlength=5 size=10 value="<%=objRS("BloodFlowQB")%>" ID="Text7">ml/min</td>
							<td>Dialysate: </td>
							<td><input type=text name=txtDialysateFlowQD maxlength=5 size=10 value="<%=objRS("DialysateFlowQD")%>" ID="Text8">ml/min	</td>	
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb" rowspan="2">Heparin Bolus:</td>
							<td>Unit: </td>
							<td><input type=text name=txtUHeparinBolus maxlength=10 size=10 value="<%=objRS("UHeparinBolus")%>" ID="Text10">U</td>
							<td>Hourly:</td>
							<td><input type=text name=txtUHourly maxlength=10 size=10 value="<%=objRS("UHourly")%>" ID="Text11">U/hr</td>	
						</tr>
						
						<tr>
							<td ></td>
							<td>Cutoff Time: </td>
							<td><input type=text name=txtCutoffMin maxlength=10 size=10 value="<%=objRS("CutoffMin")%>" ID="Text6">min</td>
							<td></td>
							<td></td>	
						</tr>
						<tr></tr>
						
						<tr><tD></td>
							<td bgcolor="#dbdbdb" rowspan="4">Access:</td>
							<td>Site:</td>
							<td><input type=text name=txtVascularAccess maxlength=50 size=12 value="<%=objRS("VascularAccess")%>" ></td>
							<td>Type:</td>
							<td><input type=text name=txtAccessType maxlength=50 size=12 value="<%=objRS("AccessType")%>" >
								</td>	
						</tr>
						<tr><tD></td>
							
							<td>Needles:</td>
							<td><input type=text name=txtAccessNeedle maxlength=50 size=10 value="<%=objRS("AccessNeedle")%>" >	</td>
							<td></td>
							<td></td>	
						</tr>
						<tr><tD></td>
							<td colspan="2">Fistula Graft:<Select name=txtFistulaGraft ID="Select6">
									<Option <% If objRS("FistulaGraft")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("FistulaGraft")="RUA" Then Response.Write "Selected"%>>RUA
									<Option <% If objRS("FistulaGraft")="RFA" Then Response.Write "Selected"%>>RFA
									<Option <% If objRS("FistulaGraft")="LUA" Then Response.Write "Selected"%>>LUA
									<Option <% If objRS("FistulaGraft")="LFA" Then Response.Write "Selected"%>>LFA
								</Select></td>
							<td>Other:</td>
							<td><input type=text name=txtFistulaGraftOther maxlength=50 size=15 value="<%=objRS("FistulaGraftOther")%>" >	</td>
						</tr>
						<tr><tD></td>
							<td >Catheter:</td>
							<td><Select name=txtCatheter ID="Select7">
									<Option <% If objRS("Catheter")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Catheter")="RIJ" Then Response.Write "Selected"%>>RIJ
									<Option <% If objRS("Catheter")="LIJ" Then Response.Write "Selected"%>>LIJ
								</Select></td>
							<td>Other:</td>
							<td><input type=text name=txtCatheterOther maxlength=50 size=15 value="<%=objRS("CatheterOther")%>" >	</td>
						</tr>
						</Table>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from DialysisSession Where (PatientID =" & Request.QueryString("ID")&") order by BPDate desc", oConn, 1, 3%>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="18%"></td>
						    <td>
						    
						    <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						        <tr><td bgcolor="#dbdbdb">Date<font color="Red">*</font></td>
						            <td bgcolor="#dbdbdb">BP Pre</td>
						            <td bgcolor="#dbdbdb">BP Post</td>
						            <td bgcolor="#dbdbdb">DW</td>
						            <td bgcolor="#dbdbdb">Pre Weight</td>
						            <td bgcolor="#dbdbdb">Post Weight</td>
						            <td bgcolor="#dbdbdb">VP@ QB 200</td>
						        </tr>
						        <tr> <td><input type=text name="txtnewBPDate" onBlur="validate_date(this,'Session Date')" maxlength=10 size=10  ></td>
						            <td><input type=text name="txtnewPreDialysisBP" maxlength=10 size=6  ></td>
								    <td><input type=text name="txtnewPostDialysisBP" maxlength=10 size=6  ></td>
								    <td><input type=text name="txtnewDryWeight" maxlength=10 size=6  >kg</td>
								    <td><input type=text name="txtnewPreDialysisWeight" maxlength=10 size=6  >kg</td>
						            <td><input type=text name="txtnewPostDialysisWeight" maxlength=10 size=6  >kg</td>
						            <td><input type=text name="txtnewVP@QB200" maxlength=10 size=6  >mmHg</td>
						        </tr>
						        <%if not objRS1.EOF then
						        nextRecord = 0
						        Do While not objRS1.EOF and nextRecord < 3 %>
						        <tr> <td><input type=text name="txtBPDate<%=objRS1("SessionID")%>" onBlur="validate_date(this,'Session Date')" maxlength=10 size=10 value="<%=objRS1("BPDate")%>" ></td>
						            <td><input type=text name="txtPreDialysisBP<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("PreDialysisBP")%>" ></td>
								    <td><input type=text name="txtPostDialysisBP<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("PostDialysisBP")%>" ></td>
								    <td><input type=text name="txtDryWeight<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("DryWeight")%>" >kg</td>
								    <td><input type=text name="txtPreDialysisWeight<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("PreDialysisWeight")%>" >kg</td>
						            <td><input type=text name="txtPostDialysisWeight<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("PostDialysisWeight")%>" >kg</td>
						            <td><input type=text name="txtVP@QB200<%=objRS1("SessionID")%>" maxlength=10 size=6 value="<%=objRS1("VP@QB200")%>" >mmHg</td>
						        </tr>
						        <%nextRecord = nextRecord + 1
						        objRS1.MoveNext
							    Loop
							    End If%>
						    </Table>
						    </td>
						</tr>
						
						</Table>
						
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
												
						<tr><td width="18%"><p><font face="Arial Black">Peritoneal</font></p></td>
							<td width="18%" bgcolor="#dbdbdb">Type:</td>
							<td width="67%"><Select name=txtTypePeritoneal ID="Select5">
									<Option <% If objRS("TypePeritoneal")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("TypePeritoneal")="CCPD" Then Response.Write "Selected"%>>CCPD
									<Option <% If objRS("TypePeritoneal")="CAPD" Then Response.Write "Selected"%>>CAPD
									<Option <% If objRS("TypePeritoneal")="IPD" Then Response.Write "Selected"%>>IPD
								</Select>
							</td>

						</tr>
						
						<tr></tr>
						<tr><tD><p><font face="Arial Black">Dialysis</font></p></td>
							<td bgcolor="#dbdbdb">Total Liters/Day:</td>
							<td ><input type=text name=txtTotalLperDay maxlength=50 size=10 value="<%=objRS("TotalLperDay")%>" > l/day</td>
						</tr>
						
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Total UF:</td>
							<td ><input type=text name=txtUF maxlength=50 size=10 value="<%=objRS("UF")%>" > l/day</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Weekly Kt/v:</td>
							<td ><input type=text name=txtweeklyKTV maxlength=50 size=10 value="<%=objRS("weeklyKTV")%>" ></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Last Inflow:</td>
							<td ><input type=text name=txtLastInflow maxlength=50 size=10 value="<%=objRS("LastInflow")%>" ></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">First Outflow Volume:</td>
							<td ><input type=text name=txtFirstOutflow maxlength=50 size=10 value="<%=objRS("FirstOutflow")%>" ></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Number of Cycles:</td>
							<td ><input type=text name=txtNumCycle maxlength=50 size=10 value="<%=objRS("NumCycle")%>" ></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Dwell time:</td>
							<td ><input type=text name=txtDwellTime maxlength=50 size=10 value="<%=objRS("DwellTime")%>" > minutes</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">PET:</td>
							<td ><input type=text name=txtPET maxlength=50 size=10 value="<%=objRS("PET")%>" ></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Access:</td>
							<td >Location <Select name=txtPDLocation ID="Select8">
									<Option <% If objRS("PDLocation")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PDLocation")="Midline" Then Response.Write "Selected"%>>Midline
									<Option <% If objRS("PDLocation")="RLQ" Then Response.Write "Selected"%>>RLQ
									<Option <% If objRS("PDLocation")="LLQ" Then Response.Write "Selected"%>>LLQ
								</Select> Other <input type=text name=txtPDLocationOther maxlength=50 size=20 value="<%=objRS("PDLocationOther")%>" >
								<br />Exit Site <input type=text name=txtPDExitSite maxlength=50 size=40 value="<%=objRS("PDExitSite")%>" >
								<br />Tunnel <input type=text name=txtPDTunnel maxlength=50 size=45 value="<%=objRS("PDTunnel")%>" >
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Other:</td>
							<td ><input type=text name=txtOtherPeritoneal maxlength=500 size=55 value="<%=objRS("OtherPeritoneal")%>" ></td>
						</tr>
						</table>
						
					
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td>
								
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								
								</form></td>
						</tr>
					</table>


				<%	'Close and dereference database objects

					objRS1.Close
					Set objRS1 = Nothing
					objRS.Close
					Set objRS = Nothing
					
	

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

