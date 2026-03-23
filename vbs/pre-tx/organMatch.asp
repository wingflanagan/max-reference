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
					Dim oRSA
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSC
					Dim sqltextC
					Dim oRSDQB1
					Dim sqltextDQB1
					Dim oRSDQA1
					Dim sqltextDQA1
					Dim oRSDPB1
					Dim sqltextDPB1
					Dim oRSBW
					Dim sqltextBW
					Dim oRSCW
					Dim sqltextCW
					Dim oRSDR
					Dim sqltextDR
					Dim oRSDQ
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
					Dim adParamInput
					Dim conn_mind
					Dim sql
					Dim MRN
					Dim MindRS
					Dim MindRS1
					Dim result
					result=""
					Dim RHresult
					RHresult=""
					Dim Antiresult
					Antiresult=""
					Dim ABOdate
					ABOdate=""
					Dim result2
					result2=""
					Dim ABOdate2
					ABOdate2=""
					Dim conn_mindh
					Dim ABOMindResult
					Dim ABOMindResult2
					Dim AntiMindResult
					Dim RhMindResult
					Dim UWRh
					UWRh = ""
					Dim UWAb
					UWAb = ""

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

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					FullAccess= UserRS("FullAccess")


' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor"  and objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to insert regulation of first and second ABO draws
					If Len(Request.Form("txtABODate"))>0 then

					     If Len(Request.Form("txtABOEntered"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', 'Electronically from Bloodworks NW'  "

					    Else
						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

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
					If Len(Request.Form("txtABODateAgain"))>0 then

					    If Len(Request.Form("txtABOEnteredAgain"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', 'Electronically from Bloodworks NW'  "
                        Else
						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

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


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
						If Len(Request.Form("txtABOEntered"))>0 then
						strSQL = strSQL & ", ABOEntered = '" & Cstr(Request.Form("txtABOEntered")) & "'"
						Else
						strSQL = strSQL & ", ABOEntered = '"& Cstr(UserRS("UserName"))&"'"
						End If
					End If
					If Len(Request.Form("txtABODate"))>0 then
					strSQL = strSQL & ", ABODate = '" & Cstr(Request.Form("txtABODate")) & "'"
					strSQL = strSQL & ", ABOTime = '" & Cstr(Request.Form("txtABOTime")) & "'"
					End IF

					If Len(Request.Form("txtABOagain"))>0  then
						strSQL = strSQL & ", ABOagain = '" & Cstr(Request.Form("txtABOAgain")) & "'"
						If Len(Request.Form("txtABOEnteredAgain"))>0 then
						strSQL = strSQL & ", ABOEnteredAgain = '" & Cstr(Request.Form("txtABOEnteredAgain")) & "'"
						Else
						strSQL = strSQL & ", ABOEnteredAgain = '"& Cstr(UserRS("UserName"))&"'"
						End If
					End If
					If Len(Request.Form("txtABODateAgain"))>0 then
					strSQL = strSQL & ", ABODateAgain = '" & Cstr(Request.Form("txtABODateAgain")) & "'"
					strSQL = strSQL & ", ABOTimeAgain = '" & Cstr(Request.Form("txtABOTimeAgain")) & "'"
					End IF
					If Len(Request.Form("txtTransfusionDate"))=0 Then
						strSQL = strSQL & ", LastTransfusion = Null"
					Else
						strSQL = strSQL & ", LastTransfusion = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransfusionDate")) & "'"
					End If
					strSQL = strSQL & ", Rh = '"& Cstr(Request.Form("txtRh")) & "'"
					strSQL = strSQL & ", A1Lectin = '"& Cstr(Request.Form("txtA1Lectin")) & "'"
					strSQL = strSQL & ", AntiATiter = '"& Cstr(Request.Form("txtAntiATiter")) & "'"
					strSQL = strSQL & ", HLAA1 = '" &Cstr(Request.Form("txtHLAA1"))& "' "
					strSQL = strSQL & ", HLAA2 = '" &Cstr(Request.Form("txtHLAA2")) & "' "
					strSQL = strSQL & ", HLAB1 = '"&Cstr(Request.Form("txtHLAB1")) & "' "
					strSQL = strSQL & ", HLAB2 = '" &Cstr(Request.Form("txtHLAB2")) & "' "
					strSQL = strSQL & ", HLADR1 = '"& Cstr(Request.Form("txtHLADR1")) & "' "
					strSQL = strSQL & ", HLADR2 = '" &Cstr(Request.Form("txtHLADR2")) & "' "
					strSQL = strSQL & ", HLADR345_1 = '"& Cstr(Request.Form("txtHLADR345_1")) & "' "
					strSQL = strSQL & ", HLADR345_2 = '"& Cstr(Request.Form("txtHLADR345_2")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", HLACW1 = '" &Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLABW4 = '" &Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					
					strSQL = strSQL & ", PSBCAccount = '" &Cstr(Request.Form("txtPSBCAccount")) & "' "
					strSQL = strSQL & ", Transfusions = '" &Cstr(Request.Form("txtTransfusion")) & "' "
					strSQL = strSQL & ", LastTransfuST = '" &Cstr(Request.Form("txtTransfuST")) & "' "
					strSQL = strSQL & ", NumberTransfu = '" &Cstr(Request.Form("txt#Transfu")) & "' "
					strSQL = strSQL & ", DonorTransfu = '" &Cstr(Request.Form("txtDonorTransfu")) & "' "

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
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", AntibodyScreen = '"& Cstr(Request.Form("txtAntibodyScreen")) & "'"
					strSQL = strSQL & ", ListAntigens = '"& Cstr(Request.Form("txtListAntigens")) & "'"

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

					If Len(Request.Form("txtUnacceptA"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'A'," &CStr(Request.Form("txtUnacceptA"))& " "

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
					If Len(Request.Form("txtUnacceptB"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'B'," &CStr(Request.Form("txtUnacceptB"))& " "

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
					If Len(Request.Form("txtUnacceptDR"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DR'," &CStr(Request.Form("txtUnacceptDR"))& " "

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
					If Len(Request.Form("txtUnacceptBW"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'BW'," &CStr(Request.Form("txtUnacceptBW"))& " "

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
					If Len(Request.Form("txtUnacceptCW"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'CW'," &CStr(Request.Form("txtUnacceptCW"))& " "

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
			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

			            sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RABOR','%ABR','ABRH')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm desc "



                	    Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        result = MindRS("result_txt")
					        ABOdate = MindRS("collect_dttm")
					     End If

					     MindRS.MoveNext
					     if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        result2 = MindRS("result_txt")
					        ABOdate2 = MindRS("collect_dttm")
					     End If
					     End If


					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        result = MindRS1("result_txt")
					        ABOdate = MindRS1("collect_dttm")
					        End If

					        MindRS1.MoveNext
					     if not MindRS1.EOF then
					        If MindRS1("collect_dttm")<>ABODate then
					             If Len(MindRS1("result_txt")) > 0 Then
					                result2 = MindRS1("result_txt")
					                ABOdate2 = MindRS1("collect_dttm")
					             End If
					         End IF
					     End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(result,"A ")>0 or InStr(result,"type A.")>0  then
			ABOMindResult="A"
			ElseIf InStr(result,"AB ")>0 or InStr(result,"type AB.")>0 then
			ABOMindResult="AB"
			ElseIf InStr(result,"B ")>0 or InStr(result,"type B.")>0  then
			ABOMindResult="B"
			ElseIf InStr(result,"O ")>0 or InStr(result,"type O.")>0 then
			ABOMindResult="O"
			Else
			ABOMindResult=""
			End If


			If InStr(result2,"A ")>0 or InStr(result2,"type A.")>0 then
			ABOMindResult2="A"
			ElseIf InStr(result2,"AB ")>0 or InStr(result2,"type AB.")>0 then
			ABOMindResult2="AB"
			ElseIf InStr(result2,"B ")>0 or InStr(result2,"type B.")>0 then
			ABOMindResult2="B"
			ElseIf InStr(result2,"O ")>0 or InStr(result2,"type O.")>0 then
			ABOMindResult2="O"
			Else
			ABOMindResult2=""
			End If


			sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RIATR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  "


                   Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        Antiresult = MindRS("result_txt")
					     End If

					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        Antiresult = MindRS1("result_txt")
					        End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(Antiresult,"positive")>0 then
			AntiMindResult="Positive"
			ElseIf InStr(Antiresult,"negative")>0 then
			AntiMindResult="Negative"
			End If

			sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RRHR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  "


                   Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        RHresult = MindRS("result_txt")
					     End If

					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        RHresult = MindRS1("result_txt")
					        End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(RHresult,"positive")>0 then
			RhMindResult="POS"
			ElseIf InStr(RHresult,"negative")>0 then
			RhMindResult="NEG"
			End If

			'Set required variables
			adCmdText = 1

			'Insert first ABO from Mind into PreTxClinical automatically
			if Len(objRS("ABO"))>0 then
			ElseIf Len(ABOMindResult)>0 then
			        'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABO = '" & Cstr(ABOMindResult) & "'"
					strSQL = strSQL & ", ABOEntered = 'Electronically from Bloodworks NW'"
					strSQL = strSQL & ", ABODate = '" & CDate(FormatDateTime(ABODate,2)) & "'"
					strSQL = strSQL & ", ABOTime = '" & Cstr(FormatDateTime(ABODate,3)) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID ='" & Request.QueryString("Referral")&"') "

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

					strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
				    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &Cstr(FormatDateTime(ABODate,2))& "', 'Electronically from Bloodworks NW'  "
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

			            objRS.Requery
			End If


			'Insert second ABO from Mind into PreTxClinical automatically
			if Len(objRS("ABOAgain"))>0 then
			ElseIf Len(ABOMindResult2)>0 then
			        'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", ABOAgain = '" & Cstr(ABOMindResult2) & "'"
					strSQL = strSQL & ", ABOEnteredAgain = 'Electronically from Bloodworks NW'"
					strSQL = strSQL & ", ABODateAgain = '" & CDate(FormatDateTime(ABODate2,2)) & "'"
					strSQL = strSQL & ", ABOTimeAgain = '" & Cstr(FormatDateTime(ABODate2,3)) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID ='" & Request.QueryString("Referral")&"') "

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

					strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
				    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CDate(FormatDateTime(ABODate2,2))& "', 'Electronically from Bloodworks NW'  "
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

			            objRS.Requery
			End If



					Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY AgValue "
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY AgValue"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR'  ORDER BY AgValue"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW'  ORDER BY AgValue"
					oRSBW.open sqltextBW, oConn, 1, 3

					Set oRSCW = Server.CreateObject("ADODB.recordset")
					sqltextCW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='CW'  ORDER BY AgValue"
					oRSCW.open sqltextCW, oConn, 1, 3
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="organMatch.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="ABOEnteredBy" value="<%=objRS("ABOEntered")%>" >
									<input type="hidden" name="ABOEnteredByAgain" value="<%=objRS("ABOEnteredAgain")%>" >
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Blood Work</font></p></td>
							<td width="7%" bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABO"))>0 then%>
							<td width="8%"><%=objRS("ABO")%></td>
							<%ElseIf Len(ABOMindResult)>0 then%>
							<td width="8%"><input type=text name="txtABO" maxlength=10 size=8 value="<%=ABOMindResult%>" ></td>
							<%Else%>
							<td width="8%"><Select name=txtABO >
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
							<%End IF%>
							<%If Len(objRS("ABODate"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODate")&" "&objRS("ABOTime")%><font size="-2"><i> entered by <%=objRS("ABOEntered")%></i></font></td>
							<%ElseIf Len(ABOMindResult)>0 then%>
							<td colspan="2">draw on day<input type=text name="txtABODate"  size=8 value="<%=FormatDateTime(ABODate,2)%>">time<input type=text name="txtABOTime"  maxlength=10 size=8 value="<%=FormatDateTime(ABODate,3)%>" > <font size="-2"><i> entered by <input type=text name="txtABOEntered"  size=15 value="Electronically from Bloodworks NW"></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>"> time<input type=text name="txtABOTime"  maxlength=10 size=8 value="<%=objRS("ABOTime")%>" ><font size="-2"><i> <%=objRS("ABOEntered")%></i></font></td>
							<%End IF%>

							</tr>
							<tr></tr>
							<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABOagain"))>0 then%>
							<td><%=objRS("ABOagain")%></td>
							<%ElseIf Len(ABOMindResult2)>0 then%>
							<td width="8%"><input type=text name="txtABOagain" maxlength=10 size=8 value="<%=ABOMindResult2%>" ></td>
							<%Else%>
							<td ><Select name=txtABOagain >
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
							<%End IF%>
							<%If Len(objRS("ABODateagain"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODateagain")&" "&objRS("ABOTimeagain")%><font size="-2"><i> entered by <%=objRS("ABOEnteredagain")%></i></font></td>
							<%ElseIf Len(ABOMindResult2)>0 then%>
							<td colspan="2">draw on day<input type=text name="txtABODateAgain"  size=8 value="<%=FormatDateTime(ABODate2,2)%>">time<input type=text name="txtABOTimeAgain"  maxlength=10 size=8 value="<%=FormatDateTime(ABODate2,3)%>" > <font size="-2"><i> entered by <input type=text name="txtABOEnteredAgain"  size=15 value="Electronically from Bloodworks NW"></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODateagain" maxlength=10 onBlur="validate_date(this,'2nd ABO Date')" size=8 value="<%=objRS("ABODateagain")%>"> time<input type=text name="txtABOTimeagain" maxlength=10  size=8 value="<%=objRS("ABOTimeagain")%>" ><font size="-2"><i> <%=objRS("ABOEnteredAgain")%></i></font></td>
							<%End IF%>
							<td ></td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Rhesus:</td>
							<%if Len(objRS("Rh"))>0  then %>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio7">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio8">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio9">UNK</td>
							<%elseIf Len(RhMindResult)>0 then  %>
							<td><input type=radio name=txtRh value=POS <% If RhMindResult="POS" Then Response.Write "CHECKED"%> ID="Radio28">POS
										<input type=radio name=txtRh value=NEG <% If RhMindResult="NEG" Then Response.Write "CHECKED"%> ID="Radio29">NEG
										<input type=radio name=txtRh value=UNK  >UNK</td>
							<%Else %>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio30">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio31">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio32">UNK</td>

							<%end if %>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">A1 Lectin:</td>
							<td><input type=radio name=txtA1Lectin value=POS <% If objRS("A1Lectin")="POS" Then Response.Write "CHECKED"%> ID="Radio13">POS
										<input type=radio name=txtA1Lectin value=NEG <% If objRS("A1Lectin")="NEG" Then Response.Write "CHECKED"%> ID="Radio14">NEG
										<input type=radio name=txtA1Lectin value=UNK <% If objRS("A1Lectin")="UNK" Then Response.Write "CHECKED"%> ID="Radio15">UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Anti-A Titer:</td>
							<td><input type=text name="txtAntiATiter" maxlength=50 size=10 value="<%=objRS("AntiATiter")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Antibody screen:</td>
							<%if Len(objRS("AntibodyScreen"))>0  then %>
							    <td><Select name=txtAntibodyScreen>
											<Option <% If objRS("AntibodyScreen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AntibodyScreen")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("AntibodyScreen")="Negative" Then Response.Write "Selected"%>>Negative
											</Select>
							<%elseIf Len(AntiMindResult)>0 then  %>
							<td><Select name=txtAntibodyScreen>
											<Option <% If AntiMindResult="" Then Response.Write "Selected"%>>
											<Option <% If AntiMindResult="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If AntiMindResult="Negative" Then Response.Write "Selected"%>>Negative
											</Select>
							<%Else %>
								<td><Select name=txtAntibodyScreen>
											<Option <% If objRS("AntibodyScreen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AntibodyScreen")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("AntibodyScreen")="Negative" Then Response.Write "Selected"%>>Negative
											</Select>
							<%end if %>
								<input type=text name="txtListAntigens" maxlength=50 size=20 value="<%=objRS("ListAntigens")%>"></td>
							</tr>
							<tr><td colspan="5"><br /></td></tr>
							<%sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		            " LEFT JOIN lab_result_txt t" & _
            		            " ON r.pat_no = t.pat_no" & _
            		            " AND r.lab_result_seq = t.lab_result_seq" & _
            		            " AND t.lab_result_txt_order = 0" & _
            		            " AND t.note_no = 0" & _
            		            " AND t.lab_result_txt not like '%Cancel%'" & _
            		            " AND t.lab_result_txt not like '%Duplicate%'" & _
            		            " AND t.lab_result_txt not like '%Reorder%'" & _
            		            " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		            " mcode m" & _
            		            " WHERE i1.id = '" & MRN & "'" & _
            		            " AND i1.ent_id = i2.ent_id" & _
            		            " AND i2.id = b.pat_no " & _
            		            " AND b.result_status in ('F')"& _
            		            " AND b.pat_no = r.pat_no" & _
            		            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		            " AND m.mcode IN ('%ABR')"& _
            		            " AND r.test_mcode_seq = m.mcode_seq"& _
            		            " ORDER BY b.collect_dttm desc "

                	          Set MindRS = conn_mind.Execute(sql)
                	          if not MindRS.EOF then
                	           if len(MindRS("result_txt"))>0 then 
                	           UWRh = MindRS("result_txt")&" on "&MindRS("collect_dttm")
                	           end if
                	          End If %>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Last UW ABO/Rh:</td>
								<td><%=UWRh%></td>
							</tr>
							<%MindRS.Close
					        Set MindRS = Nothing


					        sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		            " LEFT JOIN lab_result_txt t" & _
            		            " ON r.pat_no = t.pat_no" & _
            		            " AND r.lab_result_seq = t.lab_result_seq" & _
            		            " AND t.lab_result_txt_order = 0" & _
            		            " AND t.note_no = 0" & _
            		            " AND t.lab_result_txt not like '%Cancel%'" & _
            		            " AND t.lab_result_txt not like '%Duplicate%'" & _
            		            " AND t.lab_result_txt not like '%Reorder%'" & _
            		            " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		            " mcode m" & _
            		            " WHERE i1.id = '" & MRN & "'" & _
            		            " AND i1.ent_id = i2.ent_id" & _
            		            " AND i2.id = b.pat_no " & _
            		            " AND b.pat_no = r.pat_no" & _
            		            " AND b.result_status in ('F')"& _
            		            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		            " AND m.mcode IN ('%AS')"& _
            		            " AND r.test_mcode_seq = m.mcode_seq"& _
            		            " ORDER BY b.collect_dttm desc "

                	          Set MindRS = conn_mind.Execute(sql)
                	          if not MindRS.EOF then
                	           if len(MindRS("result_txt"))>0 then 
                	           UWAb = MindRS("result_txt")&" on "&MindRS("collect_dttm")
                	           end if
                	          End If  %>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Last UW Antibody:</td>
								<td><%=UWAb%></td>
							</tr>
							<%MindRS.Close
					        Set MindRS = Nothing %>
							<tr><td colspan="5"><br><hr><br></td></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Bloodworks NW Acct #</td>
								<td><input type=text name="txtPSBCAccount" maxlength=50 size=20 value="<%=objRS("PSBCAccount")%>"></td>
							</tr>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="10%">DR</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtHLAA1 >
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA1")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA1")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA1")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA1")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA1")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA1")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA1")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA1")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA1")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA1")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA1")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA1")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA1")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA1")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA1")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAA2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA2")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA2")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA2")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA2")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA2")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA2")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA2")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA2")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA2")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA2")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA2")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA2")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA2")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA2")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA2")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAB1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB1")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB1")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB1")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB1")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB1")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB1")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB1")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB1")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB1")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB1")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB1")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB1")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB1")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB1")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB1")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB1")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB1")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB1")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB1")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB1")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB1")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB1")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB1")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB1")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB1")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB1")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB1")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB1")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB1")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB1")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB1")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB1")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB1")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB1")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB1")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB1")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB1")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB1")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB1")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB1")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB1")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB1")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB1")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB1")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB1")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB1")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB2")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB2")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB2")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB2")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB2")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB2")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB2")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB2")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB2")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB2")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB2")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB2")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB2")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB2")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB2")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB2")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB2")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB2")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB2")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB2")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB2")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB2")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB2")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB2")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB2")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB2")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB2")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB2")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB2")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB2")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB2")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB2")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB2")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB2")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB2")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB2")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB2")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB2")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB2")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB2")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB2")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB2")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB2")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB2")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB2")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB2")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR1")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR1")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR1")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR1")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR1")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR1")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR1")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR1")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR1")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR1")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR1")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR1")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR1")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR1")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR2")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR2")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR2")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR2")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR2")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR2")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR2")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR2")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR2")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR2")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR2")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR2")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR2")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR2")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
								<td><Select name=txtHLABW4 ID="Select1">
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW4")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLABW6 ID="Select2">
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW6")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
							</tr>
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">DQ</td>
								<td width="10%">DQ</td>
								<td width="10%">CW</td>
								<td width="10%">CW</td>
								<td width="10%">DR53/4/5</td>
								<td width="10%">DR53/4/5</td>
								<td width="5%"></td>
								<td width="5%"></td>
							</tr>
							<tr><td></td>
								<td></td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ1")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ1")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ1")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ1")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ1")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ1")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ1")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ2")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ2")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ2")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ2")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ2")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ2")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ2")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW1")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW1")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW1")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW1")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW1")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW1")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW1")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW1")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW2")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW2")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW2")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW2")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW2")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW2")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW2")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW2")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLADR345_1 >
											<Option <% If objRS("HLADR345_1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_1")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td><Select name=txtHLADR345_2 >
											<Option <% If objRS("HLADR345_2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_2")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td></td>
								<td></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="20%"></td>
								<td width="34%">List all A unacceptable antigens: </td>
										<td width="46%" ><% Do While Not oRSA.EOF%><%=oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%>
										<Select name=txtUnacceptA>
											<Option>
											<Option>1<Option>2<Option>3<Option>9<Option>10<Option>11<Option>19<Option>23<Option>24
											<Option>25<Option>26<Option>28<Option>29<Option>30<Option>31<Option>32<Option>33<Option>34
											<Option>36<Option>43<Option>66<Option>68<Option>69<Option>74<Option>80<Option>203
											<Option>210<Option>2403<Option>6601<Option>6602
											</Select>
									<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=A&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>

							</tr>
							<tr><td></td>
								<td >List all B unacceptable antigens: </td>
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
											<Option>81<Option>82<Option>703<Option>804<Option>1304<Option>2708<Option>3901<Option>3902<Option>3905<Option>4005<Option>5102<Option>5103<Option>7801<Option>8201
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=B&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>

							</tr>
							<tr><td></td>
								<td >List all DR unacceptable antigens: </td>
								<td ><% Do While Not oRSDR.EOF%><%=oRSDR("AgValue")%> - <%oRSDR.MoveNext
										Loop%>
										<Select name=txtUnacceptDR>
											<Option>
											<Option>1<Option>01:01<Option>01:02<Option>01:03<Option>2<Option>3<Option>03:01<Option>03:02<Option>4<Option>04:01<Option>04:02<Option>04:03<Option>04:04<Option>04:05<Option>04:06<Option>04:07<Option>04:10<Option>04:11<Option>5<Option>6<Option>7<Option>8<Option>08:01<Option>08:02<Option>08:03<Option>08:07<Option>9<Option>09:01<Option>09:02<Option>10<Option>11
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18<Option>51<Option>52<Option>53<Option>103<Option>1403<Option>1404
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>
							</tr>
							<tr><td></td>
								<td >List all CW unacceptable antigens: </td>
								<td ><% Do While Not oRSCW.EOF%><%=oRSCW("AgValue")%> - <%oRSCW.MoveNext
										Loop%>
										<Select name=txtUnacceptCW ID="Select23">
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9<Option>10
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=CW&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>
							</tr>
							<tr><td></td>
								<td >List all BW unacceptable antigens: </td>
								<td ><% Do While Not oRSBW.EOF%><%=oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%>
										<Select name=txtUnacceptBW>
											<Option>
											<Option>4<Option>6
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=BW&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="6%"></td>
								<td width="10%" bgcolor="#dbdbdb">Transfusion?</td>
								<td width="28%"><input type=radio name=txtTransfusion value=Yes <% If objRS("Transfusions")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransfusion value=No <% If objRS("Transfusions")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtTransfusion value=Unk <% If objRS("Transfusions")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
								<td width="23%" align="right" bgcolor="#dbdbdb">Last transfusion date:</td>
								<td width="15%"><input type=text name=txtTransfusionDate onBlur="validate_date(this,'Transfusion Date')" maxlength=10 size=9 value=<%=objRS("LastTransfusion")%>></td>
								<td width="5%">ST</td>
								<td width="13%"><Select name=txtTransfuST >
											<Option <% If objRS("LastTransfuST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LastTransfuST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("LastTransfuST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("LastTransfuST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("LastTransfuST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
							</tr>
							</table>
							<table>
							<tr><td width="6%"></td>
								<td width="33%" bgcolor="#dbdbdb">Number of pre-tx transfusions:</td>
								<td width="5%"><Select name=txt#Transfu >
											<Option <% If objRS("NumberTransfu")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NumberTransfu")="1 - 5" Then Response.Write "Selected"%>>1 - 5
											<Option <% If objRS("NumberTransfu")="6 - 10" Then Response.Write "Selected"%>>6 - 10
											<Option <% If objRS("NumberTransfu")="> 10" Then Response.Write "Selected"%>>> 10
											<Option <% If objRS("NumberTransfu")="Unk" Then Response.Write "Selected"%>>Unk
											</Select></td>
								<td width="29%" bgcolor="#dbdbdb">Donor specific transfusions:</td>
								<td width="29%"><input type=radio name=txtDonorTransfu value=Yes <% If objRS("DonorTransfu")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtDonorTransfu value=No <% If objRS("DonorTransfu")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtDonorTransfu value=Unk <% If objRS("DonorTransfu")="Unk" Then Response.Write "CHECKED"%>>Unk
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
					oRSA.Close
					Set oRSA = Nothing
					oRSB.Close
					Set oRSB = Nothing
					oRSDR.Close
					Set oRSDR = Nothing
					oRSBW.Close
					Set oRSBW = Nothing

					objRS.Close
					Set objRS = Nothing


' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			elseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to insert regulation of first and second ABO draws
					If Len(Request.Form("txtABODate"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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
					If Len(Request.Form("txtABODateAgain"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
						strSQL = strSQL & ", ABOEntered = '"& Cstr(UserRS("UserName"))&"'"
					End If
					If Len(Request.Form("txtABODate"))>0 then
					strSQL = strSQL & ", ABODate = '" & Cstr(Request.Form("txtABODate")) & "'"
					strSQL = strSQL & ", ABOTime = '" & Cstr(Request.Form("txtABOTime")) & "'"
					End IF
					If Len(Request.Form("txtABOagain"))>0  then
						strSQL = strSQL & ", ABOagain = '" & Cstr(Request.Form("txtABOAgain")) & "'"
						strSQL = strSQL & ", ABOEnteredAgain = '"& Cstr(UserRS("UserName"))&"'"
					End If
					If Len(Request.Form("txtABODateAgain"))>0 then
					strSQL = strSQL & ", ABODateAgain = '" & Cstr(Request.Form("txtABODateAgain")) & "'"
					strSQL = strSQL & ", ABOTimeAgain = '" & Cstr(Request.Form("txtABOTimeAgain")) & "'"
					End IF
					If Len(Request.Form("txtTransfusionDate"))=0 Then
						strSQL = strSQL & ", LastTransfusion = Null"
					Else
						strSQL = strSQL & ", LastTransfusion = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransfusionDate")) & "'"
					End If
					strSQL = strSQL & ", Rh = '"& Cstr(Request.Form("txtRh")) & "'"
					strSQL = strSQL & ", A1Lectin = '"& Cstr(Request.Form("txtA1Lectin")) & "'"
					strSQL = strSQL & ", AntiATiter = '"& Cstr(Request.Form("txtAntiATiter")) & "'"
					strSQL = strSQL & ", HLAA1 = '" &Cstr(Request.Form("txtHLAA1"))& "' "
					strSQL = strSQL & ", HLAA2 = '" &Cstr(Request.Form("txtHLAA2")) & "' "
					strSQL = strSQL & ", HLAB1 = '"&Cstr(Request.Form("txtHLAB1")) & "' "
					strSQL = strSQL & ", HLAB2 = '" &Cstr(Request.Form("txtHLAB2")) & "' "
					strSQL = strSQL & ", HLADR1 = '"& Cstr(Request.Form("txtHLADR1")) & "' "
					strSQL = strSQL & ", HLADR2 = '" &Cstr(Request.Form("txtHLADR2")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", HLACW1 = '" &Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLABW4 = '" &Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					strSQL = strSQL & ", HLADR51 = '" &Cstr(Request.Form("txtHLADR51")) & "' "
					strSQL = strSQL & ", HLADR52 = '" &Cstr(Request.Form("txtHLADR52")) & "' "
					strSQL = strSQL & ", HLADR53 = '" &Cstr(Request.Form("txtHLADR53")) & "' "
					strSQL = strSQL & ", PSBCAccount = '" &Cstr(Request.Form("txtPSBCAccount")) & "' "
					strSQL = strSQL & ", Transfusions = '" &Cstr(Request.Form("txtTransfusion")) & "' "
					strSQL = strSQL & ", LastTransfuST = '" &Cstr(Request.Form("txtTransfuST")) & "' "
					strSQL = strSQL & ", NumberTransfu = '" &Cstr(Request.Form("txt#Transfu")) & "' "
					strSQL = strSQL & ", DonorTransfu = '" &Cstr(Request.Form("txtDonorTransfu")) & "' "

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



					If Len(Request.Form("txtUnacceptA"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'A'," &CStr(Request.Form("txtUnacceptA"))& " "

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
					If Len(Request.Form("txtUnacceptB"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'B'," &CStr(Request.Form("txtUnacceptB"))& " "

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
					If Len(Request.Form("txtUnacceptDR"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DR'," &CStr(Request.Form("txtUnacceptDR"))& " "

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
					If Len(Request.Form("txtUnacceptBW"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'BW'," &CStr(Request.Form("txtUnacceptBW"))& " "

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
					If Len(Request.Form("txtUnacceptCW"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'CW'," &CStr(Request.Form("txtUnacceptCW"))& " "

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
					If Len(Request.Form("txtUnacceptDQ"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DQ'," &CStr(Request.Form("txtUnacceptDQ"))& " "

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
			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY AgValue "
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY AgValue"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR'  ORDER BY AgValue"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSDQ = Server.CreateObject("ADODB.recordset")
					sqltextDQ="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQ'  ORDER BY AgValue"
					oRSDQ.open sqltextDQ, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW'  ORDER BY AgValue"
					oRSBW.open sqltextBW, oConn, 1, 3

					Set oRSCW = Server.CreateObject("ADODB.recordset")
					sqltextCW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='CW'  ORDER BY AgValue"
					oRSCW.open sqltextCW, oConn, 1, 3
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form action="organMatch.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
									<input type="hidden" name="ABOEnteredBy" value="<%=objRS("ABOEntered")%>" ID="Hidden2">
									<input type="hidden" name="ABOEnteredByAgain" value="<%=objRS("ABOEnteredAgain")%>" ID="Hidden3">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="20%"><p><font face="Arial Black">Blood Work</font></p></td>
							<td width="7%" bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABO"))>0 then%>
							<td width="8%"><%=objRS("ABO")%></td>
							<%Else%>
							<td width="8%"><Select name=txtABO ID="Select21">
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
							<%End IF%>
							<%If Len(objRS("ABODate"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODate")&" "&objRS("ABOTime")%><font size="-2"><i> entered by <%=objRS("ABOEntered")%></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>" ID="Text7"> time<input type=text name="txtABOTime"  maxlength=10 size=8 value="<%=objRS("ABOTime")%>" ID="Text8"><font size="-2"><i> <%=objRS("ABOEntered")%></i></font></td>
							<%End IF%>

							</tr>
							<tr></tr>
							<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABOagain"))>0 then%>
							<td><%=objRS("ABOagain")%></td>
							<%Else%>
							<td ><Select name=txtABOagain ID="Select22">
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
							<%End IF%>
							<%If Len(objRS("ABODateagain"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODateagain")&" "&objRS("ABOTimeagain")%><font size="-2"><i> entered by <%=objRS("ABOEnteredagain")%></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODateagain" maxlength=10 onBlur="validate_date(this,'2nd ABO Date')" size=8 value="<%=objRS("ABODateagain")%>" ID="Text9"> time<input type=text name="txtABOTimeagain" maxlength=10  size=8 value="<%=objRS("ABOTimeagain")%>" ID="Text10"><font size="-2"><i> <%=objRS("ABOEnteredAgain")%></i></font></td>
							<%End IF%>
							<td ></td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Rhesus:</td>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio4">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio5">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio6">UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">A1 Lectin:</td>
							<td><input type=radio name=txtA1Lectin value=POS <% If objRS("A1Lectin")="POS" Then Response.Write "CHECKED"%> ID="Radio16">POS
										<input type=radio name=txtA1Lectin value=NEG <% If objRS("A1Lectin")="NEG" Then Response.Write "CHECKED"%> ID="Radio17">NEG
										<input type=radio name=txtA1Lectin value=UNK <% If objRS("A1Lectin")="UNK" Then Response.Write "CHECKED"%> ID="Radio24">UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Anti-A Titer:</td>
							<td><input type=text name="txtAntiATiter" maxlength=50 size=10 value="<%=objRS("AntiATiter")%>"></td>
							</tr>
							<tr></tr>

							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Bloodworks NW Acct #</td>
								<td><input type=text name="txtPSBCAccount" maxlength=50 size=20 value="<%=objRS("PSBCAccount")%>" ID="Text12"></td>
							</tr>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DR</td>
								<td width="10%">DR</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtHLAA1 ID="Select24">
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA1")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA1")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA1")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA1")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA1")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA1")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA1")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA1")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA1")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA1")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA1")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA1")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA1")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA1")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA1")="68:02" Then Response.Write "Selected"%>>68:02
											<Option <% If objRS("HLAA1")="69" Then Response.Write "Selected"%>>69
											<Option <% If objRS("HLAA1")="74" Then Response.Write "Selected"%>>74
											<Option <% If objRS("HLAA1")="80" Then Response.Write "Selected"%>>80
											<Option <% If objRS("HLAA1")="203" Then Response.Write "Selected"%>>203
											<Option <% If objRS("HLAA1")="210" Then Response.Write "Selected"%>>210
											<Option <% If objRS("HLAA1")="2403" Then Response.Write "Selected"%>>2403
											<Option <% If objRS("HLAA1")="6601" Then Response.Write "Selected"%>>6601
											<Option <% If objRS("HLAA1")="6602" Then Response.Write "Selected"%>>6602
											</Select> </td>
								<td><Select name=txtHLAA2 ID="Select25">
											<Option <% If objRS("HLAA2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA2")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA2")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA2")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA2")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA2")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA2")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA2")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA2")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA2")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA2")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA2")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA2")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA2")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA2")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA2")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAB1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB1")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB1")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB1")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB1")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB1")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB1")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB1")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB1")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB1")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB1")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB1")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB1")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB1")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB1")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB1")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB1")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB1")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB1")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB1")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB1")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB1")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB1")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB1")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB1")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB1")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB1")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB1")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB1")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB1")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB1")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB1")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB1")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB1")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB1")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB1")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB1")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB1")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB1")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB1")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB1")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB1")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB1")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB1")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB1")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB1")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB1")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB2")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB2")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB2")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB2")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB2")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB2")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB2")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB2")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB2")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB2")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB2")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB2")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB2")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB2")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB2")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB2")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB2")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB2")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB2")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB2")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB2")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB2")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB2")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB2")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB2")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB2")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB2")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB2")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB2")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB2")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB2")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB2")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB2")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB2")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB2")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB2")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB2")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB2")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB2")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB2")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB2")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB2")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB2")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB2")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB2")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB2")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR1")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR1")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR1")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR1")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR1")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR1")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR1")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR1")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR1")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR1")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR1")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR1")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR1")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR1")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR2")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR2")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR2")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR2")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR2")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR2")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR2")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR2")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR2")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR2")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR2")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR2")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR2")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR2")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
								<td><Select name=txtHLABW4 ID="Select30">
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW4")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLABW6 ID="Select31">
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW6")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
							</tr>
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">DQ</td>
								<td width="10%">DQ</td>
								<td width="10%">CW</td>
								<td width="10%">CW</td>
								<td width="10%">DR51</td>
								<td width="10%">DR52</td>
								<td width="5%">DR53</td>
								<td width="5%"></td>
							</tr>
							<tr><td></td>
								<td></td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ1")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ1")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ1")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ1")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ1")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ1")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ1")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ2")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ2")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ2")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ2")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ2")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ2")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ2")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW1")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW1")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW1")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW1")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW1")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW1")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW1")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW1")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW2")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW2")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW2")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW2")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW2")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW2")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW2")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW2")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLADR51 ID="Select36">
											<Option <% If objRS("HLADR51")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR51")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR51")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLADR52 ID="Select37">
											<Option <% If objRS("HLADR52")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR52")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR52")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLADR53 ID="Select38">
											<Option <% If objRS("HLADR53")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR53")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR53")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
							<tr><td width="20%"></td>
								<td width="34%">List all A unacceptable antigens: </td>
										<td width="46%" ><% Do While Not oRSA.EOF%><%=oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%>
										<Select name=txtUnacceptA ID="Select39">
											<Option>
											<Option>1<Option>2<Option>3<Option>9<Option>10<Option>11<Option>19<Option>23<Option>24
											<Option>25<Option>26<Option>28<Option>29<Option>30<Option>31<Option>32<Option>33<Option>34
											<Option>36<Option>43<Option>66<Option>68<Option>69<Option>74<Option>80<Option>203
											<Option>210<Option>2403<Option>6601<Option>6602
											</Select>
									<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=A&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>

							</tr>
							<tr><td></td>
								<td >List all B unacceptable antigens: </td>
										<td ><% Do While Not oRSB.EOF%><%=oRSB("AgValue")%> - <%oRSB.MoveNext
										Loop%>
										<Select name=txtUnacceptB ID="Select40">
											<Option>
											<Option>5<Option>7<Option>8<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18
											<Option>21<Option>22<Option>27<Option>35<Option>37<Option>38<Option>39<Option>40<Option>41<Option>42
											<Option>44<Option>45<Option>46<Option>47<Option>48<Option>49<Option>50<Option>51<Option>52
											<Option>53<Option>54<Option>55<Option>56<Option>57<Option>58<Option>59<Option>60<Option>61<Option>62
											<Option>63<Option>64
											<Option>65<Option>67<Option>70<Option>71<Option>72<Option>73<Option>75<Option>76<Option>77<Option>78
											<Option>81<Option>82<Option>703<Option>804<Option>1304<Option>2708<Option>3901<Option>3902<Option>3905<Option>4005<Option>5102<Option>5103<Option>7801<Option>8201
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=B&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>

							</tr>
							<tr><td></td>
								<td >List all DR unacceptable antigens: </td>
								<td ><% Do While Not oRSDR.EOF%><%=oRSDR("AgValue")%> - <%oRSDR.MoveNext
										Loop%>
										<Select name=txtUnacceptDR ID="Select41">
											<Option>
											<Option>1<Option>01:01<Option>01:02<Option>01:03<Option>2<Option>3<Option>03:01<Option>03:02<Option>4<Option>04:01<Option>04:02<Option>04:03<Option>04:04<Option>04:05<Option>04:06<Option>04:07<Option>04:10<Option>04:11<Option>5<Option>6<Option>7<Option>8<Option>08:01<Option>08:02<Option>08:03<Option>08:07<Option>9<Option>09:01<Option>09:02<Option>10<Option>11
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18<Option>51<Option>52<Option>53<Option>103<Option>1403<Option>1404
											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>
							</tr>
							<tr><td></td>
								<td >List all CW unacceptable antigens: </td>
								<td ><% Do While Not oRSCW.EOF%><%=oRSCW("AgValue")%> - <%oRSCW.MoveNext
										Loop%>
										<Select name=txtUnacceptCW ID="Select45">
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9<Option>10
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=CW&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>
							</tr>
							<tr><td></td>
								<td >List all BW unacceptable antigens: </td>
								<td ><% Do While Not oRSBW.EOF%><%=oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%>
										<Select name=txtUnacceptBW ID="Select42">
											<Option>
											<Option>4<Option>6
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=BW&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td >List all DQ unacceptable antigens: </td>
								<td ><% Do While Not oRSDQ.EOF%><%=oRSDQ("AgValue")%> - <%oRSDQ.MoveNext
										Loop%>
										<Select name=txtUnacceptDQ ID="Select46">
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9											</Select>
											<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DQ&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>
							</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
							<tr><td width="6%"></td>
								<td width="10%" bgcolor="#dbdbdb">Transfusion?</td>
								<td width="28%"><input type=radio name=txtTransfusion value=Yes <% If objRS("Transfusions")="Yes" Then Response.Write "CHECKED"%> ID="Radio18"> Yes
										<input type=radio name=txtTransfusion value=No <% If objRS("Transfusions")="No" Then Response.Write "CHECKED"%> ID="Radio19"> No
										<input type=radio name=txtTransfusion value=Unk <% If objRS("Transfusions")="Unk" Then Response.Write "CHECKED"%> ID="Radio20">Unk</td>
								<td width="23%" align="right" bgcolor="#dbdbdb">Last transfusion date:</td>
								<td width="15%"><input type=text name=txtTransfusionDate onBlur="validate_date(this,'Transfusion Date')" maxlength=10 size=9 value="<%=objRS("LastTransfusion")%>" ID="Text13"></td>
								<td width="5%">ST</td>
								<td width="13%"><Select name=txtTransfuST ID="Select43">
											<Option <% If objRS("LastTransfuST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LastTransfuST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("LastTransfuST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("LastTransfuST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("LastTransfuST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
							</tr>
							</table>
							<table ID="Table6">
							<tr><td width="6%"></td>
								<td width="33%" bgcolor="#dbdbdb">Number of pre-tx transfusions:</td>
								<td width="5%"><Select name=txt#Transfu ID="Select44">
											<Option <% If objRS("NumberTransfu")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NumberTransfu")="1 - 5" Then Response.Write "Selected"%>>1 - 5
											<Option <% If objRS("NumberTransfu")="6 - 10" Then Response.Write "Selected"%>>6 - 10
											<Option <% If objRS("NumberTransfu")="> 10" Then Response.Write "Selected"%>>> 10
											<Option <% If objRS("NumberTransfu")="Unk" Then Response.Write "Selected"%>>Unk
											</Select></td>
								<td width="29%" bgcolor="#dbdbdb">Donor specific transfusions:</td>
								<td width="29%"><input type=radio name=txtDonorTransfu value=Yes <% If objRS("DonorTransfu")="Yes" Then Response.Write "CHECKED"%> ID="Radio21"> Yes
										<input type=radio name=txtDonorTransfu value=No <% If objRS("DonorTransfu")="No" Then Response.Write "CHECKED"%> ID="Radio22"> No
										<input type=radio name=txtDonorTransfu value=Unk <% If objRS("DonorTransfu")="Unk" Then Response.Write "CHECKED"%> ID="Radio23">Unk
								</td>

							</tr>
					</Table>

					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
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
					oRSA.Close
					Set oRSA = Nothing
					oRSB.Close
					Set oRSB = Nothing
					oRSDR.Close
					Set oRSDR = Nothing
					oRSBW.Close
					Set oRSBW = Nothing

					objRS.Close
					Set objRS = Nothing


' *******************************************************************************************************
' * Step3: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor"  and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to insert regulation of first and second ABO draws
					If Len(Request.Form("txtABODate"))>0 then

						 If Len(Request.Form("txtABOEntered"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', 'Electronically from Bloodworks NW'  "

					    Else
						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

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
					If Len(Request.Form("txtABODateAgain"))>0 then

						If Len(Request.Form("txtABOEnteredAgain"))>0 then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', 'Electronically from Bloodworks NW'  "
                        Else
						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', '"& Cstr(UserRS("UserName"))&"'  "
                        End If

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
					If Len(Request.Form("txtCPRAApproval"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'UNOS CPRA Approval Form','" &CStr(Request.Form("txtCPRAApproval"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABO"))>0  then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
						If Len(Request.Form("txtABOEntered"))>0 then
						strSQL = strSQL & ", ABOEntered = '" & Cstr(Request.Form("txtABOEntered")) & "'"
						Else
						strSQL = strSQL & ", ABOEntered = '"& Cstr(UserRS("UserName"))&"'"
						End If
					End If
					If Len(Request.Form("txtABODate"))>0 then
					strSQL = strSQL & ", ABODate = '" & Cstr(Request.Form("txtABODate")) & "'"
					strSQL = strSQL & ", ABOTime = '" & Cstr(Request.Form("txtABOTime")) & "'"
					End IF
					If Len(Request.Form("txtABOagain"))>0  then
						strSQL = strSQL & ", ABOagain = '" & Cstr(Request.Form("txtABOAgain")) & "'"
						If Len(Request.Form("txtABOEnteredAgain"))>0 then
						strSQL = strSQL & ", ABOEnteredAgain = '" & Cstr(Request.Form("txtABOEnteredAgain")) & "'"
						Else
						strSQL = strSQL & ", ABOEnteredAgain = '"& Cstr(UserRS("UserName"))&"'"
						End If
					End If
					If Len(Request.Form("txtABODateAgain"))>0 then
					strSQL = strSQL & ", ABODateAgain = '" & Cstr(Request.Form("txtABODateAgain")) & "'"
					strSQL = strSQL & ", ABOTimeAgain = '" & Cstr(Request.Form("txtABOTimeAgain")) & "'"
					End IF
					If Len(Request.Form("txtTransfusionDate"))=0 Then
						strSQL = strSQL & ", LastTransfusion = Null"
					Else
						strSQL = strSQL & ", LastTransfusion = '"
						strSQL = strSQL & Cstr(Request.Form("txtTransfusionDate")) & "'"
					End If
					If Len(Request.Form("txtAntiATiterDate"))=0 Then
						strSQL = strSQL & ", AntiATiterDate = Null"
					Else
						strSQL = strSQL & ", AntiATiterDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAntiATiterDate")) & "'"
					End If
					strSQL = strSQL & ", Rh = '"& Cstr(Request.Form("txtRh")) & "'"
					strSQL = strSQL & ", A1Lectin = '"& Cstr(Request.Form("txtA1Lectin")) & "'"
					strSQL = strSQL & ", AntiATiter = '"& Cstr(Request.Form("txtAntiATiter")) & "'"
					strSQL = strSQL & ", AntiATiterReconfirm = '"& Cstr(Request.Form("txtAntiATiterReconfirm")) & "'"
					strSQL = strSQL & ", HLAA1 = '" &Cstr(Request.Form("txtHLAA1"))& "' "
					strSQL = strSQL & ", HLAA2 = '" &Cstr(Request.Form("txtHLAA2")) & "' "
					strSQL = strSQL & ", HLAB1 = '"&Cstr(Request.Form("txtHLAB1")) & "' "
					strSQL = strSQL & ", HLAB2 = '" &Cstr(Request.Form("txtHLAB2")) & "' "
					strSQL = strSQL & ", HLADR1 = '"& Cstr(Request.Form("txtHLADR1")) & "' "
					strSQL = strSQL & ", HLADR2 = '" &Cstr(Request.Form("txtHLADR2")) & "' "
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", HLACW1 = '" &Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLADR51 = '" &Cstr(Request.Form("txtHLADR51")) & "' "
					strSQL = strSQL & ", HLADR52 = '" &Cstr(Request.Form("txtHLADR52")) & "' "
					strSQL = strSQL & ", HLADR53 = '" &Cstr(Request.Form("txtHLADR53")) & "' "
					strSQL = strSQL & ", HLABW4 = '"& Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					strSQL = strSQL & ", PSBCAccount = '" &Cstr(Request.Form("txtPSBCAccount")) & "' "
					strSQL = strSQL & ", Transfusions = '" &Cstr(Request.Form("txtTransfusion")) & "' "
					strSQL = strSQL & ", LastTransfuST = '" &Cstr(Request.Form("txtTransfuST")) & "' "
					strSQL = strSQL & ", NumberTransfu = '" &Cstr(Request.Form("txt#Transfu")) & "' "
					strSQL = strSQL & ", DonorTransfu = '" &Cstr(Request.Form("txtDonorTransfu")) & "' "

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
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtPRAClass1"))=0 Then
						strSQL = strSQL & ", PRAClass1 = Null"
					Else
						strSQL = strSQL & ", PRAClass1 = "& CLng(Request.Form("txtPRAClass1"))
					End If
					If Len(Request.Form("txtCPRA"))=0 Then
						strSQL = strSQL & ", CPRA = Null"
					Else
						strSQL = strSQL & ", CPRA = "& CLng(Request.Form("txtCPRA"))
					End If

					If Len(Request.Form("txtPRAClass2"))=0 Then
						strSQL = strSQL & ", PRAClass2 = Null"
					Else
						strSQL = strSQL & ", PRAClass2 = "& CLng(Request.Form("txtPRAClass2"))
					End If
					If Len(Request.Form("txtPRAPeak"))=0 Then
						strSQL = strSQL & ", PRAPeak = Null"
					Else
						strSQL = strSQL & ", PRAPeak = "& CLng(Request.Form("txtPRAPeak"))
					End If
					If Len(Request.Form("txtPRACurrent"))=0 Then
						strSQL = strSQL & ", PRACurrent = Null"
					Else
						strSQL = strSQL & ", PRACurrent = "& CLng(Request.Form("txtPRACurrent"))
					End If
					If Len(Request.Form("txtPRADate"))=0 Then
						strSQL = strSQL & ", PRADate = Null"
					Else
						strSQL = strSQL & ", PRADate = '"
						strSQL = strSQL & Cstr(Request.Form("txtPRADate")) & "'"
					End If
					If Len(Request.Form("txtSerumDate"))=0 Then
						strSQL = strSQL & ", SerumDate = Null"
					Else
						strSQL = strSQL & ", SerumDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtSerumDate")) & "'"
					End If
					If Len(Request.Form("txtDesensitizationDate"))=0 Then
						strSQL = strSQL & ", DesensitizationDate = Null"
					Else
						strSQL = strSQL & ", DesensitizationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtDesensitizationDate")) & "'"
					End If

					If Len(Request.Form("txtCPRAApproval"))>0 Then
						strSQL = strSQL & ", CPRAApproval = '"
						strSQL = strSQL & Cstr(Request.Form("txtCPRAApproval")) & "'"
					End If



					strSQL = strSQL & ", PreviousHLA = '" &Cstr(Request.Form("txtPreviousHLA")) & "'"
					strSQL = strSQL & ", WeakAntibodies = '" &Cstr(Request.Form("txtWeakAntibodies")) & "'"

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

					If Len(Request.Form("txtUnacceptA"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'A'," &CStr(Request.Form("txtUnacceptA"))& " "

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
					If Len(Request.Form("txtUnacceptB"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'B'," &CStr(Request.Form("txtUnacceptB"))& " "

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
					If Len(Request.Form("txtUnacceptTextDR"))>0 Then
						'Start building the SQL string to update insurance table
						
                        strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue, AgTextValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DR','" &CStr(Left(Request.Form("txtUnacceptTextDR"),2))& "','" &CStr(Request.Form("txtUnacceptTextDR"))& "' "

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
					If Len(Request.Form("txtUnacceptC"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'C'," &CStr(Request.Form("txtUnacceptC"))& " "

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

					If Len(Request.Form("txtUnacceptDQB1"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DQB1'," &CStr(Request.Form("txtUnacceptDQB1"))& " "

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

					If Len(Request.Form("txtUnacceptTextDQA1"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue, AgTextValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DQA1','" &CStr(Left(Request.Form("txtUnacceptTextDQA1"),2))& "','" &CStr(Request.Form("txtUnacceptTextDQA1"))& "' "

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

					If Len(Request.Form("txtUnacceptTextDPB1"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue, AgTextValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'DPB1','" &CStr(Left(Request.Form("txtUnacceptTextDPB1"),2))& "', '" &CStr(Request.Form("txtUnacceptTextDPB1"))& "' "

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

					If Len(Request.Form("txtUnacceptBW"))>0 Then
						'Start building the SQL string to update insurance table
						strInsert = "INSERT INTO UnacceptableAg (ReferralID, AntigenType, AgValue"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) &",'BW'," &CStr(Request.Form("txtUnacceptBW"))& " "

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

				End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3



                    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

			            sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _            		
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RABOR','%ABR','ABRH')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm desc "



                	    Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        result = MindRS("result_txt")
					        ABOdate = MindRS("collect_dttm")
					     End If

					     MindRS.MoveNext
					     if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        result2 = MindRS("result_txt")
					        ABOdate2 = MindRS("collect_dttm")
					     End If
					     End If


					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        result = MindRS1("result_txt")
					        ABOdate = MindRS1("collect_dttm")
					        End If

					        MindRS1.MoveNext
					     if not MindRS1.EOF then
					        If MindRS1("collect_dttm")<>ABODate then
					             If Len(MindRS1("result_txt")) > 0 Then
					                result2 = MindRS1("result_txt")
					                ABOdate2 = MindRS1("collect_dttm")
					             End If
					         End IF
					     End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(result,"A ")>0 or InStr(result,"type A.")>0  then
			ABOMindResult="A"
			ElseIf InStr(result,"AB ")>0 or InStr(result,"type AB.")>0 then
			ABOMindResult="AB"
			ElseIf InStr(result,"B ")>0 or InStr(result,"type B.")>0  then
			ABOMindResult="B"
			ElseIf InStr(result,"O ")>0 or InStr(result,"type O.")>0 then
			ABOMindResult="O"
			Else
			ABOMindResult=""
			End If


			If InStr(result2,"A ")>0 or InStr(result2,"type A.")>0 then
			ABOMindResult2="A"
			ElseIf InStr(result2,"AB ")>0 or InStr(result2,"type AB.")>0 then
			ABOMindResult2="AB"
			ElseIf InStr(result2,"B ")>0 or InStr(result2,"type B.")>0 then
			ABOMindResult2="B"
			ElseIf InStr(result2,"O ")>0 or InStr(result2,"type O.")>0 then
			ABOMindResult2="O"
			Else
			ABOMindResult2=""
			End If


			sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RIATR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  "


                   Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        Antiresult = MindRS("result_txt")
					     End If

					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        Antiresult = MindRS1("result_txt")
					        End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(Antiresult,"positive")>0 then
			AntiMindResult="Positive"
			ElseIf InStr(Antiresult,"negative")>0 then
			AntiMindResult="Negative"
			End If

			sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancel%'" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Reorder%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('RRHR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  "


                   Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If Len(MindRS("result_txt")) > 0 Then
					        RHresult = MindRS("result_txt")
					     End If

					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					        If Len(MindRS1("result_txt")) > 0 Then
					        RHresult = MindRS1("result_txt")
					        End If

					     End If

					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If


			If InStr(RHresult,"positive")>0 then
			RhMindResult="POS"
			ElseIf InStr(RHresult,"negative")>0 then
			RhMindResult="NEG"
			End If



					Set oRSA = Server.CreateObject("ADODB.recordset")
					sqltextA="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'A') ORDER BY AgValue"
					oRSA.open sqltextA, oConn, 1, 3

					Set oRSB = Server.CreateObject("ADODB.recordset")
					sqltextB="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'B') ORDER BY AgValue"
					oRSB.open sqltextB, oConn, 1, 3

					Set oRSC = Server.CreateObject("ADODB.recordset")
					sqltextC="Select * from UnacceptableAg where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = 'C') ORDER BY AgValue"
					oRSC.open sqltextC, oConn, 1, 3

					Set oRSDR = Server.CreateObject("ADODB.recordset")
					sqltextDR="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DR' ORDER BY AgValue"
					oRSDR.open sqltextDR, oConn, 1, 3

					Set oRSBW = Server.CreateObject("ADODB.recordset")
					sqltextBW="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='BW' ORDER BY AgValue"
					oRSBW.open sqltextBW, oConn, 1, 3

					Set oRSDQB1 = Server.CreateObject("ADODB.recordset")
					sqltextDQB1="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQB1' ORDER BY AgValue"
					oRSDQB1.open sqltextDQB1, oConn, 1, 3

					Set oRSDQA1 = Server.CreateObject("ADODB.recordset")
					sqltextDQA1="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DQA1' ORDER BY AgTextValue"
					oRSDQA1.open sqltextDQA1, oConn, 1, 3

					Set oRSDPB1 = Server.CreateObject("ADODB.recordset")
					sqltextDPB1="Select * from UnacceptableAg where ReferralID = " & Request.QueryString("Referral")&" and AntigenType='DPB1' ORDER BY AgTextValue"
					oRSDPB1.open sqltextDPB1, oConn, 1, 3
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="organMatch.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="ABOEnteredBy" value="<%=objRS("ABOEntered")%>" >
									<input type="hidden" name="ABOEnteredByAgain" value="<%=objRS("ABOEnteredAgain")%>" >
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Blood Work</font></p></td>
							<td width="7%" bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABO"))>0 then%>
							<td width="8%"><%=objRS("ABO")%></td>
							<%ElseIf Len(ABOMindResult)>0 then%>
							<td width="8%"><input type=text name="txtABO" maxlength=10 size=8 value="<%=ABOMindResult%>" ></td>
							<%Else%>
							<td width="8%"><Select name=txtABO >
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
							<%End IF%>
							<%If Len(objRS("ABODate"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODate")&" "&objRS("ABOTime")%><font size="-2"><i> entered by <%=objRS("ABOEntered")%></i></font></td>
							<%ElseIf Len(ABOMindResult)>0 then%>
							<td colspan="2">draw on day<input type=text name="txtABODate"  size=8 value="<%=FormatDateTime(ABODate,2)%>">time<input type=text name="txtABOTime"  maxlength=10 size=8 value="<%=FormatDateTime(ABODate,3)%>" > <font size="-2"><i> entered by <input type=text name="txtABOEntered"  size=15 value="Electronically from Bloodworks NW"></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>"> time<input type=text name="txtABOTime"  maxlength=10 size=8 value="<%=objRS("ABOTime")%>" ><font size="-2"><i> <%=objRS("ABOEntered")%></i></font></td>
							<%End IF%>

							</tr>
							<tr></tr>
							<tr>
							<td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">ABO:</td>
							<%If Len(objRS("ABOagain"))>0 then%>
							<td><%=objRS("ABOagain")%></td>
							<%ElseIf Len(ABOMindResult2)>0 then%>
							<td width="8%"><input type=text name="txtABOagain" maxlength=10 size=8 value="<%=ABOMindResult2%>" ></td>
							<%Else%>
							<td ><Select name=txtABOagain >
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
							<%End IF%>
							<%If Len(objRS("ABODateagain"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODateagain")&" "&objRS("ABOTimeagain")%><font size="-2"><i> entered by <%=objRS("ABOEnteredagain")%></i></font></td>
							<%ElseIf Len(ABOMindResult2)>0 then%>
							<td colspan="2">draw on day<input type=text name="txtABODateAgain"  size=8 value="<%=FormatDateTime(ABODate2,2)%>">time<input type=text name="txtABOTimeAgain"  maxlength=10 size=8 value="<%=FormatDateTime(ABODate2,3)%>" > <font size="-2"><i> entered by <input type=text name="txtABOEnteredAgain"  size=15 value="Electronically from Bloodworks NW"></i></font></td>
							<%Else%>
							<td colspan="2">draw on day<input type=text name="txtABODateagain" maxlength=10 onBlur="validate_date(this,'2nd ABO Date')" size=8 value="<%=objRS("ABODateagain")%>"> time<input type=text name="txtABOTimeagain" maxlength=10  size=8 value="<%=objRS("ABOTimeagain")%>" ><font size="-2"><i> <%=objRS("ABOEnteredAgain")%></i></font></td>
							<%End IF%>
							<td ></td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Rhesus:</td>
							<%if Len(objRS("Rh"))>0  then %>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio10">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio11">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio12">UNK</td>
							<%elseIf Len(RhMindResult)>0 then  %>
							<td><input type=radio name=txtRh value=POS <% If RhMindResult="POS" Then Response.Write "CHECKED"%> ID="Radio33">POS
										<input type=radio name=txtRh value=NEG <% If RhMindResult="NEG" Then Response.Write "CHECKED"%> ID="Radio34">NEG
										<input type=radio name=txtRh value=UNK  >UNK</td>
							<%Else %>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio35">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio36">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio37">UNK</td>

							<%end if %>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">A1 Lectin:</td>
							<td><input type=radio name=txtA1Lectin value=POS <% If objRS("A1Lectin")="POS" Then Response.Write "CHECKED"%> ID="Radio25">POS
										<input type=radio name=txtA1Lectin value=NEG <% If objRS("A1Lectin")="NEG" Then Response.Write "CHECKED"%> ID="Radio26">NEG
										<input type=radio name=txtA1Lectin value=UNK <% If objRS("A1Lectin")="UNK" Then Response.Write "CHECKED"%> ID="Radio27">UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Anti-A Titer:</td>
							<td>Date: <input type=text name="txtAntiATiterDate" onBlur="validate_date(this,'Anti A Titer Date')" maxlength=50 size=8 value="<%=objRS("AntiATiterDate")%>">Titer:<input type=text name="txtAntiATiter" maxlength=50 size=10 value="<%=objRS("AntiATiter")%>"><br />Reconfirmation:<input type=text name="txtAntiATiterReconfirm" maxlength=500 size=30 value="<%=objRS("AntiATiterReconfirm")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Bloodworks NW Acct #</td>
								<td><input type=text name="txtPSBCAccount" size=20 maxlength=50 value="<%=objRS("PSBCAccount")%>"></td>
							</tr>
							<tr></tr>
							<tr><td></td>
								<td colspan="3" bgcolor="#dbdbdb">Previous HLA:</td>
								<td><input type=text name="txtPreviousHLA" size=40 maxlength=50 value="<%=objRS("PreviousHLA")%>"></td>
							</tr>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
								<td width="10%">C</td>
								<td width="10%">C</td>

							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtHLAA1 >
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA1")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA1")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA1")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA1")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA1")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA1")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA1")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA1")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA1")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA1")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA1")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA1")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA1")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA1")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA1")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAA2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA2")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA2")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA2")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA2")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA2")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA2")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA2")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA2")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA2")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA2")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA2")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA2")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA2")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA2")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA2")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAB1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB1")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB1")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB1")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB1")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB1")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB1")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB1")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB1")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB1")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB1")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB1")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB1")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB1")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB1")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB1")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB1")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB1")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB1")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB1")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB1")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB1")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB1")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB1")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB1")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB1")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB1")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB1")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB1")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB1")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB1")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB1")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB1")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB1")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB1")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB1")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB1")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB1")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB1")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB1")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB1")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB1")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB1")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB1")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB1")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB1")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB1")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB2")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB2")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB2")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB2")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB2")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB2")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB2")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB2")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB2")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB2")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB2")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB2")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB2")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB2")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB2")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB2")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB2")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB2")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB2")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB2")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB2")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB2")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB2")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB2")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB2")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB2")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB2")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB2")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB2")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB2")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB2")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB2")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB2")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB2")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB2")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB2")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB2")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB2")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB2")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB2")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB2")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB2")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB2")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB2")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB2")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB2")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>

								<td><Select name=txtHLABW4 >
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW4")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLABW6 >
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW6")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW1")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW1")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW1")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW1")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW1")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW1")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW1")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW1")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW2")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW2")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW2")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW2")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW2")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW2")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW2")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW2")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>

							</tr>
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">DR</td>
								<td width="10%">DR</td>
								<td width="10%">DR51</td>
								<td width="10%">DR52</td>
								<td colspan="2">DR53</td>
								<td width="10%">DQB1</td>
								<td width="10%">DQB1</td>

							</tr>
							<tr><td></td>
								<td></td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR1")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR1")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR1")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR1")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR1")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR1")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR1")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR1")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR1")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR1")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR1")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR1")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR1")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR1")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR2")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR2")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR2")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR2")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR2")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR2")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR2")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR2")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR2")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR2")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR2")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR2")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR2")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR2")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>


								<td><Select name=txtHLADR51 ID="Select9">
											<Option <% If objRS("HLADR51")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR51")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR51")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLADR52 ID="Select10">
											<Option <% If objRS("HLADR52")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR52")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR52")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td colspan="2"><Select name=txtHLADR53 ID="Select11">
											<Option <% If objRS("HLADR53")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR53")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLADR53")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ1")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ1")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ1")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ1")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ1")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ1")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ1")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ2")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ2")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ2")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ2")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ2")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ2")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ2")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td></td>
							</tr>
							</table>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="20%"></td>
								<td width="34%">List all A unacceptable antigens: </td>
										<td width="46%" ><% Do While Not oRSA.EOF%><%=oRSA("AgValue")%> - <%oRSA.MoveNext
										Loop%>
										<Select name=txtUnacceptA>
											<Option>
											<Option>1<Option>2<Option>3<Option>9<Option>10<Option>11<Option>19<Option>23<Option>24
											<Option>25<Option>26<Option>28<Option>29<Option>30<Option>31<Option>32<Option>33<Option>34
											<Option>36<Option>43<Option>66<Option>68<Option>69<Option>74<Option>80<Option>203
											<Option>210<Option>2403
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=A&Referral=<%=Request.QueryString ("Referral")%>" target="Antigen">Delete</a><%End If%>
										</td>

							</tr>
							<tr><td></td>
								<td >List all B unacceptable antigens: </td>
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
											<Option>81<Option>82<Option>703<Option>3901<Option>3902<Option>4005<Option>5102<Option>5103<Option>8201
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=B&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>

										</td>

							</tr>
							<tr><td></td>
								<td >List all BW unacceptable antigens: </td>
								<td ><% Do While Not oRSBW.EOF%><%=oRSBW("AgValue")%> - <%oRSBW.MoveNext
										Loop%>
										<input type=text name=txtUnacceptBW size=3>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=BW&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td >List all C unacceptable antigens: </td>
										<td ><% Do While Not oRSC.EOF%><%=oRSC("AgValue")%> - <%oRSC.MoveNext
										Loop%>
										<Select name=txtUnacceptC>
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9<Option>10
											<Option>12<Option>14<Option>15<Option>16<Option>17<Option>18
											</Select>
										<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=C&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>

										</td>

							</tr>
							<tr><td></td>
								<td >List all DR unacceptable antigens: </td>
								
								
								<td ><% Do While Not oRSDR.EOF%><%=oRSDR("AgTextValue")%> - <%oRSDR.MoveNext
										Loop%>
										<Select name=txtUnacceptTextDR>
											<Option>
											<Option>01<Option>01:01<Option>01:02<Option>01:03<Option>02<Option>03<Option>03:01<Option>03:02<Option>04<Option>04:01<Option>04:02<Option>04:03<Option>04:04<Option>04:05<Option>04:06<Option>04:07<Option>04:10<Option>04:11<Option>05<Option>06<Option>07<Option>08<Option>08:01<Option>08:02<Option>08:03<Option>08:07<Option>09<Option>09:01<Option>09:02<Option>10<Option>11
											<Option>12<Option>13<Option>14<Option>15<Option>16<Option>17<Option>18<Option>51<Option>52<Option>53<Option>103<Option>1403<Option>1404
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DR&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td >List all DQB1 unacceptable antigens: </td>
								<td ><% Do While Not oRSDQB1.EOF%><%=oRSDQB1("AgValue")%> - <%oRSDQB1.MoveNext
										Loop%>
										<Select name=txtUnacceptDQB1>
											<Option>
											<Option>1<Option>2<Option>3<Option>4<Option>5<Option>6<Option>7<Option>8<Option>9
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DQB1&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td >List all DQA1 unacceptable antigens: </td>
								<td ><% Do While Not oRSDQA1.EOF%><%=oRSDQA1("AgTextValue")%> - <%oRSDQA1.MoveNext
										Loop%>
										<Select name=txtUnacceptTextDQA1>
											<Option>
											<Option>01<Option>01:01<Option>01:02<Option>01:03<Option>01:04<Option>01:05<Option>01:06<Option>01:07<Option>01:08<Option>01:09<Option>01:10<Option>01:11<Option>01:12
											<Option>02<Option>02:01<Option>03<Option>03:01<Option>03:02<Option>03:03<Option>04<Option>04:01<Option>04:02<Option>04:03N<Option>04:04<Option>05<Option>05:01<Option>05:02
											<Option>05:03<Option>05:04<Option>05:05<Option>05:06<Option>05:07<Option>05:08<Option>05:09<Option>05:10<Option>05:11<Option>06<Option>06:01<Option>06:02
											</Select>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DQA1&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td >List all DPB1 unacceptable antigens: </td>
								<td ><% Do While Not oRSDPB1.EOF%><%=oRSDPB1("AgTextValue")%> - <%oRSDPB1.MoveNext
										Loop%>
										<input type=text name=txtUnacceptTextDPB1 size=3>
								<%If FullAccess then%><a href="deleteAntigen.asp?Antigen=DPB1&Referral=<%=Request.QueryString ("Referral")%>"  target="Antigen">Delete</a><%End If%>
								</td>
							</tr>
							<tr><td></td>
								<td colspan="2">Weak Antibodies:
								<textarea rows=2 cols=40 name=txtWeakAntibodies ><%=objRS("WeakAntibodies")%></textarea></td>
							</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="6%"></td>
								<td width="10%" bgcolor="#dbdbdb"><font color="Purple">Transfusion?</td>
								<td width="28%"><input type=radio name=txtTransfusion value=Yes <% If objRS("Transfusions")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransfusion value=No <% If objRS("Transfusions")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtTransfusion value=Unk <% If objRS("Transfusions")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
								<td width="23%" align="right" bgcolor="#dbdbdb">Last transfusion date:</td>
								<td width="15%"><input type=text name=txtTransfusionDate onBlur="validate_date(this,'Transfusion Date')" maxlength=10 size=9 value=<%=objRS("LastTransfusion")%>></td>
								<td width="5%">ST</td>
								<td width="13%"><Select name=txtTransfuST >
											<Option <% If objRS("LastTransfuST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LastTransfuST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("LastTransfuST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("LastTransfuST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("LastTransfuST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
							</tr>
					</Table>
					<table>
							<tr><td width="6%"></td>
								<td width="33%" bgcolor="#dbdbdb">Number of pre-tx transfusions:</td>
								<td width="5%"><Select name=txt#Transfu >
											<Option <% If objRS("NumberTransfu")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NumberTransfu")="1 - 5" Then Response.Write "Selected"%>>1 - 5
											<Option <% If objRS("NumberTransfu")="6 - 10" Then Response.Write "Selected"%>>6 - 10
											<Option <% If objRS("NumberTransfu")="> 10" Then Response.Write "Selected"%>>> 10
											<Option <% If objRS("NumberTransfu")="Unk" Then Response.Write "Selected"%>>Unk
											</Select></td>
								<td width="29%" bgcolor="#dbdbdb">Donor specific transfusions:</td>
								<td width="29%"><input type=radio name=txtDonorTransfu value=Yes <% If objRS("DonorTransfu")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtDonorTransfu value=No <% If objRS("DonorTransfu")="No" Then Response.Write "CHECKED"%>> No
										<input type=radio name=txtDonorTransfu value=Unk <% If objRS("DonorTransfu")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>

							</tr>
					</Table>
					<hr color="#191995">

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>	<td ><font face="Arial Black">PRA</font></td>
							<td bgcolor="#dbdbdb" >Date</td>
							<td ><input type=text name=txtPRADate onBlur="validate_date(this,'PRA Date')"  size=8 value="<%=objRS("PRADate")%>"></td>
							<td bgcolor="#dbdbdb" >CPRA</td>
							<td ><input type=text name=txtCPRA maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("CPRA")%>" ID="Text11"></td>
							<td colspan="2" bgcolor="#dbdbdb" >UNOS CPRA Approval Date</td>
							<%if Len(objRS("CPRAApproval"))>0 then %>
							<td colspan="2" ><%=objRS("CPRAApproval")%></td>
							<%else %>
							<td colspan="2" ><input type=text name=txtCPRAApproval onBlur="validate_date(this,'CPRA Approval Date')"  size=8 value="<%=objRS("CPRAApproval")%>"></td>
							<%end if %>
					</tr>
					<tr></tr>
					<tr>	<td ></td>
							<td bgcolor="#dbdbdb" >Class 1</td>
							<td ><input type=text name=txtPRAClass1 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("PRAClass1")%>" ID="Text16"></td>
							<td bgcolor="#dbdbdb">Class 2</td>
							<td ><input type=text name=txtPRAClass2 maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("PRAClass2")%>" ID="Text17"></td>
							<td  bgcolor="#dbdbdb">Peak</td>
							<td ><input type=text name=txtPRAPeak maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("PRAPeak")%>" ID="Text18"></td>
							<td bgcolor="#dbdbdb">Current</td>
							<td ><input type=text name=txtPRACurrent maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("PRACurrent")%>"></td>


					</tr>
					</table>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>	<td width="17%"><font face="Arial Black">Serum</font></td>
						<td width="18%" bgcolor="#dbdbdb" align="left">Latest Date</td>
							<td align="left" width="65%"><input type=text name=txtSerumDate onBlur="validate_date(this,'Serum Date')"  size=8 value="<%=objRS("SerumDate")%>"></td>
					</tr>
					<tr></tr>
					<tr>	<td align="left"><font face="Arial Black">Desensitization</font></td>
						<td bgcolor="#dbdbdb" align="left">Date</td>
						<td align="left"><input type=text name=txtDesensitizationDate onBlur="validate_date(this,'desensitization Date')" size=8 value="<%=objRS("DesensitizationDate")%>"></td>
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
								<%End If%>
								</form></td>


						</tr>
					</table>

				<%	'Close and dereference database objects
					oRSA.Close
					Set oRSA = Nothing
					oRSB.Close
					Set oRSB = Nothing
					oRSDR.Close
					Set oRSDR = Nothing
					oRSBW.Close
					Set oRSBW = Nothing
					oRSC.Close
					Set oRSC = Nothing
					oRSDQB1.Close
					Set oRSDQB1 = Nothing
					oRSDQA1.Close
					Set oRSDQA1 = Nothing
					oRSDPB1.Close
					Set oRSDPB1 = Nothing

					objRS.Close
					Set objRS = Nothing

' *******************************************************************************************************
' * Step3: Display the Organ Matching data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to insert regulation of first and second ABO draws
					If Len(Request.Form("txtXMatchDateFinal"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Final Crossmatch','" &CStr(Request.Form("txtXMatchDateFinal"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					If Len(Request.Form("txtABODate"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'First ABO draw','" &CStr(Request.Form("txtABODate"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					If Len(Request.Form("txtABODateAgain"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Second ABO draw','" &CStr(Request.Form("txtABODateAgain"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					If Len(Request.Form("txtXMatchCoolingoff"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Beginning of Cooling Off Period','" &CStr(Request.Form("txtXMatchCoolingoff"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					If Len(Request.Form("txtXMatchCoolingoffEnd"))>0 then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Ending of Cooling Off Period','" &CStr(Request.Form("txtXMatchCoolingoffEnd"))& "', '"& Cstr(UserRS("UserName"))&"'  "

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

					 If Len(Request.Form("txtABOCheckDate"))>0  then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Living Donor ABO','" &CStr(Request.Form("txtABOCheckDate"))& "',  '"& Cstr(Request.Form("txtABOCheck1"))&" and "& Cstr(Request.Form("txtABOCheck2"))&"'  "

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


					elseIf Len(Request.Form("txtABOCheck1"))>0  then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Living Donor ABO','"&Date&"', '"& Cstr(Request.Form("txtABOCheck1"))&"'  "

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

					elseIf Len(Request.Form("txtABOCheck2"))>0  then

						strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Living Donor ABO','"&Date&"', '"& Cstr(Request.Form("txtABOCheck2"))&"'  "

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



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtABO"))>0 then
						strSQL = strSQL & ", ABO = '" & Cstr(Request.Form("txtABO")) & "'"
						strSQL = strSQL & ", ABOEntered = '"& Cstr(UserRS("UserName"))&"'"
					End If
					If Len(Request.Form("txtABODate"))>0 then
					strSQL = strSQL & ", ABODate = '" & Cstr(Request.Form("txtABODate")) & "'"
					End IF
					If Len(Request.Form("txtABOagain"))>0 then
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
					strSQL = strSQL & ", HLADQ1 = '" &Cstr(Request.Form("txtHLADQ1")) & "' "
					strSQL = strSQL & ", HLADQ2 = '" &Cstr(Request.Form("txtHLADQ2")) & "' "
					strSQL = strSQL & ", HLACW1 = '" &Cstr(Request.Form("txtHLACW1")) & "' "
					strSQL = strSQL & ", HLACW2 = '" &Cstr(Request.Form("txtHLACW2")) & "' "
					strSQL = strSQL & ", HLABW4 = '" &Cstr(Request.Form("txtHLABW4")) & "' "
					strSQL = strSQL & ", HLABW6 = '" &Cstr(Request.Form("txtHLABW6")) & "' "
					strSQL = strSQL & ", HLADR345_1 = '"& Cstr(Request.Form("txtHLADR345_1")) & "' "
					strSQL = strSQL & ", HLADR345_2 = '"& Cstr(Request.Form("txtHLADR345_2")) & "' "
					
					strSQL = strSQL & ", XMatch = '"& Cstr(Request.Form("txtXMatch")) & "'"
					If Len(Request.Form("txtXMatchCoolingoff"))>0 Then
						strSQL = strSQL & ", XMatchCoolingoff = '"& Cstr(Request.Form("txtXMatchCoolingoff")) & "'"
						strSQL = strSQL & ", XMatchCoolingoffBy ='"& Cstr(UserRS("UserName"))&" "&Date&"'"
    				End If
    				If Len(Request.Form("txtXMatchCoolingoffEnd"))>0 Then
						strSQL = strSQL & ", XMatchCoolingoffEnd = '"& Cstr(Request.Form("txtXMatchCoolingoffEnd")) & "'"
						strSQL = strSQL & ", XMatchCoolingoffEndBy ='"& Cstr(UserRS("UserName"))&" "&Date&"'"
    				End If
					If Len(Request.Form("txtXMatchDate"))=0 Then
						strSQL = strSQL & ", XMatchDate = Null"
					Else
						strSQL = strSQL & ", XMatchDate = '"& Cstr(Request.Form("txtXMatchDate")) & "'"

					End If
					strSQL = strSQL & ", XMatchAgain = '"& Cstr(Request.Form("txtXMatchAgain")) & "'"
					If Len(Request.Form("txtXMatchDateAgain"))=0 Then
						strSQL = strSQL & ", XMatchDateAgain = Null"
					Else
						strSQL = strSQL & ", XMatchDateAgain = '"& Cstr(Request.Form("txtXMatchDateAgain")) & "'"

					End If
                    strSQL = strSQL & ", PSBCAccount = '" &Cstr(Request.Form("txtPSBCAccount")) & "' "
					
					If Len(Request.Form("txtXMatchDateFinal"))>0 Then
						strSQL = strSQL & ", XMatchFinalby ='"& Cstr(UserRS("UserName"))&" "&Date&"'"
						strSQL = strSQL & ", XMatchDateFinal = '"& Cstr(Request.Form("txtXMatchDateFinal")) & "'"
						strSQL = strSQL & ", XMatchFinal = '"& Cstr(Request.Form("txtXMatchFinal")) & "'"

					End If
                    If Len(Request.Form("txtABOCheck1"))>0 then
					strSQL = strSQL & ", ABOCheck1 = '"& Cstr(Request.Form("txtABOCheck1")) & "'"
					End If
					If Len(Request.Form("txtABOCheck2"))>0 then
					strSQL = strSQL & ", ABOCheck2 = '"& Cstr(Request.Form("txtABOCheck2")) & "'"
					End If
                    If Len(Request.Form("txtABOCheckDate"))>0 Then
						strSQL = strSQL & ", ABOCheckDate = '"& Cstr(Request.Form("txtABOCheckDate")) & "'"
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

					'Enter Final Crossmatch into W/U Status screen
					If Len(Request.Form("txtXMatchDateFinal"))>0 Then
					            Set objRS5 = Server.CreateObject("ADODB.Recordset")
								objRS5.Open "Select CrossmatchDate from WorkupDonor Where ReferralID =" &Request.QueryString("Referral")&" ", oConn,1 , 3


								if len(objRS5("CrossmatchDate"))>0 then

								else

								'Start building the SQL string to update table
								strSQL = "UPDATE WorkupDonor SET "

								'Add the value to the SQL string
								strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "


								strSQL = strSQL & ", CrossmatchDate = '"& Cstr(Request.Form("txtXMatchDateFinal")) & "'"

								strSQL = strSQL & ", CrossmatchID =  '"& Cstr(objRS1("EmployeeID"))&"'"
								'Set the Where clause
								strSQL = strSQL & " Where (ReferralID =" & CStr(Request.QueryString("Referral")) &") "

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
								end If
								objRS5.Close
								Set objRS5 = Nothing



					End IF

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
							<td><form action="organMatch.asp?Referral=<%=objRS("ReferralID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="ABOEnteredBy" value="<%=objRS("ABOEntered")%>" >
									<input type="hidden" name="ABOEnteredByAgain" value="<%=objRS("ABOEnteredAgain")%>" >
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>

					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Blood Work</font></p></td>
							<td width="7%" bgcolor="#dbdbdb">ABO:</td>
							<%If Len(objRS("ABOEntered"))>0 then%>
							<td width="8%"><%=objRS("ABO")%></td>
							<%Else%>
							<td width="8%"><Select name=txtABO ID="Select3">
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
							<%End IF%>
							<%If Len(objRS("ABODate"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODate")%><font size="-2"><i> entered by <%=objRS("ABOEntered")%></i></font></td>
							<%Else%>
							<td colspan="2">draw on <input type=text name="txtABODate" onBlur="validate_date(this,'ABO Date')" maxlength=10 size=8 value="<%=objRS("ABODate")%>" ID="Text3"><font size="-2"><i> <%=objRS("ABOEntered")%></i></font></td>
							<%End IF%>
								</tr>
							<tr></tr>
							<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">ABO:</td>
							<%If Len(objRS("ABOagain"))>0 then%>
							<td><%=objRS("ABOagain")%></td>
							<%Else%>
							<td ><Select name=txtABOagain ID="Select4">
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
							<%End IF%>
							<%If Len(objRS("ABODateagain"))>0 then%>
							<td colspan="2">draw on <%=objRS("ABODateagain")%><font size="-2"><i> entered by <%=objRS("ABOEnteredagain")%></i></font></td>
							<%Else%>
							<td colspan="2">draw on <input type=text name="txtABODateagain" maxlength=10 onBlur="validate_date(this,'2nd ABO Date')" size=8 value="<%=objRS("ABODateagain")%>" ID="Text4"><font size="-2"><i> <%=objRS("ABOEnteredAgain")%></i></font></td>
							<%End IF%>
							<td ></td>
							</tr>
						<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Rhesus:</td>
							<td><input type=radio name=txtRh value=POS <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio1">POS
										<input type=radio name=txtRh value=NEG <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio2">NEG
										<input type=radio name=txtRh value=UNK <% If objRS("Rh")="UNK" Then Response.Write "CHECKED"%> ID="Radio3">UNK</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb" >ABO verified by: </td>
						    <td>
						    <%If LEN(objRS("ABOCheck1"))>0 then%>
						<%=objRS("ABOCheck1")%>
						<%Else%>
						<input type=text name="txtABOCheck1" size=23 value="<%=objRS("ABOCheck1")%>" ID="Text14">
						<%End IF%>
						and
						<%If LEN(objRS("ABOCheck2"))>0 then%>
						<%=objRS("ABOCheck2")%>
						<%Else%>
						<input type=text name="txtABOCheck2" size=23 value="<%=objRS("ABOCheck2")%>" ID="Text15">
						<%End IF%>
						<br />on
						<%If LEN(objRS("ABOCheckDate"))>0 then%>
						<%=objRS("ABOCheckDate")%>
						<%Else%>
						<input type=text name="txtABOCheckDate" onBlur="validate_date(this,'ABO Check Date')" maxlength=10 size=9 value="<%=objRS("ABOCheckDate")%>" >
						<%End IF%>
						</td>
							</tr>
							<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb"></td>
							<td colspan="2">
							Cooling Off
							<%if len(objRS("XMatchCoolingoff"))>0 then %>
							<%=objRS("XMatchCoolingoff") %> <i><font size=-1>entered by <%=objRS("XMatchCoolingoffby") %></font></i>
							<%else %>
							<input type=text name=txtXMatchCoolingoff onBlur="validate_date(this,'Crossmatch cooling off Date')" maxlength=10 size=9 value=<%=objRS("XMatchCoolingoff")%>>

							<%end if %>
							</td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Crossmatch:</td>
							<td colspan="2">
							Date<input type=text name=txtXMatchDate onBlur="validate_date(this,'Crossmatch Date')" maxlength=10 size=9 value=<%=objRS("XMatchDate")%>>
							<Select name=txtXMatch>
							<Option <% If objRS("XMatch")="" Then Response.Write "Selected"%>>
							<Option <% If objRS("XMatch")="Positive" Then Response.Write "Selected"%>>Positive
							<Option <% If objRS("XMatch")="Negative" Then Response.Write "Selected"%>>Negative
							<Option <% If objRS("XMatch")="Invalid" Then Response.Write "Selected"%>>Invalid
							</Select>
							</td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb"></td>
							<td colspan="2">
							Date<input type=text name=txtXMatchDateAgain onBlur="validate_date(this,'Crossmatch Date')" maxlength=10 size=9 value=<%=objRS("XMatchDateAgain")%> >
							<Select name=txtXMatchAgain >
							<Option <% If objRS("XMatchAgain")="" Then Response.Write "Selected"%>>
							<Option <% If objRS("XMatchAgain")="Positive" Then Response.Write "Selected"%>>Positive
							<Option <% If objRS("XMatchAgain")="Negative" Then Response.Write "Selected"%>>Negative
							<Option <% If objRS("XMatchAgain")="Invalid" Then Response.Write "Selected"%>>Invalid
							</Select>
							</td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb"></td>
							<td colspan="2">
							Cooling Off End
							<%if len(objRS("XMatchCoolingoffEnd"))>0 then %>
							<%=objRS("XMatchCoolingoffEnd") %> <i><font size=-1>entered by <%=objRS("XMatchCoolingoffEndby") %></font></i>
							<%else %>
							<input type=text name=txtXMatchCoolingoffEnd onBlur="validate_date(this,'Crossmatch cooling off End Date')" maxlength=10 size=9 value=<%=objRS("XMatchCoolingoffEnd")%>>

							<%end if %>
							</td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb"></td>
							<%if len(objRS("XMatchDateFinal"))>0 then %>
							<td colspan="2">
							Final Date <%=objRS("XMatchDateFinal")&" "&objRS("XMatchFinal")%> <i><font size=-1>entered by <%=objRS("XMatchFinalby") %></font></i>

							</td>
							<%else %>
							<td colspan="2">
							Final Date<input type=text name=txtXMatchDateFinal onBlur="validate_date(this,'Crossmatch Final Date')" maxlength=10 size=9 value=<%=objRS("XMatchDateFinal")%> >
							<Select name=txtXMatchFinal >
							<Option <% If objRS("XMatchFinal")="" Then Response.Write "Selected"%>>
							<Option <% If objRS("XMatchFinal")="Positive" Then Response.Write "Selected"%>>Positive
							<Option <% If objRS("XMatchFinal")="Negative" Then Response.Write "Selected"%>>Negative
							<Option <% If objRS("XMatchFinal")="Invalid" Then Response.Write "Selected"%>>Invalid
							</Select>
							</td>
							<%end if %>
						</tr>
						
						<tr>    <td></td>
								<td colspan="2" bgcolor="#dbdbdb">Bloodworks NW Acct #</td>
								<td colspan="2"><input type=text name="txtPSBCAccount" maxlength=50 size=20 value="<%=objRS("PSBCAccount")%>"></td>
							</tr>
							</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DRB1</td>
								<td width="10%">DRB1</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
							</tr>
							<tr><td></td>
								<td bgcolor="#dbdbdb">HLA:</td>
								<td><Select name=txtHLAA1 >
											<Option <% If objRS("HLAA1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAA1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLAA1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA1")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA1")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA1")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA1")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA1")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA1")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA1")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA1")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA1")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA1")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA1")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA1")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA1")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA1")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA1")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA1")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA1")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA1")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA1")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA1")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA1")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA1")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA1")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA1")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA1")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA1")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA1")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA1")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA1")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA1")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA1")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA1")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA1")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA1")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA1")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA1")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA1")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA1")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA1")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA1")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAA2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLAA2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLAA2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLAA2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLAA2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLAA2")="02:03" Then Response.Write "Selected"%>>02:03
											<Option <% If objRS("HLAA2")="02:05" Then Response.Write "Selected"%>>02:05
											<Option <% If objRS("HLAA2")="02:06" Then Response.Write "Selected"%>>02:06
											<Option <% If objRS("HLAA2")="02:07" Then Response.Write "Selected"%>>02:07
											<Option <% If objRS("HLAA2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLAA2")="02:18" Then Response.Write "Selected"%>>02:18
											<Option <% If objRS("HLAA2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLAA2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLAA2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLAA2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLAA2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLAA2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLAA2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLAA2")="11:02" Then Response.Write "Selected"%>>11:02
											<Option <% If objRS("HLAA2")="19" Then Response.Write "Selected"%>>19
											<Option <% If objRS("HLAA2")="23" Then Response.Write "Selected"%>>23
											<Option <% If objRS("HLAA2")="24" Then Response.Write "Selected"%>>24
											<Option <% If objRS("HLAA2")="24:02" Then Response.Write "Selected"%>>24:02
											<Option <% If objRS("HLAA2")="24:03" Then Response.Write "Selected"%>>24:03
											<Option <% If objRS("HLAA2")="25" Then Response.Write "Selected"%>>25
											<Option <% If objRS("HLAA2")="26" Then Response.Write "Selected"%>>26
											<Option <% If objRS("HLAA2")="26:01" Then Response.Write "Selected"%>>26:01
											<Option <% If objRS("HLAA2")="26:02" Then Response.Write "Selected"%>>26:02
											<Option <% If objRS("HLAA2")="26:03" Then Response.Write "Selected"%>>26:03
											<Option <% If objRS("HLAA2")="28" Then Response.Write "Selected"%>>28
											<Option <% If objRS("HLAA2")="29" Then Response.Write "Selected"%>>29
											<Option <% If objRS("HLAA2")="29:01" Then Response.Write "Selected"%>>29:01
											<Option <% If objRS("HLAA2")="29:02" Then Response.Write "Selected"%>>29:02
											<Option <% If objRS("HLAA2")="30" Then Response.Write "Selected"%>>30
											<Option <% If objRS("HLAA2")="30:01" Then Response.Write "Selected"%>>30:01
											<Option <% If objRS("HLAA2")="30:02" Then Response.Write "Selected"%>>30:02
											<Option <% If objRS("HLAA2")="31" Then Response.Write "Selected"%>>31
											<Option <% If objRS("HLAA2")="32" Then Response.Write "Selected"%>>32
											<Option <% If objRS("HLAA2")="32:04" Then Response.Write "Selected"%>>32:04
											<Option <% If objRS("HLAA2")="33" Then Response.Write "Selected"%>>33
											<Option <% If objRS("HLAA2")="33:01" Then Response.Write "Selected"%>>33:01
											<Option <% If objRS("HLAA2")="33:03" Then Response.Write "Selected"%>>33:03
											<Option <% If objRS("HLAA2")="34" Then Response.Write "Selected"%>>34
											<Option <% If objRS("HLAA2")="34:01" Then Response.Write "Selected"%>>34:01
											<Option <% If objRS("HLAA2")="34:02" Then Response.Write "Selected"%>>34:02
											<Option <% If objRS("HLAA2")="36" Then Response.Write "Selected"%>>36
											<Option <% If objRS("HLAA2")="43" Then Response.Write "Selected"%>>43
											<Option <% If objRS("HLAA2")="66" Then Response.Write "Selected"%>>66
											<Option <% If objRS("HLAA2")="66:01" Then Response.Write "Selected"%>>66:01
											<Option <% If objRS("HLAA2")="66:02" Then Response.Write "Selected"%>>66:02
											<Option <% If objRS("HLAA2")="68" Then Response.Write "Selected"%>>68
											<Option <% If objRS("HLAA2")="68:01" Then Response.Write "Selected"%>>68:01
											<Option <% If objRS("HLAA2")="68:02" Then Response.Write "Selected"%>>68:02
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
											<Option <% If objRS("HLAB1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB1")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB1")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB1")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB1")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB1")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB1")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB1")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB1")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB1")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB1")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB1")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB1")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB1")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB1")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB1")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB1")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB1")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB1")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB1")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB1")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB1")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB1")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB1")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB1")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB1")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB1")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB1")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB1")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB1")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB1")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB1")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB1")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB1")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB1")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB1")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB1")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB1")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB1")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB1")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB1")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB1")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB1")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB1")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB1")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB1")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB1")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB1")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB1")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB1")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB1")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB1")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB1")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB1")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB1")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB1")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB1")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB1")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB1")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB1")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB1")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB1")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB1")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB1")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB1")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB1")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB1")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB1")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB1")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB1")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB1")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB1")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB1")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB1")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB1")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB1")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB1")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB1")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB1")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB1")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB1")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB1")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB1")="8201" Then Response.Write "Selected"%>>8201
											</Select> </td>
								<td><Select name=txtHLAB2 >
											<Option <% If objRS("HLAB2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLAB2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLAB2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLAB2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLAB2")="07:03" Then Response.Write "Selected"%>>07:03
											<Option <% If objRS("HLAB2")="07:14" Then Response.Write "Selected"%>>07:14
											<Option <% If objRS("HLAB2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLAB2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLAB2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLAB2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLAB2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLAB2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLAB2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLAB2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLAB2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLAB2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLAB2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLAB2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLAB2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLAB2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLAB2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLAB2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLAB2")="15:04" Then Response.Write "Selected"%>>15:04
											<Option <% If objRS("HLAB2")="15:06" Then Response.Write "Selected"%>>15:06
											<Option <% If objRS("HLAB2")="15:07" Then Response.Write "Selected"%>>15:07
											<Option <% If objRS("HLAB2")="15:10" Then Response.Write "Selected"%>>15:10
											<Option <% If objRS("HLAB2")="15:11" Then Response.Write "Selected"%>>15:11
											<Option <% If objRS("HLAB2")="15:12" Then Response.Write "Selected"%>>15:12
											<Option <% If objRS("HLAB2")="15:13" Then Response.Write "Selected"%>>15:13
											<Option <% If objRS("HLAB2")="15:16" Then Response.Write "Selected"%>>15:16
											<Option <% If objRS("HLAB2")="15:17" Then Response.Write "Selected"%>>15:17
											<Option <% If objRS("HLAB2")="15:18" Then Response.Write "Selected"%>>15:18
											<Option <% If objRS("HLAB2")="15:20" Then Response.Write "Selected"%>>15:20
											<Option <% If objRS("HLAB2")="15:21" Then Response.Write "Selected"%>>15:21
											<Option <% If objRS("HLAB2")="15:24" Then Response.Write "Selected"%>>15:24
											<Option <% If objRS("HLAB2")="15:27" Then Response.Write "Selected"%>>15:27
											<Option <% If objRS("HLAB2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLAB2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLAB2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLAB2")="21" Then Response.Write "Selected"%>>21
											<Option <% If objRS("HLAB2")="22" Then Response.Write "Selected"%>>22
											<Option <% If objRS("HLAB2")="27" Then Response.Write "Selected"%>>27
											<Option <% If objRS("HLAB2")="27:03" Then Response.Write "Selected"%>>27:03
											<Option <% If objRS("HLAB2")="27:04" Then Response.Write "Selected"%>>27:04
											<Option <% If objRS("HLAB2")="27:05" Then Response.Write "Selected"%>>27:05
											<Option <% If objRS("HLAB2")="27:06" Then Response.Write "Selected"%>>27:06
											<Option <% If objRS("HLAB2")="27:08" Then Response.Write "Selected"%>>27:08
											<Option <% If objRS("HLAB2")="35" Then Response.Write "Selected"%>>35
											<Option <% If objRS("HLAB2")="35:01" Then Response.Write "Selected"%>>35:01
											<Option <% If objRS("HLAB2")="35:02" Then Response.Write "Selected"%>>35:02
											<Option <% If objRS("HLAB2")="35:03" Then Response.Write "Selected"%>>35:03
											<Option <% If objRS("HLAB2")="35:08" Then Response.Write "Selected"%>>35:08
											<Option <% If objRS("HLAB2")="35:12" Then Response.Write "Selected"%>>35:12
											<Option <% If objRS("HLAB2")="37" Then Response.Write "Selected"%>>37
											<Option <% If objRS("HLAB2")="38" Then Response.Write "Selected"%>>38
											<Option <% If objRS("HLAB2")="38:01" Then Response.Write "Selected"%>>38:01
											<Option <% If objRS("HLAB2")="38:02" Then Response.Write "Selected"%>>38:02
											<Option <% If objRS("HLAB2")="39" Then Response.Write "Selected"%>>39
											<Option <% If objRS("HLAB2")="39:01" Then Response.Write "Selected"%>>39:01
											<Option <% If objRS("HLAB2")="39:02" Then Response.Write "Selected"%>>39:02
											<Option <% If objRS("HLAB2")="39:04" Then Response.Write "Selected"%>>39:04
											<Option <% If objRS("HLAB2")="39:05" Then Response.Write "Selected"%>>39:05
											<Option <% If objRS("HLAB2")="39:06" Then Response.Write "Selected"%>>39:06
											<Option <% If objRS("HLAB2")="39:13" Then Response.Write "Selected"%>>39:13
											<Option <% If objRS("HLAB2")="40" Then Response.Write "Selected"%>>40
											<Option <% If objRS("HLAB2")="40:01" Then Response.Write "Selected"%>>40:01
											<Option <% If objRS("HLAB2")="40:02" Then Response.Write "Selected"%>>40:02
											<Option <% If objRS("HLAB2")="40:03" Then Response.Write "Selected"%>>40:03
											<Option <% If objRS("HLAB2")="40:04" Then Response.Write "Selected"%>>40:04
											<Option <% If objRS("HLAB2")="40:05" Then Response.Write "Selected"%>>40:05
											<Option <% If objRS("HLAB2")="40:06" Then Response.Write "Selected"%>>40:06
											<Option <% If objRS("HLAB2")="41" Then Response.Write "Selected"%>>41
											<Option <% If objRS("HLAB2")="41:01" Then Response.Write "Selected"%>>41:01
											<Option <% If objRS("HLAB2")="41:02" Then Response.Write "Selected"%>>41:02
											<Option <% If objRS("HLAB2")="42" Then Response.Write "Selected"%>>42
											<Option <% If objRS("HLAB2")="42:01" Then Response.Write "Selected"%>>42:01
											<Option <% If objRS("HLAB2")="42:02" Then Response.Write "Selected"%>>42:02
											<Option <% If objRS("HLAB2")="44" Then Response.Write "Selected"%>>44
											<Option <% If objRS("HLAB2")="44:02" Then Response.Write "Selected"%>>44:02
											<Option <% If objRS("HLAB2")="44:03" Then Response.Write "Selected"%>>44:03
											<Option <% If objRS("HLAB2")="45" Then Response.Write "Selected"%>>45
											<Option <% If objRS("HLAB2")="46" Then Response.Write "Selected"%>>46
											<Option <% If objRS("HLAB2")="47" Then Response.Write "Selected"%>>47
											<Option <% If objRS("HLAB2")="48" Then Response.Write "Selected"%>>48
											<Option <% If objRS("HLAB2")="48:01" Then Response.Write "Selected"%>>48:01
											<Option <% If objRS("HLAB2")="48:02" Then Response.Write "Selected"%>>48:02
											<Option <% If objRS("HLAB2")="49" Then Response.Write "Selected"%>>49
											<Option <% If objRS("HLAB2")="50" Then Response.Write "Selected"%>>50
											<Option <% If objRS("HLAB2")="50:01" Then Response.Write "Selected"%>>50:01
											<Option <% If objRS("HLAB2")="50:02" Then Response.Write "Selected"%>>50:02
											<Option <% If objRS("HLAB2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLAB2")="51:01" Then Response.Write "Selected"%>>51:01
											<Option <% If objRS("HLAB2")="51:02" Then Response.Write "Selected"%>>51:02
											<Option <% If objRS("HLAB2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLAB2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLAB2")="54" Then Response.Write "Selected"%>>54
											<Option <% If objRS("HLAB2")="55" Then Response.Write "Selected"%>>55
											<Option <% If objRS("HLAB2")="55:01" Then Response.Write "Selected"%>>55:01
											<Option <% If objRS("HLAB2")="55:02" Then Response.Write "Selected"%>>55:02
											<Option <% If objRS("HLAB2")="55:04" Then Response.Write "Selected"%>>55:04
											<Option <% If objRS("HLAB2")="56" Then Response.Write "Selected"%>>56
											<Option <% If objRS("HLAB2")="56:01" Then Response.Write "Selected"%>>56:01
											<Option <% If objRS("HLAB2")="56:03" Then Response.Write "Selected"%>>56:03
											<Option <% If objRS("HLAB2")="57" Then Response.Write "Selected"%>>57
											<Option <% If objRS("HLAB2")="57:01" Then Response.Write "Selected"%>>57:01
											<Option <% If objRS("HLAB2")="57:03" Then Response.Write "Selected"%>>57:03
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
											<Option <% If objRS("HLAB2")="7801" Then Response.Write "Selected"%>>7801
											<Option <% If objRS("HLAB2")="8201" Then Response.Write "Selected"%>>8201
											</Select> 
								</td>
								<td><Select name=txtHLADR1 >
											<Option <% If objRS("HLADR1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR1")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR1")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR1")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR1")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR1")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR1")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR1")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR1")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR1")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR1")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR1")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR1")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR1")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR1")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR1")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR1")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR1")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR1")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR1")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR1")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR1")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR1")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR1")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR1")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR1")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR1")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR1")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR1")="1404" Then Response.Write "Selected"%>>1404
											</Select> </td>
								<td><Select name=txtHLADR2 >
											<Option <% If objRS("HLADR2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR2")="01:01" Then Response.Write "Selected"%>>01:01
											<Option <% If objRS("HLADR2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLADR2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLADR2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADR2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADR2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADR2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADR2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADR2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADR2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADR2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADR2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLADR2")="04:04" Then Response.Write "Selected"%>>04:04
											<Option <% If objRS("HLADR2")="04:05" Then Response.Write "Selected"%>>04:05
											<Option <% If objRS("HLADR2")="04:06" Then Response.Write "Selected"%>>04:06
											<Option <% If objRS("HLADR2")="04:07" Then Response.Write "Selected"%>>04:07
											<Option <% If objRS("HLADR2")="04:10" Then Response.Write "Selected"%>>04:10
											<Option <% If objRS("HLADR2")="04:11" Then Response.Write "Selected"%>>04:11
											<Option <% If objRS("HLADR2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADR2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADR2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADR2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADR2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLADR2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLADR2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLADR2")="08:07" Then Response.Write "Selected"%>>08:07
											<Option <% If objRS("HLADR2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLADR2")="09:01" Then Response.Write "Selected"%>>09:01
											<Option <% If objRS("HLADR2")="09:02" Then Response.Write "Selected"%>>09:02
											<Option <% If objRS("HLADR2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLADR2")="11" Then Response.Write "Selected"%>>11
											<Option <% If objRS("HLADR2")="11:01" Then Response.Write "Selected"%>>11:01
											<Option <% If objRS("HLADR2")="11:04" Then Response.Write "Selected"%>>11:04
											<Option <% If objRS("HLADR2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLADR2")="12:01" Then Response.Write "Selected"%>>12:01
											<Option <% If objRS("HLADR2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLADR2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLADR2")="13:01" Then Response.Write "Selected"%>>13:01
											<Option <% If objRS("HLADR2")="13:02" Then Response.Write "Selected"%>>13:02
											<Option <% If objRS("HLADR2")="13:03" Then Response.Write "Selected"%>>13:03
											<Option <% If objRS("HLADR2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLADR2")="14:01" Then Response.Write "Selected"%>>14:01
											<Option <% If objRS("HLADR2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLADR2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLADR2")="14:04" Then Response.Write "Selected"%>>14:04
											<Option <% If objRS("HLADR2")="14:05" Then Response.Write "Selected"%>>14:05
											<Option <% If objRS("HLADR2")="14:06" Then Response.Write "Selected"%>>14:06
											<Option <% If objRS("HLADR2")="14:54" Then Response.Write "Selected"%>>14:54
											<Option <% If objRS("HLADR2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLADR2")="15:01" Then Response.Write "Selected"%>>15:01
											<Option <% If objRS("HLADR2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLADR2")="15:03" Then Response.Write "Selected"%>>15:03
											<Option <% If objRS("HLADR2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLADR2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLADR2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLADR2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLADR2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLADR2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR2")="53" Then Response.Write "Selected"%>>53
											<Option <% If objRS("HLADR2")="103" Then Response.Write "Selected"%>>103
											<Option <% If objRS("HLADR2")="1403" Then Response.Write "Selected"%>>1403
											<Option <% If objRS("HLADR2")="1404" Then Response.Write "Selected"%>>1404
											</Select>
								</td>
								<td><Select name=txtHLABW4 ID="Select12">
											<Option <% If objRS("HLABW4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW4")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW4")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
								<td><Select name=txtHLABW6 ID="Select13">
											<Option <% If objRS("HLABW6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLABW6")="P" Then Response.Write "Selected"%>>P
											<Option <% If objRS("HLABW6")="N" Then Response.Write "Selected"%>>N
											</Select>
								</td>
							</tr>
							<tr><td width="20%"></td>
								<td width="5%"></td>
								<td width="10%">DQB1</td>
								<td width="10%">DQB1</td>
								<td width="10%">CW</td>
								<td width="10%">CW</td>
								<td width="10%">DR53/4/5</td>
								<td width="10%">DR53/4/5</td>
								<td width="5%"></td>
								<td width="5%"></td>
							</tr>
							<tr><td></td>
								<td></td>
								<td><Select name=txtHLADQ1 >
											<Option <% If objRS("HLADQ1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ1")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ1")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ1")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ1")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ1")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ1")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ1")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ1")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ1")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ1")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ1")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ1")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ1")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLADQ2 >
											<Option <% If objRS("HLADQ2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADQ2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLADQ2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLADQ2")="02:01" Then Response.Write "Selected"%>>02:01
											<Option <% If objRS("HLADQ2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLADQ2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLADQ2")="03:01" Then Response.Write "Selected"%>>03:01
											<Option <% If objRS("HLADQ2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLADQ2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLADQ2")="03:19" Then Response.Write "Selected"%>>03:19
											<Option <% If objRS("HLADQ2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLADQ2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLADQ2")="04:02" Then Response.Write "Selected"%>>04:02
											<Option <% If objRS("HLADQ2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLADQ2")="05:01" Then Response.Write "Selected"%>>05:01
											<Option <% If objRS("HLADQ2")="05:02" Then Response.Write "Selected"%>>05:02
											<Option <% If objRS("HLADQ2")="05:03" Then Response.Write "Selected"%>>05:03
											<Option <% If objRS("HLADQ2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLADQ2")="06:01" Then Response.Write "Selected"%>>06:01
											<Option <% If objRS("HLADQ2")="06:02" Then Response.Write "Selected"%>>06:02
											<Option <% If objRS("HLADQ2")="06:03" Then Response.Write "Selected"%>>06:03
											<Option <% If objRS("HLADQ2")="06:04" Then Response.Write "Selected"%>>06:04
											<Option <% If objRS("HLADQ2")="06:09" Then Response.Write "Selected"%>>06:09
											<Option <% If objRS("HLADQ2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLADQ2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLADQ2")="9" Then Response.Write "Selected"%>>9
											</Select> </td>
								<td><Select name=txtHLACW1 >
											<Option <% If objRS("HLACW1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW1")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW1")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW1")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW1")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW1")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW1")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW1")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW1")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW1")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW1")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW1")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW1")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW1")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW1")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW1")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW1")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW1")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW1")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW1")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW1")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW1")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW1")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW1")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW1")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW1")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW1")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW1")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW1")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW1")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW1")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW1")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW1")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW1")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW1")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW1")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW1")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW1")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW1")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW1")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW1")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW1")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW1")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW1")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW1")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW1")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW1")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								<td><Select name=txtHLACW2 >
											<Option <% If objRS("HLACW2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLACW2")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("HLACW2")="01:02" Then Response.Write "Selected"%>>01:02
											<Option <% If objRS("HLACW2")="01:03" Then Response.Write "Selected"%>>01:03
											<Option <% If objRS("HLACW2")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("HLACW2")="02:02" Then Response.Write "Selected"%>>02:02
											<Option <% If objRS("HLACW2")="02:10" Then Response.Write "Selected"%>>02:10
											<Option <% If objRS("HLACW2")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("HLACW2")="03:02" Then Response.Write "Selected"%>>03:02
											<Option <% If objRS("HLACW2")="03:03" Then Response.Write "Selected"%>>03:03
											<Option <% If objRS("HLACW2")="03:04" Then Response.Write "Selected"%>>03:04
											<Option <% If objRS("HLACW2")="03:06" Then Response.Write "Selected"%>>03:06
											<Option <% If objRS("HLACW2")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("HLACW2")="04:01" Then Response.Write "Selected"%>>04:01
											<Option <% If objRS("HLACW2")="04:03" Then Response.Write "Selected"%>>04:03
											<Option <% If objRS("HLACW2")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("HLACW2")="6" Then Response.Write "Selected"%>>6
											<Option <% If objRS("HLACW2")="7" Then Response.Write "Selected"%>>7
											<Option <% If objRS("HLACW2")="07:01" Then Response.Write "Selected"%>>07:01
											<Option <% If objRS("HLACW2")="07:02" Then Response.Write "Selected"%>>07:02
											<Option <% If objRS("HLACW2")="07:04" Then Response.Write "Selected"%>>07:04
											<Option <% If objRS("HLACW2")="8" Then Response.Write "Selected"%>>8
											<Option <% If objRS("HLACW2")="08:01" Then Response.Write "Selected"%>>08:01
											<Option <% If objRS("HLACW2")="08:02" Then Response.Write "Selected"%>>08:02
											<Option <% If objRS("HLACW2")="08:03" Then Response.Write "Selected"%>>08:03
											<Option <% If objRS("HLACW2")="08:04" Then Response.Write "Selected"%>>08:04
											<Option <% If objRS("HLACW2")="9" Then Response.Write "Selected"%>>9
											<Option <% If objRS("HLACW2")="10" Then Response.Write "Selected"%>>10
											<Option <% If objRS("HLACW2")="12" Then Response.Write "Selected"%>>12
											<Option <% If objRS("HLACW2")="12:02" Then Response.Write "Selected"%>>12:02
											<Option <% If objRS("HLACW2")="12:03" Then Response.Write "Selected"%>>12:03
											<Option <% If objRS("HLACW2")="13" Then Response.Write "Selected"%>>13
											<Option <% If objRS("HLACW2")="14" Then Response.Write "Selected"%>>14
											<Option <% If objRS("HLACW2")="14:02" Then Response.Write "Selected"%>>14:02
											<Option <% If objRS("HLACW2")="14:03" Then Response.Write "Selected"%>>14:03
											<Option <% If objRS("HLACW2")="15" Then Response.Write "Selected"%>>15
											<Option <% If objRS("HLACW2")="15:02" Then Response.Write "Selected"%>>15:02
											<Option <% If objRS("HLACW2")="15:05" Then Response.Write "Selected"%>>15:05
											<Option <% If objRS("HLACW2")="16" Then Response.Write "Selected"%>>16
											<Option <% If objRS("HLACW2")="16:01" Then Response.Write "Selected"%>>16:01
											<Option <% If objRS("HLACW2")="16:02" Then Response.Write "Selected"%>>16:02
											<Option <% If objRS("HLACW2")="17" Then Response.Write "Selected"%>>17
											<Option <% If objRS("HLACW2")="17:01" Then Response.Write "Selected"%>>17:01
											<Option <% If objRS("HLACW2")="17:03" Then Response.Write "Selected"%>>17:03
											<Option <% If objRS("HLACW2")="18" Then Response.Write "Selected"%>>18
											<Option <% If objRS("HLACW2")="18:01" Then Response.Write "Selected"%>>18:01
											<Option <% If objRS("HLACW2")="18:02" Then Response.Write "Selected"%>>18:02
												</Select> </td>
								
								<td><Select name=txtHLADR345_1 >
											<Option <% If objRS("HLADR345_1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_1")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_1")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_1")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td><Select name=txtHLADR345_2 >
											<Option <% If objRS("HLADR345_2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HLADR345_2")="51" Then Response.Write "Selected"%>>51
											<Option <% If objRS("HLADR345_2")="52" Then Response.Write "Selected"%>>52
											<Option <% If objRS("HLADR345_2")="53" Then Response.Write "Selected"%>>53
											</Select>
								</td>
								<td></td>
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

        objRS1.Close
		Set objRS1 = Nothing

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

