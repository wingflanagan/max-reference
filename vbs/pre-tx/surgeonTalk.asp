

<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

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
		if (emptyvalidation(txtTalkDate,"The Talk Date is empty")==false) {txtTalkDate.focus(); return false;};

		}
		}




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

// End script hiding -->

</script>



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
					Dim oRS1
					Dim strValues
					Dim strSQL
					Dim strSQL3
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
					Dim objFSO
					Dim strFilePath
					Dim strData
					Dim strData1
					Dim objFile
					Dim patno
					Dim NewFile
					Dim PeopleAtTalk
					Dim iFileCounter
					Dim TextComp
					Dim note
							dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
							dim npi5
							npi5 = 0
					Dim missingNPI
					missingNPI=""
					Dim myMail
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
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")


' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and (objRS2("Organ")="Liver" or objRS2("Organ")="Intestine" ) Then

			If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					'Set required variables
					adCmdText = 1
					
					'Start building the SQL string to insert regulation of surgeon talk performed
					If Request.Form("Action") = "Save and Authenticate"  then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Surgeon talk','"&Cstr(Request.Form("txtTalkDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", AddTestRequested = '"& Cstr(newstr(Request.Form("txtAddTestRequested"))) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", AcceptHCV = '" &Cstr(Request.Form("txtAcceptHCV")) & "' "
					strSQL = strSQL & ", AcceptHBcAb = '" &Cstr(Request.Form("txtAcceptHBcAb")) & "' "
					strSQL = strSQL & ", AcceptNoRiskDonor = '" &Cstr(Request.Form("txtAcceptNoRiskDonor"))& "' "
					strSQL = strSQL & ", AcceptCardiacDeath = '" &Cstr(Request.Form("txtAcceptCardiacDeath"))& "' "
					strSQL = strSQL & ", QuestionAnswered = '" &Cstr(Request.Form("txtQuestionAnswered"))& "' "
					strSQL = strSQL & ", ContactForResearch = '" &Cstr(Request.Form("txtContactForResearch"))& "' "
					strSQL = strSQL & ", RemovedIfTooSick = '" &Cstr(Request.Form("txtRemovedIfTooSick"))& "' "
					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", AcceptHCVDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptHBcAbDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptNoRiskDonorDate = '"&Date&"'"
						strSQL = strSQL & ", QuestionAnsweredDate = '"&Date&"'"
						strSQL = strSQL & ", ContactForResearchDate = '"&Date&"'"
						strSQL = strSQL & ", RemovedIfTooSickDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptCardiacDeathDate = '"&Date&"'"
						strSQL = strSQL & ", TalkAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", TalkAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", TalkUpdates = " &Cint(Request.Form("txtTalkUpdates") + 1)
					Else
					strSQL = strSQL & ", TalkAuthenticatedBy = ''"
					strSQL = strSQL & ", TalkAuthenticatedDate = Null"
					End If
					strSQL = strSQL & ", SurgeonTalk = '" &Cstr(Request.Form("txtSurgeonTalk")) & "' "
					strSQL = strSQL & ", TalkToWhom = '" &Cstr(Request.Form("txtTalkToWhom")) & "' "
					strSQL = strSQL & ", TalkTime = '" &Cstr(Request.Form("txtTalkTime")) & "' "
					strSQL = strSQL & ", TalkMinutes = '" &Cstr(newstr(Request.Form("txtTalkMinutes"))) & "' "
					If Len(Request.Form("txtTalkDate"))=0 Then
						strSQL = strSQL & ", TalkDate = Null"
					Else
						strSQL = strSQL & ", TalkDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtTalkDate")) & "'"
					End If
					If Request.Form("txtNoOneatTalk") = 1 Then
					strSQL = strSQL & ", NoOneatTalk = 1 "
					Else
					strSQL = strSQL & ", NoOneatTalk = 0 "
					End If

					If Request.Form("txtSpouseatTalk") = 1 Then
					strSQL = strSQL & ", SpouseatTalk = 1 "
					Else
					strSQL = strSQL & ", SpouseatTalk = 0 "
					End If
					strSQL = strSQL & ", SpouseTalk = '" &Cstr(newstr(Request.Form("txtSpouseTalk"))) & "' "
					If Request.Form("txtMotheratTalk") = 1 Then
					strSQL = strSQL & ", MotheratTalk = 1 "
					Else
					strSQL = strSQL & ", MotheratTalk = 0 "
					End If
					strSQL = strSQL & ", MotherTalk = '" &Cstr(newstr(Request.Form("txtMotherTalk"))) & "' "

					If Request.Form("txtFatheratTalk") = 1 Then
					strSQL = strSQL & ", FatheratTalk = 1 "
					Else
					strSQL = strSQL & ", FatheratTalk = 0 "
					End If
					strSQL = strSQL & ", FatherTalk = '" &Cstr(newstr(Request.Form("txtFatherTalk"))) & "' "

					If Request.Form("txtSonatTalk") = 1 Then
					strSQL = strSQL & ", SonatTalk = 1 "
					Else
					strSQL = strSQL & ", SonatTalk = 0 "
					End If
					strSQL = strSQL & ", SonTalk = '" &Cstr(newstr(Request.Form("txtSonTalk"))) & "' "

					If Request.Form("txtDaughteratTalk") = 1 Then
					strSQL = strSQL & ", DaughteratTalk = 1 "
					Else
					strSQL = strSQL & ", DaughteratTalk = 0 "
					End If
					strSQL = strSQL & ", DaughterTalk = '" &Cstr(newstr(Request.Form("txtDaughterTalk"))) & "' "

					If Request.Form("txtInterpretatTalk") = 1 Then
					strSQL = strSQL & ", InterpretatTalk = 1 "
					Else
					strSQL = strSQL & ", InterpretatTalk = 0 "
					End If
					strSQL = strSQL & ", InterpretTalk = '" &Cstr(newstr(Request.Form("txtInterpretTalk"))) & "' "


					If Request.Form("txtOtheratTalk") = 1 Then
					strSQL = strSQL & ", OtheratTalk = 1 "
					Else
					strSQL = strSQL & ", OtheratTalk = 0 "
					End If
					strSQL = strSQL & ", OtherTalk = '" &Cstr(newstr(Request.Form("txtOtherTalk"))) & "' "
					If Request.Form("txtImmunoSideEffects") = 1 Then
					strSQL = strSQL & ", ImmunoSideEffects = 1 "
					Else
					strSQL = strSQL & ", ImmunoSideEffects = 0 "
					End If
					If Request.Form("txtImmunoRejection") = 1 Then
					strSQL = strSQL & ", ImmunoRejection = 1 "
					Else
					strSQL = strSQL & ", ImmunoRejection = 0 "
					End If
					If Request.Form("txtImmunoInfection") = 1 Then
					strSQL = strSQL & ", ImmunoInfection = 1 "
					Else
					strSQL = strSQL & ", ImmunoInfection = 0 "
					End If
					If Request.Form("txtImmunoCancer") = 1 Then
					strSQL = strSQL & ", ImmunoCancer = 1 "
					Else
					strSQL = strSQL & ", ImmunoCancer = 0 "
					End If
					If Request.Form("txtImmunoNonCompliance") = 1 Then
					strSQL = strSQL & ", ImmunoNonCompliance = 1 "
					Else
					strSQL = strSQL & ", ImmunoNonCompliance = 0 "
					End If
					strSQL = strSQL & ", OtherImmunoComplications = '" &Cstr(newstr(Request.Form("txtOtherImmunoComplications"))) & "' "
					If Request.Form("txtSurgWoundHealing") = 1 Then
					strSQL = strSQL & ", SurgWoundHealing = 1 "
					Else
					strSQL = strSQL & ", SurgWoundHealing = 0 "
					End If
					If Request.Form("txtSurgLung") = 1 Then
					strSQL = strSQL & ", SurgLung = 1 "
					Else
					strSQL = strSQL & ", SurgLung = 0 "
					End If
					If Request.Form("txtSurgCardiac") = 1 Then
					strSQL = strSQL & ", SurgCardiac = 1 "
					Else
					strSQL = strSQL & ", SurgCardiac = 0 "
					End If
					If Request.Form("txtSurgNutritional") = 1 Then
					strSQL = strSQL & ", SurgNutritional = 1 "
					Else
					strSQL = strSQL & ", SurgNutritional = 0 "
					End If
					If Request.Form("txtSurgAnesthetic") = 1 Then
					strSQL = strSQL & ", SurgAnesthetic = 1 "
					Else
					strSQL = strSQL & ", SurgAnesthetic = 0 "
					End If
					If Request.Form("txtSurgStroke") = 1 Then
					strSQL = strSQL & ", SurgStroke = 1 "
					Else
					strSQL = strSQL & ", SurgStroke = 0 "
					End If
					If Request.Form("txtSurgDeath") = 1 Then
					strSQL = strSQL & ", SurgDeath = 1 "
					Else
					strSQL = strSQL & ", SurgDeath = 0 "
					End If
					strSQL = strSQL & ", OtherSurgComplications = '" &Cstr(newstr(Request.Form("txtOtherSurgComplications"))) & "' "

					If Request.Form("txtDonorUNOSPolicy") = 1 Then
					strSQL = strSQL & ", DonorUNOSPolicy = 1 "
					Else
					strSQL = strSQL & ", DonorUNOSPolicy = 0 "
					End If
					If Request.Form("txtDonorTypes") = 1 Then
					strSQL = strSQL & ", DonorTypes = 1 "
					Else
					strSQL = strSQL & ", DonorTypes = 0 "
					End If
					If Request.Form("txtDonorInfections") = 1 Then
					strSQL = strSQL & ", DonorInfections = 1 "
					Else
					strSQL = strSQL & ", DonorInfections = 0 "
					End If
					If Request.Form("txtDonorMalignancy") = 1 Then
					strSQL = strSQL & ", DonorMalignancy = 1 "
					Else
					strSQL = strSQL & ", DonorMalignancy = 0 "
					End If
					strSQL = strSQL & ", OtherDonorIssues = '" &Cstr(newstr(Request.Form("txtOtherDonorIssues"))) & "' "

					If Request.Form("txtTxProcedure") = 1 Then
					strSQL = strSQL & ", TxProcedure = 1 "
					Else
					strSQL = strSQL & ", TxProcedure = 0 "
					End If
					If Request.Form("txtTxRiskBlood") = 1 Then
					strSQL = strSQL & ", TxRiskBlood = 1 "
					Else
					strSQL = strSQL & ", TxRiskBlood = 0 "
					End If
					If Request.Form("txtTxPostSurg") = 1 Then
					strSQL = strSQL & ", TxPostSurg = 1 "
					Else
					strSQL = strSQL & ", TxPostSurg = 0 "
					End If
					If Request.Form("txtTxRelativeBenefits") = 1 Then
					strSQL = strSQL & ", TxRelativeBenefits = 1 "
					Else
					strSQL = strSQL & ", TxRelativeBenefits = 0 "
					End If

					If Request.Form("txtSurgWoundInfect") = 1 Then
					strSQL = strSQL & ", SurgWoundInfect = 1 "
					Else
					strSQL = strSQL & ", SurgWoundInfect = 0 "
					End If
					If Request.Form("txtSurgPneumonia") = 1 Then
					strSQL = strSQL & ", SurgPneumonia = 1 "
					Else
					strSQL = strSQL & ", SurgPneumonia = 0 "
					End If
					If Request.Form("txtSurgBloodClot") = 1 Then
					strSQL = strSQL & ", SurgBloodClot = 1 "
					Else
					strSQL = strSQL & ", SurgBloodClot = 0 "
					End If
					If Request.Form("txtSurgArrhythCardio") = 1 Then
					strSQL = strSQL & ", SurgArrhythCardio = 1 "
					Else
					strSQL = strSQL & ", SurgArrhythCardio = 0 "
					End If
					If Request.Form("txtSurgMultOrganFailure") = 1 Then
					strSQL = strSQL & ", SurgMultOrganFailure = 1 "
					Else
					strSQL = strSQL & ", SurgMultOrganFailure = 0 "
					End If
					If Request.Form("txtSurgDepression") = 1 Then
					strSQL = strSQL & ", SurgDepression = 1 "
					Else
					strSQL = strSQL & ", SurgDepression = 0 "
					End If
					If Request.Form("txtSurgPTSD") = 1 Then
					strSQL = strSQL & ", SurgPTSD = 1 "
					Else
					strSQL = strSQL & ", SurgPTSD = 0 "
					End If
					If Request.Form("txtSurgAnxiety") = 1 Then
					strSQL = strSQL & ", SurgAnxiety = 1 "
					Else
					strSQL = strSQL & ", SurgAnxiety = 0 "
					End If
					If Request.Form("txtSurgGuilt") = 1 Then
					strSQL = strSQL & ", SurgGuilt = 1 "
					Else
					strSQL = strSQL & ", SurgGuilt = 0 "
					End If

					If Request.Form("txtSRTRCtrPtSurvival") = 1 Then
					strSQL = strSQL & ", SRTRCtrPtSurvival = 1 "
					Else
					strSQL = strSQL & ", SRTRCtrPtSurvival = 0 "
					End If
					If Request.Form("txtSRTRNtlPtSurvival") = 1 Then
					strSQL = strSQL & ", SRTRNtlPtSurvival = 1 "
					Else
					strSQL = strSQL & ", SRTRNtlPtSurvival = 0 "
					End If
					If Request.Form("txtSRTRCtrGraftSurvival") = 1 Then
					strSQL = strSQL & ", SRTRCtrGraftSurvival = 1 "
					Else
					strSQL = strSQL & ", SRTRCtrGraftSurvival = 0 "
					End If
					If Request.Form("txtSRTRNtlGraftSurvival") = 1 Then
					strSQL = strSQL & ", SRTRNtlGraftSurvival = 1 "
					Else
					strSQL = strSQL & ", SRTRNtlGraftSurvival = 0 "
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
					
					If objRS2("Organ") ="Intestine" then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.PreTxIntestineClinical SET "
					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", OtherITxComplications = '"& Cstr(newstr(Request.Form("txtOtherITxComplications")))&"' "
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
					
					End if
					
					If objRS2("Organ") ="Liver" then


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Request.Form("txtLiverBleeding") = 1 Then
					strSQL = strSQL & ", LiverBleeding = 1 "
					Else
					strSQL = strSQL & ", LiverBleeding = 0 "
					End If
					If Request.Form("txtHepVeinStenThromb") = 1 Then
					strSQL = strSQL & ", HepVeinStenThromb= 1 "
					Else
					strSQL = strSQL & ", HepVeinStenThromb = 0 "
					End If
					If Request.Form("txtHepArtStenThromb") = 1 Then
					strSQL = strSQL & ", HepArtStenThromb = 1 "
					Else
					strSQL = strSQL & ", HepArtStenThromb = 0 "
					End If
					If Request.Form("txtPortVeinStenThromb") = 1 Then
					strSQL = strSQL & ", PortVeinStenThromb = 1 "
					Else
					strSQL = strSQL & ", PortVeinStenThromb = 0 "
					End If
					If Request.Form("txtBileDuctLeak") = 1 Then
					strSQL = strSQL & ", BileDuctLeak= 1 "
					Else
					strSQL = strSQL & ", BileDuctLeak = 0 "
					End If
					If Request.Form("txtLiverReoperation") = 1 Then
					strSQL = strSQL & ", LiverReoperation = 1 "
					Else
					strSQL = strSQL & ", LiverReoperation= 0 "
					End If
					If Request.Form("txtLiverBiopsies") = 1 Then
					strSQL = strSQL & ", LiverBiopsies = 1 "
					Else
					strSQL = strSQL & ", LiverBiopsies = 0 "
					End If
					If Request.Form("txtNonFunctLiver") = 1 Then
					strSQL = strSQL & ", NonFunctLiver = 1 "
					Else
					strSQL = strSQL & ", NonFunctLiver = 0 "
					End If
					If Request.Form("txtRecLiverDisease") = 1 Then
					strSQL = strSQL & ", RecLiverDisease = 1 "
					Else
					strSQL = strSQL & ", RecLiverDisease = 0 "
					End If
					If Request.Form("txtUseBowelComplicat") = 1 Then
					strSQL = strSQL & ", UseBowelComplicat = 1 "
					Else
					strSQL = strSQL & ", UseBowelComplicat = 0 "
					End If
					strSQL = strSQL & ", OtherLTxComplications = '"& Cstr(newstr(Request.Form("txtOtherLTxComplications")))&"' "

					strSQL = strSQL & ", ArterialAnatomy = '"& Cstr(newstr(Request.Form("txtArterialAnatomy")))&"' "
					strSQL = strSQL & ", AcceptsegmentalLiver = '" &Cstr(Request.Form("txtAcceptSegmental"))& "' "
					strSQL = strSQL & ", AcceptLivingLDonor = '" &Cstr(Request.Form("txtAcceptLivingLDonor"))& "' "
					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", AcceptsegmentalLiverDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptLivingLDonorDate = '"&Date&"'"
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

				End If

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					If Request.Form("Action") = "Save and Authenticate"  Then
						If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending"   or objRS("AcceptCardiacDeath")="Pending" or objRS("AcceptSegmentalLiver")="Pending" then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ReminderDate"
						strValues = strValues &", '"& Cstr(DateAdd("m",1, objRS("TalkAuthenticatedDate")))& "'  "

						strInsert = strInsert & ", Reminder"
						strValues = strValues &", 'Check with patient to answer pending response to Donor Acceptance Criteria' "

						strInsert = strInsert & ", ReminderFor"
						strValues = strValues &", '"&Cstr(objRS2("EmployFName")&" "&objRS2("EmployLName"))&"' "

						'Create the command object
						Set objCmd1 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd1.ActiveConnection = oConn
						objCmd1.CommandText = strInsert &") "& strValues &")"
						objCmd1.CommandType = adCmdText

						'Execute the command
						objCmd1.Execute

						'Close and dereference database objects
						Set objCmd1 = Nothing


						End IF

