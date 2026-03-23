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
					Dim ColdMinutes
					Dim AnastomoticMinutes
					Dim WarmMinutes
					Dim ColdHours
					Dim ColdRealMinutes
					Dim TotalMinutes
					Dim TotalHours
					Dim TotalRealMinutes
					Dim idonor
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
					
					If Session("user_id")="mpeccoud" or Session("user_id")="kamis" or Session("user_id")="chavilan" or Session("user_id")="sthager2"   then
					FullAccess= True
					End If


' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then
			'Update requested from organPreserv.asp'
				If Request.Form("Action") = "Update" Then
				'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", LPreservSolution = '"& Cstr(Request.Form("txtLPreservSolution")) & "'"
					strSQL = strSQL & ", LOtherSolution = '"& Cstr(newstr(Request.Form("txtLOtherSolution"))) & "'"

					If Len(Request.Form("txtLFlushDate"))=0 Then
					strSQL = strSQL & ", LFlushDateTime = Null"
					Else
					strSQL = strSQL & ", LFlushDateTime = '"& Cstr(Request.Form("txtLFlushDate")&" "& Request.Form("txtLFlushTime")) & "'"
					End If
					
					If Len(Request.Form("txtLArrivalDate"))=0 Then
					strSQL = strSQL & ", LArrivalDateTime = Null"
					Else
					strSQL = strSQL & ", LArrivalDateTime = '"& Cstr(Request.Form("txtLArrivalDate")&" "& Request.Form("txtLArrivalTime")) & "'"
					End If

					If Len(Request.Form("txtLRemovedDate"))=0 Then
					strSQL = strSQL & ", LRemovedDateTime = Null"
					Else
					strSQL = strSQL & ", LRemovedDateTime = '"& Cstr(Request.Form("txtLRemovedDate")&" "& Request.Form("txtLRemovedTime")) & "'"
					End If
					If Len(Request.Form("txtLStartAnastomDate"))=0 Then
					strSQL = strSQL & ", LStartAnastomDateTime = Null"
					Else
					strSQL = strSQL & ", LStartAnastomDateTime = '"& Cstr(Request.Form("txtLStartAnastomDate")&" "& Request.Form("txtLStartAnastomTime")) & "'"
					End If
					If Len(Request.Form("txtLHepArteryFlowDate"))=0 Then
					strSQL = strSQL & ", LHepArteryFlowDateTime = Null"
					Else
					strSQL = strSQL & ", LHepArteryFlowDateTime = '"& Cstr(Request.Form("txtLHepArteryFlowDate")&" "& Request.Form("txtLHepArteryFlowTime")) & "'"
					End If
					
					If Len(Request.Form("txtLPortalVeinFlowDate"))=0 Then
					strSQL = strSQL & ", LPortalVeinFlowDateTime = Null"
					Else
					strSQL = strSQL & ", LPortalVeinFlowDateTime = '"& Cstr(Request.Form("txtLPortalVeinFlowDate")&" "& Request.Form("txtLPortalVeinFlowTime")) & "'"
					End If
					

					If Len(Request.Form("txtLFlushDate"))=0 or Len(Request.Form("txtLRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", LTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txtLFlushDate")&" "&Request.Form("txtLFlushTime"),Request.Form("txtLRemovedDate")&" "& Request.Form("txtLRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", LTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txtLHepArteryFlowDate"))=0 or Len(Request.Form("txtLRemovedDate"))=0 Then
					    If Len(Request.Form("txtLAnastomoticTime"))=0 then
					    strSQL = strSQL & ", LAnastomoticTime = Null"
					    Else
						strSQL = strSQL & ", LAnastomoticTime = "& CInt(Request.Form("txtLAnastomoticTime"))
						End IF
					Else
					AnastomoticMinutes = DateDiff("n",Request.Form("txtLRemovedDate")&" "& Request.Form("txtLRemovedTime"), Request.Form("txtLHepArteryFlowDate")&" "& Request.Form("txtLHepArteryFlowTime"))
						strSQL = strSQL & ", LAnastomoticTime = "& CInt(AnastomoticMinutes)
					End If
					
					If Len(Request.Form("txtLPortalVeinFlowDate"))=0 or Len(Request.Form("txtLStartAnastomDate"))=0 Then
					    If Len(Request.Form("txtLWarmIschemiaTime"))=0 then
					    strSQL = strSQL & ", LWarmIschemiaTime = Null"
					    Else
						strSQL = strSQL & ", LWarmIschemiaTime = "& CInt(Request.Form("txtLWarmIschemiaTime"))
						End IF
					Else
					WarmMinutes = DateDiff("n",Request.Form("txtLStartAnastomDate")&" "& Request.Form("txtLStartAnastomTime"), Request.Form("txtLPortalVeinFlowDate")&" "& Request.Form("txtLPortalVeinFlowTime"))
						strSQL = strSQL & ", LWarmIschemiaTime = "& CInt(WarmMinutes)
					End If

					If Len(Request.Form("txtLPortalVeinFlowDate"))=0 or Len(Request.Form("txtLStartAnastomDate"))=0 Then
					    If Len(Request.Form("txtLWarmIschemiaTime"))=0 then
					    TotalMinutes = ColdMinutes
					    TotalHours = Int(TotalMinutes/60)
					    TotalRealMinutes = TotalMinutes - 60*TotalHours
					    strSQL = strSQL & ", LTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"
					    Else
					    TotalMinutes = Request.Form("txtLWarmIschemiaTime") + ColdMinutes
					    TotalHours = Int(TotalMinutes/60)
					    TotalRealMinutes = TotalMinutes - 60*TotalHours
					    strSQL = strSQL & ", LTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"
					    End IF

					Else
						WarmMinutes = DateDiff("n",Request.Form("txtLStartAnastomDate")&" "& Request.Form("txtLStartAnastomTime"), Request.Form("txtLPortalVeinFlowDate")&" "& Request.Form("txtLPortalVeinFlowTime"))
					    TotalMinutes = WarmMinutes + ColdMinutes
					    TotalHours = Int(TotalMinutes/60)
					    TotalRealMinutes = TotalMinutes - 60*TotalHours
					    strSQL = strSQL & ", LTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"
					End If
					
					If Len(Request.Form("txtLDCDWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", LDCDWarmIschemiaTime = Null"
					Else	
						strSQL = strSQL & ", LDCDWarmIschemiaTime =  "& CInt(Request.Form("txtLDCDWarmIschemiaTime"))
					End If	
						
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
					objCmd3.CommandText = "qLTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>">

							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *all possibilities: Cadaveric and Living Liver
' *******************************************************************************************************
%>			<hr color="#191995">
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							<td width="16%"><p><font face="Arial Black">Liver Preservation</font></p></td>
							<td width="30%" bgcolor="#dbdbdb">Preservation solution</td>
							<td width="17%"><Select name="txtLPreservSolution">
											<Option <% If objRS("LPreservSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LPreservSolution")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("LPreservSolution")="Collins" Then Response.Write "Selected"%>>Collins
											<Option <% If objRS("LPreservSolution")="SGFP" Then Response.Write "Selected"%>>SGFP
											<Option <% If objRS("LPreservSolution")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("LPreservSolution")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS("LPreservSolution")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">Specify:</td>
							<td width="27%"><input type=text name="txtLOtherSolution" size=18 maxlength=50 value="<%=objRS("LOtherSolution")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">Organ Arrival time</td>
							<td colspan="3" >date <input type=text name="txtLArrivalDate" onBlur="validate_date(this,'Date')" maxlength=10 size=10 value="<%=objRS("LArrivalDate")%>"> time <input type=text name="txtLArrivalTime" size=10 maxlength=10 value="<%=objRS("LArrivalTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
                        <tr><td ></td>
							<td  bgcolor="#dbdbdb" >DCD Warm Ischemia time:</td>
							<td colspan="3"><input type=text name=txtLDCDWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("LDCDWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>	
						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:
							<%=objRS("LTotalColdIschemia")%></td>
							<td colspan="2" ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txtLFlushDate" onBlur="validate_date(this,'Date')" maxlength=10 size=10 value="<%=objRS("LFlushDate")%>"> time <input type=text name="txtLFlushTime" size=10 maxlength=10 value="<%=objRS("LFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txtLRemovedDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("LRemovedDate")%>"> time <input type=text name="txtLRemovedTime" size=10 maxlength=10 value="<%=objRS("LRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txtLStartAnastomDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("LStartAnastomDate")%>"> time <input type=text name="txtLStartAnastomTime" size=10 maxlength=10 value="<%=objRS("LStartAnastomTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">established hepatic artery flow</td>
							<td colspan="3" >date <input type=text name="txtLHepArteryFlowDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("LHepArteryFlowDate")%>"> time <input type=text name="txtLHepArteryFlowTime" size=10 maxlength=10 value="<%=objRS("LHepArteryFlowTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">established portal vein flow</td>
							<td colspan="3" >date <input type=text name="txtLPortalVeinFlowDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("LPortalVeinFlowDate")%>"> time <input type=text name="txtLPortalVeinFlowTime" size=10 maxlength=10 value="<%=objRS("LPortalVeinFlowTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="4" bgcolor="#dbdbdb">Length of time to establish arterial blood flow:
							<%If Len(objRS("LRemovedDateTime"))>0 and Len(objRS("LHepArteryFlowDateTime"))>0 then%>
							<%=Int(DateDiff("n", objRS("LRemovedDate")&" "&objRS("LRemovedTime"),objRS("LHepArteryFlowDate")&" "& objRS("LHepArteryFlowTime"))/60)&"hr"&DateDiff("n", objRS("LRemovedDate")&" "&objRS("LRemovedTime"),objRS("LHepArteryFlowDate")&" "& objRS("LHepArteryFlowTime"))-60*Int(DateDiff("n", objRS("LRemovedDate")&" "&objRS("LRemovedTime"),objRS("LHepArteryFlowDate")&" "& objRS("LHepArteryFlowTime"))/60)&"min"%></td>
							<%End If%>
						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" >Anastomotic time</td>
							<td width="15%"><%=objRS("LAnastomoticTime")%> Min.</td>
							<input type="hidden" name="txtLAnastomoticTime" value="<%=objRS("LAnastomoticTime")%>">
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><%=objRS("LWarmIschemiaTime")%> Min.</td>
							<input type="hidden" name="txtLWarmIschemiaTime" value="<%=objRS("LWarmIschemiaTime")%>">
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("LTotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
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
							<td align="right"><form action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected intestine Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then
			'Update requested from organPreserv.asp'
				If Request.Form("Action") = "Update" Then
				'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", IPreservSolution = '"& Cstr(Request.Form("txtIPreservSolution")) & "'"
					strSQL = strSQL & ", IOtherSolution = '"& Cstr(newstr(Request.Form("txtIOtherSolution"))) & "'"

					If Len(Request.Form("txtIFlushDate"))=0 Then
					strSQL = strSQL & ", IFlushDateTime = Null"
					Else
					strSQL = strSQL & ", IFlushDateTime = '"& Cstr(Request.Form("txtIFlushDate")&" "& Request.Form("txtIFlushTime")) & "'"
					End If
					
					
					If Len(Request.Form("txtIArrivalDate"))=0 Then
					strSQL = strSQL & ", IArrivalDateTime = Null"
					Else
					strSQL = strSQL & ", IArrivalDateTime = '"& Cstr(Request.Form("txtIArrivalDate")&" "& Request.Form("txtIArrivalTime")) & "'"
					End If

					If Len(Request.Form("txtIRemovedDate"))=0 Then
					strSQL = strSQL & ", IRemovedDateTime = Null"
					Else
					strSQL = strSQL & ", IRemovedDateTime = '"& Cstr(Request.Form("txtIRemovedDate")&" "& Request.Form("txtIRemovedTime")) & "'"
					End If
					If Len(Request.Form("txtIStartAnastomDate"))=0 Then
					strSQL = strSQL & ", IStartAnastomDateTime = Null"
					Else
					strSQL = strSQL & ", IStartAnastomDateTime = '"& Cstr(Request.Form("txtIStartAnastomDate")&" "& Request.Form("txtIStartAnastomTime")) & "'"
					End If
					If Len(Request.Form("txtIHepArteryFlowDate"))=0 Then
					strSQL = strSQL & ", IHepArteryFlowDateTime = Null"
					Else
					strSQL = strSQL & ", IHepArteryFlowDateTime = '"& Cstr(Request.Form("txtIHepArteryFlowDate")&" "& Request.Form("txtIHepArteryFlowTime")) & "'"
					End If

					If Len(Request.Form("txtIFlushDate"))=0 or Len(Request.Form("txtIRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", ITotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txtIFlushDate")&" "&Request.Form("txtIFlushTime"),Request.Form("txtIRemovedDate")&" "& Request.Form("txtIRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", ITotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txtIAnastomoticTime"))=0 Then
						strSQL = strSQL & ", IAnastomoticTime = Null"
					Else
						strSQL = strSQL & ", IAnastomoticTime = "& CInt(Request.Form("txtIAnastomoticTime"))
					End If

					If Len(Request.Form("txtIWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", IWarmIschemiaTime = Null"
					TotalMinutes = ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", ITotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					Else
						strSQL = strSQL & ", IWarmIschemiaTime = "& CInt(Request.Form("txtIWarmIschemiaTime"))
					TotalMinutes = Request.Form("txtIWarmIschemiaTime") + ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", ITotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					End If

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
					objCmd3.CommandText = "qTxIClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>">

							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Intestine "&objRS("IntestineType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
		<hr color="#191995">
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							<td width="16%"><p><font face="Arial Black">Intestine Preservation</font></p></td>
							<td width="25%" bgcolor="#dbdbdb">Preservation solution</td>
							<td width="17%"><Select name="txtIPreservSolution">
											<Option <% If objRS("IPreservSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IPreservSolution")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("IPreservSolution")="Collins" Then Response.Write "Selected"%>>Collins
											<Option <% If objRS("IPreservSolution")="SGFP" Then Response.Write "Selected"%>>SGFP
											<Option <% If objRS("IPreservSolution")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("IPreservSolution")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS("IPreservSolution")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">Specify:</td>
							<td width="32%"><input type=text name="txtIOtherSolution" size=18 maxlength=50 value="<%=objRS("IOtherSolution")%>"></td>
						</tr>
						
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">Organ Arrival time</td>
							<td colspan="3" >date <input type=text name="txtIArrivalDate" onBlur="validate_date(this,'Date')" maxlength=10 size=10 value="<%=objRS("IArrivalDate")%>"> time <input type=text name="txtIArrivalTime" size=10 maxlength=10 value="<%=objRS("IArrivalTime")%>">AM/PM</td>

						</tr>
						<tr></tr>

						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:
							<%=objRS("ITotalColdIschemia")%></td>
							<td colspan="2" ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txtIFlushDate" onBlur="validate_date(this,'Date')" maxlength=10 size=10 value="<%=objRS("IFlushDate")%>"> time <input type=text name="txtIFlushTime" size=10 maxlength=10 value="<%=objRS("IFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txtIRemovedDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("IRemovedDate")%>"> time <input type=text name="txtIRemovedTime" size=10 maxlength=10 value="<%=objRS("IRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txtIStartAnastomDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("IStartAnastomDate")%>"> time <input type=text name="txtIStartAnastomTime" size=10 maxlength=10 value="<%=objRS("IStartAnastomTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">established hepatic artery flow</td>
							<td colspan="3" >date <input type=text name="txtIHepArteryFlowDate" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("IHepArteryFlowDate")%>"> time <input type=text name="txtIHepArteryFlowTime" size=10 maxlength=10 value="<%=objRS("IHepArteryFlowTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="4" bgcolor="#dbdbdb">Length of time to establish arterial blood flow:
							<%If Len(objRS("IRemovedDateTime"))>0 and Len(objRS("IHepArteryFlowDateTime"))>0 then%>
							<%=Int(DateDiff("n", objRS("IRemovedDate")&" "&objRS("IRemovedTime"),objRS("IHepArteryFlowDate")&" "& objRS("IHepArteryFlowTime"))/60)&"hr"&DateDiff("n", objRS("IRemovedDate")&" "&objRS("IRemovedTime"),objRS("IHepArteryFlowDate")&" "& objRS("IHepArteryFlowTime"))-60*Int(DateDiff("n", objRS("IRemovedDate")&" "&objRS("IRemovedTime"),objRS("IHepArteryFlowDate")&" "& objRS("IHepArteryFlowTime"))/60)&"min"%></td>
							<%End If%>
						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" >Anastomotic time</td>
							<td width="15%"><input type=text name=txtIAnastomoticTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("IAnastomoticTime")%>>Min.</td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><input type=text name=txtIWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("IWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("ITotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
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
							<td align="right"><form action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
			'Update requested from organPreserv.asp'
			If Request.Form("Action") = "Update" Then

				If Request.Form("KType")="Cadaveric" or Request.Form("KType")="Left Cadaveric" or Request.Form("KType")="Right Cadaveric" or Request.Form("KType")="Right&Left Cadaveric" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Preservation = '"& Cstr(Request.Form("txtPreservation")) & "'"
					strSQL = strSQL & ", ReceivedOnIce = '"& Cstr(Request.Form("txtReceivedOnIce")) & "'"
					strSQL = strSQL & ", ReceivedOnPump = '"& Cstr(Request.Form("txtReceivedOnPump")) & "'"
					strSQL = strSQL & ", FinalResistance = '"& Cstr(Request.Form("txtFinalResistance")) & "'"
					strSQL = strSQL & ", FinalFlow = '"& Cstr(Request.Form("txtFinalFlow")) & "'"
					If Len(Request.Form("txtPumpHr"))=0 Then
						strSQL = strSQL & ", PumpHr = Null"
					Else
						strSQL = strSQL & ", PumpHr = "& CInt(Request.Form("txtPumpHr"))
					End If
					If Len(Request.Form("txtPumpMin"))=0 Then
						strSQL = strSQL & ", PumpMin = Null"
					Else
						strSQL = strSQL & ", PumpMin = "& CInt(Request.Form("txtPumpMin"))
					End If

					strSQL = strSQL & ", KPreservSolution = '"& Cstr(Request.Form("txtKPreservSolution")) & "'"
					strSQL = strSQL & ", KOtherSolution = '"& Cstr(newstr(Request.Form("txtKOtherSolution"))) & "'"
                    strSQL = strSQL & ", KIschemiaComment = '"& Cstr(newstr(Request.Form("txtKIschemiaComment"))) & "'"

					If Len(Request.Form("txtKFlushDate"))=0 Then
					strSQL = strSQL & ", KFlushDateTime = Null"
					Else
					strSQL = strSQL & ", KFlushDateTime = '"& Cstr(Request.Form("txtKFlushDate")&" "& Request.Form("txtKFlushTime")) & "'"
					End If
					
					
					If Len(Request.Form("txtKArrivalDate"))=0 Then
					strSQL = strSQL & ", KArrivalDateTime = Null"
					Else
					strSQL = strSQL & ", KArrivalDateTime = '"& Cstr(Request.Form("txtKArrivalDate")&" "& Request.Form("txtKArrivalTime")) & "'"
					End If

					If Len(Request.Form("txtKRemovedDate"))=0 Then
					strSQL = strSQL & ", KRemovedDateTime = Null"
					Else
					strSQL = strSQL & ", KRemovedDateTime = '"& Cstr(Request.Form("txtKRemovedDate")&" "& Request.Form("txtKRemovedTime")) & "'"
					End If
					If Len(Request.Form("txtKStartAnastomDate"))=0 Then
					strSQL = strSQL & ", KStartAnastomDateTime = Null"
					Else
					strSQL = strSQL & ", KStartAnastomDateTime = '"& Cstr(Request.Form("txtKStartAnastomDate")&" "& Request.Form("txtKStartAnastomTime")) & "'"
					End If

					If Len(Request.Form("txtKFlushDate"))=0 or Len(Request.Form("txtKRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", KTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txtKFlushDate")&" "&Request.Form("txtKFlushTime"),Request.Form("txtKRemovedDate")&" "& Request.Form("txtKRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", KTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txtKAnastomoticTime"))=0 Then
						strSQL = strSQL & ", KAnastomoticTime = Null"
					Else
						strSQL = strSQL & ", KAnastomoticTime = "& CInt(Request.Form("txtKAnastomoticTime"))
					End If
					If Len(Request.Form("txtKWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", KWarmIschemiaTime = Null"
					TotalMinutes = ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", KTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					Else
						strSQL = strSQL & ", KWarmIschemiaTime = "& CInt(Request.Form("txtKWarmIschemiaTime"))
					TotalMinutes = Request.Form("txtKWarmIschemiaTime") + ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", KTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					End If
					If Len(Request.Form("txtKDCDWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", KDCDWarmIschemiaTime = Null"
					Else	
						strSQL = strSQL & ", KDCDWarmIschemiaTime =  "& CInt(Request.Form("txtKDCDWarmIschemiaTime"))
					End If	
					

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
				End IF

				If Request.Form("KType")="Right&Left Cadaveric" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txt2ndLKFlushDate"))=0 Then
					strSQL = strSQL & ", [2ndLKFlushDateTime] = Null"
					Else
					strSQL = strSQL & ", [2ndLKFlushDateTime] = '"& Cstr(Request.Form("txt2ndLKFlushDate")&" "& Request.Form("txt2ndLKFlushTime")) & "'"
					End If

					If Len(Request.Form("txt2ndLKRemovedDate"))=0 Then
					strSQL = strSQL & ", [2ndLKRemovedDateTime] = Null"
					Else
					strSQL = strSQL & ", [2ndLKRemovedDateTime] = '"& Cstr(Request.Form("txt2ndLKRemovedDate")&" "& Request.Form("txt2ndLKRemovedTime")) & "'"
					End If
					If Len(Request.Form("txt2ndLKStartAnastomDate"))=0 Then
					strSQL = strSQL & ", [2ndLKStartAnastomDateTime] = Null"
					Else
					strSQL = strSQL & ", [2ndLKStartAnastomDateTime] = '"& Cstr(Request.Form("txt2ndLKStartAnastomDate")&" "& Request.Form("txt2ndLKStartAnastomTime")) & "'"
					End If

					If Len(Request.Form("txt2ndLKFlushDate"))=0 or Len(Request.Form("txt2ndLKRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", [2ndLKTotalColdIschemia] = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txt2ndLKFlushDate")&" "&Request.Form("txt2ndLKFlushTime"),Request.Form("txt2ndLKRemovedDate")&" "& Request.Form("txt2ndLKRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", [2ndLKTotalColdIschemia] = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txt2ndLKAnastomoticTime"))=0 Then
						strSQL = strSQL & ", [2ndLKAnastomoticTime] = Null"
					Else
						strSQL = strSQL & ", [2ndLKAnastomoticTime] = "& CInt(Request.Form("txt2ndLKAnastomoticTime"))
					End If
					If Len(Request.Form("txt2ndLKWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", [2ndLKWarmIschemiaTime] = Null"
					TotalMinutes = ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", [2ndLKTotalIschemiaTime] = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					Else
						strSQL = strSQL & ", [2ndLKWarmIschemiaTime] = "& CInt(Request.Form("txt2ndLKWarmIschemiaTime"))
					TotalMinutes = Request.Form("txt2ndLKWarmIschemiaTime") + ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", [2ndLKTotalIschemiaTime] = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					End If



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

				If Request.Form("KType")="Living Related" or Request.Form("KType")="Left Living Related" or Request.Form("KType")="Right Living Related" or Request.Form("KType")="Living Unrelated" or Request.Form("KType")="Right Living Unrelated" or Request.Form("KType")="Left Living Unrelated" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Preservation = '"& Cstr(Request.Form("txtPreservation")) & "'"
					strSQL = strSQL & ", ReceivedOnIce = '"& Cstr(Request.Form("txtReceivedOnIce")) & "'"
					strSQL = strSQL & ", ReceivedOnPump = '"& Cstr(Request.Form("txtReceivedOnPump")) & "'"
					strSQL = strSQL & ", FinalResistance = '"& Cstr(Request.Form("txtFinalResistance")) & "'"
					strSQL = strSQL & ", FinalFlow = '"& Cstr(Request.Form("txtFinalFlow")) & "'"
					If Len(Request.Form("txtPumpHr"))=0 Then
						strSQL = strSQL & ", PumpHr = Null"
					Else
						strSQL = strSQL & ", PumpHr = "& CInt(Request.Form("txtPumpHr"))
					End If
					If Len(Request.Form("txtPumpMin"))=0 Then
						strSQL = strSQL & ", PumpMin = Null"
					Else
						strSQL = strSQL & ", PumpMin = "& CInt(Request.Form("txtPumpMin"))
					End If
					strSQL = strSQL & ", KPreservSolution = '"& Cstr(Request.Form("txtKPreservSolution")) & "'"
					strSQL = strSQL & ", KOtherSolution = '"& Cstr(newstr(Request.Form("txtKOtherSolution"))) & "'"

					If Len(Request.Form("txtKFlushDate"))=0 Then
					strSQL = strSQL & ", KFlushDateTime = Null"
					Else
					strSQL = strSQL & ", KFlushDateTime = '"& Cstr(Request.Form("txtKFlushDate")&" "& Request.Form("txtKFlushTime")) & "'"
					End If
					
					If Len(Request.Form("txtKArrivalDate"))=0 Then
					strSQL = strSQL & ", KArrivalDateTime = Null"
					Else
					strSQL = strSQL & ", KArrivalDateTime = '"& Cstr(Request.Form("txtKArrivalDate")&" "& Request.Form("txtKArrivalTime")) & "'"
					End If

					If Len(Request.Form("txtKRemovedDate"))=0 Then
					strSQL = strSQL & ", KRemovedDateTime = Null"
					Else
					strSQL = strSQL & ", KRemovedDateTime = '"& Cstr(Request.Form("txtKRemovedDate")&" "& Request.Form("txtKRemovedTime")) & "'"
					End If
					If Len(Request.Form("txtKStartAnastomDate"))=0 Then
					strSQL = strSQL & ", KStartAnastomDateTime = Null"
					Else
					strSQL = strSQL & ", KStartAnastomDateTime = '"& Cstr(Request.Form("txtKStartAnastomDate")&" "& Request.Form("txtKStartAnastomTime")) & "'"
					End If

					If Len(Request.Form("txtKFlushDate"))=0 or Len(Request.Form("txtKRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", KTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txtKFlushDate")&" "&Request.Form("txtKFlushTime"),Request.Form("txtKRemovedDate")&" "& Request.Form("txtKRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", KTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txtKAnastomoticTime"))=0 Then
						strSQL = strSQL & ", KAnastomoticTime = Null"
					Else
						strSQL = strSQL & ", KAnastomoticTime = "& CInt(Request.Form("txtKAnastomoticTime"))
					End If
					If Len(Request.Form("txtKWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", KWarmIschemiaTime = Null"
					TotalMinutes = ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", KTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					Else
						strSQL = strSQL & ", KWarmIschemiaTime = "& CInt(Request.Form("txtKWarmIschemiaTime"))
					TotalMinutes = Request.Form("txtKWarmIschemiaTime") + ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", KTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					End If
					If Len(Request.Form("txtKDCDWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", KDCDWarmIschemiaTime = Null"
					Else	
						strSQL = strSQL & ", KDCDWarmIschemiaTime =  "& CInt(Request.Form("txtKDCDWarmIschemiaTime"))
					End If	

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

				If Request.Form("PType")="Cadaveric" or Request.Form("PType")="Living Related" or Request.Form("PType")="Living Unrelated" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PPreservSolution = '"& Cstr(Request.Form("txtPPreservSolution")) & "'"
					strSQL = strSQL & ", POtherSolution = '"& Cstr(newstr(Request.Form("txtPOtherSolution"))) & "'"

					If Len(Request.Form("txtPFlushDate"))=0 Then
					strSQL = strSQL & ", PFlushDateTime = Null"
					Else
					strSQL = strSQL & ", PFlushDateTime = '"& Cstr(Request.Form("txtPFlushDate")&" "& Request.Form("txtPFlushTime")) & "'"
					End If
					
					If Len(Request.Form("txtPArrivalDate"))=0 Then
					strSQL = strSQL & ", PArrivalDateTime = Null"
					Else
					strSQL = strSQL & ", PArrivalDateTime = '"& Cstr(Request.Form("txtPArrivalDate")&" "& Request.Form("txtPArrivalTime")) & "'"
					End If

					If Len(Request.Form("txtPRemovedDate"))=0 Then
					strSQL = strSQL & ", PRemovedDateTime = Null"
					Else
					strSQL = strSQL & ", PRemovedDateTime = '"& Cstr(Request.Form("txtPRemovedDate")&" "& Request.Form("txtPRemovedTime")) & "'"
					End If
					If Len(Request.Form("txtPStartAnastomDate"))=0 Then
					strSQL = strSQL & ", PStartAnastomDateTime = Null"
					Else
					strSQL = strSQL & ", PStartAnastomDateTime = '"& Cstr(Request.Form("txtPStartAnastomDate")&" "& Request.Form("txtPStartAnastomTime")) & "'"
					End If

					If Len(Request.Form("txtPFlushDate"))=0 or Len(Request.Form("txtPRemovedDate"))=0 Then
					ColdMinutes = 0
					ColdHours = 0
					ColdRealMinutes = 0
					strSQL = strSQL & ", PTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					Else
					ColdMinutes = DateDiff("n", Request.Form("txtPFlushDate")&" "&Request.Form("txtPFlushTime"),Request.Form("txtPRemovedDate")&" "& Request.Form("txtPRemovedTime"))
					ColdHours = Int(ColdMinutes/60)
					ColdRealMinutes = ColdMinutes - 60*ColdHours
					strSQL = strSQL & ", PTotalColdIschemia = '"& Cstr(ColdHours&"hr"&ColdRealMinutes&"min") & "'"
					End If

					If Len(Request.Form("txtPAnastomoticTime"))=0 Then
						strSQL = strSQL & ", PAnastomoticTime = Null"
					Else
						strSQL = strSQL & ", PAnastomoticTime = "& CInt(Request.Form("txtPAnastomoticTime"))
					End If

					If Len(Request.Form("txtPWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", PWarmIschemiaTime = Null"
					TotalMinutes = ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", PTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					Else
						strSQL = strSQL & ", PWarmIschemiaTime = "& CInt(Request.Form("txtPWarmIschemiaTime"))
					TotalMinutes = Request.Form("txtPWarmIschemiaTime") + ColdMinutes
					TotalHours = Int(TotalMinutes/60)
					TotalRealMinutes = TotalMinutes - 60*TotalHours
					strSQL = strSQL & ", PTotalIschemiaTime = '"& Cstr(TotalHours&"hr"&TotalRealMinutes&"min") & "'"

					End If
					
					If Len(Request.Form("txtPDCDWarmIschemiaTime"))=0 Then
						strSQL = strSQL & ", PDCDWarmIschemiaTime = Null"
					Else	
						strSQL = strSQL & ", PDCDWarmIschemiaTime =  "& CInt(Request.Form("txtPDCDWarmIschemiaTime"))
					End If	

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

				If Request.Form("PType")="Islet Cells"  Then
					'Set required variables
					adCmdText = 1

					For idonor=1 to Request.Form("DIsletNumber")

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIsletClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ColdPerfusion = '"& Cstr(Request.Form("txtColdPerfusion"&idonor))&"'"
					strSQL = strSQL & ", StorageSolution = '"& Cstr(Request.Form("txtStorageSolution"&idonor))&"'"
					strSQL = strSQL & ", IntraCollag = '"& Cstr(Request.Form("txtIntraCollag"&idonor))&"'"
					strSQL = strSQL & ", DistensionSolution = '"& Cstr(Request.Form("txtDistensionSolution"&idonor))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&" and DonorNumber="&idonor&") "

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

					Next

				End If
			End If

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qKPTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="KType" value="<%=objRS("KidneyType")%>">
									<input type="hidden" name="PType" value="<%=objRS("PancreasType")%>">
									<input type="hidden" name="DIsletNumber" value="<%=objRS("NumberIsletDonors")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%></font></p></td>
							<%ElseIf Len(objRS("KidneyType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")%></font></p></td>
							<%ElseIf Len(objRS("PancreasType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Pancreas "& objRS("PancreasType")%></font></p></td>
							<%End If%>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *1st possibility: Cadaveric Kidney
' *******************************************************************************************************

			If objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Left Cadaveric" or objRS("KidneyType")="Right Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric" Then%>
					<hr color="#191995">

						<Table border=0 cellpadding="1" cellspacing="1" width="100%">
						<tr>
							<td width="16%"><p><font face="Arial Black">Kidney Preservation</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Type of preservation
							<Select name="txtPreservation">
											<Option <% If objRS("Preservation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Preservation")="Cold storage" or objRS("Preservation")="Ice" or objRS("Preservation")="Cold storage and pumped" Then Response.Write "Selected"%>>Ice
											<Option <% If objRS("Preservation")="Pumped" or objRS("Preservation")="Pump" Then Response.Write "Selected"%>>Pump
											<Option <% If objRS("Preservation")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">If pumped</td>
							<td width="30%"><input type=text name="txtPumpHr" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value="<%=objRS("PumpHr")%>">hr. <input type=text name="txtPumpMin" size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("PumpMin")%>">min.</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="4" bgcolor="#dbdbdb"><font color="Purple">If received on ice:
							<Select name=txtReceivedOnIce>
											<Option <% If objRS("ReceivedOnIce")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReceivedOnIce")="Stayed on ice" Then Response.Write "Selected"%>>Stayed on ice
											<Option <% If objRS("ReceivedOnIce")="Put on pump" Then Response.Write "Selected"%>>Put on pump
											</Select>
							<font color="Purple">If received on pump:
							<Select name=txtReceivedOnPump>
											<Option <% If objRS("ReceivedOnPump")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReceivedOnPump")="Stayed on pump" Then Response.Write "Selected"%>>Stayed on pump
											<Option <% If objRS("ReceivedOnPump")="Put on ice" Then Response.Write "Selected"%>>Put on ice
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td width="16%"></td>
							<td colspan="4" bgcolor="#dbdbdb">If put on pump or stayed on pump:</td>
						<tr></tr>
						<tr><td></td>
							<td colspan="4"><font color="Purple">Final resistance at tx:</font>
							<input type=text name="txtFinalResistance" size=8 maxlength=50 value="<%=objRS("FinalResistance")%>">

							<font color="Purple">Final flow at tx:</font>
							<input type=text name="txtFinalFlow" size=8 maxlength=50 value="<%=objRS("FinalFlow")%>"></td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Preservation solution
							<Select name=txtKPreservSolution>
											<Option <% If objRS("KPreservSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KPreservSolution")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("KPreservSolution")="Collins" Then Response.Write "Selected"%>>Collins
											<Option <% If objRS("KPreservSolution")="SGFP" Then Response.Write "Selected"%>>SGFP
											<Option <% If objRS("KPreservSolution")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("KPreservSolution")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS("KPreservSolution")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Specify:</td>
							<td ><input type=text name="txtKOtherSolution" size=18 maxlength=50 value="<%=objRS("KOtherSolution")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td width="16%" bgcolor="#dbdbdb" align="center">Organ Arrival time</td>
							<td colspan="3" >date <input type=text name="txtKArrivalDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KArrivalDate")%>"> time <input type=text name="txtKArrivalTime" size=10 maxlength=10 value="<%=objRS("KArrivalTime")%>">AM/PM</td>

						</tr>
                        <tr><td ></td>
							<td  bgcolor="#dbdbdb" >DCD Warm Ischemia time:</td>
							<td colspan="3"><input type=text name=txtKDCDWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KDCDWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>

						<tr>	<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
								<td align="center">Right Kidney</td>
								<%Else%>
								<td ></td>
								<%End If%>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:</font>
							<%=objRS("KTotalColdIschemia")%></td>
							<td colspan="2"></td>
						</tr>
						<tr><td></td>
							<td colspan="1" bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txtKFlushDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KFlushDate")%>"> time <input type=text name="txtKFlushTime" size=10 maxlength=10 value="<%=objRS("KFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txtKRemovedDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KRemovedDate")%>"> time <input type=text name="txtKRemovedTime" size=10 maxlength=10 value="<%=objRS("KRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txtKStartAnastomDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KStartAnastomDate")%>"> time <input type=text name="txtKStartAnastomTime" size=10 maxlength=10 value="<%=objRS("KStartAnastomTime")%>">AM/PM</td>

						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Anastomotic time</td>
							<td width="15%"><input type=text name=txtKAnastomoticTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KAnastomoticTime")%>>Min.</td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><input type=text name=txtKWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("KTotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >If Ischemia Time over 15hrs, specify issue:</td>
							<td colspan="3"><input type=text name="txtKIschemiaComment" size=60  value="<%=objRS("KIschemiaComment")%>"></td>
							
						</tr>
				</table>
				<Table border=0 cellpadding="1" cellspacing="1" width="100%">
				<tr><td  width="16%"></td>
					<td  width="16%"></td>
					<td  width="20%"></td>
					<td width="13%"></td>
					<td width="30%"></td>
				</tr>
				<tr>	<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
						<td align="center">Left Kidney</td>
						<td colspan="2"  bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:
						<%=objRS("2ndLKTotalColdIschemia")%></td>
						<td colspan="2" ></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txt2ndLKFlushDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("2ndLKFlushDate")%>"> time <input type=text name="txt2ndLKFlushTime" size=10 maxlength=10 value="<%=objRS("2ndLKFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txt2ndLKRemovedDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("2ndLKRemovedDate")%>"> time <input type=text name="txt2ndLKRemovedTime" size=10 maxlength=10 value="<%=objRS("2ndLKRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txt2ndLKStartAnastomDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("2ndLKStartAnastomDate")%>"> time <input type=text name="txt2ndLKStartAnastomTime" size=10 maxlength=10 value="<%=objRS("2ndLKStartAnastomTime")%>">AM/PM</td>

						</tr>

				</table>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Anastomotic time</td>
							<td width="15%"><input type=text name=txt2ndLKAnastomoticTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("2ndLKAnastomoticTime")%>>Min.</td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><input type=text name=txt2ndLKWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("2ndLKWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("2ndLKTotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
						</tr>
						
				</table>
				<%End IF
		End IF

' *******************************************************************************************************
' *2nd possibility: Living Kidney
' *******************************************************************************************************

					If objRS("KidneyType")="Living Related" or objRS("KidneyType")="Left Living Related" or objRS("KidneyType")="Right Living Related" or objRS("KidneyType")="Living Unrelated" or objRS("KidneyType")="Right Living Unrelated" or objRS("KidneyType")="Left Living Unrelated" Then%>
					<hr color="#191995">

						<Table border=0 cellpadding="1" cellspacing="1" width="100%">
						<tr>
							<td width="16%"><p><font face="Arial Black">Kidney Preservation</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Type of preservation
							<Select name="txtPreservation">
											<Option <% If objRS("Preservation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Preservation")="Cold storage" or objRS("Preservation")="Ice" or objRS("Preservation")="Cold storage and pumped" Then Response.Write "Selected"%>>Ice
											<Option <% If objRS("Preservation")="Pumped" or objRS("Preservation")="Pump" Then Response.Write "Selected"%>>Pump
											<Option <% If objRS("Preservation")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb"><font color="Purple">If pumped</td>
							<td width="30%"><input type=text name="txtPumpHr" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=7 value="<%=objRS("PumpHr")%>">hr. <input type=text name="txtPumpMin" size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("PumpMin")%>">min.</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="4" bgcolor="#dbdbdb"><font color="Purple">If received on ice:
							<Select name=txtReceivedOnIce>
											<Option <% If objRS("ReceivedOnIce")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReceivedOnIce")="Stayed on ice" Then Response.Write "Selected"%>>Stayed on ice
											<Option <% If objRS("ReceivedOnIce")="Put on pump" Then Response.Write "Selected"%>>Put on pump
											</Select>
							<font color="Purple">If received on pump:
							<Select name=txtReceivedOnPump>
											<Option <% If objRS("ReceivedOnPump")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ReceivedOnPump")="Stayed on pump" Then Response.Write "Selected"%>>Stayed on pump
											<Option <% If objRS("ReceivedOnPump")="Put on ice" Then Response.Write "Selected"%>>Put on ice
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td width="16%"></td>
							<td colspan="4" bgcolor="#dbdbdb">If put on pump or stayed on pump:</td>
						<tr></tr>
						<tr><td></td>
							<td colspan="4"><font color="Purple">Final resistance at tx:</font></font>
							<input type=text name="txtFinalResistance" size=8 maxlength=50 value="<%=objRS("FinalResistance")%>">

							<font color="Purple">Final flow at tx:</font>
							<input type=text name="txtFinalFlow" size=8 maxlength=50 value="<%=objRS("FinalFlow")%>"></td>
						</tr>

						<tr></tr>

						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Preservation solution
							<Select name=txtKPreservSolution>
											<Option <% If objRS("KPreservSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KPreservSolution")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("KPreservSolution")="Collins" Then Response.Write "Selected"%>>Collins
											<Option <% If objRS("KPreservSolution")="SGFP" Then Response.Write "Selected"%>>SGFP
											<Option <% If objRS("KPreservSolution")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("KPreservSolution")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS("KPreservSolution")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Specify:</td>
							<td ><input type=text name="txtKOtherSolution" size=18 maxlength=50 value="<%=objRS("KOtherSolution")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">Organ Arrival time</td>
							<td colspan="3" >date <input type=text name="txtKArrivalDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KArrivalDate")%>"> time <input type=text name="txtKArrivalTime" size=10 maxlength=10 value="<%=objRS("KArrivalTime")%>">AM/PM</td>

						</tr>
                        <tr><td ></td>
							<td  bgcolor="#dbdbdb" >DCD Warm Ischemia time:</td>
							<td colspan="3"><input type=text name=txtKDCDWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KDCDWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>

						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:
							<%=objRS("KTotalColdIschemia")%></td>
							<td colspan="2" ></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txtKFlushDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KFlushDate")%>"> time <input type=text name="txtKFlushTime" size=10 maxlength=10 value="<%=objRS("KFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txtKRemovedDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KRemovedDate")%>"> time <input type=text name="txtKRemovedTime" size=10 maxlength=10 value="<%=objRS("KRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txtKStartAnastomDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("KStartAnastomDate")%>"> time <input type=text name="txtKStartAnastomTime" size=10 maxlength=10 value="<%=objRS("KStartAnastomTime")%>">AM/PM</td>

						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Anastomotic time</td>
							<td width="15%"><input type=text name=txtKAnastomoticTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KAnastomoticTime")%>>Min.</td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><input type=text name=txtKWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("KWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("KTotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
						</tr>
				</table>
					<%End IF

' *******************************************************************************************************
' *3rd thru 7th possibilities: Cadaveric or living Pancreas
' *******************************************************************************************************

					If objRS("PancreasType")="Cadaveric" or objRS("PancreasType")="Living Related" or objRS("PancreasType")="Living Unrelated" Then	%>
						<hr color="#191995">
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							<td width="16%"><p><font face="Arial Black">Pancreas Preservation</font></p></td>
							<td width="25%" bgcolor="#dbdbdb">Preservation solution</td>
							<td width="17%"><Select name="txtPPreservSolution">
											<Option <% If objRS("PPreservSolution")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PPreservSolution")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("PPreservSolution")="Collins" Then Response.Write "Selected"%>>Collins
											<Option <% If objRS("PPreservSolution")="SGFP" Then Response.Write "Selected"%>>SGFP
											<Option <% If objRS("PPreservSolution")="LR" Then Response.Write "Selected"%>>LR
											<Option <% If objRS("PPreservSolution")="HTK" Then Response.Write "Selected"%>>HTK
											<Option <% If objRS("PPreservSolution")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">Specify:</td>
							<td width="32%"><input type=text name="txtPOtherSolution" size=18 maxlength=50 value="<%=objRS("POtherSolution")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">Organ Arrival time</td>
							<td colspan="3" >date <input type=text name="txtPArrivalDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("PArrivalDate")%>"> time <input type=text name="txtPArrivalTime" size=10 maxlength=10 value="<%=objRS("PArrivalTime")%>">AM/PM</td>

						</tr>
                        <tr><td ></td>
							<td  bgcolor="#dbdbdb" >DCD Warm Ischemia time:</td>
							<td colspan="3"><input type=text name=txtPDCDWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("PDCDWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>

						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Total Cold Ischemia time:
							<%=objRS("PTotalColdIschemia")%></td>
							<td colspan="2" ></td>
						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">flushed or clamped aorta</td>
							<td colspan="3" >date <input type=text name="txtPFlushDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("PFlushDate")%>"> time <input type=text name="txtPFlushTime" size=10 maxlength=10 value="<%=objRS("PFlushTime")%>">AM/PM</td>

						</tr>
						<tr></tr>

						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">removed from ice</td>
							<td colspan="3" >date <input type=text name="txtPRemovedDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("PRemovedDate")%>"> time <input type=text name="txtPRemovedTime" size=10 maxlength=10 value="<%=objRS("PRemovedTime")%>">AM/PM</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" align="center">start of anastomosis</td>
							<td colspan="3" >date <input type=text name="txtPStartAnastomDate" size=8 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("PStartAnastomDate")%>"> time <input type=text name="txtPStartAnastomTime" size=10 maxlength=10 value="<%=objRS("PStartAnastomTime")%>">AM/PM</td>

						</tr>

				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td width="16%"></td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Anastomotic time</td>
							<td width="15%"><input type=text name=txtPAnastomoticTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("PAnastomoticTime")%>>Min.</td>
							<td width="25%" bgcolor="#dbdbdb" ><font color="Purple">Warm Ischemia time</td>
							<td width="19%"><input type=text name=txtPWarmIschemiaTime size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("PWarmIschemiaTime")%>>Min.</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td  bgcolor="#dbdbdb" >Total Ischemia time:</td>
							<td  bgcolor="#dbdbdb" ><%=objRS("PTotalIschemiaTime")%></td>
							<td ></td>
							<td></td>
						</tr>
				</table>
					<%End If


' *****************************************************************************************************************************************
' *8th and 9th and 10th possibilities:  No Kidney and Islet Pancreas.  Cadaveric Kidney and Islet Pancreas.  Living Kidney and Islet Pancreas
' *****************************************************************************************************************************************
					If objRS("PancreasType")="Islet Cells"  Then	%>
						<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Pancreas Islet Preservation</font></p></td>
						</tr>
						</table>
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from TxIsletClinical where (TxID =" & Request.QueryString("Tx")&") order by DonorNumber", oConn, 1, 3
					Do While Not objRS4.EOF%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="18%">Donor Number <%=objRS4("DonorNumber")%></td>
								<td bgcolor="#dbdbdb" width="18%">Cold Perfusion</td>
								<td width="17%"><input type=radio name="txtColdPerfusion<%=objRS4("DonorNumber")%>" value=Yes <% If objRS4("ColdPerfusion")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name="txtColdPerfusion<%=objRS4("DonorNumber")%>" value=No <% If objRS4("ColdPerfusion")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb" width="19%">Storage Solution</td>
								<td width="28%"><input type=text name="txtStorageSolution<%=objRS4("DonorNumber")%>" size=19 value="<%=objRS4("StorageSolution")%>"></td>
						</tr>
						<tr></tr>
						<tr><td ></td>
								<td bgcolor="#dbdbdb">Intraduct. Collag. Pre Cold Storage</td>
								<td><input type=radio name="txtIntraCollag<%=objRS4("DonorNumber")%>" value=Yes <% If objRS4("IntraCollag")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name="txtIntraCollag<%=objRS4("DonorNumber")%>" value=No <% If objRS4("IntraCollag")="No" Then Response.Write "CHECKED"%>>No</td>
								<td bgcolor="#dbdbdb">Distension Solution</td>
								<td><input type=text name="txtDistensionSolution<%=objRS4("DonorNumber")%>" size=19 value="<%=objRS4("DistensionSolution")%>"></td>
						</tr>
						<tr></tr>
					</table>

					<%objRS4.MoveNext
					Loop

					'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>

					<%End IF%>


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
							<td align="right"><form action="donor.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the Organ Matching data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then


		End If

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

