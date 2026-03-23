<%Option Explicit%>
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
					Dim objParm3
					Dim oRS1
					Dim adCmdText
					Dim myMail
					Dim NurseEmail
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim maxnum2
					Dim maxnum
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrpound(str)
					newstrpound = Replace(Replace(str, "#", "''"), CHR(34), "&pound;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS

					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' *  Display the Screening data of a selected Donor from W/U status screen
' *******************************************************************************************************
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1


					'Start building the SQL string to update PatientDemo table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string

					strSQL = strSQL & "PatientStatus = '"& Cstr(Request.Form("txtPatientStatus"))&"'"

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


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", DonorAgree = '"
					If Request.Form("txtDonorAgreeDirected")=1 Then
					strSQL = strSQL & "Directed "
					End If
					If Request.Form("txtDonorAgreeSCH")=1 Then
					strSQL = strSQL & "SCH "
					End If
					If Request.Form("txtDonorAgreeDE")=1 Then
					strSQL = strSQL & "DE "
					End If
					If Request.Form("txtDonorAgreeNKR")=1 Then
					strSQL = strSQL & "NKR "
					End If
					If Request.Form("txtDonorAgreeNonDirected")=1 Then
					strSQL = strSQL & "Non-directed "
					End If
					If Request.Form("txtDonorAgreeLocalLab")=1 Then
					strSQL = strSQL & "Local lab "
					End If
					If Request.Form("txtDonorAgreeOutsideLab")=1 Then
					strSQL = strSQL & "Outside lab "
					End If
					If Request.Form("txtDonorAgreeOutsideEval")=1 Then
					strSQL = strSQL & "Outside eval "
					End If
					If Request.Form("txtDonorAgreeIntSwap")=1 Then
					strSQL = strSQL & "Internal swap "
					End If
					strSQL = strSQL & "'"

					'If Len(Request.Form("txtTransferred"))=0 Then
						'strSQL = strSQL & ", Transferred = Null"
					'Else
						'strSQL = strSQL & ", Transferred = '"
						'strSQL = strSQL & Cstr(Request.Form("txtTransferred")) & "'"
					'End If
					'strSQL = strSQL & ", TransferList = '" &Cstr(Request.Form("txtTransferList")) & "'"
					'strSQL = strSQL & ", TransferReason = '" &Cstr(newstr(Request.Form("txtTransferReason"))) & "'"
					If Len(Request.Form("txtReferralDate"))>0 Then
						strSQL = strSQL & ", ReferralDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtReferralDate")) & "'"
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


					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupDonor Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupDonor ( ReferralID) Values ( " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					oRS1.Close
					Set oRS1 = Nothing



					'Add to Regulations screen when Surgery appointment date entered
					If Len(Request.Form("txtSurgeonAppointDate"))>0 Then

					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Surgeon talk','" & Cstr(Request.Form("txtSurgeonAppointDate"))&"', 'Transplant Surgeon'  "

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
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "


					If Len(Request.Form("txtMDReviewDate"))=0 Then
						strSQL = strSQL & ", MDReviewDate = Null"
						strSQL = strSQL & ", MDReviewNA = 0 "
					Else
					strSQL = strSQL & ", MDReviewDate = '"& Cstr(Request.Form("txtMDReviewDate")) & "'"
					strSQL = strSQL & ", MDReviewNA = 1 "
					End If

					If Len(Request.Form("txtDonorAppointDate"))=0 Then
						strSQL = strSQL & ", DonorAppointDate = Null"
					Else
						strSQL = strSQL & ", DonorAppointDate = '"& Cstr(Request.Form("txtDonorAppointDate")) & "'"
					End If

					If Len(Request.Form("txtRoiReceivedDate"))=0 Then
						strSQL = strSQL & ", RoiReceivedDate = Null"
					Else
						strSQL = strSQL & ", RoiReceivedDate = '"& Cstr(Request.Form("txtRoiReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtRoiReceivedOnHold"))=0 Then
						strSQL = strSQL & ", RoiReceivedOnHold = Null"
					Else
					    strSQL = strSQL & ", RoiReceivedOnHold = '"& Cstr(Request.Form("txtRoiReceivedOnHold")) & "'"
					End If
					If Len(Request.Form("txtRoiReceivedReactive"))=0 Then
						strSQL = strSQL & ", RoiReceivedReactive = Null"
					Else
					    strSQL = strSQL & ", RoiReceivedReactive = '"& Cstr(Request.Form("txtRoiReceivedReactive")) & "'"
					End If

					If Len(Request.Form("txtRecReceivedDate"))=0 Then
						strSQL = strSQL & ", RecReceivedDate = Null"
					Else
						strSQL = strSQL & ", RecReceivedDate = '"& Cstr(Request.Form("txtRecReceivedDate")) & "'"
					End If
					If Len(Request.Form("txtRecReceivedOnHold"))=0 Then
						strSQL = strSQL & ", RecReceivedOnHold = Null"
					Else
					    strSQL = strSQL & ", RecReceivedOnHold = '"& Cstr(Request.Form("txtRecReceivedOnHold")) & "'"
					End If
					If Len(Request.Form("txtRecReceivedReactive"))=0 Then
						strSQL = strSQL & ", RecReceivedReactive = Null"
					Else
					    strSQL = strSQL & ", RecReceivedReactive = '"& Cstr(Request.Form("txtRecReceivedReactive")) & "'"
					End If

					If Len(Request.Form("txtCommitteeDate"))=0 Then
						strSQL = strSQL & ", CommitteeDate = Null"
						strSQL = strSQL & ", CommitteeNA = 0"
					Else
						strSQL = strSQL & ", CommitteeDate = '"& Cstr(Request.Form("txtCommitteeDate")) & "'"
						strSQL = strSQL & ", CommitteeNA = 1"
					End If

					If Len(Request.Form("txtNewReferralOnHold"))=0 Then
						strSQL = strSQL & ", NewReferralOnHold = Null"
					Else
					    strSQL = strSQL & ", NewReferralOnHold = '"& Cstr(Request.Form("txtNewReferralOnHold")) & "'"
					End If
					If Len(Request.Form("txtNewReferralReactive"))=0 Then
						strSQL = strSQL & ", NewReferralReactive = Null"
					Else
					    strSQL = strSQL & ", NewReferralReactive = '"& Cstr(Request.Form("txtNewReferralReactive")) & "'"
					End If

					If Len(Request.Form("txtIDAScreenDate"))=0 Then
						strSQL = strSQL & ", IDAScreenDate = Null"
					Else
					    strSQL = strSQL & ", IDAScreenDate = '"& Cstr(Request.Form("txtIDAScreenDate")) & "'"
					End If
					If Len(Request.Form("txtIDAScreenOnHold"))=0 Then
						strSQL = strSQL & ", IDAScreenOnHold = Null"
					Else
					    strSQL = strSQL & ", IDAScreenOnHold = '"& Cstr(Request.Form("txtIDAScreenOnHold")) & "'"
					End If
					If Len(Request.Form("txtIDAScreenReactive"))=0 Then
						strSQL = strSQL & ", IDAScreenReactive = Null"
					Else
					    strSQL = strSQL & ", IDAScreenReactive = '"& Cstr(Request.Form("txtIDAScreenReactive")) & "'"
					End If

					If Len(Request.Form("txtIntakeOnHold"))=0 Then
						strSQL = strSQL & ", IntakeOnHold = Null"
					Else
					    strSQL = strSQL & ", IntakeOnHold = '"& Cstr(Request.Form("txtIntakeOnHold")) & "'"
					End If
					If Len(Request.Form("txtIntakeReactive"))=0 Then
						strSQL = strSQL & ", IntakeReactive = Null"
					Else
					    strSQL = strSQL & ", IntakeReactive = '"& Cstr(Request.Form("txtIntakeReactive")) & "'"
					End If

					If Len(Request.Form("txtStartWorkupDate"))=0 Then
						strSQL = strSQL & ", StartWorkupDate = Null"
					Else
					    strSQL = strSQL & ", StartWorkupDate = '"& Cstr(Request.Form("txtStartWorkupDate")) & "'"
					End If
					If Len(Request.Form("txtWorkupOnHold"))=0 Then
						strSQL = strSQL & ", WorkupOnHold = Null"
					Else
					    strSQL = strSQL & ", WorkupOnHold = '"& Cstr(Request.Form("txtWorkupOnHold")) & "'"
					End If
					If Len(Request.Form("txtWorkupReactive"))=0 Then
						strSQL = strSQL & ", WorkupReactive = Null"
					Else
					    strSQL = strSQL & ", WorkupReactive = '"& Cstr(Request.Form("txtWorkupReactive")) & "'"
					End If

					If Len(Request.Form("txtMedEvalOnHold"))=0 Then
						strSQL = strSQL & ", MedEvalOnHold = Null"
					Else
					    strSQL = strSQL & ", MedEvalOnHold = '"& Cstr(Request.Form("txtMedEvalOnHold")) & "'"
					End If

					If Len(Request.Form("txtMedEvalReactive"))=0 Then
						strSQL = strSQL & ", MedEvalReactive = Null"
					Else
					    strSQL = strSQL & ", MedEvalReactive = '"& Cstr(Request.Form("txtMedEvalReactive")) & "'"
					End If

					If Len(Request.Form("txtSelectionOnHold"))=0 Then
						strSQL = strSQL & ", SelectionOnHold = Null"
					Else
					    strSQL = strSQL & ", SelectionOnHold = '"& Cstr(Request.Form("txtSelectionOnHold")) & "'"
					End If
					If Len(Request.Form("txtSelectionReactive"))=0 Then
						strSQL = strSQL & ", SelectionReactive = Null"
					Else
					    strSQL = strSQL & ", SelectionReactive = '"& Cstr(Request.Form("txtSelectionReactive")) & "'"
					End If

					If Len(Request.Form("txtPreOpDate"))=0 Then
						strSQL = strSQL & ", PreOpDate = Null"
					Else
						strSQL = strSQL & ", PreOpDate = '"& Cstr(Request.Form("txtPreOpDate")) & "'"
					End If
					If Len(Request.Form("txtPreOpOnHold"))=0 Then
						strSQL = strSQL & ", PreOpOnHold = Null"
					Else
					    strSQL = strSQL & ", PreOpOnHold = '"& Cstr(Request.Form("txtPreOpOnHold")) & "'"
					End If
					If Len(Request.Form("txtPreOpReactive"))=0 Then
						strSQL = strSQL & ", PreOpReactive = Null"
					Else
					    strSQL = strSQL & ", PreOpReactive = '"& Cstr(Request.Form("txtPreOpReactive")) & "'"
					End If

					If Len(Request.Form("txtDonatedOnHold"))=0 Then
						strSQL = strSQL & ", DonatedOnHold = Null"
					Else
					    strSQL = strSQL & ", DonatedOnHold = '"& Cstr(Request.Form("txtDonatedOnHold")) & "'"
					End If
					If Len(Request.Form("txtDonatedReactive"))=0 Then
						strSQL = strSQL & ", DonatedReactive = Null"
					Else
					    strSQL = strSQL & ", DonatedReactive = '"& Cstr(Request.Form("txtDonatedReactive")) & "'"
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

					If Len(Request.Form("txtOpDate"))>0 Then
                    Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from KDonorProc Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into KDonorProc ( PatientID, OpDate) Values ( " &CStr(Request.QueryString("ID")) & ", '"&Request.Form("txtOpDate")&"')"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If
					oRS1.Close
					Set oRS1 = Nothing
					End if

					If Len(Request.Form("txtLOpDate"))>0 Then
                    Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PatientID from LDonorProc Where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into LDonorProc ( PatientID, OpDate) Values ( " &CStr(Request.QueryString("ID")) & ", '"&Request.Form("txtLOpDate")&"')"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					oRS1.Close
					Set oRS1 = Nothing
					End If
				End If





                    Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS1 = objCmd3.Execute


					'If email to NC is selected
                         If Request.Form("btnSubmit") = "Email NC Regarding Status Change" then
                             If Len(Request.Form("EmailAddress")) > 0 then
							    Set myMail=CreateObject("CDO.Message")
							    myMail.Subject="You have a message in MAX"
							    myMail.From=userRS("UserLogin")&"@uw.edu"
							    myMail.Cc=userRS("UserLogin")&"@uw.edu"

							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							    'Name or IP of Remote SMTP Server
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							    'Server port (typically 25)
							    myMail.Configuration.Fields.Item _
							    ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
							    myMail.Configuration.Fields.Update
							    myMail.HTMLBody=" Donor "&newstr(objRS1("Lastname"))&", "&objRS1("Firstname")&" U"&objRS1("HospitalNum")&" changed status to "&Request.Form("txtPatientStatus")&", update recipient "&Request.Form("RecipientName")
							     myMail.To = Request.Form("EmailAddress")

							    myMail.Send
							    set myMail=nothing
			                End If
			                End If



		If objRS1("Organ")="Kidney" Then

					Set objRS = Server.CreateObject("ADODB.recordset")
                    objRS.Open "Select * from max_adm.qLKDFLow Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                    %>
                    	<tr>

				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table4">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
	                </table>
					<hr>



					<font face="Arial Black">Living Kidney Donor Patient Flow</font>


					<Table border=0 cellpadding="0" cellspacing="1" width="100%" >
						<tr><form action="donorFlow.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString ("ID")%>"  method=post name=frmDisplay ID="Form3">
					<input type=hidden name=Action value=Update>
					<td width="40%"></td>
						<td bgcolor="#dbdbdb" width="25%">Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							</td>

						</tr>
					<tr></tr>
					<tr>

					<td></td>
						<td bgcolor="#dbdbdb" width="25%">Donor Type:</td>

							<td >
							<input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Directed
							<br /><input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH
							<br /><input type=checkbox name="txtDonorAgreeDE" value=1 <% If InStr(objRS("DonorAgree"),"DE") Then Response.Write "CHECKED"%>>DE
							<br /><input type=checkbox name="txtDonorAgreeNKR" value=1 <% If InStr(objRS("DonorAgree"),"NKR") Then Response.Write "CHECKED"%>>NKR
							<br /><input type=checkbox name="txtDonorAgreeNondirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Non-directed
							<br /><input type=checkbox name="txtDonorAgreeLocalLab" value=1 <% If InStr(objRS("DonorAgree"),"Local lab") Then Response.Write "CHECKED"%>>Local lab (King County)
							<br /><input type=checkbox name="txtDonorAgreeOutsideLab" value=1 <% If InStr(objRS("DonorAgree"),"Outside lab") Then Response.Write "CHECKED"%>>Outside lab
							<br /><input type=checkbox name="txtDonorAgreeOutsideEval" value=1 <% If InStr(objRS("DonorAgree"),"Outside eval") Then Response.Write "CHECKED"%>>Outside eval
							<br /><input type=checkbox name="txtDonorAgreeIntSwap" value=1 <% If InStr(objRS("DonorAgree"),"Internal swap") Then Response.Write "CHECKED"%>>Internal swap
							</td>

						</tr>
						<tr></tr>
					</Table>
					<Table border=1 cellpadding="0" cellspacing="10" width="100%" ID="Table1">
						<tr><td align="center" width="30%"><font face="Arial Black">Phase</font></td>
						    <td width="30%"><font face="Arial Black">Step Description</font></td>
							<td width="10%"><font face="Arial Black">#Days spent in phase</font></td>
							<td width="10%"><font face="Arial Black">Date</font></td>
							<td width="10%"><font face="Arial Black">On-hold start date</font></td>
							<td width="10%"><font face="Arial Black">Reactivated date</font></td>
						</tr>
					    <tr><td bgcolor="#dbdbdb" align="center"><font size=+1>New Referral</td>
							<td bgcolor="#dbdbdb">Date referral comes in:</td>
							<td align="center"><%if Len(objRS("LOTNewReferral"))>0 then
							                        response.write objRS("LOTNewReferral")
							                     elseif len(objRS("RoiReceivedDate"))>0 then
							                         response.write objRS("LOTNewReferralRoiReceived")
							                     elseif len(objRS("RecReceivedDate"))>0 then
							                         response.write objRS("LOTNewReferralRecReceived")
							                     elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTNewReferralIntake")
							                     elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTNewReferralWorkup")
							                     elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTNewReferralMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTNewReferralSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTNewReferralPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTNewReferralDonated")
							                     else
							                         response.write objRS("LOTCurrentNewReferral")
							                     End If
							                    %>
							 </td>
							<td><input type=text name=txtReferralDate size=10 onBlur="validate_date(this,'Referral Date')" maxlength=10 value=<%=objRS("ReferralDate")%> ></td>
							<td><input type=text name=txtNewReferralOnHold size=10 onBlur="validate_date(this,'New Referral On Hold Date')" maxlength=10 value=<%=objRS("NewReferralOnHold")%> ></td>
							<td><input type=text name=txtNewReferralReactive size=10 onBlur="validate_date(this,'New Referral Reactive Date')" maxlength=10 value=<%=objRS("NewReferralReactive")%> ></td>
						</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>IDA Screening Completed</td>
						    <td bgcolor="#dbdbdb">IDA completes initial screening:</td>
							<td align="center"><%if len(objRS("LOTIDAScreen"))>0 then
						                            response.write objRS("LOTIDAScreen")
						                         elseif len(objRS("RecReceivedDate"))>0 then
							                         response.write objRS("LOTIDAScreenRecReceived")
						                         elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTIDAScreenIntake")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTIDAScreenWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTIDAScreenMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTIDAScreenSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTIDAScreenPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTIDAScreenDonated")
							                     else
							                         response.write objRS("LOTCurrentIDAScreen")
							                     end If %>
						    </td>
						    <%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				    	objRS2.Open "Select DateScreening from DonorClinical where ReferralID = " & Request.QueryString("Referral")&" ", oConn, 1, 3
                         %>
							<td><input type=text name=txtIDAScreenDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%if not objRS2.EOF then response.write objRS2("DateScreening") else response.write objRS("IDAScreenDate")%> ></td>
							<td><input type=text name=txtIDAScreenOnHold size=10 onBlur="validate_date(this,'IDAScreen On Hold Date')" maxlength=10 value=<%=objRS("IDAScreenOnHold")%> ></td>
							<td><input type=text name=txtIDAScreenReactive size=10 onBlur="validate_date(this,'IDAScreen Reactive Date')" maxlength=10 value=<%=objRS("IDAScreenReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>ROI Received</td>
							<td bgcolor="#dbdbdb">ROI received and records requested:</td>
							<td align="center"><%if len(objRS("LOTRoiReceived"))>0 then
						                            response.write objRS("LOTRoiReceived")
						                         elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTRoiReceivedIntake")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTRoiReceivedWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTRoiReceivedMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTRoiReceivedSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTRoiReceivedPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTRoiReceivedDonated")
							                     else
							                         response.write objRS("LOTCurrentRoiReceived")
							                     end If %>
						    </td>
						    <%objRS2.Close
					Set objRS2 = Nothing %>
							<td><input type=text name=txtRoiReceivedDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("RoiReceivedDate")%> ></td>
							<td><input type=text name=txtRoiReceivedOnHold size=10 onBlur="validate_date(this,'RoiReceived On Hold Date')" maxlength=10 value=<%=objRS("RoiReceivedOnHold")%> ></td>
							<td><input type=text name=txtRoiReceivedReactive size=10 onBlur="validate_date(this,'RoiReceived Reactive Date')" maxlength=10 value=<%=objRS("RoiReceivedReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Records Received</td>
							<td bgcolor="#dbdbdb">Medical records received:</td>
							<td align="center"><%if len(objRS("LOTRecReceived"))>0 then
						                            response.write objRS("LOTRecReceived")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTRecReceivedWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTRecReceivedMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTRecReceivedSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTRecReceivedPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTRecReceivedDonated")
							                     else
							                         response.write objRS("LOTCurrentRecReceived")
							                     end If %>
						    </td>
							<td><input type=text name=txtRecReceivedDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("RecReceivedDate")%> ></td>
							<td><input type=text name=txtRecReceivedOnHold size=10 onBlur="validate_date(this,'RecReceived On Hold Date')" maxlength=10 value=<%=objRS("RecReceivedOnHold")%> ></td>
							<td><input type=text name=txtRecReceivedReactive size=10 onBlur="validate_date(this,'RecReceived Reactive Date')" maxlength=10 value=<%=objRS("RecReceivedReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Records Reviewed</td>
						    <td bgcolor="#dbdbdb">Records reviewed by RN, MD & SW (if needed) & cleared or denied:</td>
							<td align="center"><%if len(objRS("LOTIntake"))>0 then
						                            response.write objRS("LOTIntake")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTIntakeMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTIntakeSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTIntakePreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTIntakeDonated")
							                     else
							                         response.write objRS("LOTCurrentIntake")
							                     end If %>
						    </td>
							<td><input type=text name=txtMDReviewDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("MDReviewDate")%> ></td>
							<td><input type=text name=txtIntakeOnHold size=10 onBlur="validate_date(this,'On Hold Date')" maxlength=10 value=<%=objRS("IntakeOnHold")%> ></td>
							<td><input type=text name=txtIntakeReactive size=10 onBlur="validate_date(this,'Reactive Date')" maxlength=10 value=<%=objRS("IntakeReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Work-up</td>
						    <td bgcolor="#dbdbdb">1st attempt at Patient Scheduling:</td>
							<td align="center"><%
						                        if len(objRS("LOTWorkup"))>0 then
						                            response.write objRS("LOTWorkup")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTWorkupSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTWorkupPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTWorkupDonated")
							                     else
							                         response.write objRS("LOTCurrentWorkup")
							                     end If
						                         %>
						    </td>
							<td><input type=text name=txtStartWorkupDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("StartWorkupDate")%> ></td>
							<td><input type=text name=txtWorkupOnHold size=10 onBlur="validate_date(this,'Workup On Hold Date')" maxlength=10 value=<%=objRS("WorkupOnHold")%> ></td>
							<td><input type=text name=txtWorkupReactive size=10 onBlur="validate_date(this,'Workup Reactive Date')" maxlength=10 value=<%=objRS("WorkupReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Evaluation</td>
						    <td bgcolor="#dbdbdb">Date of 1st clinic visit:</td>
							<td align="center"><%if len(objRS("LOTMedEval"))>0 then
						                            response.write objRS("LOTMedEval")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTMedEvalPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTMedEvalDonated")
							                     else
							                         response.write objRS("LOTCurrentMedEval")
							                     end If
						                         %>
						    </td>
						    <td><input type=text name=txtDonorAppointDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DonorAppointDate")%>></td>
							<td><input type=text name=txtMedEvalOnHold size=10 onBlur="validate_date(this,'Med Eval On Hold Date')" maxlength=10 value=<%=objRS("MedEvalOnHold")%> ></td>
							<td><input type=text name=txtMedEvalReactive size=10 onBlur="validate_date(this,'Med Eval Reactive Date')" maxlength=10 value=<%=objRS("MedEvalReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Selection</td>
							<td bgcolor="#dbdbdb">Review of patient at conference and cleared or denied:</td>
							<td align="center"><%if len(objRS("LOTSelection"))>0 then
							                        response.write objRS("LOTSelection")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTSelectionDonated")
							                     else
							                         response.write objRS("LOTCurrentSelection")
							                     end If
							                    %>
							</td>
							<td><input type=text name=txtCommitteeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("CommitteeDate")%> ></td>
							<td><input type=text name=txtSelectionOnHold size=10 onBlur="validate_date(this,'Selection On Hold Date')" maxlength=10 value=<%=objRS("SelectionOnHold")%> ></td>
							<td><input type=text name=txtSelectionReactive size=10 onBlur="validate_date(this,'Selection Reactive Date')" maxlength=10 value=<%=objRS("SelectionReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Pre-op</td>
							<td bgcolor="#dbdbdb">1st attempt at Patient Scheduling:</td>
							<td align="center"><%if Len(objRS("LOTPreOp"))>0 then
							                         response.write objRS("LOTPreOp")
							                     else
							                         response.write objRS("LOTCurrentPreOp")
							                     end If
							                    %>
							</td>
							<td><input type=text name=txtPreOpDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("PreOpDate")%>></td>
							<td><input type=text name=txtPreOpOnHold size=10 onBlur="validate_date(this,'Pre Op On Hold Date')" maxlength=10 value=<%=objRS("PreOpOnHold")%> ></td>
							<td><input type=text name=txtPreOpReactive size=10 onBlur="validate_date(this,'Pre Op Reactive Date')" maxlength=10 value=<%=objRS("PreOpReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Donated</td>
							<td bgcolor="#dbdbdb">Date of nephrectomy:</td>
							<td align="center"><%=objRS("LOTDonated") %>
							</td>
							<td><input type=text name=txtOpDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("OpDate")%> ></td>
							<td><input type=text name=txtDonatedOnHold size=10 onBlur="validate_date(this,'Donated On Hold Date')" maxlength=10 value=<%=objRS("DonatedOnHold")%> ></td>
							<td><input type=text name=txtDonatedReactive size=10 onBlur="validate_date(this,'Donated Reactive Date')" maxlength=10 value=<%=objRS("DonatedReactive")%> ></td>
							</tr>
						<tr><td></td>
							<td align="center"><b><i>Total Days</i></b></td>
							<td align="center"><%=objRS("LOTTotal") %></td>
							<td></td>
							<td></td>
							<td></td>
							</tr>
					</Table>
					<!--Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr></tr>
						<tr><td><font face="Arial Black">Not Eligible</font></td>
							<td bgcolor="#dbdbdb">Date:</td>
							<td><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></td>
							<td  bgcolor="#dbdbdb">Reason:</td>
							<td ><Select name=txtTransferList>
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="ABO incompatibility" Then Response.Write "Selected"%>>ABO incompatibility
											<Option <% If objRS("TransferList")="Age" Then Response.Write "Selected"%>>Age
											<Option <% If objRS("TransferList")="Abnormal labs" Then Response.Write "Selected"%>>Abnormal labs
											<Option <% If objRS("TransferList")="Positive crossmatch" Then Response.Write "Selected"%>>Positive crossmatch
											<Option <% If objRS("TransferList")="Obesity" Then Response.Write "Selected"%>>Obesity
											<Option <% If objRS("TransferList")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS("TransferList")="Pre-diabetes" Then Response.Write "Selected"%>>Pre-diabetes
											<Option <% If objRS("TransferList")="Proteinuria" Then Response.Write "Selected"%>>Proteinuria
											<Option <% If objRS("TransferList")="Hematuria" Then Response.Write "Selected"%>>Hematuria
											<Option <% If objRS("TransferList")="Medically ruled out" Then Response.Write "Selected"%>>Medically ruled out
											<Option <% If objRS("TransferList")="Financial" Then Response.Write "Selected"%>>Financial
											<Option <% If objRS("TransferList")="Psychosocial" Then Response.Write "Selected"%>>Psychosocial
											<Option <% If objRS("TransferList")="Smoking" Then Response.Write "Selected"%>>Smoking
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Recipient had CAD tx" Then Response.Write "Selected"%>>Recipient had CAD tx
											<Option <% If objRS("TransferList")="Recipient had another LD tx" Then Response.Write "Selected"%>>Recipient had another LD tx
											<Option <% If objRS("TransferList")="Recipient denied" Then Response.Write "Selected"%>>Recipient denied
											<Option <% If objRS("TransferList")="Recipient withdrew" Then Response.Write "Selected"%>>Recipient withdrew
											<Option <% If objRS("TransferList")="Transferred to another medical center" Then Response.Write "Selected"%>>Transferred to another medical center
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select> </td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Other reason:</td>
							<TD colspan="3"><textarea rows=2 cols=50 name=txtTransferReason><%=objRS("TransferReason")%></textarea> </TD>
						</tr>
					</table-->
					<p/>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit3">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">

								<%
								Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				    	objRS2.Open "Select PatientDemographic.PatientID, Lastname, Firstname, HospitalNum from LivingDonors  INNER JOIN dbo.PatientDemographic ON dbo.LivingDonors.PatientID = dbo.PatientDemographic.PatientID where DonorPatientID = " & Request.QueryString("ID")&" ", oConn, 1, 3

                        If not objRS2.EOF then

                           Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Email from qNurseEmail where PatientID ="&objRS2("PatientID")&" and Status<>'Inactive' Order by ReferralDate DESC", Oconn, 1, 3
                                 NurseEmail=""
                                If not objRS4.EOF then
                                NurseEmail=objRS4("Email")
                                end if
                                If objRS4.RecordCount>=2 then
                                objRS4.MoveNext
                                Do while not objRS4.EOF

                                    NurseEmail=NurseEmail&"; "&objRS4("Email")

                                objRS4.MoveNext
						        Loop
                                End If

                            objRS4.Close
							Set objRS4 = Nothing

							%>

						<input type="hidden" name="EmailAddress" value="<%if Len(NurseEmail)>0 then response.write NurseEmail%>">
                        <input type="hidden" name="RecipientName" value="<%=objRS2("Lastname")&", "&objRS2("Firstname")&"  "&objRS2("HospitalNum")%>">
                        <%If Request.Form("btnSubmit") = "Email NC Regarding Status Change"  then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif  len(NurseEmail)>0 then %>
							<input type=submit name=btnSubmit value="Email NC Regarding Status Change">
							<%End if
						End If
						objRS2.Close
						Set objRS2 = Nothing

						%>



								<%End If%>
								</td>
						</tr>
					</table>
                    </form>



                   <% Elseif objRS1("Organ")="Liver" then
                    Set objRS = Server.CreateObject("ADODB.recordset")
                    objRS.Open "Select * from max_adm.qLLDFLow Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
                   %>

                   	<tr>

				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table2">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
	                </table>
					<hr>



					<font face="Arial Black">Living Liver Donor Patient Flow</font>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr><form action="donorFlow.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString ("ID")%>"  method=post name=frmDisplay ID="Form1">
					<input type=hidden name=Action value=Update>
					<td width="40%"></td>
						<td bgcolor="#dbdbdb" width="25%">Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							</td>

						</tr>
					<tr></tr>
					<tr>

					<td></td>
						<td bgcolor="#dbdbdb" width="25%">Donor Type:</td>

							<td >
							<input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Directed
							<br /><input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH
							<br /><input type=checkbox name="txtDonorAgreeLocalLab" value=1 <% If InStr(objRS("DonorAgree"),"Local lab") Then Response.Write "CHECKED"%>>Local lab (King County)
							<br /><input type=checkbox name="txtDonorAgreeOutsideLab" value=1 <% If InStr(objRS("DonorAgree"),"Outside lab") Then Response.Write "CHECKED"%>>Outside lab
							<br /><input type=checkbox name="txtDonorAgreeOutsideEval" value=1 <% If InStr(objRS("DonorAgree"),"Outside eval") Then Response.Write "CHECKED"%>>Outside eval
							</td>

						</tr>
						<tr></tr>
					</Table>
						<hr color="#191995">

					<Table border=1 cellpadding="0" cellspacing="10" width="100%" ID="Table5">
						<tr><td align="center" width="30%"><font face="Arial Black">Phase</font></td>
						    <td width="30%"><font face="Arial Black">Step Description</font></td>
							<td width="10%"><font face="Arial Black">#Days spent in phase</font></td>
							<td width="10%"><font face="Arial Black">Date</font></td>
							<td width="10%"><font face="Arial Black">On-hold start date</font></td>
							<td width="10%"><font face="Arial Black">Reactivated date</font></td>
						</tr>
					    <tr><td bgcolor="#dbdbdb" align="center"><font size=+1>New Referral</td>
							<td bgcolor="#dbdbdb">Date referral comes in:</td>
							<td align="center"><%if Len(objRS("LOTNewReferral"))>0 then
							                        response.write objRS("LOTNewReferral")
							                     elseif len(objRS("RoiReceivedDate"))>0 then
							                         response.write objRS("LOTNewReferralRoiReceived")
							                     elseif len(objRS("RecReceivedDate"))>0 then
							                         response.write objRS("LOTNewReferralRecReceived")
							                     elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTNewReferralIntake")
							                     elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTNewReferralWorkup")
							                     elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTNewReferralMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTNewReferralSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTNewReferralPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTNewReferralDonated")
							                     else
							                         response.write objRS("LOTCurrentNewReferral")
							                     End If
							                    %>
							 </td>
							<td><input type=text name=txtReferralDate size=10 onBlur="validate_date(this,'Referral Date')" maxlength=10 value=<%=objRS("ReferralDate")%> ></td>
							<td><input type=text name=txtNewReferralOnHold size=10 onBlur="validate_date(this,'New Referral On Hold Date')" maxlength=10 value=<%=objRS("NewReferralOnHold")%> ></td>
							<td><input type=text name=txtNewReferralReactive size=10 onBlur="validate_date(this,'New Referral Reactive Date')" maxlength=10 value=<%=objRS("NewReferralReactive")%> ></td>

						</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>IDA Screening Completed</td>
						    <td bgcolor="#dbdbdb">IDA completes initial screening:</td>
							<td align="center"><%if len(objRS("LOTIDAScreen"))>0 then
						                            response.write objRS("LOTIDAScreen")
						                         elseif len(objRS("RecReceivedDate"))>0 then
							                         response.write objRS("LOTIDAScreenRecReceived")
						                         elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTIDAScreenIntake")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTIDAScreenWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTIDAScreenMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTIDAScreenSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTIDAScreenPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTIDAScreenDonated")
							                     else
							                         response.write objRS("LOTCurrentIDAScreen")
							                     end If %>
						    </td>
						    
							<td><input type=text name=txtIDAScreenDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("IDAScreenDate")%> ></td>
							<td><input type=text name=txtIDAScreenOnHold size=10 onBlur="validate_date(this,'IDAScreen On Hold Date')" maxlength=10 value=<%=objRS("IDAScreenOnHold")%> ></td>
							<td><input type=text name=txtIDAScreenReactive size=10 onBlur="validate_date(this,'IDAScreen Reactive Date')" maxlength=10 value=<%=objRS("IDAScreenReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>ROI Received</td>
							<td bgcolor="#dbdbdb">ROI received and records requested:</td>
							<td align="center"><%if len(objRS("LOTRoiReceived"))>0 then
						                            response.write objRS("LOTRoiReceived")
						                         elseif len(objRS("MDReviewDate"))>0 then
							                         response.write objRS("LOTRoiReceivedIntake")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTRoiReceivedWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTRoiReceivedMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTRoiReceivedSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTRoiReceivedPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTRoiReceivedDonated")
							                     else
							                         response.write objRS("LOTCurrentRoiReceived")
							                     end If %>
						    </td>
							<td><input type=text name=txtRoiReceivedDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("RoiReceivedDate")%> ></td>
							<td><input type=text name=txtRoiReceivedOnHold size=10 onBlur="validate_date(this,'RoiReceived On Hold Date')" maxlength=10 value=<%=objRS("RoiReceivedOnHold")%> ></td>
							<td><input type=text name=txtRoiReceivedReactive size=10 onBlur="validate_date(this,'RoiReceived Reactive Date')" maxlength=10 value=<%=objRS("RoiReceivedReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Records Received</td>
							<td bgcolor="#dbdbdb">Medical records received:</td>
							<td align="center"><%if len(objRS("LOTRecReceived"))>0 then
						                            response.write objRS("LOTRecReceived")
						                         elseif len(objRS("StartWorkupDate"))>0 then
							                         response.write objRS("LOTRecReceivedWorkup")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTRecReceivedMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTRecReceivedSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTRecReceivedPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTRecReceivedDonated")
							                     else
							                         response.write objRS("LOTCurrentRecReceived")
							                     end If %>
						    </td>
							<td><input type=text name=txtRecReceivedDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("RecReceivedDate")%> ></td>
							<td><input type=text name=txtRecReceivedOnHold size=10 onBlur="validate_date(this,'RecReceived On Hold Date')" maxlength=10 value=<%=objRS("RecReceivedOnHold")%> ></td>
							<td><input type=text name=txtRecReceivedReactive size=10 onBlur="validate_date(this,'RecReceived Reactive Date')" maxlength=10 value=<%=objRS("RecReceivedReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Records Reviewed</td>
						    <td bgcolor="#dbdbdb">Records reviewed by RN, MD & SW (if needed) & cleared or denied:</td>
							<td align="center"><%if len(objRS("LOTIntake"))>0 then
						                            response.write objRS("LOTIntake")
						                         elseif len(objRS("DonorAppointDate"))>0 then
							                         response.write objRS("LOTIntakeMedEval")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTIntakeSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTIntakePreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTIntakeDonated")
							                     else
							                         response.write objRS("LOTCurrentIntake")
							                     end If %>
						    </td>
							<td><input type=text name=txtMDReviewDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("MDReviewDate")%> ></td>
							<td><input type=text name=txtIntakeOnHold size=10 onBlur="validate_date(this,'On Hold Date')" maxlength=10 value=<%=objRS("IntakeOnHold")%> ></td>
							<td><input type=text name=txtIntakeReactive size=10 onBlur="validate_date(this,'Reactive Date')" maxlength=10 value=<%=objRS("IntakeReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Work-up</td>
						    <td bgcolor="#dbdbdb">1st attempt at Patient Scheduling:</td>
							<td align="center"><%
						                        if len(objRS("LOTWorkup"))>0 then
						                            response.write objRS("LOTWorkup")
							                     elseif len(objRS("CommitteeDate"))>0 then
							                         response.write objRS("LOTWorkupSelection")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTWorkupPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTWorkupDonated")
							                     else
							                         response.write objRS("LOTCurrentWorkup")
							                     end If
						                         %>
						    </td>
							<td><input type=text name=txtStartWorkupDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("StartWorkupDate")%> ></td>
							<td><input type=text name=txtWorkupOnHold size=10 onBlur="validate_date(this,'Workup On Hold Date')" maxlength=10 value=<%=objRS("WorkupOnHold")%> ></td>
							<td><input type=text name=txtWorkupReactive size=10 onBlur="validate_date(this,'Workup Reactive Date')" maxlength=10 value=<%=objRS("WorkupReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Evaluation</td>
						    <td bgcolor="#dbdbdb">Date of 1st clinic visit:</td>
							<td align="center"><%if len(objRS("LOTMedEval"))>0 then
						                            response.write objRS("LOTMedEval")
							                     elseif len(objRS("PreOpDate"))>0 then
							                         response.write objRS("LOTMedEvalPreOp")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTMedEvalDonated")
							                     else
							                         response.write objRS("LOTCurrentMedEval")
							                     end If
						                         %>
						    </td>
						    <td><input type=text name=txtDonorAppointDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("DonorAppointDate")%>></td>
							<td><input type=text name=txtMedEvalOnHold size=10 onBlur="validate_date(this,'Med Eval On Hold Date')" maxlength=10 value=<%=objRS("MedEvalOnHold")%> ></td>
							<td><input type=text name=txtMedEvalReactive size=10 onBlur="validate_date(this,'Med Eval Reactive Date')" maxlength=10 value=<%=objRS("MedEvalReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Selection</td>
							<td bgcolor="#dbdbdb">Review of patient at conference and cleared or denied:</td>
							<td align="center"><%if len(objRS("LOTSelection"))>0 then
							                        response.write objRS("LOTSelection")
							                     elseif len(objRS("OpDate"))>0 then
							                         response.write objRS("LOTSelectionDonated")
							                     else
							                         response.write objRS("LOTCurrentSelection")
							                     end If
							                    %>
							</td>
							<td><input type=text name=txtCommitteeDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("CommitteeDate")%> ></td>
							<td><input type=text name=txtSelectionOnHold size=10 onBlur="validate_date(this,'Selection On Hold Date')" maxlength=10 value=<%=objRS("SelectionOnHold")%> ></td>
							<td><input type=text name=txtSelectionReactive size=10 onBlur="validate_date(this,'Selection Reactive Date')" maxlength=10 value=<%=objRS("SelectionReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Pre-op</td>
							<td bgcolor="#dbdbdb">1st attempt at Patient Scheduling:</td>
							<td align="center"><%if Len(objRS("LOTPreOp"))>0 then
							                         response.write objRS("LOTPreOp")
							                     else
							                         response.write objRS("LOTCurrentPreOp")
							                     end If
							                    %>
							</td>
							<td><input type=text name=txtPreOpDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("PreOpDate")%>></td>
							<td><input type=text name=txtPreOpOnHold size=10 onBlur="validate_date(this,'Pre Op On Hold Date')" maxlength=10 value=<%=objRS("PreOpOnHold")%> ></td>
							<td><input type=text name=txtPreOpReactive size=10 onBlur="validate_date(this,'Pre Op Reactive Date')" maxlength=10 value=<%=objRS("PreOpReactive")%> ></td>
							</tr>
						<tr><td bgcolor="#dbdbdb" align="center"><font size=+1>Donated</td>
							<td bgcolor="#dbdbdb">Date of partial hepatectomy:</td>
							<td align="center"><%=objRS("LOTDonated") %>
							</td>
							<td><input type=text name=txtLOpDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("OpDate")%> ></td>
							<td><input type=text name=txtDonatedOnHold size=10 onBlur="validate_date(this,'Donated On Hold Date')" maxlength=10 value=<%=objRS("DonatedOnHold")%> ></td>
							<td><input type=text name=txtDonatedReactive size=10 onBlur="validate_date(this,'Donated Reactive Date')" maxlength=10 value=<%=objRS("DonatedReactive")%> ></td>
							</tr>
						<tr><td></td>
							<td align="center"><b><i>Total Days</i></b></td>
							<td align="center"><%=objRS("LOTTotal") %></td>
							<td></td>
							<td></td>
							<td></td>
							</tr>
					</Table>

						<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr></tr>
						<tr><td><font face="Arial Black">Not Eligible</font></td>
							<td bgcolor="#dbdbdb">Date:</td>
							<td><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></td>
							<td  bgcolor="#dbdbdb">Reason:</td>
							<td ><Select name=txtTransferList>
											<Option <% If objRS("TransferList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TransferList")="ABO incompatibility" Then Response.Write "Selected"%>>ABO incompatibility
											<Option <% If objRS("TransferList")="Age" Then Response.Write "Selected"%>>Age
											<Option <% If objRS("TransferList")="Abnormal labs" Then Response.Write "Selected"%>>Abnormal labs
											<Option <% If objRS("TransferList")="Positive crossmatch" Then Response.Write "Selected"%>>Positive crossmatch
											<Option <% If objRS("TransferList")="Obesity" Then Response.Write "Selected"%>>Obesity
											<Option <% If objRS("TransferList")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS("TransferList")="Pre-diabetes" Then Response.Write "Selected"%>>Pre-diabetes
											<Option <% If objRS("TransferList")="Proteinuria" Then Response.Write "Selected"%>>Proteinuria
											<Option <% If objRS("TransferList")="Hematuria" Then Response.Write "Selected"%>>Hematuria
											<Option <% If objRS("TransferList")="Medically ruled out" Then Response.Write "Selected"%>>Medically ruled out
											<Option <% If objRS("TransferList")="Financial" Then Response.Write "Selected"%>>Financial
											<Option <% If objRS("TransferList")="Psychosocial" Then Response.Write "Selected"%>>Psychosocial
											<Option <% If objRS("TransferList")="Smoking" Then Response.Write "Selected"%>>Smoking
											<Option <% If objRS("TransferList")="Not interested" Then Response.Write "Selected"%>>Not interested
											<Option <% If objRS("TransferList")="Recipient had CAD tx" Then Response.Write "Selected"%>>Recipient had CAD tx
											<Option <% If objRS("TransferList")="Recipient had another LD tx" Then Response.Write "Selected"%>>Recipient had another LD tx
											<Option <% If objRS("TransferList")="Recipient denied" Then Response.Write "Selected"%>>Recipient denied
											<Option <% If objRS("TransferList")="Recipient withdrew" Then Response.Write "Selected"%>>Recipient withdrew
											<Option <% If objRS("TransferList")="Transferred to another medical center" Then Response.Write "Selected"%>>Transferred to another medical center
											<Option <% If objRS("TransferList")="Moved to another state" Then Response.Write "Selected"%>>Moved to another state
											<Option <% If objRS("TransferList")="No contact/response" Then Response.Write "Selected"%>>No contact/response
											<Option <% If objRS("TransferList")="Not stated" Then Response.Write "Selected"%>>Not stated
											</Select> </td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Other reason:</td>
							<TD colspan="3"><textarea rows=2 cols=50 name=txtTransferReason><%=objRS("TransferReason")%></textarea> </TD>
						</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">

								<%End If%>
								</td>
						</tr>
					</table>
					 </form>

                   <%
                    End If

                    objRS1.Close
					Set objRS1 = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					%>





				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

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