'******************************************************************************************************************
'Here below create the authenticated document to save on \\sosa\itsweb_file$\Document\MAX\Reporting
'
'******************************************************************************************************************
						If objRS("TalkAuthenticatedBy")=objRS("TalkToWhom") then
							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute



							'File name and path we are creating/writing to
							 patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("Referral")&"_"&objRS("TalkUpdates")
							strFilePath = Server.MapPath("/document/max/reporting/"&patno&".htm")

							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>DOB: "&objRS("DOB")&", Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Transplant Surgery Evaluation Note: "&objRS2("Organ")&" Transplantation"
							note = note & "<br>Date/Time: "&objRS("TalkDate")&" "&objRS("TalkTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")

							note = note & "<p>Primary diagnosis: "&objRS("PrimDx")&" "& objRS("PrimDxSpecify")
							note = note & "<br>Other diagnosis: "&objRS("SecDx")&" "& objRS("SecDxSpecify")&", "&objRS("OtherDx")

							PeopleAtTalk=""
							If objRS("SpouseatTalk") then  PeopleAtTalk = " and spouse, "&objRS("SpouseTalk")
							If objRS("MotheratTalk") then PeopleAtTalk = PeopleAtTalk&" and mother, "&objRS("MotherTalk")
							If objRS("FatheratTalk") then PeopleAtTalk = PeopleAtTalk&" and father, "&objRS("FatherTalk")
							If objRS("SonatTalk") then PeopleAtTalk = PeopleAtTalk&" and son(s), "&objRS("SonTalk")
							If objRS("DaughteratTalk") then PeopleAtTalk = PeopleAtTalk&" and daughter(s), "&objRS("DaughterTalk")
							If objRS("InterpretatTalk") then PeopleAtTalk = PeopleAtTalk&" and interpreter, "&objRS("InterpretTalk")
							If objRS("OtheratTalk") then PeopleAtTalk = PeopleAtTalk&" and other(s), "&objRS("OtherTalk")

							If not objRS1.EOF then 
							note = note & "<p>Today, "&objRS("FirstName")&" "& objRS("LastName")&" is seen in consultation at the request of Dr. "&objRS1("FName")&" "&objRS1("LName")&" for evaluation of "&objRS2("Organ")&" transplant." 
							End If
							note = note & "<br>I spent "&objRS("TalkMinutes")&" minutes discussing "&objRS2("Organ")&" transplantation and organ allocation face-to-face with "&objRS("FirstName")&" "& objRS("LastName")&PeopleAtTalk&". 100% of my time was spent in counseling/coordination of care."

							TextComp = ""
							If objRS("TxProcedure") then TextComp = " detailed discussion of the surgical procedure"
							If objRS("TxRiskBlood") then TextComp = TextComp&", risks involved in using blood and blood products"
							If objRS("TxPostSurg") then TextComp = TextComp&", expected post-surgical course"
							If objRS("TxRelativeBenefits") then TextComp = TextComp&", benefits/risks of transplant surgery relative to other alternatives"


							note = note & "<p>We discussed complications of transplant surgery including"& TextComp&"."


							TextComp = ""
							If objRS("LiverBleeding") then TextComp = " bleeding"
							If objRS("HepVeinStenThromb") then TextComp = TextComp&", hepatic vein stenosis/thrombosis"
							If objRS("HepArtStenThromb") then TextComp = TextComp&", hepatic artery stenosis/thrombosis"
							If objRS("PortVeinStenThromb") then TextComp = TextComp&", portal vein stenosis/thrombosis"
							If objRS("BileDuctLeak") then TextComp = TextComp&", bile duct leaking/stenosis"
							If objRS("LiverReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							If objRS("LiverBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							If objRS("NonFunctLiver") then TextComp = TextComp&", primary non-function of the liver"
							If objRS("RecLiverDisease") then TextComp = TextComp&", recurrence of original liver disease"
							If objRS("UseBowelComplicat") then TextComp = TextComp&", possible use of bowel/complications"
							If Len(objRS("OtherLTxComplications"))>0 then TextComp = TextComp&", "&objRS("OtherLTxComplications")
                            If Len(objRS("OtherITxComplications"))>0 then TextComp = TextComp&", "&objRS("OtherITxComplications")

							note = note & "<p>We discussed complications of "&objRS2("Organ")&" transplantation including"& TextComp&"."


							TextComp = ""
							If objRS("ImmunoSideEffects") then TextComp = " side effects"
							If objRS("ImmunoRejection") then TextComp = TextComp&", rejection/treatment"
							If objRS("ImmunoInfection") then TextComp = TextComp&", infection"
							If objRS("ImmunoCancer") then TextComp = TextComp&", cancer"
							If objRS("ImmunoNonCompliance") then TextComp = TextComp&", non-compliance"
							If Len(objRS("OtherImmunoComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherImmunoComplications")&")"

							note = note & "<p>We discussed complications of immunosuppressive medication including"&TextComp&"."


							TextComp = ""
							If objRS("SurgWoundHealing") then TextComp = " poor wound healing/dehiscence and other problems"
							If objRS("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS("SurgAnesthetic") then TextComp = TextComp&", anesthetic"
							If objRS("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS("SurgLung") then TextComp = TextComp&", lung problems/pulmonary embolus"
							If objRS("SurgNutritional") then TextComp = TextComp&", nutritional"
							If objRS("SurgDeath") then TextComp = TextComp&", death"
							If objRS("SurgWoundInfect") then TextComp = TextComp&", wound infection"
							If objRS("SurgPneumonia") then TextComp = TextComp&", pneumonia"
							If objRS("SurgBloodClot") then TextComp = TextComp&", blood clots"
							If objRS("SurgArrhythCardio") then TextComp = TextComp&", arrhythmias and cardiovascular collapse"
							If objRS("SurgMultOrganFailure") then TextComp = TextComp&", multi-organ failure"
							If objRS("SurgDepression") then TextComp = TextComp&", depression"
							If objRS("SurgPTSD") then TextComp = TextComp&", PTSD"
							If objRS("SurgAnxiety") then TextComp = TextComp&", anxiety"
							If objRS("SurgGuilt") then TextComp = TextComp&", guilt"
							If Len(objRS("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS("SRTRCtrPtSurvival") then TextComp = " UW SRTR data for center specific 3 month and 1 year patient survival rate"
							If objRS("SRTRNtlPtSurvival") then TextComp = TextComp&", UW SRTR data for national average of patient survival rate"
							If objRS("SRTRCtrGraftSurvival") then TextComp = TextComp&", UW SRTR data for center specific 3 month and 1 year graft survival rate"
							If objRS("SRTRNtlGraftSurvival") then TextComp = TextComp&", UW SRTR data for national average of graft survival rate"

							note = note & "<p>We also discussed the transplant programs outcome statistics including"&TextComp&"."

							TextComp = ""
							If objRS("DonorUNOSPolicy") then TextComp =" UNOS policy of organ allocation"
							If objRS("DonorTypes") then TextComp = TextComp&", types of donors"
							If objRS("DonorInfections") then TextComp = TextComp&", donor acquired infections"
							If objRS("DonorMalignancy") then TextComp = TextComp&", donor acquired malignancy"
							If Len(objRS("OtherDonorIssues"))>0 then TextComp = TextComp&", other("&objRS("OtherDonorIssues")&")"

							note = note & "<p>We discussed donor allocation issues including"&TextComp&"."

							TextComp=""

							If objRS("AcceptNoRiskDonor")="1" or objRS("AcceptHCV")="1" or objRS("AcceptHBcAb")="1"  or  objRS("AcceptSegmentalLiver")="1" or objRS("AcceptLivingLDonor")="1" or objRS("AcceptCardiacDeath")="1" then

								If objRS("AcceptNoRiskDonor")="0" then TextComp =", accept a PHS increased risk donor"
								If objRS("AcceptHCV")="1" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS("AcceptHBcAb")="1" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS2("Organ")="Liver" then
								    If objRS("AcceptSegmentalLiver")="1" then TextComp = TextComp&", accept a segmental liver"
								    
								End If
								If objRS("AcceptCardiacDeath")="1" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS2("Organ")="Liver" then
								If objRS("AcceptLivingLDonor")="1" then TextComp = TextComp&", accept a living liver donor"
								End IF

								note = note & "<p>The patients desires to use the following type of donor organs"&TextComp&"."
							End IF

							If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending" or  objRS("AcceptSegmentalLiver")="Pending" or objRS("AcceptLivingLDonor")="Pending"  or objRS("AcceptCardiacDeath")="Pending" then
							TextComp=""
								If objRS("AcceptNoRiskDonor")="Pending" then TextComp =", accept a PHS increased risk donor"
								If objRS("AcceptHCV")="Pending" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS("AcceptHBcAb")="Pending" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS2("Organ")="Liver" then
								If objRS("AcceptSegmentalLiver")="Pending" then TextComp = TextComp&", accept a segmental liver"
								End If
								If objRS("AcceptCardiacDeath")="Pending" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS2("Organ")="Liver" then
                                If objRS("AcceptLivingLDonor")="Pending" then TextComp = TextComp&", accept a living liver donor"
                                End If
    
								note = note & "<br>The patient's decision is pending for the following type of donor organs"&TextComp&"."


							End If

							If objRS("RemovedIfTooSick")="1" Then
							 note = note & "<p>Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted."
							End If
							
							If Len(objRS("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS("SpecConsider")
							End If

							If objRS("QuestionAnswered")="1" Then
							 note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							 note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If
							
                            If objRS("TalkToWhom") = "Claire Works" then
                            note = note & "<p>Evaluation done by "&objRS("TalkToWhom")&",ARNP."
							note = note &"<br>Transplant Surgery<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
                            Else
							note = note & "<p>Evaluation done by Dr. "&objRS("TalkToWhom")&"."
							note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
                            End If
                            
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")

							objRS1.MoveNext
							Loop

							note = note & "</html>"

							objRS1.Requery


							if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If
                        
                            'response.write note

						   ' saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",objRS("TalkDate"),"","","","","",""

						    saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",objRS("TalkDate"),npi1,npi2,npi3,npi4,"",""

						    'Sent notification email
							If Len(missingNPI)>0 then

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Surgeon Talk"
							myMail.From=Session("user_id")&"@u.washington.edu"
							'myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" has missing data "&missingNPI

							myMail.To="mpeccoud@u.washington.edu"
							myMail.Send

							set myMail=nothing

						   	End If

						    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
						End If
					End If


						Dim Diagnosis1
						Diagnosis1=" "
						Dim Diagnosis2
						Diagnosis2=" "

						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						strSQL3 = "Select PrimDx, SecDx, PrimDxSpecify, SecDxSpecify from PreTxLClinical Where (ReferralID =" & Request.QueryString("Referral")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")
						Diagnosis2=objRS3("SecDx")&" "&objRS3("SecDxSpecify")
						End If

						objRS3.Close
						Set objRS3 = Nothing

					%>
					
					   <%if Len(objRS("TalkAuthenticatedBy"))>0 and not Request.Form("Action")="Change" then%>
			            <font face="Arial Black">Clinic Note Authenticated </font> by <%=objRS("TalkAuthenticatedBy")%> on <%=objRS("TalkAuthenticatedDate")%>
			            <a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			            <br>
			            <form  onsubmit="return formvalidation(this)" action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<%If FullAccess then%>
						<input type=submit name="btnSubmit" value="Open and Re-Create Note">
						<input type=hidden name="Action" value="Change">
						<%end if %>
						</form>
			            <hr />
			            <%End If%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtTalkUpdates value=<%=objRS("TalkUpdates")%> >

							</td>
							<td>Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
							<td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%If Len(objRS("TalkAuthenticatedBy"))=0 or ISNULL(objRS("TalkAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio name=txtSurgeonTalk value="Yes" <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtSurgeonTalk value="No" <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select FullName, Name from Attendings where FullName is not NUll ORDER BY Name", Oconn, 1, 3
								%>
							<td width="30%"><select name=txtTalkToWhom>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("FullName")%>" <% If objRS("TalkToWhom")=objRS3("FullName") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>

						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><input type=text name=txtTalkDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS("TalkDate")%>></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><input type=text name=txtTalkTime maxlength=50 size=10 value="<%=objRS("TalkTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Talk</font></td>
								<td ><input type=checkbox name="txtNoOneatTalk" value=1 <%if objRS("NoOneatTalk") then Response.Write "CHECKED"%>>No One</td>
								<td ><input type=checkbox name="txtSpouseatTalk" value=1 <%if objRS("SpouseatTalk") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseTalk maxlength=50 size=20 value="<%=objRS("SpouseTalk")%>"></td>
								<td><input type=checkbox name="txtMotheratTalk" value=1 <%if objRS("MotheratTalk") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherTalk maxlength=50 size=22 value="<%=objRS("MotherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatTalk" value=1 <%if objRS("SonatTalk") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonTalk maxlength=50 size=32 value="<%=objRS("SonTalk")%>"></td>
								<td><input type=checkbox name="txtFatheratTalk" value=1 <%if objRS("FatheratTalk") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherTalk maxlength=50 size=22 value="<%=objRS("FatherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratTalk" value=1 <%if objRS("DaughteratTalk") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterTalk maxlength=50 size=27 value="<%=objRS("DaughterTalk")%>"></td>
								<td><input type=checkbox name="txtInterpretatTalk" value=1 <%if objRS("InterpretatTalk") then Response.Write "CHECKED"%>>Interpreter:<input type=text name=txtInterpretTalk maxlength=50 size=20 value="<%=objRS("InterpretTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratTalk" value=1 <%if objRS("OtheratTalk") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherTalk maxlength=50 size=69 value="<%=objRS("OtherTalk")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtTalkMinutes  maxlength=10 size=5 value="<%=objRS("TalkMinutes")%>">
								minutes spent with patient discussing <%=objRS2("Organ") %> transplant.</td>

						</tr>

						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Transplant Surgery:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtTxProcedure" value=1 <%if objRS("TxProcedure") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Detailed discussion of the surgical procedure</td>
							</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit1">
								<%end If%>
								</td>
							<td><input type=checkbox name="txtTxRiskBlood" value=1 <%if objRS("TxRiskBlood") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Risks involved in using blood and blood products</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxPostSurg" value=1 <%if objRS("TxPostSurg") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Expected post-surgical course</td>
								</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxRelativeBenefits" value=1 <%if objRS("TxRelativeBenefits") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Benefits/risks of transplant surgery relative to other alternatives</td>
								</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td width="13%" >
								</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the <%=objRS2("Organ") %> Transplant:</font></p></td>
						</tr>
						<%If objRS2("Organ")="Liver" then %>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLiverBleeding" value=1 <%if objRS("LiverBleeding") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox1">Bleeding</td>
							<td><input type=checkbox name="txtHepVeinStenThromb" value=1 <%if objRS("HepVeinStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox2">Hepatic Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHepArtStenThromb" value=1 <%if objRS("HepArtStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox3">Hepatic Artery Stenosis/Thrombosis</td>
							<td><input type=checkbox name="txtPortVeinStenThromb" value=1 <%if objRS("PortVeinStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox4">Portal Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBileDuctLeak" value=1 <%if objRS("BileDuctLeak") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox5">Bile Duct Leaking/Stenosis</td>
							<td><input type=checkbox name="txtLiverReoperation" value=1 <%if objRS("LiverReoperation") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox6">Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLiverBiopsies" value=1 <%if objRS("LiverBiopsies") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox7">Biopsies and possible complications</td>
							<td><input type=checkbox name="txtNonFunctLiver" value=1 <%if objRS("NonFunctLiver")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox8">Primary Non-function of the liver</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRecLiverDisease" value=1 <%if objRS("RecLiverDisease")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox9">Recurrence of original liver disease</td>
							<td><input type=checkbox name="txtUseBowelComplicat" value=1 <%if objRS("UseBowelComplicat") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox10">Possible use of bowel/complications</td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherLTxComplications ID="Textarea1"><%=objRS("OtherLTxComplications")%></textarea></td>
						</tr>
						<%end if %>
						
						
						<%If objRS2("Organ")="Intestine" then %>
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherITxComplications ID="Textarea3"><%=objRS("OtherITxComplications")%></textarea></td>
						</tr>
						<%end if %>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of Immunosuppressive Medication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS("ImmunoSideEffects") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Side effects</td>
							<td><input type=checkbox name="txtImmunoRejection" value=1 <%if objRS("ImmunoRejection") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Rejection/treatment</td>
							<td><input type=checkbox name="txtImmunoInfection" value=1 <%if objRS("ImmunoInfection")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Infection</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoCancer" value=1 <%if objRS("ImmunoCancer")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Cancer</td>
							<td><input type=checkbox name="txtImmunoNonCompliance" value=1 <%if objRS("ImmunoNonCompliance") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Non-compliance</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherImmunoComplications><%=objRS("OtherImmunoComplications")%></textarea></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complication of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgWoundHealing" value=1 <%if objRS("SurgWoundHealing")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Poor wound healing/dehiscence and other problems</td>
							<td><input type=checkbox name="txtSurgLung" value=1 <%if objRS("SurgLung") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Lung problems</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgCardiac" value=1 <%if objRS("SurgCardiac") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Cardiac problems</td>
							<td><input type=checkbox name="txtSurgNutritional" value=1 <%if objRS("SurgNutritional") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Nutritional</td>
							<td><input type=checkbox name="txtSurgAnesthetic" value=1 <%if objRS("SurgAnesthetic") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Anesthetic</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgWoundInfect" value=1 <%if objRS("SurgWoundInfect") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox11">Wound infection</td>
							<td><input type=checkbox name="txtSurgPneumonia" value=1 <%if objRS("SurgPneumonia") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox12">Pneumonia</td>
							<td><input type=checkbox name="txtSurgBloodClot" value=1 <%if objRS("SurgBloodClot") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox13">Blood clots</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgArrhythCardio" value=1 <%if objRS("SurgArrhythCardio")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox14">Arrhythmias and cardiovascular collapse</td>
							<td><input type=checkbox name="txtSurgMultOrganFailure" value=1 <%if objRS("SurgMultOrganFailure") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox15">Multi-organ failure</td>
							<td><input type=checkbox name="txtSurgDepression" value=1 <%if objRS("SurgDepression") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox16">Depression</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgPTSD" value=1 <%if objRS("SurgPTSD") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox17">PTSD</td>
							<td><input type=checkbox name="txtSurgAnxiety" value=1 <%if objRS("SurgAnxiety") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox18">Anxiety</td>
							<td><input type=checkbox name="txtSurgGuilt" value=1 <%if objRS("SurgGuilt") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox19">Guilt</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgStroke" value=1 <%if objRS("SurgStroke") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Stroke and other neurological problems</td>
							<td><input type=checkbox name="txtSurgDeath" value=1 <%if objRS("SurgDeath") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherSurgComplications><%=objRS("OtherSurgComplications")%></textarea></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Survival Data:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><input type=checkbox name="txtSRTRCtrPtSurvival" value=1 <%if objRS("SRTRCtrPtSurvival") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox20">UW SRTR data for center specific 3 month and 1 year patient survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><input type=checkbox name="txtSRTRNtlPtSurvival" value=1 <%if objRS("SRTRNtlPtSurvival")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox21">UW SRTR data for national average of patient survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><input type=checkbox name="txtSRTRCtrGraftSurvival" value=1 <%if objRS("SRTRCtrGraftSurvival") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox22">UW SRTR data for center specific 3 month and 1 year graft survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><input type=checkbox name="txtSRTRNtlGraftSurvival" value=1 <%if objRS("SRTRNtlGraftSurvival")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox23">UW SRTR data for national average of graft survival rate</td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Donor Allocation Issues:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><input type=checkbox name="txtDonorUNOSPolicy" value=1 <%if objRS("DonorUNOSPolicy") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>UNOS policy of organ allocation</td>
							<td><input type=checkbox name="txtDonorTypes" value=1 <%if objRS("DonorTypes") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Types of donors</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtDonorInfections" value=1 <%if objRS("DonorInfections") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Donor acquired infections</td>
							<td><input type=checkbox name="txtDonorMalignancy" value=1 <%if objRS("DonorMalignancy") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Donor acquired malignancy</td>
						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherDonorIssues><%=objRS("OtherDonorIssues")%></textarea></td>
						</tr>

					</Table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td align="center" bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">Donor Acceptance Criteria:</font></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept a PHS increased risk donor?</td>
							<td ><input type=radio name=txtAcceptNoRiskDonor value=0 <% If objRS("AcceptNoRiskDonor")="0" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptNoRiskDonor value=1 <% If objRS("AcceptNoRiskDonor")="1" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptNoRiskDonorDate")%></td>
						</tr>
                        <%If objRS2("Organ")="Liver" then %>
						<tr></tr>
						

						<tr>
							<td></td>
							<td >Accept a segmental liver?</td>
							<td ><input type=radio name=txtAcceptSegmental value=1 <% If objRS("AcceptSegmentalLiver")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptSegmental value=0 <% If objRS("AcceptSegmentalLiver")="0" Then Response.Write "CHECKED"%>> No
							
							<%=objRS("AcceptSegmentalLiverDate")%></td>
						</tr>

						
						<%end if %>
						<tr>
							<td></td>
							<td >Accept a donor after cardiac death?</td>
							<td ><input type=radio name=txtAcceptCardiacDeath value=1 <% If objRS("AcceptCardiacDeath")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptCardiacDeath value=0 <% If objRS("AcceptCardiacDeath")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptCardiacDeathDate")%></td>
						</tr>
						<tr>
							<td></td>
							<td >Accept an Hep B core antibody positive donor?</td>
							<td ><input type=radio name=txtAcceptHBcAb value=1 <% If objRS("AcceptHBcAb")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptHBcAb value=0 <% If objRS("AcceptHBcAb")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHBcAbDate")%></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept an HCV antibody positive donor?</td>
							<td ><input type=radio name=txtAcceptHCV value=1 <% If objRS("AcceptHCV")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptHCV value=0 <% If objRS("AcceptHCV")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHCVDate")%></td>
						</tr>

						
						
						<%If objRS2("Organ")="Liver" then %>
						<tr>
							<td></td>
							<td >Accept a living liver donor?</td>
							<td ><input type=radio name=txtAcceptLivingLDonor value=1 <% If objRS("AcceptLivingLDonor")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptLivingLDonor value=0 <% If objRS("AcceptLivingLDonor")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptLivingLDonorDate")%></td>
						</tr>
						<%end if %>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio name=txtQuestionAnswered value=1 <% If objRS("QuestionAnswered")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtQuestionAnswered value=0 <% If objRS("QuestionAnswered")="0" Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" ><font color=#cc00ff>Please contact me for research opportunities?</font>
							<input type=radio name=txtContactForResearch value=1 <% If objRS("ContactForResearch")="1" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
							<input type=radio name=txtContactForResearch value=0 <% If objRS("ContactForResearch")="0" Then Response.Write "CHECKED"%> ID="Radio2"> No
							<input type=radio name=txtContactForResearch value="Undecided" <% If objRS("ContactForResearch")="Undecided" Then Response.Write "CHECKED"%> ID="Radio11"> Undecided
								<%=objRS("ContactForResearchDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted?
							<input type=radio  name=txtRemovedIfTooSick value=1 <% If objRS("RemovedIfTooSick")="1" Then Response.Write "CHECKED"%> > Yes
							<input type=radio  name=txtRemovedIfTooSick value=0 <% If objRS("RemovedIfTooSick")="0" Then Response.Write "CHECKED"%> > No
								<%=objRS("RemovedIfTooSickDate")%></td>
						</tr>

					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td width="74%"><textarea rows=2 cols=50 name=txtArterialAnatomy><%=objRS("ArterialAnatomy")%></textarea></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td  ><textarea rows=2 cols=50 name=txtSpecConsider><%=objRS("SpecConsider")%></textarea></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td  ><textarea rows=2 cols=50 name=txtAddTestRequested ><%=objRS("AddTestRequested")%></textarea></td>
						</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">
									<%Else%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

                  <%Set objRS1=  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select EvalByWho from PreTxSurgEval where ReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3
					If not objRS1.EOF then

				    	If UserRS("username")=objRS1("EvalByWho") and UserRS("username")=objRS("TalkToWhom")  then %>

					     <font face="Arial Black">New Eval+Talk Clinic Note</font>

					    <form target="report" action="EvalTalkNote.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
					    <input type=submit name=btnSubmit value="Preview and Authenticate Combine Eval+Talk Note" ID="Submit5"></form>
			    	<%End If
			         End IF

			    	objRS1.Close
					Set objRS1 = Nothing%>


				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<td width="30%"><%=objRS("TalkToWhom")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><%=objRS("TalkDate")%></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><%=objRS("TalkTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS("NoOneatTalk") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS("SpouseatTalk") then Response.Write "&#9632"%>Spouse: <%=objRS("SpouseTalk")%></td>
								<td><%if objRS("MotheratTalk") then Response.Write "&#9632"%>Mother: <%=objRS("MotherTalk")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Talk</font></td>
								<td colspan="2"><%if objRS("SonatTalk") then Response.Write "&#9632"%>Son(s):<%=objRS("SonTalk")%></td>
								<td><%if objRS("FatheratTalk") then Response.Write "&#9632"%>Father:<%=objRS("FatherTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS("DaughteratTalk") then Response.Write "&#9632"%>Daughter(s):<%=objRS("DaughterTalk")%></td>
								<td><%if objRS("InterpretatTalk") then Response.Write "&#9632"%>Interpreter:<%=objRS("InterpretTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS("OtheratTalk") then Response.Write "&#9632"%>Other(s):<%=objRS("OtherTalk")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS("TalkMinutes")%>	minutes spent with patient discussing <%=objRS2("Organ") %> transplant.</td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Transplant Surgery:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS("TxProcedure") then Response.Write "&#9632"%>Detailed discussion of the surgical procedure</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS("TxRiskBlood") then Response.Write "&#9632"%>Risks involved in using blood and blood products</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS("TxPostSurg") then Response.Write "&#9632"%>Expected post-surgical course</td>
								</tr>
						<tr>
							<td></td>
							<td><%if objRS("TxRelativeBenefits") then Response.Write "&#9632"%>Benefits/risks of transplant surgery relative to other alternatives</td>
								</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the <%=objRS2("Organ") %> Transplant:</font></p></td>
						</tr>
						<%If objRS2("Organ")="Liver" then %>
						<tr>
							<td></td>
							<td><%if objRS("LiverBleeding") then Response.Write "&#9632"%>Bleeding</td>
							<td><%if objRS("HepVeinStenThromb") then Response.Write "&#9632"%>Hepatic Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("HepArtStenThromb") then Response.Write "&#9632"%>Hepatic Artery Stenosis/Thrombosis</td>
							<td><%if objRS("PortVeinStenThromb") then Response.Write "&#9632"%>Portal Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("BileDuctLeak") then Response.Write "&#9632"%>Bile Duct Leaking/Stenosis</td>
							<td><%if objRS("LiverReoperation") then Response.Write "&#9632"%>Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("LiverBiopsies") then Response.Write "&#9632"%>Biopsies and possible complications</td>
							<td><%if objRS("NonFunctLiver") then Response.Write "&#9632"%>Primary Non-function of the liver</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("RecLiverDisease") then Response.Write "&#9632"%>Recurrence of original liver disease</td>
							<td><%if objRS("UseBowelComplicat") then Response.Write "&#9632"%>Possible use of bowel/complications</td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2">Other:<%=objRS("OtherLTxComplications")%></td>
						</tr>
						<%end if %>
						<%If objRS2("Organ")="Intestine" then %>
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherITxComplications ID="Textarea4"><%=objRS("OtherITxComplications")%></textarea></td>
						</tr>
						<%end if %>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of Immunosuppressive Medication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ImmunoSideEffects") then Response.Write "&#9632"%>Side effects</td>
							<td><%if objRS("ImmunoRejection") then Response.Write "&#9632"%>Rejection/treatment</td>
							<td><%if objRS("ImmunoInfection") then Response.Write "&#9632"%>Infection</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ImmunoCancer") then Response.Write "&#9632"%>Cancer</td>
							<td><%if objRS("ImmunoNonCompliance") then Response.Write "&#9632"%>Non-compliance</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherImmunoComplications")%></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgWoundHealing") then Response.Write "&#9632"%>Poor wound healing/dehiscence and other problems</td>
							<td><%if objRS("SurgLung") then Response.Write "&#9632"%>Lung problems</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgCardiac") then Response.Write "&#9632"%>Cardiac problems</td>
							<td><%if objRS("SurgNutritional") then Response.Write "&#9632"%>Nutritional</td>
							<td><%if objRS("SurgAnesthetic") then Response.Write "&#9632"%>Anesthetic</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgWoundInfect") then Response.Write "&#9632"%>Wound infection</td>
							<td><%if objRS("SurgPneumonia") then Response.Write "&#9632"%>Pneumonia</td>
							<td><%if objRS("SurgBloodClot") then Response.Write "&#9632"%>Blood clots</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgArrhythCardio") then Response.Write "&#9632"%>Arrhythmias and cardiovascular collapse</td>
							<td><%if objRS("SurgMultOrganFailure") then Response.Write "&#9632"%>Multi-organ failure</td>
							<td><%if objRS("SurgDepression") then Response.Write "&#9632"%>Depression</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgPTSD") then Response.Write "&#9632"%>PTSD</td>
							<td><%if objRS("SurgAnxiety") then Response.Write "&#9632"%>Anxiety</td>
							<td><%if objRS("SurgGuilt") then Response.Write "&#9632"%>Guilt</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgStroke") then Response.Write "&#9632"%>Stroke and other neurological problems</td>
							<td><%if objRS("SurgDeath") then Response.Write "&#9632"%>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherSurgComplications")%></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Survival Data:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><%if objRS("SRTRCtrPtSurvival") then Response.Write "&#9632"%>UW SRTR data for center specific 3 month and 1 year patient survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><%if objRS("SRTRNtlPtSurvival") then Response.Write "&#9632"%>UW SRTR data for national average of patient survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><%if objRS("SRTRCtrGraftSurvival") then Response.Write "&#9632"%>UW SRTR data for center specific 3 month and 1 year graft survival rate</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="3" ><%if objRS("SRTRNtlGraftSurvival") then Response.Write "&#9632"%>UW SRTR data for national average of graft survival rate</td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Donor Allocation Issues:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><%if objRS("DonorUNOSPolicy") then Response.Write "&#9632"%>UNOS policy of organ allocation</td>
							<td><%if objRS("DonorTypes") then Response.Write "&#9632"%>Types of donors</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("DonorInfections") then Response.Write "&#9632"%>Donor acquired infections</td>
							<td><%if objRS("DonorMalignancy") then Response.Write "&#9632"%>Donor acquired malignancy</td>
						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherDonorIssues")%></td>
						</tr>

					</Table>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td align="center" bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">Donor Acceptance Criteria:</font></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept a PHS increased risk donor?</td>
							<td ><input type=radio <% If objRS("AcceptNoRiskDonor")="0" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptNoRiskDonor")="1" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptNoRiskDonorDate")%></td>
						</tr>
                        <%If objRS2("Organ")="Liver" then %>
						<tr></tr>
						
						<tr>
							<td></td>
							<td >Accept a segmental liver?</td>
							<td ><input type=radio <% If objRS("AcceptSegmentalLiver")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptSegmentalLiver")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptSegmentalLiverDate")%></td>
						</tr>

						
						<%end if %>
						<tr>
							<td></td>
							<td >Accept a donor after cardiac death?</td>
							<td ><input type=radio <% If objRS("AcceptCardiacDeath")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptCardiacDeath")="0" Then Response.Write "CHECKED"%>> No
							
							<%=objRS("AcceptCardiacDeathDate")%></td>
						</tr>
						<tr>
							<td></td>
							<td >Accept an Hep B core antibody positive donor?</td>
							<td ><input type=radio <% If objRS("AcceptHBcAb")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptHBcAb")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHBcAbDate")%></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept an HCV antibody positive donor?</td>
							<td ><input type=radio <% If objRS("AcceptHCV")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptHCV")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHCVDate")%></td>
						</tr>

						
						
						<%If objRS2("Organ")="Liver" then %>
						<tr>
							<td></td>
							<td >Accept a living liver donor?</td>
							<td ><input type=radio <% If objRS("AcceptLivingLDonor")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptLivingLDonor")="0" Then Response.Write "CHECKED"%>> No
						
							<%=objRS("AcceptLivingLDonorDate")%></td>
						</tr>
						<%end if %>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio  <% If objRS("QuestionAnswered")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("QuestionAnswered")="0" Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" ><font color=#cc00ff>Please contact me for research opportunities?</font>
							<input type=radio  <% If objRS("ContactForResearch")="1" Then Response.Write "CHECKED"%> > Yes
								<input type=radio  <% If objRS("ContactForResearch")="0" Then Response.Write "CHECKED"%> > No
								<input type=radio  <% If objRS("ContactForResearch")="Undecided" Then Response.Write "CHECKED"%> > Undecided
								<%=objRS("ContactForResearchDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted?
							<input type=radio  <% If objRS("RemovedIfTooSick")="1" Then Response.Write "CHECKED"%> > Yes
								<input type=radio  <% If objRS("RemovedIfTooSick")="0" Then Response.Write "CHECKED"%> > No
								<%=objRS("RemovedIfTooSickDate")%></td>
						</tr>

					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td width="74%"><%=objRS("ArterialAnatomy")%></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><%=objRS("TypeMalignancy")%>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td><%=objRS("SpecConsider")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td><%=objRS("AddTestRequested")%></td>
						</tr>
					</table>
					<hr>
					</form>

					


				<%End If


				'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					

' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then



'Open the text file
'Set objTextStream = objFSO.OpenTextFile(strFilePath, ForAppend)
'Append the data to the end of the file
'objTextStream.WriteLine strData

%>

			<%If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then


					'Set required variables
					adCmdText = 1
					
					'Start building the SQL string to insert regulation of surgeon talk performed
					If Request.Form("Action") = "Save and Authenticate"  then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Surgeon talk','"&Cstr(Request.Form("txtTalkDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
						
						
						
						'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxDonorAcceptReview (ReferralID"
							strValues = "Values (" &CStr(Request.QueryString("Referral")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtTalkDate"))&"' "
							
							strInsert = strInsert & ", ReviewBy"
							strValues = strValues &", '" & Cstr(UserRS("UserName"))&"' "
							
							If Request.Form("txtAcceptEnbloc")="1" then
							strInsert = strInsert & ", AcceptEnblocK"
							strValues = strValues &", 'Yes' "
							ElseIf Request.Form("txtAcceptEnbloc")="0" then
							strInsert = strInsert & ", AcceptEnblocK"
							strValues = strValues &", 'No' "
							End if
							
							If Request.Form("txtAcceptCardiacDeath")="1" then
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", 'Yes' "
							ElseIf Request.Form("txtAcceptCardiacDeath")="0" then
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", 'No' "
							End If
							
							If Request.Form("txtAcceptHBcAb") = "1" then
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", 'Yes' "
							elseIf Request.Form("txtAcceptHBcAb") = "0" then
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", 'No' "
							End If
							
							If Request.Form("txtAcceptExtended") = "1" then
							strInsert = strInsert & ", AcceptKDPI85"
							strValues = strValues &", 'Yes' "
							ElseIf Request.Form("txtAcceptExtended") = "0" then
							strInsert = strInsert & ", AcceptKDPI85"
							strValues = strValues &", 'No' "
							End If
							
							If Request.Form("txtAcceptHCV")="1" then
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", 'Yes' "
							elseIf Request.Form("txtAcceptHCV")="0" then
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", 'No' "
							End If
							
							If Request.Form("txtAcceptNoRiskDonor")="0" then
							strInsert = strInsert & ", AcceptHighRisk"
							strValues = strValues &", 'Yes' "
							ElseIf Request.Form("txtAcceptNoRiskDonor")="1" then
							strInsert = strInsert & ", AcceptHighRisk"
							strValues = strValues &", 'No' "
							ENd If
							
							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", 'from surgeon talk' "
							
							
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
					

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", AddTestRequested = '"& Cstr(newstr(Request.Form("txtAddTestRequested"))) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", AcceptHCV = '" &Cstr(Request.Form("txtAcceptHCV")) & "' "
					strSQL = strSQL & ", AcceptHBcAb = '" &Cstr(Request.Form("txtAcceptHBcAb")) & "' "
					strSQL = strSQL & ", AcceptNoRiskDonor = '" &Cstr(Request.Form("txtAcceptNoRiskDonor"))& "' "
					strSQL = strSQL & ", AcceptCardiacDeath = '" &Cstr(Request.Form("txtAcceptCardiacDeath"))& "' "
					strSQL = strSQL & ", QuestionAnswered = '" &Cstr(Request.Form("txtQuestionAnswered"))& "' "
					strSQL = strSQL & ", ContactForResearch = '" &Cstr(Request.Form("txtContactForResearch"))& "' "
					strSQL = strSQL & ", RemovedIfTooSick = '" &Cstr(Request.Form("txtRemovedIfTooSick"))& "' "
					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", AcceptHCVDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptHBcAbDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptNoRiskDonorDate = '"&Date&"'"
						strSQL = strSQL & ", QuestionAnsweredDate = '"&Date&"'"
						strSQL = strSQL & ", ContactForResearchDate = '"&Date&"'"
						strSQL = strSQL & ", RemovedIfTooSickDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptCardiacDeathDate = '"&Date&"'"
						strSQL = strSQL & ", TalkAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", TalkAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", TalkUpdates = " &Cint(Request.Form("txtTalkUpdates") + 1)
					Else
					strSQL = strSQL & ", TalkAuthenticatedBy = ''"
					strSQL = strSQL & ", TalkAuthenticatedDate = Null"
					End If
					strSQL = strSQL & ", SurgeonTalk = '" &Cstr(Request.Form("txtSurgeonTalk")) & "' "
					strSQL = strSQL & ", TalkToWhom = '" &Cstr(Request.Form("txtTalkToWhom")) & "' "
					strSQL = strSQL & ", TalkTime = '" &Cstr(Request.Form("txtTalkTime")) & "' "
					strSQL = strSQL & ", TalkMinutes = '" &Cstr(newstr(Request.Form("txtTalkMinutes"))) & "' "
					If Len(Request.Form("txtTalkDate"))=0 Then
						strSQL = strSQL & ", TalkDate = Null"
					Else
						strSQL = strSQL & ", TalkDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtTalkDate")) & "'"
					End If
					If Request.Form("txtNoOneatTalk") = 1 Then
					strSQL = strSQL & ", NoOneatTalk = 1 "
					Else
					strSQL = strSQL & ", NoOneatTalk = 0 "
					End If

					If Request.Form("txtSpouseatTalk") = 1 Then
					strSQL = strSQL & ", SpouseatTalk = 1 "
					Else
					strSQL = strSQL & ", SpouseatTalk = 0 "
					End If
					strSQL = strSQL & ", SpouseTalk = '" &Cstr(newstr(Request.Form("txtSpouseTalk"))) & "' "
					If Request.Form("txtMotheratTalk") = 1 Then
					strSQL = strSQL & ", MotheratTalk = 1 "
					Else
					strSQL = strSQL & ", MotheratTalk = 0 "
					End If
					strSQL = strSQL & ", MotherTalk = '" &Cstr(newstr(Request.Form("txtMotherTalk"))) & "' "

					If Request.Form("txtFatheratTalk") = 1 Then
					strSQL = strSQL & ", FatheratTalk = 1 "
					Else
					strSQL = strSQL & ", FatheratTalk = 0 "
					End If
					strSQL = strSQL & ", FatherTalk = '" &Cstr(newstr(Request.Form("txtFatherTalk"))) & "' "

					If Request.Form("txtSonatTalk") = 1 Then
					strSQL = strSQL & ", SonatTalk = 1 "
					Else
					strSQL = strSQL & ", SonatTalk = 0 "
					End If
					strSQL = strSQL & ", SonTalk = '" &Cstr(newstr(Request.Form("txtSonTalk"))) & "' "

					If Request.Form("txtDaughteratTalk") = 1 Then
					strSQL = strSQL & ", DaughteratTalk = 1 "
					Else
					strSQL = strSQL & ", DaughteratTalk = 0 "
					End If
					strSQL = strSQL & ", DaughterTalk = '" &Cstr(newstr(Request.Form("txtDaughterTalk"))) & "' "

					If Request.Form("txtInterpretatTalk") = 1 Then
					strSQL = strSQL & ", InterpretatTalk = 1 "
					Else
					strSQL = strSQL & ", InterpretatTalk = 0 "
					End If
					strSQL = strSQL & ", InterpretTalk = '" &Cstr(newstr(Request.Form("txtInterpretTalk"))) & "' "


					If Request.Form("txtOtheratTalk") = 1 Then
					strSQL = strSQL & ", OtheratTalk = 1 "
					Else
					strSQL = strSQL & ", OtheratTalk = 0 "
					End If
					strSQL = strSQL & ", OtherTalk = '" &Cstr(newstr(Request.Form("txtOtherTalk"))) & "' "
					If Request.Form("txtImmunoSideEffects") = 1 Then
					strSQL = strSQL & ", ImmunoSideEffects = 1 "
					Else
					strSQL = strSQL & ", ImmunoSideEffects = 0 "
					End If
					If Request.Form("txtImmunoRejection") = 1 Then
					strSQL = strSQL & ", ImmunoRejection = 1 "
					Else
					strSQL = strSQL & ", ImmunoRejection = 0 "
					End If
					If Request.Form("txtImmunoInfection") = 1 Then
					strSQL = strSQL & ", ImmunoInfection = 1 "
					Else
					strSQL = strSQL & ", ImmunoInfection = 0 "
					End If
					If Request.Form("txtImmunoCancer") = 1 Then
					strSQL = strSQL & ", ImmunoCancer = 1 "
					Else
					strSQL = strSQL & ", ImmunoCancer = 0 "
					End If
					If Request.Form("txtImmunoNonCompliance") = 1 Then
					strSQL = strSQL & ", ImmunoNonCompliance = 1 "
					Else
					strSQL = strSQL & ", ImmunoNonCompliance = 0 "
					End If
					strSQL = strSQL & ", OtherImmunoComplications = '" &Cstr(newstr(Request.Form("txtOtherImmunoComplications"))) & "' "
					If Request.Form("txtSurgWoundHealing") = 1 Then
					strSQL = strSQL & ", SurgWoundHealing = 1 "
					Else
					strSQL = strSQL & ", SurgWoundHealing = 0 "
					End If
					If Request.Form("txtSurgLung") = 1 Then
					strSQL = strSQL & ", SurgLung = 1 "
					Else
					strSQL = strSQL & ", SurgLung = 0 "
					End If
					If Request.Form("txtSurgCardiac") = 1 Then
					strSQL = strSQL & ", SurgCardiac = 1 "
					Else
					strSQL = strSQL & ", SurgCardiac = 0 "
					End If
					If Request.Form("txtSurgNutritional") = 1 Then
					strSQL = strSQL & ", SurgNutritional = 1 "
					Else
					strSQL = strSQL & ", SurgNutritional = 0 "
					End If
					If Request.Form("txtSurgAnesthetic") = 1 Then
					strSQL = strSQL & ", SurgAnesthetic = 1 "
					Else
					strSQL = strSQL & ", SurgAnesthetic = 0 "
					End If
					If Request.Form("txtSurgStroke") = 1 Then
					strSQL = strSQL & ", SurgStroke = 1 "
					Else
					strSQL = strSQL & ", SurgStroke = 0 "
					End If
					If Request.Form("txtSurgDeath") = 1 Then
					strSQL = strSQL & ", SurgDeath = 1 "
					Else
					strSQL = strSQL & ", SurgDeath = 0 "
					End If
					strSQL = strSQL & ", OtherSurgComplications = '" &Cstr(newstr(Request.Form("txtOtherSurgComplications"))) & "' "

					If Request.Form("txtDonorUNOSPolicy") = 1 Then
					strSQL = strSQL & ", DonorUNOSPolicy = 1 "
					Else
					strSQL = strSQL & ", DonorUNOSPolicy = 0 "
					End If
					If Request.Form("txtDonorTypes") = 1 Then
					strSQL = strSQL & ", DonorTypes = 1 "
					Else
					strSQL = strSQL & ", DonorTypes = 0 "
					End If
					If Request.Form("txtDonorInfections") = 1 Then
					strSQL = strSQL & ", DonorInfections = 1 "
					Else
					strSQL = strSQL & ", DonorInfections = 0 "
					End If
					If Request.Form("txtDonorMalignancy") = 1 Then
					strSQL = strSQL & ", DonorMalignancy = 1 "
					Else
					strSQL = strSQL & ", DonorMalignancy = 0 "
					End If
					strSQL = strSQL & ", OtherDonorIssues = '" &Cstr(newstr(Request.Form("txtOtherDonorIssues"))) & "' "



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
			if objRS2("Organ")="Kidney" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then

					If Request.Form("txtKidneyBleeding") = 1 Then
					strSQL = strSQL & ", KidneyBleeding = 1 "
					Else
					strSQL = strSQL & ", KidneyBleeding = 0 "
					End If
					If Request.Form("txtRenalVeinStenThromb") = 1 Then
					strSQL = strSQL & ", RenalVeinStenThromb= 1 "
					Else
					strSQL = strSQL & ", RenalVeinStenThromb = 0 "
					End If
					If Request.Form("txtRenalArtStenThromb") = 1 Then
					strSQL = strSQL & ", RenalArtStenThromb = 1 "
					Else
					strSQL = strSQL & ", RenalArtStenThromb = 0 "
					End If
					If Request.Form("txtUreterLeakSten") = 1 Then
					strSQL = strSQL & ", UreterLeakSten = 1 "
					Else
					strSQL = strSQL & ", UreterLeakSten = 0 "
					End If
					If Request.Form("txtCentralVeinAccess") = 1 Then
					strSQL = strSQL & ", CentralVeinAccess= 1 "
					Else
					strSQL = strSQL & ", CentralVeinAccess = 0 "
					End If
					If Request.Form("txtKidneyReoperation") = 1 Then
					strSQL = strSQL & ", KidneyReoperation = 1 "
					Else
					strSQL = strSQL & ", KidneyReoperation= 0 "
					End If
					If Request.Form("txtKidneyBiopsies") = 1 Then
					strSQL = strSQL & ", KidneyBiopsies = 1 "
					Else
					strSQL = strSQL & ", KidneyBiopsies = 0 "
					End If
					If Request.Form("txtNonFunctKidney") = 1 Then
					strSQL = strSQL & ", NonFunctKidney = 1 "
					Else
					strSQL = strSQL & ", NonFunctKidney = 0 "
					End If
					If Request.Form("txtRecKidneyDisease") = 1 Then
					strSQL = strSQL & ", RecKidneyDisease = 1 "
					Else
					strSQL = strSQL & ", RecKidneyDisease = 0 "
					End If
					If Request.Form("txtHematoma") = 1 Then
					strSQL = strSQL & ", Hematoma = 1 "
					Else
					strSQL = strSQL & ", Hematoma = 0 "
					End If
					strSQL = strSQL & ", OtherKTxComplications = '"& Cstr(newstr(Request.Form("txtOtherKTxComplications")))&"' "
				End If
				if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then

					If Request.Form("txtPancreasBleeding") = 1 Then
					strSQL = strSQL & ", PancreasBleeding = 1 "
					Else
					strSQL = strSQL & ", PancreasBleeding = 0 "
					End If
					If Request.Form("txtVeinStenThromb") = 1 Then
					strSQL = strSQL & ", VeinStenThromb = 1 "
					Else
					strSQL = strSQL & ", VeinStenThromb = 0 "
					End If
					If Request.Form("txtArtStenThromb") = 1 Then
					strSQL = strSQL & ", ArtStenThromb = 1 "
					Else
					strSQL = strSQL & ", ArtStenThromb = 0 "
					End If
					If Request.Form("txtBladderLeakSten") = 1 Then
					strSQL = strSQL & ", BladderLeakSten = 1 "
					Else
					strSQL = strSQL & ", BladderLeakSten = 0 "
					End If
					If Request.Form("txtBowelLeak") = 1 Then
					strSQL = strSQL & ", BowelLeak = 1 "
					Else
					strSQL = strSQL & ", BowelLeak = 0 "
					End If
					If Request.Form("txtPancreasReoperation") = 1 Then
					strSQL = strSQL & ", PancreasReoperation = 1 "
					Else
					strSQL = strSQL & ", PancreasReoperation = 0 "
					End If
					If Request.Form("txtPancreasBiopsies") = 1 Then
					strSQL = strSQL & ", PancreasBiopsies = 1 "
					Else
					strSQL = strSQL & ", PancreasBiopsies = 0 "
					End If
					If Request.Form("txtGIBleeding") = 1 Then
					strSQL = strSQL & ", GIBleeding = 1 "
					Else
					strSQL = strSQL & ", GIBleeding = 0 "
					End If
					If Request.Form("txtHematomaWoundInf") = 1 Then
					strSQL = strSQL & ", HematomaWoundInf = 1 "
					Else
					strSQL = strSQL & ", HematomaWoundInf = 0 "
					End If
					If Request.Form("txtNonFunctPancreas") = 1 Then
					strSQL = strSQL & ", NonFunctPancreas = 1 "
					Else
					strSQL = strSQL & ", NonFunctPancreas = 0 "
					End If
					If Request.Form("txtGraftPancreatitis") = 1 Then
					strSQL = strSQL & ", GraftPancreatitis = 1 "
					Else
					strSQL = strSQL & ", GraftPancreatitis = 0 "
					End If
					strSQL = strSQL & ", OtherPTxComplications = '"& Cstr(newstr(Request.Form("txtOtherPTxComplications")))&"' "
				End If
					If Len(Request.Form("txtMaxHLAMismatchABDR"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchABDR = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchABDR = "& Cstr(Request.Form("txtMaxHLAMismatchABDR"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchAB"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchAB = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchAB = "& Cstr(Request.Form("txtMaxHLAMismatchAB"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchADR"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchADR = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchADR = "& Cstr(Request.Form("txtMaxHLAMismatchADR"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchBDR"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchBDR = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchBDR = "& Cstr(Request.Form("txtMaxHLAMismatchBDR"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchA"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchA = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchA = "& Cstr(Request.Form("txtMaxHLAMismatchA"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchB"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchB = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchB = "& Cstr(Request.Form("txtMaxHLAMismatchB"))
					End If
					If Len(Request.Form("txtMaxHLAMismatchDR"))=0 Then
						strSQL = strSQL & ", MaxHLAMismatchDR = Null"
					Else
						strSQL = strSQL & ", MaxHLAMismatchDR = "& Cstr(Request.Form("txtMaxHLAMismatchDR"))
					End If

					strSQL = strSQL & ", AcceptExtendedKP = '" &Cstr(Request.Form("txtAcceptExtended"))& "' "
					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", AcceptExtendedKPDate = '"&Date&"'"
						strSQL = strSQL & ", AcceptEnblocDate = '"&Date&"'"
					End If
					strSQL = strSQL & ", KPArterialAnatomy = '"& Cstr(newstr(Request.Form("txtKPArterialAnatomy")))&"' "
					strSQL = strSQL & ", AcceptEnbloc = '" &Cstr(Request.Form("txtAcceptEnbloc"))& "' "
                    strSQL = strSQL & ", AcceptKDPI0MismatchLocal = '"& Cstr(Request.Form("txtAcceptKDPI0MismatchLocal"))& "'"
					strSQL = strSQL & ", AcceptKDPI0MismatchImport = '"& Cstr(Request.Form("txtAcceptKDPI0MismatchImport"))& "'"
					strSQL = strSQL & ", AcceptKDPInon0MismatchLocal = '"& Cstr(Request.Form("txtAcceptKDPInon0MismatchLocal"))& "'"
					strSQL = strSQL & ", AcceptKDPInon0MismatchImport = '"& Cstr(Request.Form("txtAcceptKDPInon0MismatchImport"))& "'"
					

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

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3



				If Request.Form("Action") = "Save and Authenticate"  Then
					If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending"  or objRS("AcceptEnbloc")="Pending" or objRS("AcceptExtendedKP")="Pending" or objRS("AcceptCardiacDeath")="Pending" then
						'Set required variables
						adCmdText = 1

						'Start building the SQL string
						strInsert = "Insert into Reminder (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						'Add the value if present
						strInsert = strInsert & ", ReminderDate"
						strValues = strValues &", '"& Cstr(DateAdd("m",1, objRS("TalkAuthenticatedDate")))& "'  "

						strInsert = strInsert & ", Reminder"
						strValues = strValues &", 'Check with patient to answer pending response to Donor Acceptance Criteria' "

						strInsert = strInsert & ", ReminderFor"
						strValues = strValues &", '"&Cstr(objRS2("EmployFName")&" "&objRS2("EmployLName"))&"' "

						'Create the command object
						Set objCmd1 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd1.ActiveConnection = oConn
						objCmd1.CommandText = strInsert &") "& strValues &")"
						objCmd1.CommandType = adCmdText

						'Execute the command
						objCmd1.Execute

						'Close and dereference database objects
						Set objCmd1 = Nothing


					End IF
'******************************************************************************************************************
'Here below create the authenticated document to save on \\sosa\itsweb_file$\Document\MAX\Reporting
'
'******************************************************************************************************************

					If objRS("TalkAuthenticatedBy")=objRS("TalkToWhom") then

					Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("Referral")&"_"&objRS("TalkUpdates")
							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>DOB: "&objRS("DOB")&", Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")
							note = note & "<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Transplant Evaluation Note: "&objRS("Organ")&" Transplantation"
							note = note & "<br>Date/Time: "&objRS("TalkDate")&" "&objRS("TalkTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")
							note = note & "<p>Diagnosis: "&objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")&" "&objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")&", "&objRS("OtherDx")

							PeopleAtTalk=""
							If objRS("SpouseatTalk") then  PeopleAtTalk = " and spouse, "&objRS("SpouseTalk")
							If objRS("MotheratTalk") then PeopleAtTalk = PeopleAtTalk&" and mother, "&objRS("MotherTalk")
							If objRS("FatheratTalk") then PeopleAtTalk = PeopleAtTalk&" and father, "&objRS("FatherTalk")
							If objRS("SonatTalk") then PeopleAtTalk = PeopleAtTalk&" and son(s), "&objRS("SonTalk")
							If objRS("DaughteratTalk") then PeopleAtTalk = PeopleAtTalk&" and daughter(s), "&objRS("DaughterTalk")
							If objRS("InterpretatTalk") then PeopleAtTalk = PeopleAtTalk&" and interpreter, "&objRS("InterpretTalk")
							If objRS("OtheratTalk") then PeopleAtTalk = PeopleAtTalk&" and other(s), "&objRS("OtherTalk")

							If not objRS1.EOF then 
							note = note & "<p>Today, "&objRS("FirstName")&" "& objRS("LastName")&" is seen in consultation at the request of Dr. "&objRS1("FName")&" "&objRS1("LName")&" for evaluation of "&objRS("Organ")&" transplant." 
							End If
							note = note & "<br>I spent "&objRS("TalkMinutes")&" minutes discussing "&objRS("Organ")&" transplantation and organ allocation face-to-face with "&objRS("FirstName")&" "& objRS("LastName")&PeopleAtTalk&". 100% of my time was spent in counseling/coordination of care."

							if objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then
							  TextComp = ""
							  If objRS("KidneyBleeding") then TextComp = " bleeding"
							  If objRS("RenalVeinStenThromb") then TextComp = TextComp&", renal vein stenosis/thrombosis"
							  If objRS("RenalArtStenThromb") then TextComp = TextComp&", renal artery stenosis/thrombosis"
							  If objRS("UreterLeakSten") then TextComp = TextComp&", ureter leaking/stenosis/stricture"
							  If objRS("CentralVeinAccess") then TextComp = TextComp&", central venous access"
							  If objRS("KidneyReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							  If objRS("KidneyBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							  If objRS("NonFunctKidney") then TextComp = TextComp&", kidney non-function/delayed"
							  If objRS("RecKidneyDisease") then TextComp = TextComp&", recurrence of original kidney disease"
							  If objRS("Hematoma") then TextComp = TextComp&", hematoma/seroma/lymphocele"
							  If Len(objRS("OtherKTxComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherKTxComplications")&")"

							  note = note & "<p>We discussed complications of kidney transplantation including"& TextComp&"."
							End If

							if objRS("Organ")="Pancreas" or objRS("Organ")="Pancreas Islet" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then
							  TextComp = ""
							  If objRS("PancreasBleeding") then TextComp = " bleeding"
							  If objRS("VeinStenThromb") then TextComp = TextComp&", venous stenosis/thrombosis"
							  If objRS("ArtStenThromb") then TextComp = TextComp&", arterial stenosis/thrombosis"
							  If objRS("BladderLeakSten") then TextComp = TextComp&", bladder drainage and leaking/stenosis"
							  If objRS("BowelLeak") then TextComp = TextComp&", bowel leaking/obstruction/internal hernia"
							  If objRS("PancreasReoperation") then TextComp = TextComp&", re-operation/interventional radiology"
							  If objRS("PancreasBiopsies") then TextComp = TextComp&", biopsies and possible complications"
							  If objRS("NonFunctPancreas") then TextComp = TextComp&", non-function/delayed of the pancreas"
							  If objRS("GraftPancreatitis") then TextComp = TextComp&", graft pancreatitis"
							  If objRS("GIBleeding") then TextComp = TextComp&", GI bleeding"
							  If objRS("HematomaWoundInf") then TextComp = TextComp&", hematoma and wound drainage/infection"
							  If Len(objRS("OtherPTxComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherPTxComplications")&")"

							  note = note & "<p>We discussed complications of Pancreas transplantation including"& TextComp&"."
							End If


							TextComp = ""
							If objRS("ImmunoSideEffects") then TextComp = " side effects"
							If objRS("ImmunoRejection") then TextComp = TextComp&", rejection/treatment"
							If objRS("ImmunoInfection") then TextComp = TextComp&", infection"
							If objRS("ImmunoCancer") then TextComp = TextComp&", cancer"
							If objRS("ImmunoNonCompliance") then TextComp = TextComp&", non-compliance"
							If Len(objRS("OtherImmunoComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherImmunoComplications")&")"

							note = note & "<p>We discussed complications of immunosuppressive medication including"&TextComp&"."

							TextComp = ""
							If objRS("SurgWoundHealing") then TextComp = " poor wound healing/dehiscence and other problems"
							If objRS("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS("SurgAnesthetic") then TextComp = TextComp&", anesthetic"
							If objRS("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS("SurgDeath") then TextComp = TextComp&", death"
							If Len(objRS("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS("DonorUNOSPolicy") then TextComp =" UNOS policy of organ allocation"
							If objRS("DonorTypes") then TextComp = TextComp&", types of donors"
							If objRS("DonorInfections") then TextComp = TextComp&", donor acquired infections"
							If objRS("DonorMalignancy") then TextComp = TextComp&", donor acquired malignancy"
							If Len(objRS("OtherDonorIssues"))>0 then TextComp = TextComp&", other("&objRS("OtherDonorIssues")&")"

							note = note & "<p>We discussed donor allocation issues including"&TextComp&"."

							TextComp=""

							If objRS("AcceptNoRiskDonor")="1" or objRS("AcceptHCV")="1" or objRS("AcceptHBcAb")="1" or objRS("AcceptEnbloc")="1" or objRS("AcceptExtendedKP")="1" or objRS("AcceptCardiacDeath")="1" then

								If objRS("AcceptNoRiskDonor")="0" then TextComp =", accept a PHS increased risk donor"
								If objRS("AcceptHCV")="1" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS("AcceptHBcAb")="1" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS("AcceptExtendedKP")="1" then TextComp = TextComp&", accept donor with KDPI>85%"
								If objRS("AcceptCardiacDeath")="1" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS("AcceptEnbloc")="1" then TextComp = TextComp&", accept an enbloc renal transplant"
                                If Len(objRS("AcceptKDPI0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for zero mismatch local: "&objRS("AcceptKDPI0MismatchLocal")&"%"
								If Len(objRS("AcceptKDPI0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for zero mismatch import: "&objRS("AcceptKDPI0MismatchImport")&"%"
								If Len(objRS("AcceptKDPInon0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch local: "&objRS("AcceptKDPInon0MismatchLocal")&"%"
								If Len(objRS("AcceptKDPInon0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch import: "&objRS("AcceptKDPInon0MismatchImport")&"%"
								note = note & "<p>The patients desires to use the following type of donor organs"&TextComp&"."
							End IF

							If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending"  or objRS("AcceptEnbloc")="Pending" or objRS("AcceptExtendedKP")="Pending" or objRS("AcceptCardiacDeath")="Pending" then
							TextComp=""
								If objRS("AcceptNoRiskDonor")="Pending" then TextComp =", accept a PHS increased risk donor"
								If objRS("AcceptHCV")="Pending" then TextComp = TextComp&", accept an HCV antibody positive donor"
								If objRS("AcceptHBcAb")="Pending" then TextComp = TextComp&", accept an Hep B core antibody positive donor"
								If objRS("AcceptExtendedKP")="Pending" then TextComp = TextComp&", accept a donor with KDPI>85%"
								If objRS("AcceptCardiacDeath")="Pending" then TextComp = TextComp&", accept a donor after cardiac death"
								If objRS("AcceptEnbloc")="Pending" then TextComp = TextComp&", accept an enbloc renal transplant"
                                If Len(objRS("AcceptKDPI0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for zero mismatch local: "&objRS("AcceptKDPI0MismatchLocal")&"%"
								If Len(objRS("AcceptKDPI0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for zero mismatch import: "&objRS("AcceptKDPI0MismatchImport")&"%"
								If Len(objRS("AcceptKDPInon0MismatchLocal"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch local: "&objRS("AcceptKDPInon0MismatchLocal")&"%"
								If Len(objRS("AcceptKDPInon0MismatchImport"))>0 then TextComp = TextComp&", max KDPI for non-zero mismatch import: "&objRS("AcceptKDPInon0MismatchImport")&"%"
								
								note = note & "<br>The patient's decision is pending for the following type of donor organs"&TextComp&"."
							End If

							If Len(objRS("MaxHLAMismatchABDR"))>0 or Len(objRS("MaxHLAMismatchAB"))>0 or Len(objRS("MaxHLAMismatchADR"))>0 or Len(objRS("MaxHLAMismatchBDR"))>0 or Len(objRS("MaxHLAMismatchA"))>0 or Len(objRS("MaxHLAMismatchB"))>0 or Len(objRS("MaxHLAMismatchDR"))>0 Then
							  TextComp=""
							  If Len(objRS("MaxHLAMismatchABDR"))>0 then TextComp =", "&objRS("MaxHLAMismatchABDR")&" of HLA ABDR mismatches"
							  If Len(objRS("MaxHLAMismatchAB"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchAB")&" of HLA AB mismatches"
							  If Len(objRS("MaxHLAMismatchADR"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchADR")&" of HLA ADR mismatches"
							  If Len(objRS("MaxHLAMismatchBDR"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchBDR")&" of HLA BDR mismatches"
							  If Len(objRS("MaxHLAMismatchA"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchA")&" of HLA A mismatches"
							  If Len(objRS("MaxHLAMismatchB"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchB")&" of HLA B mismatches"
							  If Len(objRS("MaxHLAMismatchDR"))>0 then TextComp = TextComp&", "&objRS("MaxHLAMismatchDR")&" of HLA DR mismatches"
							  note = note & "<p>The patient accepts the maximum number"&TextComp&"."
							End If

							If objRS("RemovedIfTooSick")="1" Then
							 note = note & "<p>Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted."
							End If
							
							If Len(objRS("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS("SpecConsider")
							End If

							If objRS("QuestionAnswered")="1" Then
							  note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							  note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If
                            If objRS("TalkToWhom") = "Claire Works" then
                            note = note & "<p>Evaluation done by "&objRS("TalkToWhom")&", ARNP."
							note = note &"<br>Transplant Surgery<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
                            Else
							note = note & "<p>Evaluation done by Dr. "&objRS("TalkToWhom")&"."
							note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
                            End If
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")

							objRS1.MoveNext
							Loop

							note = note & "</html>"

						   objRS1.Requery


							if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If


						 'response.write note

						   saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",objRS("TalkDate"),npi1,npi2,npi3,npi4,"",""

						   	'Sent notification email
							If Len(missingNPI)>0 then

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Surgeon Talk"
							myMail.From=Session("user_id")&"@u.washington.edu"
							'myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" has missing data "&missingNPI

							myMail.To="mpeccoud@u.washington.edu"
							myMail.Send

							set myMail=nothing

						   	End If

						    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
						End If
					End If%>
					
					
					  <%if Len(objRS("TalkAuthenticatedBy"))>0 and not Request.Form("Action")="Change" then%>
			            <font face="Arial Black">Clinic Note Authenticated </font> by <%=objRS("TalkAuthenticatedBy")%> on <%=objRS("TalkAuthenticatedDate")%>
			            <a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			            <br>
			            <form  onsubmit="return formvalidation(this)" action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<%If FullAccess then%>
						<input type=submit name="btnSubmit" value="Open and Re-Create Note">
						<input type=hidden name="Action" value="Change">
						<%end if %>
						</form>
			            <hr />
			            <%End If%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtTalkUpdates value=<%=objRS("TalkUpdates")%> >
							</td>
							<td>Diagnosis: <font color="Red"><%=objRS("KPrimDx")&" "&objRS("KPrimDxSpecify")&" "&objRS("PPrimDx")&" "&objRS("PPrimDxSpecify")%></font></p></td>
							<td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%If Len(objRS("TalkAuthenticatedBy"))=0 or ISNULL(objRS("TalkAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio name=txtSurgeonTalk value="Yes" <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtSurgeonTalk value="No" <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select FullName, Name from Attendings where FullName is not NUll  ORDER BY Name", Oconn, 1, 3
								%>
							<td width="30%"><select name=txtTalkToWhom>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("FullName")%>" <% If objRS("TalkToWhom")=objRS3("FullName") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>

						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><input type=text name=txtTalkDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS("TalkDate")%>></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><input type=text name=txtTalkTime maxlength=50 size=10 value="<%=objRS("TalkTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Talk</font></td>
								<td ><input type=checkbox name="txtNoOneatTalk" value=1 <%if objRS("NoOneatTalk") then Response.Write "CHECKED"%>>No One</td>
								<td ><input type=checkbox name="txtSpouseatTalk" value=1 <%if objRS("SpouseatTalk") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseTalk maxlength=50 size=20 value="<%=objRS("SpouseTalk")%>"></td>
								<td><input type=checkbox name="txtMotheratTalk" value=1 <%if objRS("MotheratTalk") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherTalk maxlength=50 size=22 value="<%=objRS("MotherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatTalk" value=1 <%if objRS("SonatTalk") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonTalk maxlength=50 size=32 value="<%=objRS("SonTalk")%>"></td>
								<td><input type=checkbox name="txtFatheratTalk" value=1 <%if objRS("FatheratTalk") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherTalk maxlength=50 size=22 value="<%=objRS("FatherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratTalk" value=1 <%if objRS("DaughteratTalk") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterTalk maxlength=50 size=27 value="<%=objRS("DaughterTalk")%>"></td>
								<td><input type=checkbox name="txtInterpretatTalk" value=1 <%if objRS("InterpretatTalk") then Response.Write "CHECKED"%>>Interpreter:<input type=text name=txtInterpretTalk maxlength=50 size=20 value="<%=objRS("InterpretTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratTalk" value=1 <%if objRS("OtheratTalk") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherTalk maxlength=50 size=69 value="<%=objRS("OtherTalk")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtTalkMinutes  maxlength=10 size=5 value="<%=objRS("TalkMinutes")%>">
								minutes spent with patient discussing <%=objRS2("Organ")%> Transplant.</td>

						</tr>

						</table>
					<hr>
			<%if objRS2("Organ")="Kidney" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Kidney Transplant:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtKidneyBleeding" value=1 <%if objRS("KidneyBleeding") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Bleeding</td>
						<td><input type=checkbox name="txtRenalVeinStenThromb" value=1 <%if objRS("RenalVeinStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Renal Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit2">
								<%end If%>
								</td>
							<td><input type=checkbox name="txtRenalArtStenThromb" value=1 <%if objRS("RenalArtStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Renal Artery Stenosis/Thrombosis</td>
							<td><input type=checkbox name="txtUreterLeakSten" value=1 <%if objRS("UreterLeakSten") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Ureter Leaking/Stenosis/Stricture</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtCentralVeinAccess" value=1 <%if objRS("CentralVeinAccess") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Central Venous Access</td>
							<td><input type=checkbox name="txtKidneyReoperation" value=1 <%if objRS("KidneyReoperation") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtKidneyBiopsies" value=1 <%if objRS("KidneyBiopsies") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Biopsies and possible complications</td>
							<td><input type=checkbox name="txtHematoma" value=1 <%if objRS("Hematoma") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Hematoma/Seroma/Lymphocele</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRecKidneyDisease" value=1 <%if objRS("RecKidneyDisease") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Recurrence of original kidney disease</td>
							<td><input type=checkbox name="txtNonFunctKidney" value=1 <%if objRS("NonFunctKidney") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Kidney Non-function/delayed</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherKTxComplications><%=objRS("OtherKTxComplications")%></textarea></td>
						</tr>
					</table>
				<%End If%>
				<%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" then response.write "<p><font face='Arial Black'>Discussion</font></p>"%></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Pancreas Transplant:</font></p></td>
						</tr>
						<tr>
							<td><%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" then response.write "<font face='Arial Black'>Items</font>"%></td>
							<td><input type=checkbox name="txtPancreasBleeding" value=1 <%if objRS("PancreasBleeding") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Bleeding</td>
						<td><input type=checkbox name="txtVeinStenThromb" value=1 <%if objRS("VeinStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Venous Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit3">
								<%end If%>
								</td>
							<td><input type=checkbox name="txtArtStenThromb" value=1 <%if objRS("ArtStenThromb") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Arterial Stenosis/Thrombosis</td>
							<td><input type=checkbox name="txtBladderLeakSten" value=1 <%if objRS("BladderLeakSten") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Bladder Drainage and Leaking/Stenosis</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBowelLeak" value=1 <%if objRS("BowelLeak") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Bowel Leaking/Obstruction/Internal Hernia</td>
							<td><input type=checkbox name="txtPancreasReoperation" value=1 <%if objRS("PancreasReoperation") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPancreasBiopsies" value=1 <%if objRS("PancreasBiopsies") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Biopsies and possible complications</td>
							<td><input type=checkbox name="txtHematomaWoundInf" value=1 <%if objRS("HematomaWoundInf") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Hematoma and Wound drainage/infection</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtGIBleeding" value=1 <%if objRS("GIBleeding") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>GI Bleeding</td>
							<td><input type=checkbox name="txtNonFunctPancreas" value=1 <%if objRS("NonFunctPancreas") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Non-function/delayed of the pancreas</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtGraftPancreatitis" value=1 <%if objRS("GraftPancreatitis")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Graft pancreatitis</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherPTxComplications><%=objRS("OtherPTxComplications")%></textarea></td>
						</tr>
					</table>



				<%End If%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of Immunosuppressive Medication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS("ImmunoSideEffects") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Side effects</td>
							<td><input type=checkbox name="txtImmunoRejection" value=1 <%if objRS("ImmunoRejection")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Rejection/treatment</td>
							<td><input type=checkbox name="txtImmunoInfection" value=1 <%if objRS("ImmunoInfection") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Infection</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoCancer" value=1 <%if objRS("ImmunoCancer") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Cancer</td>
							<td><input type=checkbox name="txtImmunoNonCompliance" value=1 <%if objRS("ImmunoNonCompliance") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Non-compliance</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherImmunoComplications><%=objRS("OtherImmunoComplications")%></textarea></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complication of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgWoundHealing" value=1 <%if objRS("SurgWoundHealing") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Poor wound healing/dehiscence and other problems</td>
							<td><input type=checkbox name="txtSurgLung" value=1 <%if objRS("SurgLung") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Lung problems</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgCardiac" value=1 <%if objRS("SurgCardiac") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Cardiac problems</td>
							<td><input type=checkbox name="txtSurgNutritional" value=1 <%if objRS("SurgNutritional") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Nutritional</td>
							<td><input type=checkbox name="txtSurgAnesthetic" value=1 <%if objRS("SurgAnesthetic") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Anesthetic</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgStroke" value=1 <%if objRS("SurgStroke") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Stroke and other neurological problems</td>
							<td><input type=checkbox name="txtSurgDeath" value=1 <%if objRS("SurgDeath") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherSurgComplications><%=objRS("OtherSurgComplications")%></textarea></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Donor Allocation Issues:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><input type=checkbox name="txtDonorUNOSPolicy" value=1 <%if objRS("DonorUNOSPolicy") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>UNOS policy of organ allocation</td>
							<td><input type=checkbox name="txtDonorTypes" value=1 <%if objRS("DonorTypes") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Types of donors</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtDonorInfections" value=1 <%if objRS("DonorInfections") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Donor acquired infections</td>
							<td><input type=checkbox name="txtDonorMalignancy" value=1 <%if objRS("DonorMalignancy") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Donor acquired malignancy</td>
						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherDonorIssues><%=objRS("OtherDonorIssues")%></textarea></td>
						</tr>

					</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ></td>
							<td align="center" bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">Donor Acceptance Criteria:</font></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td width="50%" >Maximum Acceptable Number of HLA Mismatches:</td>
							<td width="37%">ABDR<Select name=txtMaxHLAMismatchABDR >
											<Option value="" <% If objRS("MaxHLAMismatchABDR")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchABDR")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchABDR")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchABDR")="2" Then Response.Write "Selected"%>>2
											<Option value="3" <% If objRS("MaxHLAMismatchABDR")="3" Then Response.Write "Selected"%>>3
											<Option value="4" <% If objRS("MaxHLAMismatchABDR")="4" Then Response.Write "Selected"%>>4
											<Option value="5" <% If objRS("MaxHLAMismatchABDR")="5" Then Response.Write "Selected"%>>5
											<Option value="6" <% If objRS("MaxHLAMismatchABDR")="6" Then Response.Write "Selected"%>>6
											</Select>
							AB<Select name=txtMaxHLAMismatchAB >
											<Option value="" <% If objRS("MaxHLAMismatchAB")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchAB")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchAB")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchAB")="2" Then Response.Write "Selected"%>>2
											<Option value="3" <% If objRS("MaxHLAMismatchAB")="3" Then Response.Write "Selected"%>>3
											<Option value="4" <% If objRS("MaxHLAMismatchAB")="4" Then Response.Write "Selected"%>>4
											</Select>
							ADR<Select name=txtMaxHLAMismatchADR >
											<Option value="" <% If objRS("MaxHLAMismatchADR")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchADR")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchADR")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchADR")="2" Then Response.Write "Selected"%>>2
											<Option value="3" <% If objRS("MaxHLAMismatchADR")="3" Then Response.Write "Selected"%>>3
											<Option value="4" <% If objRS("MaxHLAMismatchADR")="4" Then Response.Write "Selected"%>>4
											</Select></td>
						</tr>
						<tr></tr>
						<td ></td>
							<td ></td>
							<td >BDR<Select name=txtMaxHLAMismatchBDR >
											<Option value="" <% If objRS("MaxHLAMismatchBDR")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchBDR")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchBDR")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchBDR")="2" Then Response.Write "Selected"%>>2
											<Option value="3" <% If objRS("MaxHLAMismatchBDR")="3" Then Response.Write "Selected"%>>3
											<Option value="4" <% If objRS("MaxHLAMismatchBDR")="4" Then Response.Write "Selected"%>>4
											</Select>
							A<Select name=txtMaxHLAMismatchA >
											<Option value="" <% If objRS("MaxHLAMismatchA")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchA")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchA")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchA")="2" Then Response.Write "Selected"%>>2
											</Select>
							B<Select name=txtMaxHLAMismatchB >
											<Option value="" <% If objRS("MaxHLAMismatchB")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchB")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchB")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchB")="2" Then Response.Write "Selected"%>>2
											</Select>
								DR<Select name=txtMaxHLAMismatchDR >
											<Option value="" <% If objRS("MaxHLAMismatchDR")="" Then Response.Write "Selected"%>>
											<Option value="0" <% If objRS("MaxHLAMismatchDR")="0" Then Response.Write "Selected"%>>0
											<Option value="1" <% If objRS("MaxHLAMismatchDR")="1" Then Response.Write "Selected"%>>1
											<Option value="2" <% If objRS("MaxHLAMismatchDR")="2" Then Response.Write "Selected"%>>2
											</Select>
											</td>
						</tr>

					</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="13%"></td>
							<td>Accept a PHS increased risk donor?</td>
							<td ><input type=radio name=txtAcceptNoRiskDonor value=0 <% If objRS("AcceptNoRiskDonor")="0" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptNoRiskDonor value=1 <% If objRS("AcceptNoRiskDonor")="1" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptNoRiskDonorDate")%></td>
						</tr>
                        <tr>
							<td></td>
							<td >Accept a donor after cardiac death?</td>
							<td ><input type=radio name=txtAcceptCardiacDeath value=1 <% If objRS("AcceptCardiacDeath")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptCardiacDeath value=0 <% If objRS("AcceptCardiacDeath")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptCardiacDeathDate")%></td>
						</tr>
						<tr>
							<td></td>
							<td >Accept an Hep B core antibody positive donor?</td>
							<td ><input type=radio name=txtAcceptHBcAb value=1 <% If objRS("AcceptHBcAb")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptHBcAb value=0 <% If objRS("AcceptHBcAb")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHBcAbDate")%></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept an HCV antibody positive donor?</td>
							<td ><input type=radio name=txtAcceptHCV value=1 <% If objRS("AcceptHCV")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptHCV value=0 <% If objRS("AcceptHCV")="0" Then Response.Write "CHECKED"%>> No
							
							<%=objRS("AcceptHCVDate")%></td>
						</tr>

						
						<tr></tr>
						
						<tr>
							<td></td>
							<td >Accept KDPI>85 donor?</td>
							<td ><input type=radio name=txtAcceptExtended value=1 <% If objRS("AcceptExtendedKP")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptExtended value=0 <% If objRS("AcceptExtendedKP")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptExtendedKPDate")%></td>
						</tr>
						
						<tr></tr>
						<tr>
							<td></td>
							<td>Accept an enbloc renal transplant?</td>
							<td ><input type=radio name=txtAcceptEnbloc value=1 <% If objRS("AcceptEnbloc")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtAcceptEnbloc value=0 <% If objRS("AcceptEnbloc")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptEnblocDate")%></td>
						</tr>
						<tr></tr>
                         <tr>
                            <td></td>
							<td >Max KDPI for 0 mismatch</td>
					        <td>Local: <input type=text name=txtAcceptKDPI0MismatchLocal maxlength=10 size=5 value="<%=objRS("AcceptKDPI0MismatchLocal")%>" >% 
					            Import: <input type=text name=txtAcceptKDPI0MismatchImport maxlength=10 size=5 value="<%=objRS("AcceptKDPI0MismatchImport")%>" >% 
					        </td>
					        
					    </tr>
					    <tr></tr>
					    <tr>
					        <td></td>
							<td >Max KDPI for non-0 mismatch</td>
					        <td>Local: <input type=text name=txtAcceptKDPInon0MismatchLocal maxlength=10 size=5 value="<%=objRS("AcceptKDPInon0MismatchLocal")%>" >% 
					            Import: <input type=text name=txtAcceptKDPInon0MismatchImport maxlength=10 size=5 value="<%=objRS("AcceptKDPInon0MismatchImport")%>" >% 
					        </td>
					        
					    </tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio name=txtQuestionAnswered value=1 <% If objRS("QuestionAnswered")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtQuestionAnswered value=0 <% If objRS("QuestionAnswered")="0" Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" ><font color=#cc00ff>Please contact me for research opportunities?</font>
							<input type=radio name=txtContactForResearch value=1 <% If objRS("ContactForResearch")="1" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
								<input type=radio name=txtContactForResearch value=0 <% If objRS("ContactForResearch")="0" Then Response.Write "CHECKED"%> ID="Radio6"> No
								<input type=radio name=txtContactForResearch value="Undecided" <% If objRS("ContactForResearch")="Undecided" Then Response.Write "CHECKED"%> ID="Radio12"> Undecided
								<%=objRS("ContactForResearchDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted?
							<input type=radio  name=txtRemovedIfTooSick value=1 <% If objRS("RemovedIfTooSick")="1" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
							<input type=radio  name=txtRemovedIfTooSick value=0 <% If objRS("RemovedIfTooSick")="0" Then Response.Write "CHECKED"%> ID="Radio4"> No
								<%=objRS("RemovedIfTooSickDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient signed consent for Expanded Donor?
							<input type=radio   <% If objRS("NotifyExpandForm") Then Response.Write "CHECKED"%> ID=Radio > Yes
							<input type=radio  <% If not objRS("NotifyExpandForm") Then Response.Write "CHECKED"%> ID=Radio > No
								<%if Len(objRS("NotifyExpandFormBy"))>0 then response.Write "<i>(checked by "&objRS("NotifyExpandFormBy")&"</i>)"%></td>
						</tr>
					</Table>



					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td ><textarea rows=2 cols=50 name=txtKPArterialAnatomy><%=objRS("KPArterialAnatomy")%></textarea></td>
					</tr>
					<tr></tr>
					<tr>
						<td width="26%"bgcolor="#dbdbdb"><font color="Purple">Any known malignancies?</td>
						<td width="74%"><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>

						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td  ><textarea rows=2 cols=50 name=txtSpecConsider><%=objRS("SpecConsider")%></textarea></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td  ><textarea rows=2 cols=50 name=txtAddTestRequested ID="Textarea2"><%=objRS("AddTestRequested")%></textarea></td>
						</tr>
					</table>

					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">
									<%Else%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

					<%Set objRS1=  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select EvalByWho from PreTxSurgEval where ReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3
					If not objRS1.EOF then

				    	If UserRS("username")=objRS1("EvalByWho") and UserRS("username")=objRS("TalkToWhom")  then %>

					     <font face="Arial Black">New Eval+Talk Clinic Note</font>

					    <form target="report" action="EvalTalkNote.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form2">
					    <input type=submit name=btnSubmit value="Preview and Authenticate Combine Eval+Talk Note" ID="Submit6"></form>
			    	<%End If
			         End IF

			    	objRS1.Close
					Set objRS1 = Nothing%>

			<%Else%>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<td width="30%"><%=objRS("TalkToWhom")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><%=objRS("TalkDate")%></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><%=objRS("TalkTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS("NoOneatTalk") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS("SpouseatTalk") then Response.Write "&#9632"%>Spouse: <%=objRS("SpouseTalk")%></td>
								<td><%if objRS("MotheratTalk") then Response.Write "&#9632"%>Mother: <%=objRS("MotherTalk")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Talk</font></td>
								<td colspan="2"><%if objRS("SonatTalk") then Response.Write "&#9632"%>Son(s):<%=objRS("SonTalk")%></td>
								<td><%if objRS("FatheratTalk") then Response.Write "&#9632"%>Father:<%=objRS("FatherTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS("DaughteratTalk") then Response.Write "&#9632"%>Daughter(s):<%=objRS("DaughterTalk")%></td>
								<td><%if objRS("InterpretatTalk") then Response.Write "&#9632"%>Interpreter:<%=objRS("InterpretTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS("OtheratTalk") then Response.Write "&#9632"%>Other(s):<%=objRS("OtherTalk")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS("TalkMinutes")%>	minutes spent with patient discussing <%=objRS2("Organ")%> Transplant.</td>
						</tr>
						</table>
					<hr>
					<%if objRS2("Organ")="Kidney" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Kidney Transplant:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS("KidneyBleeding") then Response.Write "&#9632"%>Bleeding</td>
						<td><%if objRS("RenalVeinStenThromb") then Response.Write "&#9632"%>Renal Vein Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("RenalArtStenThromb") then Response.Write "&#9632"%>Renal Artery Stenosis/Thrombosis</td>
							<td><%if objRS("UreterLeakSten") then Response.Write "&#9632"%>Ureter Leaking/Stenosis/Stricture</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("CentralVeinAccess") then Response.Write "&#9632"%>Central Venous Access</td>
							<td><%if objRS("KidneyReoperation") then Response.Write "&#9632"%>Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("KidneyBiopsies") then Response.Write "&#9632"%>Biopsies and possible complications</td>
							<td><%if objRS("Hematoma") then Response.Write "&#9632"%>Hematoma/Seroma/Lymphocele</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("RecKidneyDisease") then Response.Write "&#9632"%>Recurrence of original kidney disease</td>
							<td><%if objRS("NonFunctKidney") then Response.Write "&#9632"%>Kidney Non-function/delayed</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<%=objRS("OtherKTxComplications")%></td>
						</tr>
					</table>
					<%end If%>
					<%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" then response.write "<p><font face='Arial Black'>Discussion</font></p>"%></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Pancreas Transplant:</font></p></td>
						</tr>
						<tr>
							<td><%if objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" then response.write "<font face='Arial Black'>Items</font>"%></td>
							<td><%if objRS("PancreasBleeding") then Response.Write "&#9632"%>Bleeding</td>
						<td><%if objRS("VeinStenThromb") then Response.Write "&#9632"%>Venous Stenosis/Thrombosis</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ArtStenThromb") then Response.Write "&#9632"%>Arterial Stenosis/Thrombosis</td>
							<td><%if objRS("BladderLeakSten") then Response.Write "&#9632"%>Bladder Drainage and Leaking/Stenosis</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("BowelLeak") then Response.Write "&#9632"%>Bowel Leaking/Obstruction/Internal Hernia</td>
							<td><%if objRS("PancreasReoperation") then Response.Write "&#9632"%>Re-operation/interventional radiology</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("PancreasBiopsies") then Response.Write "&#9632"%>Biopsies and possible complications</td>
							<td><%if objRS("HematomaWoundInf") then Response.Write "&#9632"%>Hematoma and Wound drainage/infection</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("GIBleeding") then Response.Write "&#9632"%>GI Bleeding</td>
							<td><%if objRS("NonFunctPancreas") then Response.Write "&#9632"%>Non-function/delayed of the pancreas</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("GraftPancreatitis") then Response.Write "&#9632"%>Graft pancreatitis</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<%=objRS("OtherPTxComplications")%></td>
						</tr>
					</table>



				<%End If%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of Immunosuppressive Medication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ImmunoSideEffects") then Response.Write "&#9632"%>Side effects</td>
							<td><%if objRS("ImmunoRejection") then Response.Write "&#9632"%>Rejection/treatment</td>
							<td><%if objRS("ImmunoInfection") then Response.Write "&#9632"%>Infection</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ImmunoCancer") then Response.Write "&#9632"%>Cancer</td>
							<td><%if objRS("ImmunoNonCompliance") then Response.Write "&#9632"%>Non-compliance</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherImmunoComplications")%></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complication of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgWoundHealing") then Response.Write "&#9632"%>Poor wound healing/dehiscence and other problems</td>
							<td><%if objRS("SurgLung") then Response.Write "&#9632"%>Lung problems</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgCardiac") then Response.Write "&#9632"%>Cardiac problems</td>
							<td><%if objRS("SurgNutritional") then Response.Write "&#9632"%>Nutritional</td>
							<td><%if objRS("SurgAnesthetic") then Response.Write "&#9632"%>Anesthetic</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgStroke") then Response.Write "&#9632"%>Stroke and other neurological problems</td>
							<td><%if objRS("SurgDeath") then Response.Write "&#9632"%>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherSurgComplications")%></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Donor Allocation Issues:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><%if objRS("DonorUNOSPolicy") then Response.Write "&#9632"%>UNOS policy of organ allocation</td>
							<td><%if objRS("DonorTypes") then Response.Write "&#9632"%>Types of donors</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("DonorInfections") then Response.Write "&#9632"%>Donor acquired infections</td>
							<td><%if objRS("DonorMalignancy") then Response.Write "&#9632"%>Donor acquired malignancy</td>
						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherDonorIssues")%></td>
						</tr>

					</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ></td>
							<td align="center" bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">Donor Acceptance Criteria:</font></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td width="50%" >Maximum Acceptable Number of HLA Mismatches:</td>
							<td width="37%">ABDR: <%=objRS("MaxHLAMismatchABDR")%>, AB: <%=objRS("MaxHLAMismatchAB")%>, ADR: <%=objRS("MaxHLAMismatchADR")%></td>
						</tr>
						<tr></tr>
							<td ></td>
							<td ></td>
							<td >BDR: <%=objRS("MaxHLAMismatchBDR")%>, A: <%=objRS("MaxHLAMismatchA")%>, B: <%=objRS("MaxHLAMismatchB")%>, DR: <%=objRS("MaxHLAMismatchDR")%></td>
						</tr>

					</Table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="13%"></td>
							<td>Accept a PHS increased risk donor?</td>
							<td ><input type=radio <% If objRS("AcceptNoRiskDonor")="0" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("AcceptNoRiskDonor")="1" Then Response.Write "CHECKED"%>> No
							
							<%=objRS("AcceptNoRiskDonorDate")%></td>
						</tr>
                        <tr>
							<td></td>
							<td >Accept a donor after cardiac death?</td>
							<td ><input type=radio  <% If objRS("AcceptCardiacDeath")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptCardiacDeath")="0" Then Response.Write "CHECKED"%>> No
						
							<%=objRS("AcceptCardiacDeathDate")%></td>
						</tr>
						<tr>
							<td></td>
							<td >Accept an Hep B core antibody positive donor?</td>
							<td ><input type=radio  <% If objRS("AcceptHBcAb")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptHBcAb")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptHBcAbDate")%></td>
						</tr>
						<tr>
							<td ></td>
							<td>Accept an HCV antibody positive donor?</td>
							<td ><input type=radio <% If objRS("AcceptHCV")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptHCV")="0" Then Response.Write "CHECKED"%>> No
						
							<%=objRS("AcceptHCVDate")%></td>
						</tr>

						
						<tr></tr>
						
						<tr>
							<td></td>
							<td >Accept KDPI>85 donor?</td>
							<td ><input type=radio  <% If objRS("AcceptExtendedKP")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptExtendedKP")="0" Then Response.Write "CHECKED"%>> No
								
							<%=objRS("AcceptExtendedKPDate")%></td>
						</tr>
						
						<tr></tr>
						<tr>
							<td></td>
							<td>Accept an enbloc renal transplant?</td>
							<td ><input type=radio  <% If objRS("AcceptEnbloc")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("AcceptEnbloc")="0" Then Response.Write "CHECKED"%>> No
							
							<%=objRS("AcceptEnblocDate")%></td>
						</tr>
                        <tr></tr>
                         <tr>
                            <td></td>
							<td >Max KDPI for 0 mismatch</td>
					        <td>Local: <%=objRS("AcceptKDPI0MismatchLocal")%>% 
					            Import: <%=objRS("AcceptKDPI0MismatchImport")%>% 
					        </td>
					        
					    </tr>
					    <tr></tr>
					    <tr>
					        <td></td>
							<td >Max KDPI for non-0 mismatch</td>
					        <td>Local: <%=objRS("AcceptKDPInon0MismatchLocal")%>% 
					            Import: <%=objRS("AcceptKDPInon0MismatchImport")%>% 
					        </td>
					        
					    </tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio  <% If objRS("QuestionAnswered")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("QuestionAnswered")="0" Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" ><font color=#cc00ff>Please contact me for research opportunities?</font>
							<input type=radio  <% If objRS("ContactForResearch")="1" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
								<input type=radio  <% If objRS("ContactForResearch")="0" Then Response.Write "CHECKED"%> ID="Radio8"> No
								<input type=radio  <% If objRS("ContactForResearch")="Undecided" Then Response.Write "CHECKED"%> ID="Radio13"> Undecided
								<%=objRS("ContactForResearchDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient was informed that it is possible for listed patients to be removed from the list if they become too sick to be transplanted?
							<input type=radio  <% If objRS("RemovedIfTooSick")="1" Then Response.Write "CHECKED"%> ID="Radio9"> Yes
							<input type=radio  <% If objRS("RemovedIfTooSick")="0" Then Response.Write "CHECKED"%> ID="Radio10"> No
								<%=objRS("RemovedIfTooSickDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="3" bgcolor="#dbdbdb" >Patient signed consent for Expanded Donor?
							<input type=radio   <% If objRS("NotifyExpandForm") Then Response.Write "CHECKED"%>  > Yes
							<input type=radio  <% If not objRS("NotifyExpandForm") Then Response.Write "CHECKED"%>  > No
								<%if Len(objRS("NotifyExpandFormBy"))>0 then response.Write "(<i>checked by "&objRS("NotifyExpandFormBy")&"</i>)"%></td>
						</tr>
					</Table>

				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td width="74%"><%=objRS("ArterialAnatomy")%></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><%=objRS("TypeMalignancy")%>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td><%=objRS("SpecConsider")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td><%=objRS("AddTestRequested")%></td>
						</tr>
					</table>
					<hr>
					</form>


					<%

			End If
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					
' *******************************************************************************************************
' * Step3: Display the outcome data of a selected donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then

		If Request.Form("Action") = "Save" or Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					'Set required variables
					adCmdText = 1
					
					
									

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", AddTestRequested = '"& Cstr(newstr(Request.Form("txtAddTestRequested"))) & "'"
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", QuestionAnswered = '" &Cstr(Request.Form("txtQuestionAnswered"))& "' "
					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", TalkAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", TalkAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", TalkUpdates = " &Cint(Request.Form("txtTalkUpdates") + 1)
					End If
					strSQL = strSQL & ", SurgeonTalk = '" &Cstr(Request.Form("txtSurgeonTalk")) & "' "
					strSQL = strSQL & ", TalkToWhom = '" &Cstr(Request.Form("txtTalkToWhom")) & "' "
					strSQL = strSQL & ", TalkTime = '" &Cstr(Request.Form("txtTalkTime")) & "' "
					strSQL = strSQL & ", TalkMinutes = '" &Cstr(newstr(Request.Form("txtTalkMinutes"))) & "' "
					If Len(Request.Form("txtTalkDate"))=0 Then
						strSQL = strSQL & ", TalkDate = Null"
					Else
						strSQL = strSQL & ", TalkDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtTalkDate")) & "'"
					End If
					If Request.Form("txtNoOneatTalk") = 1 Then
					strSQL = strSQL & ", NoOneatTalk = 1 "
					Else
					strSQL = strSQL & ", NoOneatTalk = 0 "
					End If

					If Request.Form("txtSpouseatTalk") = 1 Then
					strSQL = strSQL & ", SpouseatTalk = 1 "
					Else
					strSQL = strSQL & ", SpouseatTalk = 0 "
					End If
					strSQL = strSQL & ", SpouseTalk = '" &Cstr(newstr(Request.Form("txtSpouseTalk"))) & "' "
					If Request.Form("txtMotheratTalk") = 1 Then
					strSQL = strSQL & ", MotheratTalk = 1 "
					Else
					strSQL = strSQL & ", MotheratTalk = 0 "
					End If
					strSQL = strSQL & ", MotherTalk = '" &Cstr(newstr(Request.Form("txtMotherTalk"))) & "' "

					If Request.Form("txtFatheratTalk") = 1 Then
					strSQL = strSQL & ", FatheratTalk = 1 "
					Else
					strSQL = strSQL & ", FatheratTalk = 0 "
					End If
					strSQL = strSQL & ", FatherTalk = '" &Cstr(newstr(Request.Form("txtFatherTalk"))) & "' "

					If Request.Form("txtSonatTalk") = 1 Then
					strSQL = strSQL & ", SonatTalk = 1 "
					Else
					strSQL = strSQL & ", SonatTalk = 0 "
					End If
					strSQL = strSQL & ", SonTalk = '" &Cstr(newstr(Request.Form("txtSonTalk"))) & "' "

					If Request.Form("txtDaughteratTalk") = 1 Then
					strSQL = strSQL & ", DaughteratTalk = 1 "
					Else
					strSQL = strSQL & ", DaughteratTalk = 0 "
					End If
					strSQL = strSQL & ", DaughterTalk = '" &Cstr(newstr(Request.Form("txtDaughterTalk"))) & "' "

					If Request.Form("txtInterpretatTalk") = 1 Then
					strSQL = strSQL & ", InterpretatTalk = 1 "
					Else
					strSQL = strSQL & ", InterpretatTalk = 0 "
					End If
					strSQL = strSQL & ", InterpretTalk = '" &Cstr(newstr(Request.Form("txtInterpretTalk"))) & "' "


					If Request.Form("txtOtheratTalk") = 1 Then
					strSQL = strSQL & ", OtheratTalk = 1 "
					Else
					strSQL = strSQL & ", OtheratTalk = 0 "
					End If
					strSQL = strSQL & ", OtherTalk = '" &Cstr(newstr(Request.Form("txtOtherTalk"))) & "' "


					If Request.Form("txtProcLapHandAssisted") = 1 Then
					strSQL = strSQL & ", ProcLapHandAssisted = 1 "
					Else
					strSQL = strSQL & ", ProcLapHandAssisted = 0 "
					End If
					If Request.Form("txtProcOpen") = 1 Then
					strSQL = strSQL & ", ProcOpen = 1 "
					Else
					strSQL = strSQL & ", ProcOpen = 0 "
					End If
					If Request.Form("txtProcConversion") = 1 Then
					strSQL = strSQL & ", ProcConversion = 1 "
					Else
					strSQL = strSQL & ", ProcConversion = 0 "
					End If


					If Request.Form("txtSurgWoundHealing") = 1 Then
					strSQL = strSQL & ", SurgWoundHealing = 1 "
					Else
					strSQL = strSQL & ", SurgWoundHealing = 0 "
					End If
					If Request.Form("txtSurgLung") = 1 Then
					strSQL = strSQL & ", SurgLung = 1 "
					Else
					strSQL = strSQL & ", SurgLung = 0 "
					End If
					If Request.Form("txtSurgCardiac") = 1 Then
					strSQL = strSQL & ", SurgCardiac = 1 "
					Else
					strSQL = strSQL & ", SurgCardiac = 0 "
					End If
					If Request.Form("txtSurgInfection") = 1 Then
					strSQL = strSQL & ", SurgInfection = 1 "
					Else
					strSQL = strSQL & ", SurgInfection = 0 "
					End If
					If Request.Form("txtSurgAnesthetic") = 1 Then
					strSQL = strSQL & ", SurgAnesthetic = 1 "
					Else
					strSQL = strSQL & ", SurgAnesthetic = 0 "
					End If
					If Request.Form("txtSurgStroke") = 1 Then
					strSQL = strSQL & ", SurgStroke = 1 "
					Else
					strSQL = strSQL & ", SurgStroke = 0 "
					End If
					If Request.Form("txtSurgDeath") = 1 Then
					strSQL = strSQL & ", SurgDeath = 1 "
					Else
					strSQL = strSQL & ", SurgDeath = 0 "
					End If
					strSQL = strSQL & ", OtherSurgComplications = '" &Cstr(newstr(Request.Form("txtOtherSurgComplications"))) & "' "


					If Request.Form("txtComplicationBleeding") = 1 Then
					strSQL = strSQL & ", ComplicationBleeding = 1 "
					Else
					strSQL = strSQL & ", ComplicationBleeding = 0 "
					End If
					If Request.Form("txtComplicationNerveInj") = 1 Then
					strSQL = strSQL & ", ComplicationNerveInj= 1 "
					Else
					strSQL = strSQL & ", ComplicationNerveInj = 0 "
					End If
					If Request.Form("txtComplicationInjury") = 1 Then
					strSQL = strSQL & ", ComplicationInjury = 1 "
					Else
					strSQL = strSQL & ", ComplicationInjury = 0 "
					End If
					If Request.Form("txtComplicationThermalInj") = 1 Then
					strSQL = strSQL & ", ComplicationThermalInj = 1 "
					Else
					strSQL = strSQL & ", ComplicationThermalInj = 0 "
					End If
					If Request.Form("txtComplicationAirEmbolism") = 1 Then
					strSQL = strSQL & ", ComplicationAirEmbolism= 1 "
					Else
					strSQL = strSQL & ", ComplicationAirEmbolism = 0 "
					End If
					If Request.Form("txtComplicationIleusObst") = 1 Then
					strSQL = strSQL & ", ComplicationIleusObst = 1 "
					Else
					strSQL = strSQL & ", ComplicationIleusObst= 0 "
					End If
					If Request.Form("txtComplicationInfarction") = 1 Then
					strSQL = strSQL & ", ComplicationInfarction = 1 "
					Else
					strSQL = strSQL & ", ComplicationInfarction = 0 "
					End If
					If Request.Form("txtComplicationParaesthesia") = 1 Then
					strSQL = strSQL & ", ComplicationParaesthesia = 1 "
					Else
					strSQL = strSQL & ", ComplicationParaesthesia = 0 "
					End If
					If Request.Form("txtComplicationDelay") = 1 Then
					strSQL = strSQL & ", ComplicationDelay = 1 "
					Else
					strSQL = strSQL & ", ComplicationDelay = 0 "
					End If
					strSQL = strSQL & ", OtherComplications = '"& Cstr(newstr(Request.Form("txtOtherComplications")))&"' "
					If Request.Form("txtLifeStyleImmediate") = 1 Then
					strSQL = strSQL & ", LifeStyleImmediate = 1 "
					Else
					strSQL = strSQL & ", LifeStyleImmediate = 0 "
					End If
					If Request.Form("txtLifeStyleSport") = 1 Then
					strSQL = strSQL & ", LifeStyleSport = 1 "
					Else
					strSQL = strSQL & ", LifeStyleSport = 0 "
					End If
					If Request.Form("txtLifeStyleRenal") = 1 Then
					strSQL = strSQL & ", LifeStyleRenal = 1 "
					Else
					strSQL = strSQL & ", LifeStyleRenal = 0 "
					End If
					If Request.Form("txtLifeStyleVisits") = 1 Then
					strSQL = strSQL & ", LifeStyleVisits = 1 "
					Else
					strSQL = strSQL & ", LifeStyleVisits = 0 "
					End If
					If Request.Form("txtLifeStyleMeds") = 1 Then
					strSQL = strSQL & ", LifeStyleMeds = 1 "
					Else
					strSQL = strSQL & ", LifeStyleMeds = 0 "
					End If
					strSQL = strSQL & ", OtherLifeStyle = '"& Cstr(newstr(Request.Form("txtOtherLifeStyle")))&"' "

					strSQL = strSQL & ", VenousAnatomy = '"& Cstr(newstr(Request.Form("txtVenousAnatomy")))&"' "

					strSQL = strSQL & ", ArterialAnatomy = '"& Cstr(newstr(Request.Form("txtArterialAnatomy")))&"' "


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


					If Len(Request.Form("txtTalkDate"))>0 Then
					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID, SurgeonAppointDate from WorkupDonor Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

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
						
					Elseif 	ISNULL(oRS1("SurgeonAppointDate")) then
                        'Start building the SQL string to update insurance table
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "


					strSQL = strSQL & ", SurgeonAppointDate = '"& Cstr(Request.Form("txtTalkDate")) & "'"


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

					oRS1.Close
					Set oRS1 = Nothing

					

					End If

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

'******************************************************************************************************************
'Here below create the authenticated document to save on \\sosa\itsweb_file$\Document\MAX\Reporting
'
'******************************************************************************************************************
					If Request.Form("Action") = "Save and Authenticate" and objRS("TalkAuthenticatedBy")=objRS("TalkToWhom") then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("Referral")&"_"&objRS("TalkUpdates")
							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>DOB: "&objRS("DOB")&", Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")
							note = note & "<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Transplant Surgery Evaluation Note: Living Kidney Donation"
							note = note & "<br>Date/Time: "&objRS("TalkDate")&" "&objRS("TalkTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")

							PeopleAtTalk=""
							If objRS("SpouseatTalk") then  PeopleAtTalk = " and spouse, "&objRS("SpouseTalk")
							If objRS("MotheratTalk") then PeopleAtTalk = PeopleAtTalk&" and mother, "&objRS("MotherTalk")
							If objRS("FatheratTalk") then PeopleAtTalk = PeopleAtTalk&" and father, "&objRS("FatherTalk")
							If objRS("SonatTalk") then PeopleAtTalk = PeopleAtTalk&" and son(s), "&objRS("SonTalk")
							If objRS("DaughteratTalk") then PeopleAtTalk = PeopleAtTalk&" and daughter(s), "&objRS("DaughterTalk")
							If objRS("InterpretatTalk") then PeopleAtTalk = PeopleAtTalk&" and interpreter, "&objRS("InterpretTalk")
							If objRS("OtheratTalk") then PeopleAtTalk = PeopleAtTalk&" and other(s), "&objRS("OtherTalk")

							
							note = note & "<p>Today, I spent "&objRS("TalkMinutes")&" minutes discussing living kidney donation face-to-face with "&objRS("FirstName")&" "& objRS("LastName")&PeopleAtTalk&". 100% of my time was spent in counseling/coordination of care."

							TextComp = ""
							If objRS("ProcLapHandAssisted") then TextComp = " laparoscopic hand-assisted"
							If objRS("ProcOpen") then TextComp = TextComp&", open"
							If objRS("ProcConversion") then TextComp = TextComp&", need for conversion to open"

							note = note & "<p>We discussed the different surgical procedures including"& TextComp&"."

							TextComp = ""
							If objRS("ComplicationBleeding") then TextComp = " bleeding/transfusion"
							If objRS("ComplicationNerveInj") then TextComp = TextComp&", positioning and nerve injuries"
							If objRS("ComplicationInjury") then TextComp = TextComp&", injury to bowel/liver/spleen"
							If objRS("ComplicationThermalInj") then TextComp = TextComp&", thermal injury"
							If objRS("ComplicationAirEmbolism") then TextComp = TextComp&", air embolism"
							If objRS("ComplicationIleusObst") then TextComp = TextComp&", ileus and bowel obstruction"
							If objRS("ComplicationInfarction") then TextComp = TextComp&", testicular pain and infarction"
							If objRS("ComplicationParaesthesia") then TextComp = TextComp&", paraesthesia and pain"
							If objRS("ComplicationDelay") then TextComp = TextComp&", delayed/non-function of the kidney"
							If Len(objRS("OtherComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherComplications")&")"

							note = note & "<p>We discussed complications of living kidney donation including"&TextComp&"."

							TextComp = ""
							If objRS("SurgWoundHealing") then TextComp = " poor wound healing and other problems"
							If objRS("SurgCardiac") then TextComp = TextComp&", cardiac problems"
							If objRS("SurgAnesthetic") then TextComp = TextComp&", anesthetic complications"
							If objRS("SurgStroke") then TextComp = TextComp&", stroke and other neurological problems"
							If objRS("SurgLung") then TextComp = TextComp&", lung problems/pulmonary embolus"
							If objRS("SurgDeath") then TextComp = TextComp&", death"
							If objRS("SurgInfection") then TextComp = TextComp&", infections/urinary tract/wound"
							If Len(objRS("OtherSurgComplications"))>0 then TextComp = TextComp&", other("&objRS("OtherSurgComplications")&")"

							note = note & "<p>We also discussed complication of major surgery including"&TextComp&"."

							TextComp = ""
							If objRS("LifeStyleImmediate") then TextComp = " immediate attention: UTI/flank pain"
							If objRS("LifeStyleSport") then TextComp = TextComp&", contact sports"
							If objRS("LifeStyleRenal") then TextComp = TextComp&", renal failure"
							If objRS("LifeStyleVisits") then TextComp = TextComp&", regular health visits"
							If objRS("LifeStyleMeds") then TextComp = TextComp&", nephrotoxic medications"
							If Len(objRS("OtherLifeStyle"))>0 then TextComp = TextComp&", other("&objRS("OtherLifeStyle")&")"

							note = note & "<p>We discussed the need to maintain a healthy life style including"&TextComp&"."

                            If Len(objRS("SpecConsider"))>0 Then
							    note = note & "<p>Special considerations: "&objRS("SpecConsider")
							End If    
                    
							If objRS("QuestionAnswered")="1" Then
							  note = note & "<p>I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time."
							Else
							  note = note & "<p>I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time."
							End If

							note = note & "<p>Evaluation done by "&objRS("TalkToWhom")&"."
							note = note & "</html>"


                            'response.write note

						    saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",objRS("TalkDate"),"","","","","",""
						End If


					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="surgeonTalk.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtTalkUpdates value=<%=objRS("TalkUpdates")%> >
							</td>
							<td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p><font color="Red">Living Kidney Donor</font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%If Len(objRS("TalkAuthenticatedBy"))=0 or ISNULL(objRS("TalkAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio name=txtSurgeonTalk value="Yes" <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtSurgeonTalk value="No" <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select FullName, Name from Attendings where FullName is not NUll ORDER BY Name", Oconn, 1, 3
								%>
							<td width="30%"><select name=txtTalkToWhom>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("FullName")%>" <% If objRS("TalkToWhom")=objRS3("FullName") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>

						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><input type=text name=txtTalkDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS("TalkDate")%>></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><input type=text name=txtTalkTime maxlength=50 size=10 value="<%=objRS("TalkTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Talk</font></td>
								<td ><input type=checkbox name="txtNoOneatTalk" value=1 <%if objRS("NoOneatTalk") then Response.Write "CHECKED"%>>No One</td>
								<td ><input type=checkbox name="txtSpouseatTalk" value=1 <%if objRS("SpouseatTalk") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseTalk maxlength=50 size=20 value="<%=objRS("SpouseTalk")%>"></td>
								<td><input type=checkbox name="txtMotheratTalk" value=1 <%if objRS("MotheratTalk") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherTalk maxlength=50 size=22 value="<%=objRS("MotherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatTalk" value=1 <%if objRS("SonatTalk") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonTalk maxlength=50 size=32 value="<%=objRS("SonTalk")%>"></td>
								<td><input type=checkbox name="txtFatheratTalk" value=1 <%if objRS("FatheratTalk") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherTalk maxlength=50 size=22 value="<%=objRS("FatherTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratTalk" value=1 <%if objRS("DaughteratTalk") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterTalk maxlength=50 size=27 value="<%=objRS("DaughterTalk")%>"></td>
								<td><input type=checkbox name="txtInterpretatTalk" value=1 <%if objRS("InterpretatTalk") then Response.Write "CHECKED"%>>Interpreter:<input type=text name=txtInterpretTalk maxlength=50 size=20 value="<%=objRS("InterpretTalk")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratTalk" value=1 <%if objRS("OtheratTalk") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherTalk maxlength=50 size=69 value="<%=objRS("OtherTalk")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtTalkMinutes  maxlength=10 size=5 value="<%=objRS("TalkMinutes")%>">
								minutes spent with patient discussing living kidney donation.</td>

						</tr>

						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Surgical Procedure:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtProcLapHandAssisted" value=1 <%if objRS("ProcLapHandAssisted") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Laparoscopic hand-assisted</td>
							<td><input type=checkbox name="txtProcOpen" value=1 <%if objRS("ProcOpen") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Open</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit4">
								<%end If%></td>
							<td><input type=checkbox name="txtProcConversion" value=1 <%if objRS("ProcConversion") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Need for conversion to open</td>
							<td></td>
						</tr>

						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Living Kidney Donation:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplicationBleeding" value=1 <%if objRS("ComplicationBleeding") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Bleeding/Transfusion</td>
							<td><input type=checkbox name="txtComplicationNerveInj" value=1 <%if objRS("ComplicationNerveInj") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Positioning and nerve injuries</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplicationInjury" value=1 <%if objRS("ComplicationInjury") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Injury to bowel/liver/spleen</td>
							<td><input type=checkbox name="txtComplicationThermalInj" value=1 <%if objRS("ComplicationThermalInj") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Thermal injury</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplicationAirEmbolism" value=1 <%if objRS("ComplicationAirEmbolism") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Air embolism</td>
							<td><input type=checkbox name="txtComplicationIleusObst" value=1 <%if objRS("ComplicationIleusObst") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Ileus and bowel obstruction</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplicationInfarction" value=1 <%if objRS("ComplicationInfarction") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%>>Testicular pain and infarction</td>
							<td><input type=checkbox name="txtComplicationParaesthesia" value=1 <%if objRS("ComplicationParaesthesia")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Paraesthesia and pain</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplicationDelay" value=1 <%if objRS("ComplicationDelay")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Delayed/Non-function of the kidney</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<textarea rows=2 cols=57 name=txtOtherComplications><%=objRS("OtherComplications")%></textarea></td>
						</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complication of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgWoundHealing" value=1 <%if objRS("SurgWoundHealing")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Poor wound healing and other problems</td>
							<td><input type=checkbox name="txtSurgLung" value=1 <%if objRS("SurgLung")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Lung problems/pulmonary embolus</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSurgCardiac" value=1 <%if objRS("SurgCardiac")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Cardiac problems</td>
							<td><input type=checkbox name="txtSurgInfection" value=1 <%if objRS("SurgInfection")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Infections/Urinary Tract/Wound</td>
							<td><input type=checkbox name="txtSurgAnesthetic" value=1 <%if objRS("SurgAnesthetic")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Anesthetic complications</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtSurgStroke" value=1 <%if objRS("SurgStroke")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Stroke and other neurological problems</td>
							<td><input type=checkbox name="txtSurgDeath" value=1 <%if objRS("SurgDeath")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherSurgComplications><%=objRS("OtherSurgComplications")%></textarea></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Healthy Life Style:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtLifeStyleImmediate" value=1 <%if objRS("LifeStyleImmediate")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Immediate attention: UTI/flank pain</td>
							<td><input type=checkbox name="txtLifeStyleSport" value=1 <%if objRS("LifeStyleSport")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Contact sports</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifeStyleRenal" value=1 <%if objRS("LifeStyleRenal")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Renal failure</td>
							<td><input type=checkbox name="txtLifeStyleVisits" value=1 <%if objRS("LifeStyleVisits")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Regular health visits</td>
							<td><input type=checkbox name="txtLifeStyleMeds" value=1 <%if objRS("LifeStyleMeds")  or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Nephrotoxic medications</td>

						</tr>
							<td></td>
							<td colspan="3">Other:<textarea rows=2 cols=57 name=txtOtherLifeStyle><%=objRS("OtherLifeStyle")%></textarea></td>
						</tr>


						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio name=txtQuestionAnswered value=1 <% If objRS("QuestionAnswered")="1"   Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtQuestionAnswered value=0 <% If objRS("QuestionAnswered")="0"   Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>

					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td width="74%"><textarea rows=2 cols=50 name=txtArterialAnatomy><%=objRS("ArterialAnatomy")%></textarea></td>
					</tr>
					<tr></tr>
					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Venous Anatomy:</td>
						<td width="74%"><textarea rows=2 cols=50 name=txtVenousAnatomy><%=objRS("VenousAnatomy")%></textarea></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Other medical problems:</td>
							<td  ><textarea rows=2 cols=50 name=txtSpecConsider><%=objRS("SpecConsider")%></textarea></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td  ><textarea rows=2 cols=50 name=txtAddTestRequested ><%=objRS("AddTestRequested")%></textarea></td>
						</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">
									<%Else%>
										<input type=submit name="Action" value="Save">
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="13%"><font face="Arial Black">Talk</font></td>
								<td align="right" width="21%" bgcolor="#dbdbdb">Did the patient have a surgeon's talk?</td>
								<td width="18%"><input type=radio <% If objRS("SurgeonTalk")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio <% If objRS("SurgeonTalk")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="18%"  bgcolor="#dbdbdb">By whom:</td>
								<td width="30%"><%=objRS("TalkToWhom")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td ></td>
								<td  bgcolor="#dbdbdb">Date of talk<font color="Red">*</font>:</td>
								<td  ><%=objRS("TalkDate")%></td>
								<td  bgcolor="#dbdbdb">Time of talk:</td>
								<td ><%=objRS("TalkTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS("NoOneatTalk") then Response.Write "&#9632"%>No One</td>
								<td ><%if objRS("SpouseatTalk") then Response.Write "&#9632"%>Spouse: <%=objRS("SpouseTalk")%></td>
								<td><%if objRS("MotheratTalk") then Response.Write "&#9632"%>Mother: <%=objRS("MotherTalk")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Talk</font></td>
								<td colspan="2"><%if objRS("SonatTalk") then Response.Write "&#9632"%>Son(s):<%=objRS("SonTalk")%></td>
								<td><%if objRS("FatheratTalk") then Response.Write "&#9632"%>Father:<%=objRS("FatherTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS("DaughteratTalk") then Response.Write "&#9632"%>Daughter(s):<%=objRS("DaughterTalk")%></td>
								<td><%if objRS("InterpretatTalk") then Response.Write "&#9632"%>Interpreter:<%=objRS("InterpretTalk")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS("OtheratTalk") then Response.Write "&#9632"%>Other(s):<%=objRS("OtherTalk")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS("TalkMinutes")%>	minutes spent with patient discussing <%=objRS2("Organ") %> transplant.</td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Surgical Procedure:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td> <%if objRS("ProcLapHandAssisted") then Response.Write "&#9632"%>Laparoscopic hand-assisted</td>
							<td><%if objRS("ProcOpen") then Response.Write "&#9632"%>Open</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ProcConversion") then Response.Write "&#9632"%>Need for conversion to open</td>
							<td></td>
						</tr>

						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complications of the Living Kidney Donation:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td> <%if objRS("ComplicationBleeding") then Response.Write "&#9632"%>Bleeding/Transfusion</td>
							<td><%if objRS("ComplicationNerveInj") then Response.Write "&#9632"%>Positioning and nerve injuries</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ComplicationInjury") then Response.Write "&#9632"%>Injury to bowel/liver/spleen</td>
							<td><%if objRS("ComplicationThermalInj") then Response.Write "&#9632"%>Thermal injury</td>
						</tr>
						<tr>
							<td></td>
							<td> <%if objRS("ComplicationAirEmbolism") then Response.Write "&#9632"%>Air embolism</td>
							<td> <%if objRS("ComplicationIleusObst") then Response.Write "&#9632"%>Ileus and bowel obstruction</td>
						</tr>

						<tr>
							<td></td>
							<td> <%if objRS("ComplicationInfarction") then Response.Write "&#9632"%>Testicular pain and infarction</td>
							<td><%if objRS("ComplicationParaesthesia") then Response.Write "&#9632"%>Paraesthesia and pain</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("ComplicationDelay") then Response.Write "&#9632"%>Delayed/Non-function of the kidney</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">Other:<%=objRS("OtherComplications")%></td>
						</tr>

					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Complication of Major Surgery:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgWoundHealing") then Response.Write "&#9632"%>Poor wound healing and other problems</td>
							<td><%if objRS("SurgLung") then Response.Write "&#9632"%>Lung problems/pulmonary embolus</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS("SurgCardiac") then Response.Write "&#9632"%>Cardiac problems</td>
							<td><%if objRS("SurgInfection") then Response.Write "&#9632"%>Infections/Urinary Tract/Wound</td>
							<td><%if objRS("SurgAnesthetic") then Response.Write "&#9632"%>Anesthetic complications</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS("SurgStroke") then Response.Write "&#9632"%>Stroke and other neurological problems</td>
							<td><%if objRS("SurgDeath") then Response.Write "&#9632"%>Death</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherSurgComplications")%></td>
						</tr>
						<tr>
							<td width="13%"></td>
							<td colspan="3" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Healthy Life Style:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"> <%if objRS("LifeStyleImmediate") then Response.Write "&#9632"%>Immediate attention: UTI/flank pain</td>
							<td><%if objRS("LifeStyleSport") then Response.Write "&#9632"%>Contact sports</td>
						</tr>
						<tr>
							<td></td>
							<td> <%if objRS("LifeStyleRenal") then Response.Write "&#9632"%>Renal failure</td>
							<td><%if objRS("LifeStyleVisits") then Response.Write "&#9632"%>Regular health visits</td>
							<td><%if objRS("LifeStyleMeds") then Response.Write "&#9632"%>Nephrotoxic medications</td>

						</tr>
							<td></td>
							<td colspan="3">Other:<%=objRS("OtherLifeStyle")%></td>
						</tr>


						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb" >All question answered to satisfaction?
							<input type=radio  <% If objRS("QuestionAnswered")="1" Then Response.Write "CHECKED"%>> Yes
								<input type=radio  <% If objRS("QuestionAnswered")="0" Then Response.Write "CHECKED"%>> No
								<%=objRS("QuestionAnsweredDate")%></td>
						</tr>

					</Table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Arterial Anatomy:</td>
						<td width="74%"><%=objRS("ArterialAnatomy")%></td>
					</tr>
					<tr></tr>
					<tr>
						<td width="26%" bgcolor="#dbdbdb" >Venous Anatomy:</td>
						<td width="74%"><%=objRS("VenousAnatomy")%></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%>> Unk
						<font color="Purple">if Yes, Type:</font><%=objRS("TypeMalignancy")%>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Special considerations:</td>
							<td><%=objRS("SpecConsider")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Additional test requested by the surgeon:</td>
							<td><%=objRS("AddTestRequested")%></td>
						</tr>
					</table>
					<hr>
					Authenticated by <%=objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change">
								<%end If%>
							</form></td>
							</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>


				<%End If


				'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step4: Display the outcome data of a selected outside tx patient from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Outside Tx" Then%>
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
