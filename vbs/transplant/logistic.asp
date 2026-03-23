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



		<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (emptyvalidation(txtAdmitDate,"The Admission Date is empty")==false) {txtAdmitDate.focus(); return false;};
		}
		}

	</SCRIPT>

		<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidationLiver(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (emptyvalidation(txtLiverType,"The Liver Type is empty")==false) {txtLiverType.focus(); return false;};
		if (emptyvalidation(txtAdmitDate,"The Admission Date is empty")==false) {txtAdmitDate.focus(); return false;};
		}
		}

	</SCRIPT>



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
					Dim maxnum
					Dim oConn
					Dim oRS1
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
					objParm2.Value = Request.Form("txtRefID")&""&Request.QueryString ("Referral")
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

					If Session("user_id")="mpeccoud" or Session("user_id")="arich" or Session("user_id")="chavilan" or Session("user_id")="sthager2"   or Session("user_id")="kamis"   then
					FullAccess= True
					End If

' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and (objRS2("Organ")="Liver" or objRS2("Organ")="Intestine"  ) Then


				if Request.Form("Action") = "Update"  Then


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " TxDate = '" & Cstr(Request.Form("txtTxDate")) & "'"
					strSQL = strSQL & ", CutTime = '"& Cstr(Request.Form("txtCutTime")) & "'"
					If Len(Request.Form("txtCutDate"))=0 Then
						strSQL = strSQL & ", CutDate = Null"
					Else
						strSQL = strSQL & ", CutDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCutDate")) & "'"
					End If
                    strSQL = strSQL & ", CloseTime = '"& Cstr(Request.Form("txtCloseTime")) & "'"
					If Len(Request.Form("txtCloseDate"))=0 Then
						strSQL = strSQL & ", CloseDate = Null"
					Else
						strSQL = strSQL & ", CloseDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCloseDate")) & "'"
					End If
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", WaitingDays = '"& Cstr(Request.Form("txtWaitingDays")) & "'"
					strSQL = strSQL & ", LiverType = '"& Cstr(Request.Form("txtLiverType")) & "'"
					strSQL = strSQL & ", IntestineType = '"& Cstr(Request.Form("txtIntestineType")) & "'"
					strSQL = strSQL & ", LiverPartialType = '"& Cstr(Request.Form("txtLiverPartialType")) & "'"
					strSQL = strSQL & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					strSQL = strSQL & ", OtherOrgan = '"& Cstr(Request.Form("txtOtherOrgan")) & "'"
					If Len(Request.Form("txtAdmitDate"))=0 Then
						strSQL = strSQL & ", AdmitDate = Null"
					Else
						strSQL = strSQL & ", AdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAdmitDate")) & "'"
					End If
					strSQL = strSQL & ", Transferred = '"& Cstr(Request.Form("txtTransferred")) & "'"
					strSQL = strSQL & ", Hosp90DaysPrior = '"& Cstr(Request.Form("txtHosp90DaysPrior")) & "'"
					If Len(Request.Form("txtOtherAdmitDate"))=0 Then
						strSQL = strSQL & ", OtherAdmitDate = Null"
					Else
						strSQL = strSQL & ", OtherAdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtOtherAdmitDate")) & "'"
					End If

					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					If Request.Form("txtAttendingPresent") = 1 Then
					strSQL = strSQL & ", AttendingPresent = 1 "
					Else
					strSQL = strSQL & ", AttendingPresent = 0 "
					End If

					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID2 = '" &Cstr(Request.Form("cboSurgeon2ID2")) & "'"
					If Request.Form("txtScrubbed2") = 1 Then
					strSQL = strSQL & ", Scrubbed2 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed2 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID3 = '" &Cstr(Request.Form("cboSurgeon2ID3")) & "'"
					If Request.Form("txtScrubbed3") = 1 Then
					strSQL = strSQL & ", Scrubbed3 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed3 = 0 "
					End If
					strSQL = strSQL & ", ResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"

					If Len(Request.Form("txtcmHeight"))=0 Then
						strSQL = strSQL & ", TxHeight = Null"
					Else
						strSQL = strSQL & ", TxHeight = "& CInt(Request.Form("txtcmHeight"))
					End If


					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", TxWeight = Null"
					Else
						strSQL = strSQL & ", TxWeight = "& CDbl(Request.Form("txtkgWeight"))
					End If
					strSQL = strSQL & ", RecipientCat = '"& Cstr(Request.Form("txtRecipientCat")) & "'"
					strSQL = strSQL & ", MalignancyListTx = '"& Cstr(Request.Form("txtMalignancyListTx")) & "'"
					strSQL = strSQL & ", MalignancyType = '"& Cstr(Request.Form("txtMalignancyType")) & "'"
					strSQL = strSQL & ", MalignancySpecify = '"& Cstr(Request.Form("txtMalignancySpecify")) & "'"
					strSQL = strSQL & ", FunctionalStatus = '"& Cstr(Request.Form("txtFunctionalStatus")) & "'"
					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtTxDate")&"') "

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


					adCmdText = 1

				If Len(Request.Form("txtLiverType"))>0 Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select txID from TxLClinical Where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into TxLClinical (TxID"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "

								If Len(Request.Form("cboLDonorID"))>0 Then

								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboLDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute

								strInsert = strInsert & ", LDonorPatientID"
								strValues = strValues &", "&Cstr(Request.Form("cboLDonorID"))


								If not Len(objRS4("cmHeight"))=0 Then
								strInsert = strInsert & ", LHeight"
								strValues = strValues &", "&objRS4("cmHeight")
								End If

								If not Len(objRS4("kgWeight"))=0 Then
								strInsert = strInsert & ", LWeight"
								strValues = strValues &", "&objRS4("kgWeight")
								End If

								If not Len(objRS4("Age"))=0 Then
								strInsert = strInsert & ", LAge"
								strValues = strValues &", "&objRS4("Age")
								End If

								If not Len(objRS4("Gender"))=0 Then
								strInsert = strInsert & ", LGender"
								strValues = strValues &", '"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 Then
								strInsert = strInsert & ", LABO"
								strValues = strValues &", '"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 Then
								strInsert = strInsert & ", LRh"
								strValues = strValues &", '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 Then
								strInsert = strInsert & ", LHLAA1"
								strValues = strValues &", '"&Cstr(objRS4("HLAA1"))&"' "
								End If

								If Len(objRS4("HLAA2"))>0 Then
								strInsert = strInsert & ", LHLAA2"
								strValues = strValues &", '"&Cstr(objRS4("HLAA2"))&"' "
								End If

								If Len(objRS4("HLAB1"))>0 Then
								strInsert = strInsert & ", LHLAB1"
								strValues = strValues &", '"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 Then
								strInsert = strInsert & ", LHLAB2"
								strValues = strValues &", '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 Then
								strInsert = strInsert & ", LHLADR1"
								strValues = strValues &", '"&Cstr(objRS4("HLADR1"))&"' "
								End If

								If Len(objRS4("HLADR2"))>0 Then
								strInsert = strInsert & ", LHLADR2"
								strValues = strValues &", '"&Cstr(objRS4("HLADR2"))&"' "
								End If


								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing

								End If
						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")
						'Set the command object properties

						set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("cboLDonorID"))=0 Then
					strSQL = strSQL & ", LDonorPatientID = Null"
					Else
					strSQL = strSQL & ", LDonorPatientID = "& Cstr(Request.Form("cboLDonorID"))
								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboLDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute

								If not Len(objRS4("cmHeight"))=0 Then
								strSQL = strSQL & ", LHeight="&objRS4("cmHeight")
								End If

								If not Len(objRS4("kgWeight"))=0 Then
								strSQL = strSQL & ", LWeight="& objRS4("kgWeight")
								End If

								If not Len(objRS4("Age"))=0 Then
								strSQL = strSQL & ", LAge="& objRS4("Age")
								End If

								If not Len(objRS4("Gender"))=0 Then
								strSQL = strSQL & ", LGender='"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 Then
								strSQL = strSQL & ", LABO='"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 Then
								strSQL = strSQL & ", LRh= '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 Then
								strSQL = strSQL & ", LHLAA1= '"&Cstr(objRS4("HLAA1"))&"' "
								End If

								If Len(objRS4("HLAA2"))>0 Then
								strSQL = strSQL & ", LHLAA2='"&Cstr(objRS4("HLAA2"))&"' "
								End If

								If Len(objRS4("HLAB1"))>0 Then
								strSQL = strSQL & ", LHLAB1= '"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 Then
								strSQL = strSQL & ", LHLAB2= '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 Then
								strSQL = strSQL & ", LHLADR1= '"&Cstr(objRS4("HLADR1"))&"'"
								End If

								If Len(objRS4("HLADR2"))>0 Then
								strSQL = strSQL & ", LHLADR2= '"&Cstr(objRS4("HLADR2"))&"' "
								End If


								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing

					End If
					strSQL = strSQL & ", Encephalopathy = '"& Cstr(Request.Form("txtEncephalopathy")) & "'"
					strSQL = strSQL & ", Creatinine = '"& Cstr(Request.Form("txtCreatinine")) & "'"
					strSQL = strSQL & ", Bleeding = '"& Cstr(Request.Form("txtBleeding")) & "'"
					strSQL = strSQL & ", MarkMusWasting = '"& Cstr(Request.Form("txtMarkMusWasting")) & "'"
					strSQL = strSQL & ", Ascites = '" &Cstr(Request.Form("txtAscites")) & "'"
					strSQL = strSQL & ", Obesity = '" &Cstr(Request.Form("txtObesity")) & "'"
					strSQL = strSQL & ", Ventilator = '" &Cstr(Request.Form("txtVentilator")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '"& Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", BactPeritonitis = '" &Cstr(Request.Form("txtBactPeritonitis")) & "'"
					strSQL = strSQL & ", Inotropes = '"& Cstr(Request.Form("txtInotropes")) & "'"
					strSQL = strSQL & ", Prothrombin = '"& Cstr(Request.Form("txtProthrombin")) & "'"
					strSQL = strSQL & ", Dialysis = '"& Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", PrevNonFunct = '" &Cstr(Request.Form("txtPrevNonFunct")) & "'"
					strSQL = strSQL & ", PortalVein = '"& Cstr(Request.Form("txtPortalVein")) & "'"
					strSQL = strSQL & ", TIPSS = '"& Cstr(Request.Form("txtTIPSS")) & "'"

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

				If Len(Request.Form("txtIntestineType"))>0 Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select txID from TxIClinical Where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into TxIClinical (TxID"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")
						'Set the command object properties

						set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"


					strSQL = strSQL & ", MarkMusWasting = '"& Cstr(Request.Form("txtMarkMusWasting")) & "'"
					strSQL = strSQL & ", Ascites = '" &Cstr(Request.Form("txtAscites")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '"& Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", Septicemia = '" &Cstr(Request.Form("txtSepticemia")) & "'"
					strSQL = strSQL & ", ExhaustedVA = '"& Cstr(Request.Form("txtExhaustedVA")) & "'"
					strSQL = strSQL & ", NoFunctBowelSeg = '"& Cstr(Request.Form("txtNoFunctBowelSeg")) & "'"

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

			End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

                    if objRS2("Organ")="Liver" then
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qTxClinical"
					objCmd3.CommandType = adCmdStoredProc
					Else
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qTxIClinical"
					objCmd3.CommandType = adCmdStoredProc
					End If

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidationLiver(this)" action="logistic.asp?Referral=<%=Request.QueryString ("Referral")&""&Request.Form("txtRefID")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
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
							<td ><p><font face="Arial Black">Transplant(s) Perform</font></p></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Date of Transplant: <font color="Red">*</font></td>
							<td><input type=text name=txtTxDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("TxDate")%>></td>
							<td bgcolor="#dbdbdb">Total waiting days:</td>
							<td><input type=text name=txtWaitingDays maxlength=10 size=10 value=<%=objRS("WaitingDays")%>></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Cut Date:</td>
							<td><input type=text name=txtCutdate  size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("CutDate")%>" ></td>
							<td bgcolor="#dbdbdb">Cut Time:</td>
							<td><input type=text name=txtCutTime  maxlength=10 size=10 value="<%=objRS("CutTime")%>" ></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Close Date:</td>
							<td><input type=text name=txtClosedate  size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("CloseDate")%>" ></td>
							<td bgcolor="#dbdbdb">Close Time:</td>
							<td><input type=text name=txtCloseTime  maxlength=10 size=10 value="<%=objRS("CloseTime")%>" ></td>

						</tr>
						<tr><td width="20%"></td>
							<td width="20%"></td>
							<td width="23%"></td>
							<td width="20%"></td>
							<td width="17%"></td>
						</tr>
				<% if objRS2("Organ")="Liver" then%>
						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Liver<font color="Red">*</font><Select name=txtLiverType>
											<Option value="" <% If objRS("LiverType")="" Then Response.Write "Selected"%>>
											<Option value="Orthotopic Cadaveric Whole" <% If objRS("LiverType")="Orthotopic Cadaveric Whole" Then Response.Write "Selected"%>>Orthotopic Cadaveric Whole
											<Option value="Orthotopic Cadaveric Partial" <% If objRS("LiverType")="Orthotopic Cadaveric Partial" Then Response.Write "Selected"%>>Orthotopic Cadaveric Partial
											<Option value="Heterotopic Cadaveric Whole" <% If objRS("LiverType")="Heterotopic Cadaveric Whole" Then Response.Write "Selected"%>>Heterotopic Cadaveric Whole
											<Option value="Heterotopic Cadaveric Partial" <% If objRS("LiverType")="Heterotopic Cadaveric Partial" Then Response.Write "Selected"%>>Heterotopic Cadaveric Partial
											<Option value="Orthotopic Living Partial" <% If objRS("LiverType")="Orthotopic Living Partial" Then Response.Write "Selected"%>>Orthotopic Living Partial
											<Option value="Heterotopic Living Partial" <% If objRS("LiverType")="Heterotopic Living Partial" Then Response.Write "Selected"%>>Heterotopic Living Partial
											</Select></td>
							<td align="right" bgcolor="#dbdbdb" colspan="2">Lvg Donor Name
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from max_adm.qDonorEligible where PatientID="&Request.QueryString("ID")&" order by LastName, FirstName", oConn, 1, 3%>
					<select name=cboLDonorID>
					<option></option>
					<%
					'Loop through the recordset adding each donor to the combo box
					Do While Not objRS4.EOF
					%>
					<option value="<%=objRS4("DonorPatientID")%>" <% If objRS("LDonorPatientID")=objRS4("DonorPatientID") Then Response.Write "Selected"%>>
					<%=objRS4("LastName")%>, <%=objRS4("FirstName")%></option>
					<%
					objRS4.MoveNext
					Loop
					'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
					%>
					</select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="2"><font color="Purple">If Partial Liver, <Select name=txtLiverPartialType>
											<Option value="" <% If objRS("LiverPartialType")="" Then Response.Write "Selected"%>>
											<Option value="Left Lobe" <% If objRS("LiverPartialType")="Left Lobe" Then Response.Write "Selected"%>>Left Lobe
											<Option value="Left Lateral Lobe" <% If objRS("LiverPartialType")="Left Lateral Lobe" Then Response.Write "Selected"%>>Left Lateral Lobe
											<Option value="Right Lobe" <% If objRS("LiverPartialType")="Right Lobe" Then Response.Write "Selected"%>>Right Lobe
											<Option value="Right Lateral Lobe" <% If objRS("LiverPartialType")="Right Lateral Lobe" Then Response.Write "Selected"%>>Right Lateral Lobe
											</Select>
								</td>
							<td colspan="2"></td>
						</tr>

				<%else %>
				    <tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Intestine<font color="Red">*</font><Select name=txtIntestineType>
											<Option value="" <% If objRS("IntestineType")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("IntestineType")="Whole Intestine" Then Response.Write "Selected"%>>Whole Intestine
                                            <Option  <% If objRS("IntestineType")="Intestine Segment" Then Response.Write "Selected"%>>Intestine Segment
                                            <Option  <% If objRS("IntestineType")="Whole Intestine with Pancreas" Then Response.Write "Selected"%>>Whole Intestine with Pancreas
                                            <Option  <% If objRS("IntestineType")="Intestine Segment with Pancreas" Then Response.Write "Selected"%>>Intestine Segment with Pancreas
											</Select></td>
							<td ></td>
						</tr>
						<tr></tr>

				<%end if %>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb" >Other organs transplanted?
							<input type=radio name=txtOtherTx value="Yes" <% If objRS("OtherTx")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtOtherTx value="No" <% If objRS("OtherTx")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb" align="right" >If Yes, what
							<Select name=txtOtherOrgan>
											<Option <% If objRS("OtherOrgan")="" Then Response.Write "Selected"%>>
                                            <Option <% If objRS("OtherOrgan")="Liver" Then Response.Write "Selected"%>>Liver

											<Option <% If objRS("OtherOrgan")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("OtherOrgan")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("OtherOrgan")="Pancreas Islet Cells" Then Response.Write "Selected"%>>Pancreas Islet Cells
											<Option <% If objRS("OtherOrgan")="Heart" Then Response.Write "Selected"%>>Heart
											<Option <% If objRS("OtherOrgan")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("OtherOrgan")="Small Intestine" Then Response.Write "Selected"%>>Small Intestine
                                            <Option <% If objRS("OtherOrgan")="Stomach" Then Response.Write "Selected"%>>Stomach
                                            <Option <% If objRS("OtherOrgan")="Duodenum" Then Response.Write "Selected"%>>Duodenum
                                            <Option <% If objRS("OtherOrgan")="Large Intestine" Then Response.Write "Selected"%>>Large Intestine

											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Hospital admission date:<font color="Red">*</font>
							<input type=text name=txtAdmitDate size=13 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("AdmitDate")%>></td>
							<td colspan="2"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Was patient hospitalized during the last 90 days prior to tx?</td>
							<td colspan="2"><input type=radio name=txtHosp90DaysPrior value="Yes" <% If objRS("Hosp90DaysPrior")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHosp90DaysPrior value="No" <% If objRS("Hosp90DaysPrior")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHosp90DaysPrior value="Unk" <% If objRS("Hosp90DaysPrior")="Unk" Then Response.Write "CHECKED"%>> Unk</td>


						</tr>

						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was patient transferred from another hospital for tx?</td>
							<td ><input type=radio name=txtTransferred value="Yes" <% If objRS("Transferred")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransferred value="No" <% If objRS("Transferred")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="3" align="right" bgcolor="#dbdbdb">If Yes, date of admission to other hospital:</td>
							<td ><input type=text name=txtOtherAdmitDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("OtherAdmitDate")%>></td>

						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><p><font face="Arial Black">Surgical Team</font></p></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Attending Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon1ID>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2">
							<input type=radio name=txtAttendingPresent value=1 <% If objRS("AttendingPresent") Then Response.Write "CHECKED"%> > Present and
							<input type=radio name=txtAttendingPresent value=0 <% If objRS("AttendingPresent")=False Then Response.Write "CHECKED"%> > immediately available for this operation including the key and critical portions</td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<td  bgcolor="#dbdbdb">Assistant Surgeons</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed1" value=1 <%if objRS("Scrubbed1") then Response.Write "CHECKED"%> >Assisted due to lack of qualified resident</td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID2")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed2" value=1 <%if objRS("Scrubbed2") then Response.Write "CHECKED"%> >Assisted due to lack of qualified resident</td>

						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID3 ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID3")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed3" value=1 <%if objRS("Scrubbed3") then Response.Write "CHECKED"%> >Assisted due to lack of qualified resident</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Resident Name</td>
							<td width="20%"><input type=text name="txtResidentName" maxlength=50 size=15 value="<%=objRS("ResidentName")%>"></td>
							<td width="20%" bgcolor="#dbdbdb">Other Name</td>
							<td width="20%"><input type=text name="txtOtherSurgeon" maxlength=50 size=15 value="<%=objRS("OtherSurgeon")%>"></td>
						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Recipient Info</font></p></td>
							<td colspan="4" bgcolor="#dbdbdb"><font color="Purple">Recipient Category:
							<Select name=txtRecipientCat>
											<Option <% If objRS("RecipientCat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RecipientCat")="Liver Transplant Alone" Then Response.Write "Selected"%>>Liver Transplant Alone
											<Option <% If objRS("RecipientCat")="Liver Re-Transplant" Then Response.Write "Selected"%>>Liver Re-Transplant
											<Option <% If objRS("RecipientCat")="Simultaneous Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Kidney Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Intestine Liver" Then Response.Write "Selected"%>>Simultaneous Intestine Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Intestine Liver Pancreas" Then Response.Write "Selected"%>>Simultaneous Intestine Liver Pancreas
											<Option <% If objRS("RecipientCat")="Simultaneous Intestine Pancreas" Then Response.Write "Selected"%>>Simultaneous Intestine Pancreas
											<Option <% If objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Islet Kidney Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Pancreas Liver" Then Response.Write "Selected"%>>Simultaneous Pancreas Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Islet Liver" Then Response.Write "Selected"%>>Simultaneous Islet Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Pancreas Kidney Liver
											<Option <% If objRS("RecipientCat")="Intestine Transplant Alone" Then Response.Write "Selected"%>>Intestine Transplant Alone


											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="16%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="29%"><input type=text name=txtcmHeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("TxHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb" width="18%"><font color="Purple">Weight:</td>
							<td width="17%"><input type=text name=txtkgWeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%If Len(objRS("TxWeight"))>0 Then Response.Write Round(objRS("TxWeight"),1)%>>kg.</td>

						</tr>

					</table>
					<hr color="#191995">

					<%if objRS2("Organ")="Liver" then%>

					    <Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><td width="20%"><p><font face="Arial Black">Risk Factors</font></p></td>
							<td width="40%" bgcolor="#dbdbdb"><font color="Purple">Encephalopathy</td>
							<td width="40%">
							<input type=radio name=txtEncephalopathy value="1-2" <% If  objRS("Encephalopathy")="1-2" Then Response.Write "CHECKED"%>> 1-2
							<input type=radio name=txtEncephalopathy value="3-4" <% If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="3-4" Then Response.Write "CHECKED"%>> 3-4
								<input type=radio name=txtEncephalopathy value="No" <% If objRS("Encephalopathy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtEncephalopathy value="Unk" <% If objRS("Encephalopathy")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Creatinine => 2.0 mg/dl</td>
							<td><input type=radio name=txtCreatinine value="Yes" <% If objRS("Creatinine")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtCreatinine value="No" <% If objRS("Creatinine")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtCreatinine value="Unk" <% If objRS("Creatinine")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Received >5 blood units within 48h prior to tx due to spontaneous portal hypertensive bleeding</td>
							<td ><input type=radio name=txtBleeding value="Yes" <% If objRS("Bleeding")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtBleeding value="No" <% If objRS("Bleeding")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtBleeding value="Unk" <% If objRS("Bleeding")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Marked muscle wasting</td>
							<td ><input type=radio name=txtMarkMusWasting value="Yes" <% If objRS("MarkMusWasting")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMarkMusWasting value="No" <% If objRS("MarkMusWasting")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMarkMusWasting value="Unk" <% If objRS("MarkMusWasting")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Ascites</td>
							<td><input type=radio name=txtAscites value="Light" <% If objRS("Ascites")="Light" Then Response.Write "CHECKED"%>>Slight
							    <input type=radio name=txtAscites value="Yes" <% If objRS("Ascites")="Yes"  Then Response.Write "CHECKED"%>>Moderate
								<input type=radio name=txtAscites value="No" <% If objRS("Ascites")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtAscites value="Unk" <% If objRS("Ascites")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Obesity</td>
							<td><input type=radio name=txtObesity value="Yes" <% If objRS("Obesity")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtObesity value="No" <% If objRS("Obesity")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtObesity value="Unk" <% If objRS("Obesity")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">On Ventilator</td>
							<td ><input type=radio name=txtVentilator value="Yes" <% If objRS("Ventilator")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtVentilator value="No" <% If objRS("Ventilator")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtVentilator value="Unk" <% If objRS("Ventilator")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Malignancy between listing and tx</td>
							<td ><input type=radio name=txtMalignancyListTx value="Yes" <% If objRS("MalignancyListTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancyListTx value="No" <% If objRS("MalignancyListTx")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancyListTx value="Unk" <% If objRS("MalignancyListTx")="Unk" Then Response.Write "CHECKED"%>> Unk
							<font color="Purple">If Yes, type: </font><Select name=txtMalignancyType>
											<Option <% If objRS("MalignancyType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("MalignancyType")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("MalignancyType")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("MalignancyType")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("MalignancyType")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("MalignancyType")="Other, specify" Then Response.Write "Selected"%>>Other, specify
											</Select>
							<font color="Purple">Specify:</font><input type=text name="txtMalignancySpecify" size=15 value="<%=objRS("MalignancySpecify")%>"></td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Previous Upper Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Spontaneous Bacterial Peritonitis</td>
							<td><input type=radio name=txtBactPeritonitis value="Yes" <% If objRS("BactPeritonitis")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtBactPeritonitis value="No" <% If objRS("BactPeritonitis")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtBactPeritonitis value="Unk" <% If objRS("BactPeritonitis")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Inotropes for Blood Pressure Support</td>
							<td ><input type=radio name=txtInotropes value="Yes" <% If objRS("Inotropes")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtInotropes value="No" <% If objRS("Inotropes")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtInotropes value="Unk" <% If objRS("Inotropes")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Prothrombin Time => 25 seconds</td>
							<td ><input type=radio name=txtProthrombin value="Yes" <% If objRS("Prothrombin")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtProthrombin value="No" <% If objRS("Prothrombin")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtProthrombin value="Unk" <% If objRS("Prothrombin")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Dialysis (x2, or 24hrs of CVVHD, within a week prior to the serum creatinine test)</td>
							<td ><input type=radio name=txtDialysis value="Yes" <% If objRS("Dialysis")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDialysis value="No" <% If objRS("Dialysis")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtDialysis value="Unk" <% If objRS("Dialysis")="Unk" Then Response.Write "CHECKED"%>> Unk
								<br><i>(Pre-tx dialysis status: <%=objRS("DialysisType")%>)</i></td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb">Previous Primary Non-function post-tx</td>
							<td ><input type=radio name=txtPrevNonFunct value="Yes" <% If objRS("PrevNonFunct")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevNonFunct value="No" <% If objRS("PrevNonFunct")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevNonFunct value="Unk" <% If objRS("PrevNonFunct")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Portal Vein Thrombosis</td>
							<td ><input type=radio name=txtPortalVein value="Yes" <% If objRS("PortalVein")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPortalVein value="No" <% If objRS("PortalVein")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPortalVein value="Unk" <% If objRS("PortalVein")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">TIPSS</td>
							<td ><input type=radio name=txtTIPSS value="Yes" <% If objRS("TIPSS")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTIPSS value="No" <% If objRS("TIPSS")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtTIPSS value="Unk" <% If objRS("TIPSS")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
					
						
						    
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Medical Condition at time of tx</td>
							<td ><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized not in ICU" Then Response.Write "Selected"%>>Hospitalized not in ICU
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											</Select></td>
						</tr>
						<tr><td></td>
						    <td colspan="2"><hr /></td></tr>
						    
						<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select FunctionStatus, reviewDate from max_adm.PreTxFunctStatusReview where PatientID = '" & Request.QueryString("ID")&"' ORDER BY ReviewDate desc", Oconn, 1, 3
								
						If not objRS3.EOF then %>
						
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><i>Functional Status Pre-Tx: <%=objRS3("FunctionStatus") &" (as of "&objRS3("ReviewDate")&")"%></i></td>
						</tr>
						<%End If 
						'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing   %>
							
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Functional Status at time of tx
							<Select name=txtFunctionalStatus >
											<Option <% If objRS("FunctionalStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionalStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
					</table>


					<%elseif objRS2("Organ")="Intestine" then %>

					    <Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><td width="20%"><p><font face="Arial Black">Risk Factors</font></p></td>
							<td width="40%" bgcolor="#dbdbdb"><font color="Purple">Recent septicemia</td>
							<td width="40%">
							<input type=radio name=txtSepticemia value="Yes" <% If objRS("Septicemia")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtSepticemia value="No" <% If objRS("Septicemia")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtSepticemia value="Unk" <% If objRS("Septicemia")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>


						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Exhausted Vascular Access</td>
							<td ><input type=radio name=txtExhaustedVA value="Yes" <% If objRS("ExhaustedVA")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtExhaustedVA value="No" <% If objRS("ExhaustedVA")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtExhaustedVA value="Unk" <% If objRS("ExhaustedVA")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Marked Muscle Wasting</td>
							<td ><input type=radio name=txtMarkMusWasting value="Yes" <% If objRS("MarkMusWasting")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMarkMusWasting value="No" <% If objRS("MarkMusWasting")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMarkMusWasting value="Unk" <% If objRS("MarkMusWasting")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">On Ventilator</td>
							<td ><input type=radio name=txtVentilator value="Yes" <% If objRS("Ventilator")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtVentilator value="No" <% If objRS("Ventilator")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtVentilator value="Unk" <% If objRS("Ventilator")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Ascites</td>
							<td><input type=radio name=txtAscites value="Light" <% If objRS("Ascites")="Light" Then Response.Write "CHECKED"%>>Slight
							    <input type=radio name=txtAscites value="Yes" <% If objRS("Ascites")="Yes"  Then Response.Write "CHECKED"%>>Moderate
								<input type=radio name=txtAscites value="No" <% If objRS("Ascites")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtAscites value="Unk" <% If objRS("Ascites")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>


						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Previous Upper Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Dilated/Non-Functional Bowel Segments</td>
							<td><input type=radio name=txtNoFunctBowelSeg value="Yes" <% If objRS("NoFunctBowelSeg")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtNoFunctBowelSeg value="No" <% If objRS("NoFunctBowelSeg")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtNoFunctBowelSeg value="Unk" <% If objRS("NoFunctBowelSeg")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Medical Condition at time of tx</td>
							<td ><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized not in ICU" Then Response.Write "Selected"%>>Hospitalized not in ICU
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											</Select></td>
						</tr>
						
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Functional Status at time of tx
							<Select name=txtFunctionalStatus >
											<Option <% If objRS("FunctionalStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionalStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>


					</table>



					<%end if %>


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
' * Step2: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " TxDate = '" & Cstr(Request.Form("txtTxDate")) & "'"
					strSQL = strSQL & ", CutTime = '"& Cstr(Request.Form("txtCutTime")) & "'"
					If Len(Request.Form("txtCutDate"))=0 Then
						strSQL = strSQL & ", CutDate = Null"
					Else
						strSQL = strSQL & ", CutDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCutDate")) & "'"
					End If
					 strSQL = strSQL & ", CloseTime = '"& Cstr(Request.Form("txtCloseTime")) & "'"
					If Len(Request.Form("txtCloseDate"))=0 Then
						strSQL = strSQL & ", CloseDate = Null"
					Else
						strSQL = strSQL & ", CloseDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtCloseDate")) & "'"
					End If
					strSQL = strSQL & ", LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", WaitingDays = '"& Cstr(Request.Form("txtWaitingDays")) & "'"
					strSQL = strSQL & ", KidneyType = '"& Cstr(Request.Form("txtKidneyType")) & "'"
					strSQL = strSQL & ", PancreasType = '"& Cstr(Request.Form("txtPancreasType")) & "'"
					strSQL = strSQL & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					strSQL = strSQL & ", OtherOrgan = '"& Cstr(Request.Form("txtOtherOrgan")) & "'"
					If Len(Request.Form("txtAdmitDate"))=0 Then
						strSQL = strSQL & ", AdmitDate = Null"
					Else
						strSQL = strSQL & ", AdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtAdmitDate")) & "'"
					End If
					strSQL = strSQL & ", Transferred = '"& Cstr(Request.Form("txtTransferred")) & "'"
					strSQL = strSQL & ", Hosp90DaysPrior = '"& Cstr(Request.Form("txtHosp90DaysPrior")) & "'"
					If Len(Request.Form("txtOtherAdmitDate"))=0 Then
						strSQL = strSQL & ", OtherAdmitDate = Null"
					Else
						strSQL = strSQL & ", OtherAdmitDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtOtherAdmitDate")) & "'"
					End If

					strSQL = strSQL & ", Surgeon1ID = '" &Cstr(Request.Form("cboSurgeon1ID")) & "'"
					If Request.Form("txtAttendingPresent") = 1 Then
					strSQL = strSQL & ", AttendingPresent = 1 "
					Else
					strSQL = strSQL & ", AttendingPresent = 0 "
					End If

					strSQL = strSQL & ", Surgeon2ID = '" &Cstr(Request.Form("cboSurgeon2ID")) & "'"
					If Request.Form("txtScrubbed1") = 1 Then
					strSQL = strSQL & ", Scrubbed1 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed1 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID2 = '" &Cstr(Request.Form("cboSurgeon2ID2")) & "'"
					If Request.Form("txtScrubbed2") = 1 Then
					strSQL = strSQL & ", Scrubbed2 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed2 = 0 "
					End If
					strSQL = strSQL & ", Surgeon2ID3 = '" &Cstr(Request.Form("cboSurgeon2ID3")) & "'"
					If Request.Form("txtScrubbed3") = 1 Then
					strSQL = strSQL & ", Scrubbed3 = 1 "
					Else
					strSQL = strSQL & ", Scrubbed3 = 0 "
					End If
					strSQL = strSQL & ", ResidentName = '"& Cstr(Request.Form("txtResidentName")) & "'"
					strSQL = strSQL & ", OtherSurgeon = '"& Cstr(Request.Form("txtOtherSurgeon")) & "'"

					If Len(Request.Form("txtcmHeight"))=0 Then
						strSQL = strSQL & ", TxHeight = Null"
					Else
						strSQL = strSQL & ", TxHeight = "& CInt(Request.Form("txtcmHeight"))
					End If

					If Len(Request.Form("txtNumberIsletDonors"))=0 Then
						strSQL = strSQL & ", NumberIsletDonors = Null"
					Else
						strSQL = strSQL & ", NumberIsletDonors = "& CInt(Request.Form("txtNumberIsletDonors"))
					End If

					If Len(Request.Form("txtkgWeight"))=0 Then
						strSQL = strSQL & ", TxWeight = Null"
					Else
						strSQL = strSQL & ", TxWeight = "& CDbl(Request.Form("txtkgWeight"))
					End If


                    strSQL = strSQL & ", FunctionalStatus = '"& Cstr(Request.Form("txtFunctionalStatus")) & "'"
					


					strSQL = strSQL & ", RecipientCat = '"& Cstr(Request.Form("txtRecipientCat")) & "'"
					strSQL = strSQL & ", MalignancyListTx = '"& Cstr(Request.Form("txtMalignancyListTx")) & "'"
					strSQL = strSQL & ", MalignancyType = '"& Cstr(Request.Form("txtMalignancyType")) & "'"
					strSQL = strSQL & ", MalignancySpecify = '"& Cstr(Request.Form("txtMalignancySpecify")) & "'"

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Attending1 = '"&Cstr(Request.Form("cboSurgeon1ID"))&"'"
					strSQL = strSQL & ", Attending2 = '"&Cstr(Request.Form("cboSurgeon2ID"))&"'"
					strSQL = strSQL & ", Residents = '"&Cstr(Request.Form("txtResidentName"))&"'"
					strSQL = strSQL & ", Assistant = '"&Cstr(Request.Form("txtOtherSurgeon"))&"'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("txtTxDate")&"') "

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

					If Len(Request.Form("txtKidneyType"))>0  Then

						Set oRS1 = Server.CreateObject("ADODB.Recordset")
						oRS1.Open "Select * from TxKClinical Where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

						If oRS1.EOF Then

							'Start building the SQL string
							strInsert = "Insert into TxKClinical (TxID"
							strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "

								If Len(Request.Form("cboKDonorID"))>0 Then

								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboKDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute

								strInsert = strInsert & ", KDonorPatientID"
								strValues = strValues &", "&Cstr(Request.Form("cboKDonorID"))&" "


								If not Len(objRS4("cmHeight"))=0 Then
								strInsert = strInsert & ", KHeight"
								strValues = strValues &", "&objRS4("cmHeight")
								End If

								If not Len(objRS4("kgWeight"))=0 Then
								strInsert = strInsert & ", KWeight"
								strValues = strValues &", "&objRS4("kgWeight")
								End If

								If not Len(objRS4("Age"))=0 Then
								strInsert = strInsert & ", KAge"
								strValues = strValues &", "&objRS4("Age")
								End If

								If Len(objRS4("Gender"))>0 Then
								strInsert = strInsert & ", KGender"
								strValues = strValues &", '"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 Then
								strInsert = strInsert & ", KABO"
								strValues = strValues &", '"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 Then
								strInsert = strInsert & ", KRh"
								strValues = strValues &", '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 Then
								strInsert = strInsert & ", KHLAA1"
								strValues = strValues &", '"&Cstr(objRS4("HLAA1"))&"' "
								End If

								If Len(objRS4("HLAA2"))>0 Then
								strInsert = strInsert & ", KHLAA2"
								strValues = strValues &", '"&Cstr(objRS4("HLAA2"))&"' "
								End If

								If Len(objRS4("HLAB1"))>0 Then
								strInsert = strInsert & ", KHLAB1"
								strValues = strValues &", '"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 Then
								strInsert = strInsert & ", KHLAB2"
								strValues = strValues &", '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 Then
								strInsert = strInsert & ", KHLADR1"
								strValues = strValues &", '"&Cstr(objRS4("HLADR1"))&"' "
								End If

								If Len(objRS4("HLADR2"))>0 Then
								strInsert = strInsert & ", KHLADR2"
								strValues = strValues &", '"&Cstr(objRS4("HLADR2"))&"' "
								End If

								If Len(objRS4("HCAb"))>0 Then
								strInsert = strInsert & ", KHCV"
								strValues = strValues &", '"&Cstr(objRS4("HCAb"))&"' "
								End If

								If Len(objRS4("HBcAb"))>0 Then
								strInsert = strInsert & ", KHBcAbV"
								strValues = strValues &", '"&Cstr(objRS4("HBcAb"))&"' "
								End If

								If Len(objRS4("HBsAg"))>0 Then
								strInsert = strInsert & ", KHBsAgV"
								strValues = strValues &", '"&Cstr(objRS4("HBsAg"))&"' "
								End If

								If Len(objRS4("HBsAb"))>0 Then
								strInsert = strInsert & ", KHBsAbV"
								strValues = strValues &", '"&Cstr(objRS4("HBsAb"))&"' "
								End If
								
								If Len(objRS4("PSBCAccount"))>0 Then
								strInsert = strInsert & ", KDonorPSBCAccount"
								strValues = strValues &", '"&Cstr(objRS4("PSBCAccount"))&"' "
								End If


								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing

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

						Else


						'Start building the SQL string to update insurance table
						strSQL = "UPDATE TxKClinical SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
						If Len(Request.Form("cboKDonorID"))=0 Then
							strSQL = strSQL & ", KDonorPatientID = Null"
						Else
							strSQL = strSQL & ", KDonorPatientID = "
							strSQL = strSQL & Cstr(Request.Form("cboKDonorID"))

								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboKDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute
								If Len(objRS4("cmHeight"))>0 and (Len(oRS1("KHeight"))=0 or IsNull(oRS1("KHeight"))) Then
								strSQL = strSQL & ", KHeight ="& objRS4("cmHeight")
								End If

								If Len(objRS4("kgWeight"))>0 and (Len(oRS1("KWeight"))=0 or ISNull(oRS1("KWeight")) ) Then
								strSQL = strSQL & ", KWeight ="& objRS4("kgWeight")
								End If

								If Len(objRS4("Age"))>0 and (Len(oRS1("KAge"))=0 or ISNull(oRS1("KAge")) ) Then
								strSQL = strSQL & ", KAge ="& objRS4("Age")
								End If

								If Len(objRS4("Gender"))>0 and (Len(oRS1("KGender"))=0 or ISNull(oRS1("KGender")) ) Then
								strSQL = strSQL & ",KGender ='"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 and (Len(oRS1("KABO"))=0 or ISNull(oRS1("KABO")) ) Then
								strSQL = strSQL & ", KABO = '"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 and (Len(oRS1("KRh"))=0 or ISNull(oRS1("KRh")) ) Then
								strSQL = strSQL & ", KRh = '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 and (Len(oRS1("KHLAA1"))=0 or ISNull(oRS1("KHLAA1")) ) Then
								strSQL = strSQL & ", KHLAA1 = '"&Cstr(objRS4("HLAA1"))&"' "
								End If

								If Len(objRS4("HLAA2"))>0 and (Len(oRS1("KHLAA2"))=0 or ISNull(oRS1("KHLAA2")) ) Then
								strSQL = strSQL & ", KHLAA2 = '"&Cstr(objRS4("HLAA2"))&"' "
								End If

								If Len(objRS4("HLAB1"))>0 and (Len(oRS1("KHLAB1"))=0 or ISNull(oRS1("KHLAB1")) ) Then
								strSQL = strSQL & ", KHLAB1 ='"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 and (Len(oRS1("KHLAB2"))=0 or ISNull(oRS1("KHLAB2")) ) Then
								strSQL = strSQL & ", KHLAB2= '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 and (Len(oRS1("KHLADR1"))=0 or ISNull(oRS1("KHLADR1")) ) Then
								strSQL = strSQL & ", KHLADR1='"&Cstr(objRS4("HLADR1"))&"' "
								End If

								If Len(objRS4("HLADR2"))>0 and (Len(oRS1("KHLADR2"))=0 or ISNull(oRS1("KHLADR2")) ) Then
								strSQL = strSQL & ", KHLADR2= '"&Cstr(objRS4("HLADR2"))&"' "
								End If


								If Len(objRS4("HCAb"))>0 and (Len(oRS1("KHCV"))=0 or ISNull(oRS1("KHCV")) ) Then
								strSQL = strSQL &", KHCV='"&Cstr(objRS4("HCAb"))&"' "
								End If

								If Len(objRS4("HBcAb"))>0 and (Len(oRS1("KHBcAbV"))=0 or ISNull(oRS1("KHBcAbV")) ) Then
								strSQL = strSQL &", KHBcAbV='"&Cstr(objRS4("HBcAb"))&"' "
								End If

								If Len(objRS4("HBsAg"))>0 and (Len(oRS1("KHBsAgV"))=0 or ISNull(oRS1("KHBsAgV")) ) Then
								strSQL = strSQL &", KHBsAgV='"&Cstr(objRS4("HBsAg"))&"' "
								End If

								If Len(objRS4("HBsAb"))>0 and (Len(oRS1("KHBsAbV"))=0 or ISNull(oRS1("KHBsAbV")) )  Then
								strSQL = strSQL &", KHBsAbV='"&Cstr(objRS4("HBsAb"))&"' "
								End If

								If Len(objRS4("CMVAb"))>0 and (Len(oRS1("KCMV"))=0 or ISNull(oRS1("KCMV")) )  Then
								strSQL = strSQL &", KCMV='"&Cstr(objRS4("CMVAb"))&"' "
								End If

								If Len(objRS4("CMVIgG"))>0 and (Len(oRS1("KCMV"))=0 or ISNull(oRS1("KCMV")) )  Then
								strSQL = strSQL &", KCMV='"&Cstr(objRS4("CMVIgG"))&"' "
								End If

								If Len(objRS4("EBVIgG"))>0 and (Len(oRS1("KEBV"))=0 or ISNull(oRS1("KEBV")) )  Then
								strSQL = strSQL &", KEBV='"&Cstr(objRS4("EBVIgG"))&"' "
								End If

								If Len(objRS4("RPR"))>0 and (Len(oRS1("KRPR"))=0 or ISNull(oRS1("KRPR")) )  Then
								strSQL = strSQL &", KRPR='"&Cstr(objRS4("RPR"))&"' "
								End If

								If Len(objRS4("HIVScreening"))>0 and (Len(oRS1("KHIV"))=0 or ISNull(oRS1("KHIV")) )  Then
								strSQL = strSQL &", KHIV='"&Cstr(objRS4("HIVScreening"))&"' "
								End If
								
								
								If Len(objRS4("PSBCAccount"))>0 and (Len(oRS1("KDonorPSBCAccount"))=0 or ISNull(oRS1("KDonorPSBCAccount")) )  Then
								strSQL = strSQL &", KDonorPSBCAccount='"&Cstr(objRS4("PSBCAccount"))&"' "
								End If

								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing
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

				oRS1.Close
				Set oRS1 = Nothing
				End If



				If 	Len(Request.Form("txtPancreasType"))>0 Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select txID from TxPClinical Where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into TxPClinical (TxID"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "

								If Len(Request.Form("cboPDonorID"))>0 Then

								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboPDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute

								strInsert = strInsert & ", PDonorPatientID"
								strValues = strValues &", "&Cstr(Request.Form("cboPDonorID"))&" "


								If not Len(objRS4("cmHeight"))=0 Then
								strInsert = strInsert & ", PHeight"
								strValues = strValues &", "&objRS4("cmHeight")
								End If

								If not Len(objRS4("kgWeight"))=0 Then
								strInsert = strInsert & ", PWeight"
								strValues = strValues &", "&objRS4("kgWeight")
								End If

								If not Len(objRS4("Age"))=0 Then
								strInsert = strInsert & ", PAge"
								strValues = strValues &", "&objRS4("Age")
								End If

								If not Len(objRS4("Gender"))=0 Then
								strInsert = strInsert & ", PGender"
								strValues = strValues &", '"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 Then
								strInsert = strInsert & ", PABO"
								strValues = strValues &", '"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 Then
								strInsert = strInsert & ", PRh"
								strValues = strValues &", '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 Then
								strInsert = strInsert & ", PHLAA1"
								strValues = strValues &", '"&Cstr(objRS4("HLAA1"))&"' "
								End If

								If Len(objRS4("HLAA2"))>0 Then
								strInsert = strInsert & ", PHLAA2"
								strValues = strValues &", '"&Cstr(objRS4("HLAA2"))&"' "
								End If

								If Len(objRS4("HLAB1"))>0 Then
								strInsert = strInsert & ", PHLAB1"
								strValues = strValues &", '"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 Then
								strInsert = strInsert & ", PHLAB2"
								strValues = strValues &", '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 Then
								strInsert = strInsert & ", PHLADR1"
								strValues = strValues &", '"&Cstr(objRS4("HLADR1"))&"' "
								End If

							If Len(objRS4("HLADR2"))>0 Then
							strInsert = strInsert & ", PHLADR2"
								strValues = strValues &", '"&Cstr(objRS4("HLADR2"))&"' "
								End If


								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing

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

					Else
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE TxPClinical SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
						If Len(Request.Form("cboPDonorID"))=0 Then
							strSQL = strSQL & ", PDonorPatientID = Null"
						Else
							strSQL = strSQL & ", PDonorPatientID = "
							strSQL = strSQL & Cstr(Request.Form("cboPDonorID"))
								Set objCmd4 = Server.CreateObject("ADODB.command")
								Set objParm4 = Server.CreateObject("ADODB.Parameter")
								Set objRS4 = Server.CreateObject("ADODB.recordset")

								Set objCmd4.ActiveConnection = oConn
								objCmd4.CommandText = "qDonorExtractToTx"
								objCmd4.CommandType = adCmdStoredProc

								objParm4.Name = "DonorID"
								objParm4.Type = adInteger
								objParm4.Direction = adParamInput
								objParm4.Value = Request.Form("cboPDonorID")

								objCmd4.Parameters.Append objParm4

								Set objRS4 = objCmd4.Execute

								If not Len(objRS4("cmHeight"))=0 Then
								strSQL = strSQL & ", PHeight ="&objRS4("cmHeight")
								End If

								If not Len(objRS4("kgWeight"))=0 Then
								strSQL = strSQL & ", PWeight="& objRS4("kgWeight")
								End If

								If not Len(objRS4("Age"))=0 Then
								strSQL = strSQL & ", PAge="& objRS4("Age")
								End If

								If not Len(objRS4("Gender"))=0 Then
								strSQL = strSQL & ", PGender='"&Cstr(objRS4("Gender"))&"' "
								End If

								If Len(objRS4("ABO"))>0 Then
								strSQL = strSQL & ", PABO= '"&Cstr(objRS4("ABO"))&"' "
								End If

								If Len(objRS4("Rh"))>0 Then
								strSQL = strSQL & ", PRh= '"&Cstr(objRS4("Rh"))&"' "
								End If

								If Len(objRS4("HLAA1"))>0 Then
								strSQL = strSQL & ", PHLAA1='"&Cstr(objRS4("HLAA1"))&"'"
								End If

								If Len(objRS4("HLAA2"))>0 Then
								strSQL = strSQL & ", PHLAA2= '"&Cstr(objRS4("HLAA2"))&"'"
								End If

								If Len(objRS4("HLAB1"))>0 Then
								strSQL = strSQL & ", PHLAB1= '"&Cstr(objRS4("HLAB1"))&"' "
								End If

								If Len(objRS4("HLAB2"))>0 Then
								strSQL = strSQL & ",PHLAB2= '"&Cstr(objRS4("HLAB2"))&"' "
								End If

								If Len(objRS4("HLADR1"))>0 Then
								strSQL = strSQL & ", PHLADR1= '"&Cstr(objRS4("HLADR1"))&"'"
								End If
								objRS4.Close
								Set objRS4 = Nothing
								Set objParm4 = Nothing
								Set objCmd4 = Nothing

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
					oRS1.Close
					Set oRS1 = Nothing

				End If


				If 	Request.Form("txtPancreasType")="Islet Cells" Then

					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select txID from TxIsletClinical Where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1

						For idonor=1 to Request.Form("txtNumberIsletDonors")

						'Start building the SQL string
						strInsert = "Insert into TxIsletClinical (TxID"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "

						'Add the value if present
						strInsert = strInsert & ", DonorNumber"
						strValues = strValues &", "&idonor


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
					Next
					ElseIf Request.Form("txtNumberIsletDonors")>=2 Then
						adCmdText = 1

						For idonor=2 to Request.Form("txtNumberIsletDonors")

						'Start building the SQL string
						strInsert = "Insert into TxIsletClinical (TxID"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & " "

						'Add the value if present
						strInsert = strInsert & ", DonorNumber"
						strValues = strValues &", "&idonor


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
					Next
					End If
					oRS1.Close
					Set oRS1 = Nothing
				End If

			End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")&""& Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If Request.Form("Action") = "Add Transplant" Then

						adCmdText = 1
						'Start building the SQL string

						strInsert = "Insert into Transplants (PatientID, ReferralID, TxDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.Form("txtRefID")) & ", '"& Cstr(Request.Form("txtTxDate")) & "' "

						'Add the value if present
						If not Len(objRS("cmHeight"))=0 Then
						strInsert = strInsert & ", TxHeight"
						strValues = strValues &", "&objRS("cmHeight")
						End If

						If not Len(objRS("kgWeight"))=0 Then
						strInsert = strInsert & ", TxWeight"
						strValues = strValues &", "& objRS("kgWeight")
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

						'6 months follow-up reminder
						'Add one reminder for 6month follow-up then reminder is added when this one gets deleted in Reminder Screen until post-tx status ends.

						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID, ReminderDate,  ReminderFor, Reminder"
						strValues = "Values (" &Request.QueryString("ID")& _
									",'"&DateAdd("m", 6, CDate(Request.Form("txtTxDate")))&"','" &objRS("CoorFName")&" "&objRS("CoorLName")& "', 'Patient needs 6 months follow-up visit'"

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

					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(TxID) AS maxnum FROM Transplants"
					Set objRS3 = oConn.Execute(strSQL)
					maxnum = objRS3("maxnum").Value


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					If Request.Form("Action") = "Add Transplant" Then
					objParm.Value = maxnum
					Else
					objParm.Value = Request.QueryString("Tx")
					End If

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					objRS3.Close
					Set objRS3 = Nothing
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="logistic.asp?Referral=<%=Request.QueryString ("Referral")&""&Request.Form("txtRefID")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay>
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
							<td ><p><font face="Arial Black">Transplant(s) Perform</font></p></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Date of Transplant: <font color="Red">*</font></td>
							<td><input type=text name=txtTxDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS("TxDate")%>></td>
							<td bgcolor="#dbdbdb">Total waiting days:</td>
							<td><input type=text name=txtWaitingDays maxlength=10 size=10 value=<%=objRS("WaitingDays")%>></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Cut Date:</td>
							<td><input type=text name=txtCutdate  size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("CutDate")%>" ></td>
							<td bgcolor="#dbdbdb">Cut Time:</td>
							<td><input type=text name=txtCutTime  maxlength=10 size=10 value="<%=objRS("CutTime")%>" ></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Close Date:</td>
							<td><input type=text name=txtClosedate  size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("CloseDate")%>" ></td>
							<td bgcolor="#dbdbdb">Close Time:</td>
							<td><input type=text name=txtCloseTime  maxlength=10 size=10 value="<%=objRS("CloseTime")%>" ></td>

						</tr>
						<tr><td width="20%"></td>
							<td width="20%"></td>
							<td width="23%"></td>
							<td width="20%"></td>
							<td width="17%"></td>
						</tr>
						<tr><td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Kidney  <Select name=txtKidneyType>
											<Option value="" <% If objRS("KidneyType")="" Then Response.Write "Selected"%>>
											<Option value="Cadaveric" <% If objRS("KidneyType")="Cadaveric" Then Response.Write "Selected"%>>Cadaveric
											<Option value="Right Cadaveric" <% If objRS("KidneyType")="Right Cadaveric" Then Response.Write "Selected"%>>Right Cadaveric
											<Option value="Left Cadaveric" <% If objRS("KidneyType")="Left Cadaveric" Then Response.Write "Selected"%>>Left Cadaveric
											<Option value="Right&Left Cadaveric" <% If objRS("KidneyType")="Right&Left Cadaveric" Then Response.Write "Selected"%>>Right&Left Cadaveric
											<Option value="Living Related" <% If objRS("KidneyType")="Living Related" Then Response.Write "Selected"%>>Living Related
											<Option value="Left Living Related" <% If objRS("KidneyType")="Left Living Related" Then Response.Write "Selected"%>>Left Living Related
											<Option value="Right Living Related" <% If objRS("KidneyType")="Right Living Related" Then Response.Write "Selected"%>>Right Living Related
											<Option value="Living Unrelated" <% If objRS("KidneyType")="Living Unrelated" Then Response.Write "Selected"%>>Living Unrelated
											<Option value="Left Living Unrelated" <% If objRS("KidneyType")="Left Living Unrelated" Then Response.Write "Selected"%>>Left Living Unrelated
											<Option value="Right Living Unrelated" <% If objRS("KidneyType")="Right Living Unrelated" Then Response.Write "Selected"%>>Right Living Unrelated
											</Select></td>
							<td align="right" bgcolor="#dbdbdb" colspan="2">Lvg Donor Name
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from max_adm.qDonorEligible where PatientID="&Request.QueryString("ID")&" order by LastName , FirstName", oConn, 1, 3%>
					<select name=cboKDonorID>
					<option></option>
					<%
					'Loop through the recordset adding each donor to the combo box
					Do While Not objRS4.EOF
					%>
					<option value="<%=objRS4("DonorPatientID")%>" <% If objRS("KDonorPatientID")=objRS4("DonorPatientID") Then Response.Write "Selected"%>>
					<%=objRS4("LastName")%>, <%=objRS4("FirstName")%></option>
					<%
					objRS4.MoveNext
					Loop
					'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
					%>
					</select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb" colspan="2">Pancreas <Select name=txtPancreasType>
											<Option value="" <% If objRS("PancreasType")="" Then Response.Write "Selected"%>>
											<Option value="Cadaveric" <% If objRS("PancreasType")="Cadaveric" Then Response.Write "Selected"%>>Cadaveric
											<Option value="Living Related" <% If objRS("PancreasType")="Living Related" Then Response.Write "Selected"%>>Living Related
											<Option value="Living Unrelated" <% If objRS("PancreasType")="Living Unrelated" Then Response.Write "Selected"%>>Living Unrelated
											<Option value="Islet Cells" <% If objRS("PancreasType")="Islet Cells" Then Response.Write "Selected"%>>Islet Cells
											</Select>
								#Donors<input type=text name=txtNumberIsletDonors size=1 onBlur="checkNumeric(this,0,100,'','','');" maxlength=3 value=<%=objRS("NumberIsletDonors")%>>
											</td>
							<td align="right" bgcolor="#dbdbdb" colspan="2">Lvg Donor Name
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select* from max_adm.qDonorEligible where PatientID="&Request.QueryString("ID")&" order by LastName , FirstName", oConn, 1, 3%>
							<select name=cboPDonorID>
							<option></option>
							<%
							'Loop through the recordset adding each donor to the combo box
							Do While Not objRS4.EOF
							%>
							<option value="<%=objRS4("DonorPatientID")%>" <% If objRS("PDonorPatientID")=objRS4("DonorPatientID") Then Response.Write "Selected"%>>
							<%=objRS4("LastName")%>, <%=objRS4("FirstName")%></option>
							<%
							objRS4.MoveNext
							Loop
							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb" >Other organs transplanted?
							<input type=radio name=txtOtherTx value="Yes" <% If objRS("OtherTx")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtOtherTx value="No" <% If objRS("OtherTx")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb" align="right" >If Yes, what
							<Select name=txtOtherOrgan>
											<Option <% If objRS("OtherOrgan")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("OtherOrgan")="Liver" Then Response.Write "Selected"%>>Liver
											<Option <% If objRS("OtherOrgan")="Heart" Then Response.Write "Selected"%>>Heart
											<Option <% If objRS("OtherOrgan")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("OtherOrgan")="Small bowel" Then Response.Write "Selected"%>>Small bowel
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Hospital admission date:<font color="Red">*</font>
							<input type=text name=txtAdmitDate size=13 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("AdmitDate")%>></td>
							<td colspan="2"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Was patient hospitalized during the last 90 days prior to tx?</td>
							<td colspan="2"><input type=radio name=txtHosp90DaysPrior value="Yes" <% If objRS("Hosp90DaysPrior")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtHosp90DaysPrior value="No" <% If objRS("Hosp90DaysPrior")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtHosp90DaysPrior value="Unk" <% If objRS("Hosp90DaysPrior")="Unk" Then Response.Write "CHECKED"%>> Unk</td>


						</tr>

						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was patient transferred from another hospital for tx?</td>
							<td ><input type=radio name=txtTransferred value="Yes" <% If objRS("Transferred")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtTransferred value="No" <% If objRS("Transferred")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td colspan="3" align="right" bgcolor="#dbdbdb">If Yes, date of admission to other hospital:</td>
							<td ><input type=text name=txtOtherAdmitDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("OtherAdmitDate")%>></td>

						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td ><p><font face="Arial Black">Surgical Team</font></p></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Attending Surgeon</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon1ID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon1ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2">
							<input type=radio name=txtAttendingPresent value=1 <% If objRS("AttendingPresent") Then Response.Write "CHECKED"%> ID="Radio1"> Present and
							<input type=radio name=txtAttendingPresent value=0 <% If objRS("AttendingPresent")=False Then Response.Write "CHECKED"%> ID="Radio2"> immediately available for this operation including the key and critical portions</td>


						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<td  bgcolor="#dbdbdb">Assistant Surgeons</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed1" value=1 <%if objRS("Scrubbed1") then Response.Write "CHECKED"%> ID="Checkbox2">Assisted due to lack of qualified resident</td>
						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID2 ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID2")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed2" value=1 <%if objRS("Scrubbed2") then Response.Write "CHECKED"%> ID="Checkbox3">Assisted due to lack of qualified resident</td>

						</tr>
						<tr>
							<td ></td>
							<td ></td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name,UPIN,NPI from Attendings where Surgeon = 1 ORDER BY Name", Oconn, 1, 3
								%>
							<td ><select name=cboSurgeon2ID3 ID="Select6">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("UPIN")%>" <% If objRS("Surgeon2ID3")=objRS3("UPIN") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%> (<%=objRS3("NPI")%>)</option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							<td colspan="2"><input type=checkbox name="txtScrubbed3" value=1 <%if objRS("Scrubbed3") then Response.Write "CHECKED"%> ID="Checkbox4">Assisted due to lack of qualified resident</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Resident Name</td>
							<td width="20%"><input type=text name="txtResidentName" maxlength=50 size=15 value="<%=objRS("ResidentName")%>" ID="Text1"></td>
							<td width="20%" bgcolor="#dbdbdb">Other Name</td>
							<td width="20%"><input type=text name="txtOtherSurgeon" maxlength=50 size=15 value="<%=objRS("OtherSurgeon")%>" ID="Text2"></td>
						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><p><font face="Arial Black">Recipient Info</font></p></td>
							<td colspan="4" bgcolor="#dbdbdb"><font color="Purple"><font color="Purple">Recipient Category:
							<Select name=txtRecipientCat>
											<Option <% If objRS("RecipientCat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RecipientCat")="Kidney Transplant Alone" Then Response.Write "Selected"%>>Kidney Transplant Alone
											<Option <% If objRS("RecipientCat")="Pancreas Transplant Alone" Then Response.Write "Selected"%>>Pancreas Transplant Alone
											<Option <% If objRS("RecipientCat")="Simultaneous Kidney Pancreas" Then Response.Write "Selected"%>>Simultaneous Kidney Pancreas
											<Option <% If objRS("RecipientCat")="Simultaneous Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Kidney Liver
											<Option <% If objRS("RecipientCat")="Sequential Kidneys" Then Response.Write "Selected"%>>Sequential Kidneys
											<Option <% If objRS("RecipientCat")="Simultaneous Kidney Islet" Then Response.Write "Selected"%>>Simultaneous Kidney Islet
											<Option <% If objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Islet Kidney Liver
											<Option <% If objRS("RecipientCat")="Islet Transplant Alone" Then Response.Write "Selected"%>>Islet Transplant Alone
											<Option <% If objRS("RecipientCat")="Simultaneous Pancreas Liver" Then Response.Write "Selected"%>>Simultaneous Pancreas Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Intestine Liver Pancreas" Then Response.Write "Selected"%>>Simultaneous Intestine Liver Pancreas
											<Option <% If objRS("RecipientCat")="Simultaneous Islet Liver" Then Response.Write "Selected"%>>Simultaneous Islet Liver
											<Option <% If objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "Selected"%>>Simultaneous Pancreas Kidney Liver
											<Option <% If objRS("RecipientCat")="Pancreas After Kidney" Then Response.Write "Selected"%>>Pancreas After Kidney
											<Option <% If objRS("RecipientCat")="Islet After Kidney" Then Response.Write "Selected"%>>Islet After Kidney
											<Option <% If objRS("RecipientCat")="Islet After Kidney Pancreas" Then Response.Write "Selected"%>>Islet After Kidney Pancreas
											<Option <% If objRS("RecipientCat")="Islet After Liver" Then Response.Write "Selected"%>>Islet After Liver
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="20%"></td>
							<td width="16%" bgcolor="#dbdbdb"><font color="Purple">Height:</td>
							<td width="29%"><input type=text name=txtcmHeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%=objRS("TxHeight")%>>cm.</td>
							<td bgcolor="#dbdbdb" width="18%"><font color="Purple">Weight:</td>
							<td width="17%"><input type=text name=txtkgWeight size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value=<%If Len(objRS("TxWeight"))>0 Then Response.Write Round(objRS("TxWeight"),1)%>>kg.</td>










						</tr>

					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="20%"><p><font face="Arial Black">Risk Factors</font></p></td>
							<td width="25%" bgcolor="#dbdbdb"><font color="Purple">Malignancy between listing and tx</td>
							<td width="55%"><input type=radio name=txtMalignancyListTx value="Yes" <% If objRS("MalignancyListTx")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancyListTx value="No" <% If objRS("MalignancyListTx")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancyListTx value="Unk" <% If objRS("MalignancyListTx")="Unk" Then Response.Write "CHECKED"%>> Unk
							<font color="Purple">If Yes, type: </font><Select name=txtMalignancyType>
											<Option <% If objRS("MalignancyType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("MalignancyType")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("MalignancyType")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("MalignancyType")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("MalignancyType")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("MalignancyType")="Other, specify" Then Response.Write "Selected"%>>Other, specify
											</Select>
							<font color="Purple">Specify:<input type=text name="txtMalignancySpecify" size=15 value="<%=objRS("MalignancySpecify")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb"><font color="Purple">Functional Status at time of tx
							<Select name=txtFunctionalStatus >
											<Option <% If objRS("FunctionalStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionalStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionalStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>

					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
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
' * Step3: Display the operation data of a selected Donor from scroll bar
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
