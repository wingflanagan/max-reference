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
					Dim strData
					Dim strData1
					Dim objFile
					Dim patno
					Dim NewFile
					Dim PeopleAtEdu
					Dim iFileCounter
					Dim TextComp
					Dim note
					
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
					objCmd2.CommandText = "qpagePatientPharmEducation"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "EduID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("EduID")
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
' * Step1: Display the Education data of a selected KP Recipient from Nursing.asp screen
' *******************************************************************************************************
		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Pharmacy Inpatient Teaching" then
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PHARMINPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PHARMOUTP^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				ENd If
		End If

			If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					
					
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update  table
					strSQL = "UPDATE PharmEducation SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtEducationDate"))=0 Then
						strSQL = strSQL & ", EducationDate = Null"
					Else
						strSQL = strSQL & ", EducationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"
					End If
					strSQL = strSQL & ", PharmID = '" &Cstr(Request.Form("txtPharmID")) & "' "
					strSQL = strSQL & ", EducationTime = '" &Cstr(Request.Form("txtEducationTime")) & "' "
					strSQL = strSQL & ", EducationMinutes = '" &Cstr(Request.Form("txtEducationMinutes")) & "' "
					

					If Request.Form("txtPatientEdu") = 1 Then
					strSQL = strSQL & ", PatientEdu = 1 "
					Else
					strSQL = strSQL & ", PatientEdu = 0 "
					End If

					If Request.Form("txtSpouseatEdu") = 1 Then
					strSQL = strSQL & ", SpouseatEdu = 1 "
					Else
					strSQL = strSQL & ", SpouseatEdu = 0 "
					End If
					strSQL = strSQL & ", SpouseEdu = '" &Cstr(newstr(Request.Form("txtSpouseEdu"))) & "' "
					If Request.Form("txtMotheratEdu") = 1 Then
					strSQL = strSQL & ", MotheratEdu = 1 "
					Else
					strSQL = strSQL & ", MotheratEdu = 0 "
					End If
					strSQL = strSQL & ", MotherEdu = '" &Cstr(newstr(Request.Form("txtMotherEdu"))) & "' "

					If Request.Form("txtFatheratEdu") = 1 Then
					strSQL = strSQL & ", FatheratEdu = 1 "
					Else
					strSQL = strSQL & ", FatheratEdu = 0 "
					End If
					strSQL = strSQL & ", FatherEdu = '" &Cstr(newstr(Request.Form("txtFatherEdu"))) & "' "

					If Request.Form("txtSonatEdu") = 1 Then
					strSQL = strSQL & ", SonatEdu = 1 "
					Else
					strSQL = strSQL & ", SonatEdu = 0 "
					End If
					strSQL = strSQL & ", SonEdu = '" &Cstr(newstr(Request.Form("txtSonEdu"))) & "' "

					If Request.Form("txtDaughteratEdu") = 1 Then
					strSQL = strSQL & ", DaughteratEdu = 1 "
					Else
					strSQL = strSQL & ", DaughteratEdu = 0 "
					End If
					strSQL = strSQL & ", DaughterEdu = '" &Cstr(newstr(Request.Form("txtDaughterEdu"))) & "' "

					If Request.Form("txtPartneratEdu") = 1 Then
					strSQL = strSQL & ", PartneratEdu = 1 "
					Else
					strSQL = strSQL & ", PartneratEdu = 0 "
					End If
					strSQL = strSQL & ", PartnerEdu = '" &Cstr(newstr(Request.Form("txtPartnerEdu"))) & "' "



					If Request.Form("txtOtheratEdu") = 1 Then
					strSQL = strSQL & ", OtheratEdu = 1 "
					Else
					strSQL = strSQL & ", OtheratEdu = 0 "
					End If
					strSQL = strSQL & ", OtherEdu = '" &Cstr(newstr(Request.Form("txtOtherEdu"))) & "' "

					If Request.Form("Action") = "Save and Authenticate"  then
						strSQL = strSQL & ", EduAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", EduAuthenticatedDate = '"&Date &" "&Time&"'"
						strSQL = strSQL & ", EduUpdates = " &Cint(Request.Form("txtEduUpdates") + 1)
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" & Request.QueryString("EduID")&") "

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


				'Start building the SQL string to update  table
				strSQL = "UPDATE max_adm.PharmacyEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & " EduID = "&Request.QueryString("EduID")& " "
					
					If Request.Form("txtBarrierNone") = 1 Then
					strSQL = strSQL & ", BarrierNone = 1 "
					Else
					strSQL = strSQL & ", BarrierNone = 0 "
					End If
					
					If Request.Form("txtBarrierCognitive") = 1 Then
					strSQL = strSQL & ", BarrierCognitive = 1 "
					Else
					strSQL = strSQL & ", BarrierCognitive = 0 "
					End If
					
					If Request.Form("txtBarrierHandCoord") = 1 Then
					strSQL = strSQL & ", BarrierHandCoord = 1 "
					Else
					strSQL = strSQL & ", BarrierHandCoord = 0 "
					End If
					
					If Request.Form("txtBarrierCommunication") = 1 Then
					strSQL = strSQL & ", BarrierCommunication = 1 "
					Else
					strSQL = strSQL & ", BarrierCommunication = 0 "
					End If
					
					
					If Request.Form("txtBarrierVision") = 1 Then
					strSQL = strSQL & ", BarrierVision = 1 "
					Else
					strSQL = strSQL & ", BarrierVision = 0 "
					End If
					
					If Request.Form("txtBarrierHearing") = 1 Then
					strSQL = strSQL & ", BarrierHearing = 1 "
					Else
					strSQL = strSQL & ", BarrierHearing = 0 "
					End If
					
					If Request.Form("txtBarrierTolerance") = 1 Then
					strSQL = strSQL & ", BarrierTolerance = 1 "
					Else
					strSQL = strSQL & ", BarrierTolerance = 0 "
					End If
					
					If Request.Form("txtBarrierAlertness") = 1 Then
					strSQL = strSQL & ", BarrierAlertness = 1 "
					Else
					strSQL = strSQL & ", BarrierAlertness = 0 "
					End If
					
					If Request.Form("txtBarrierPain") = 1 Then
					strSQL = strSQL & ", BarrierPain = 1 "
					Else
					strSQL = strSQL & ", BarrierPain = 0 "
					End If
					
					strSQL = strSQL & ", BarrierOther = '"& Cstr(newstr(Request.Form("txtBarrierOther"))) & "'"
					
					
					If Request.Form("txtTaughtMedRegime") = 1 Then
					strSQL = strSQL & ", TaughtMedRegime = 1 "
					Else
					strSQL = strSQL & ", TaughtMedRegime = 0 "
					End If
					
					If Request.Form("txtTaughtSideEffects") = 1 Then
					strSQL = strSQL & ", TaughtSideEffects = 1 "
					Else
					strSQL = strSQL & ", TaughtSideEffects = 0 "
					End If
					
					If Request.Form("txtTaughtTeratogenicity") = 1 Then
					strSQL = strSQL & ", TaughtTeratogenicity = 1 "
					Else
					strSQL = strSQL & ", TaughtTeratogenicity = 0 "
					End If
					
					If Request.Form("txtTaughtDiabetic") = 1 Then
					strSQL = strSQL & ", TaughtDiabetic = 1 "
					Else
					strSQL = strSQL & ", TaughtDiabetic = 0 "
					End If
					
					
					If Request.Form("txtTaughtCost") = 1 Then
					strSQL = strSQL & ", TaughtCost = 1 "
					Else
					strSQL = strSQL & ", TaughtCost = 0 "
					End If
					
					If Request.Form("txtTaughtMediset") = 1 Then
					strSQL = strSQL & ", TaughtMediset = 1 "
					Else
					strSQL = strSQL & ", TaughtMediset = 0 "
					End If
					
					If Request.Form("txtTaughtIDDrug") = 1 Then
					strSQL = strSQL & ", TaughtIDDrug = 1 "
					Else
					strSQL = strSQL & ", TaughtIDDrug = 0 "
					End If
					
					If Request.Form("txtTaughtDuration") = 1 Then
					strSQL = strSQL & ", TaughtDuration = 1 "
					Else
					strSQL = strSQL & ", TaughtDuration = 0 "
					End If
					
					If Request.Form("txtTaughtIDBrand") = 1 Then
					strSQL = strSQL & ", TaughtIDBrand = 1 "
					Else
					strSQL = strSQL & ", TaughtIDBrand = 0 "
					End If
					
					If Request.Form("txtTaughtTox") = 1 Then
					strSQL = strSQL & ", TaughtTox = 1 "
					Else
					strSQL = strSQL & ", TaughtTox = 0 "
					End If
					
					If Request.Form("txtTaughtInteractionOTC") = 1 Then
					strSQL = strSQL & ", TaughtInteractionOTC = 1 "
					Else
					strSQL = strSQL & ", TaughtInteractionOTC = 0 "
					End If
					
					
					If Request.Form("txtTaughtMedList") = 1 Then
					strSQL = strSQL & ", TaughtMedList = 1 "
					Else
					strSQL = strSQL & ", TaughtMedList = 0 "
					End If
					
					If Request.Form("txtTaughtAdherence") = 1 Then
					strSQL = strSQL & ", TaughtAdherence = 1 "
					Else
					strSQL = strSQL & ", TaughtAdherence = 0 "
					End If
					
					If Request.Form("txtTaughtFU") = 1 Then
					strSQL = strSQL & ", TaughtFU = 1 "
					Else
					strSQL = strSQL & ", TaughtFU = 0 "
					End If
					
					If Request.Form("txtTaughtTimingLab") = 1 Then
					strSQL = strSQL & ", TaughtTimingLab = 1 "
					Else
					strSQL = strSQL & ", TaughtTimingLab = 0 "
					End If
					
					If Request.Form("txtTaughtIns") = 1 Then
					strSQL = strSQL & ", TaughtIns = 1 "
					Else
					strSQL = strSQL & ", TaughtIns = 0 "
					End If
					
					If Request.Form("txtTaughtContact") = 1 Then
					strSQL = strSQL & ", TaughtContact = 1 "
					Else
					strSQL = strSQL & ", TaughtContact = 0 "
					End If
					
					If Request.Form("txtTaughtDiscontinueMeds") = 1 Then
					strSQL = strSQL & ", TaughtDiscontinueMeds = 1 "
					Else
					strSQL = strSQL & ", TaughtDiscontinueMeds = 0 "
					End If
					
					strSQL = strSQL & ", TaughtOther = '"& Cstr(newstr(Request.Form("txtTaughtOther"))) & "'"
					
					If Request.Form("txtMethodOne") = 1 Then
					strSQL = strSQL & ", MethodOne = 1 "
					Else
					strSQL = strSQL & ", MethodOne = 0 "
					End If
					
					If Request.Form("txtMethodWritten") = 1 Then
					strSQL = strSQL & ", MethodWritten = 1 "
					Else
					strSQL = strSQL & ", MethodWritten = 0 "
					End If
					
					If Request.Form("txtMethodVerbal") = 1 Then
					strSQL = strSQL & ", MethodVerbal  = 1 "
					Else
					strSQL = strSQL & ", MethodVerbal = 0 "
					End If
					
					strSQL = strSQL & ", MethodOther = '"& Cstr(newstr(Request.Form("txtMethodOther"))) & "'"
					
					
					If Request.Form("txtOutcomeUnderstand") = 1 Then
					strSQL = strSQL & ", OutcomeUnderstand = 1 "
					Else
					strSQL = strSQL & ", OutcomeUnderstand = 0 "
					End If
					
					
					If Request.Form("txtOutcomeReturnDemo") = 1 Then
					strSQL = strSQL & ", OutcomeReturnDemo = 1 "
					Else
					strSQL = strSQL & ", OutcomeReturnDemo = 0 "
					End If
					
					If Request.Form("txtOutcomeMediset") = 1 Then
					strSQL = strSQL & ", OutcomeMediset = 1 "
					Else
					strSQL = strSQL & ", OutcomeMediset = 0 "
					End If
					
					If Request.Form("txtOutcomeNotUnderstand") = 1 Then
					strSQL = strSQL & ", OutcomeNotUnderstand = 1 "
					Else
					strSQL = strSQL & ", OutcomeNotUnderstand = 0 "
					End If
					
					If Request.Form("txtOutcomeNotLearn") = 1 Then
					strSQL = strSQL & ", OutcomeNotLearn = 1 "
					Else
					strSQL = strSQL & ", OutcomeNotLearn = 0 "
					End If
					
					If Request.Form("txtOutcomeReinformcmt") = 1 Then
					strSQL = strSQL & ", OutcomeReinformcmt = 1 "
					Else
					strSQL = strSQL & ", OutcomeReinformcmt = 0 "
					End If
					
					strSQL = strSQL & ", OutcomeOther = '"& Cstr(newstr(Request.Form("txtOutcomeOther"))) & "'"
					
					
					If Request.Form("txtFUPharm") = 1 Then
					strSQL = strSQL & ", FUPharm = 1 "
					Else
					strSQL = strSQL & ", FUPharm = 0 "
					End If
					
					
					If Request.Form("txtFUMedChange") = 1 Then
					strSQL = strSQL & ", FUMedChange = 1 "
					Else
					strSQL = strSQL & ", FUMedChange = 0 "
					End If
					
					If Request.Form("txtFU7DSupply") = 1 Then
					strSQL = strSQL & ", FU7DSupply = 1 "
					Else
					strSQL = strSQL & ", FU7DSupply = 0 "
					End If
					
					If Request.Form("txtFURequest") = 1 Then
					strSQL = strSQL & ", FURequest = 1 "
					Else
					strSQL = strSQL & ", FURequest = 0 "
					End If
					
					If Request.Form("txtFUSupervise") = 1 Then
					strSQL = strSQL & ", FUSupervise = 1 "
					Else
					strSQL = strSQL & ", FUSupervise = 0 "
					End If
					
					If Request.Form("txtFUPatient") = 1 Then
					strSQL = strSQL & ", FUPatient = 1 "
					Else
					strSQL = strSQL & ", FUPatient = 0 "
					End If
					
					strSQL = strSQL & ", FUOther = '"& Cstr(newstr(Request.Form("txtFUOther"))) & "'"
					
					If Request.Form("txtPlanMonitoringVS") = 1 Then
					strSQL = strSQL & ", PlanMonitoringVS = 1 "
					Else
					strSQL = strSQL & ", PlanMonitoringVS = 0 "
					End If
					
					If Request.Form("txtPlanReadManual") = 1 Then
					strSQL = strSQL & ",PlanReadManual  = 1 "
					Else
					strSQL = strSQL & ", PlanReadManual = 0 "
					End If
					
					If Request.Form("txtFinCosts") = 1 Then
					strSQL = strSQL & ", FinCosts = 1 "
					Else
					strSQL = strSQL & ", FinCosts = 0 "
					End If
					
					If Request.Form("txtFinMedsBenefits") = 1 Then
					strSQL = strSQL & ",FinMedsBenefits  = 1 "
					Else
					strSQL = strSQL & ", FinMedsBenefits = 0 "
					End If
					
					If Request.Form("txtFinWebsites") = 1 Then
					strSQL = strSQL & ", FinWebsites = 1 "
					Else
					strSQL = strSQL & ", FinWebsites = 0 "
					End If
					
					If Request.Form("txtFinManufacturerAssist") = 1 Then
					strSQL = strSQL & ",FinManufacturerAssist  = 1 "
					Else
					strSQL = strSQL & ",FinManufacturerAssist  = 0 "
					End If
					
					If Request.Form("txtFinMedicareMeds") = 1 Then
					strSQL = strSQL & ",FinMedicareMeds  = 1 "
					Else
					strSQL = strSQL & ", FinMedicareMeds = 0 "
					End If
					
					If Request.Form("txtHospOneOnOne") = 1 Then
					strSQL = strSQL & ",HospOneOnOne  = 1 "
					Else
					strSQL = strSQL & ", HospOneOnOne = 0 "
					End If
					
					If Request.Form("txtHospMedBox") = 1 Then
					strSQL = strSQL & ", HospMedBox = 1 "
					Else
					strSQL = strSQL & ",HospMedBox  = 0 "
					End If
					
					If Request.Form("txtHospSelfAdmin") = 1 Then
					strSQL = strSQL & ",HospSelfAdmin  = 1 "
					Else
					strSQL = strSQL & ",HospSelfAdmin  = 0 "
					End If
					
					If Request.Form("txtPharmPlanProvision") = 1 Then
					strSQL = strSQL & ", PharmPlanProvision = 1 "
					Else
					strSQL = strSQL & ", PharmPlanProvision = 0 "
					End If
					
					If Request.Form("txtPharmPlanRefill") = 1 Then
					strSQL = strSQL & ", PharmPlanRefill = 1 "
					Else
					strSQL = strSQL & ",PharmPlanRefill  = 0 "
					End If
					
					If Request.Form("txtSuccessImmuno") = 1 Then
					strSQL = strSQL & ",SuccessImmuno  = 1 "
					Else
					strSQL = strSQL & ", SuccessImmuno = 0 "
					End If
					
					If Request.Form("txtSuccessEarlyRefill") = 1 Then
					strSQL = strSQL & ", SuccessEarlyRefill = 1 "
					Else
					strSQL = strSQL & ", SuccessEarlyRefill = 0 "
					End If
					
					If Request.Form("txtSuccessSamePharmacy") = 1 Then
					strSQL = strSQL & ", SuccessSamePharmacy = 1 "
					Else
					strSQL = strSQL & ", SuccessSamePharmacy = 0 "
					End If
					
					If Request.Form("txtSuccessUptodateList") = 1 Then
					strSQL = strSQL & ", SuccessUptodateList = 1 "
					Else
					strSQL = strSQL & ", SuccessUptodateList = 0 "
					End If
					
					If Request.Form("txtSuccessNoHerbal") = 1 Then
					strSQL = strSQL & ",SuccessNoHerbal  = 1 "
					Else
					strSQL = strSQL & ", SuccessNoHerbal = 0 "
					End If
					
					If Request.Form("txtSuccessAlertMD") = 1 Then
					strSQL = strSQL & ", SuccessAlertMD = 1 "
					Else
					strSQL = strSQL & ", SuccessAlertMD = 0 "
					End If
					
					If Request.Form("txtSuccessOTCMeds") = 1 Then
					strSQL = strSQL & ", SuccessOTCMeds = 1 "
					Else
					strSQL = strSQL & ", SuccessOTCMeds = 0 "
					End If
					
					If Request.Form("txtSuccessMissedMeds") = 1 Then
					strSQL = strSQL & ", SuccessMissedMeds = 1 "
					Else
					strSQL = strSQL & ", SuccessMissedMeds = 0 "
					End If
					
					
					If Request.Form("txtSuccessFURequired") = 1 Then
					strSQL = strSQL & ", SuccessFURequired = 1 "
					Else
					strSQL = strSQL & ", SuccessFURequired = 0 "
					End If
					
					If Request.Form("txtMedsFirstMonthsInfection") = 1 Then
					strSQL = strSQL & ", MedsFirstMonthsInfection = 1 "
					Else
					strSQL = strSQL & ", MedsFirstMonthsInfection = 0 "
					End If
					
					If Request.Form("txtMedsInfection") = 1 Then
					strSQL = strSQL & ", MedsInfection = 1 "
					Else
					strSQL = strSQL & ", MedsInfection = 0 "
					End If
					
					If Request.Form("txtMedsEffectsImmuno") = 1 Then
					strSQL = strSQL & ",MedsEffectsImmuno  = 1 "
					Else
					strSQL = strSQL & ",MedsEffectsImmuno  = 0 "
					End If
					
					If Request.Form("txtMedsEffectsOther") = 1 Then
					strSQL = strSQL & ",MedsEffectsOther  = 1 "
					Else
					strSQL = strSQL & ", MedsEffectsOther = 0 "
					End If
					
					If Request.Form("txtMedsEffectsSupplements") = 1 Then
					strSQL = strSQL & ", MedsEffectsSupplements = 1 "
					Else
					strSQL = strSQL & ", MedsEffectsSupplements = 0 "
					End If
					
					If Request.Form("txtHandoutPowerpoint") = 1 Then
					strSQL = strSQL & ",HandoutPowerpoint  = 1 "
					Else
					strSQL = strSQL & ", HandoutPowerpoint = 0 "
					End If
					
					If Request.Form("txtHandoutUWMCMedCosts") = 1 Then
					strSQL = strSQL & ", HandoutUWMCMedCosts = 1 "
					Else
					strSQL = strSQL & ", HandoutUWMCMedCosts = 0 "
					End If
					
					If Request.Form("txtFinMultiIns") = 1 Then
					strSQL = strSQL & ", FinMultiIns = 1 "
					Else
					strSQL = strSQL & ", FinMultiIns = 0 "
					End If
					
					If Request.Form("txtFinAffordCopays") = 1 Then
					strSQL = strSQL & ", FinAffordCopays = 1 "
					Else
					strSQL = strSQL & ", FinAffordCopays = 0 "
					End If
					
					If Request.Form("txtFinMilitary") = 1 Then
					strSQL = strSQL & ", FinMilitary = 1 "
					Else
					strSQL = strSQL & ", FinMilitary = 0 "
					End If
					
					If Request.Form("txtFinBenefitHelp") = 1 Then
					strSQL = strSQL & ", FinBenefitHelp = 1 "
					Else
					strSQL = strSQL & ", FinBenefitHelp = 0 "
					End If
					
					If Request.Form("txtFinKeepUpCoverage") = 1 Then
					strSQL = strSQL & ", FinKeepUpCoverage = 1 "
					Else
					strSQL = strSQL & ", FinKeepUpCoverage = 0 "
					End If
					
					If Request.Form("txtFinLostCoverage") = 1 Then
					strSQL = strSQL & ", FinLostCoverage = 1 "
					Else
					strSQL = strSQL & ", FinLostCoverage = 0 "
					End If
					
					If Request.Form("txtHospInvolveFamily") = 1 Then
					strSQL = strSQL & ", HospInvolveFamily = 1 "
					Else
					strSQL = strSQL & ", HospInvolveFamily = 0 "
					End If
					
					If Request.Form("txtPharmPreferred") = 1 Then
					strSQL = strSQL & ", PharmPreferred = 1 "
					Else
					strSQL = strSQL & ", PharmPreferred = 0 "
					End If
					
					If Request.Form("txtPharmUWMC") = 1 Then
					strSQL = strSQL & ", PharmUWMC = 1 "
					Else
					strSQL = strSQL & ", PharmUWMC = 0 "
					End If
					
					If Request.Form("txtPharmWhileInSeattle") = 1 Then
					strSQL = strSQL & ", PharmWhileInSeattle = 1 "
					Else
					strSQL = strSQL & ", PharmWhileInSeattle = 0 "
					End If
					
					If Request.Form("txtPharmMilitary") = 1 Then
					strSQL = strSQL & ", PharmMilitary = 1 "
					Else
					strSQL = strSQL & ", PharmMilitary = 0 "
					End If
					
					If Request.Form("txtSuccessCarryMeds") = 1 Then
					strSQL = strSQL & ", SuccessCarryMeds = 1 "
					Else
					strSQL = strSQL & ", SuccessCarryMeds = 0 "
					End If
					
					If Request.Form("txtWhenCalledIn") = 1 Then
					strSQL = strSQL & ", WhenCalledIn = 1 "
					Else
					strSQL = strSQL & ", WhenCalledIn = 0 "
					End If
					
					If Request.Form("txtEducationInHospital") = 1 Then
					strSQL = strSQL & ", EducationInHospital = 1 "
					Else
					strSQL = strSQL & ", EducationInHospital = 0 "
					End If
					
					If Request.Form("txtPtToReviewDVD") = 1 Then
					strSQL = strSQL & ", PtToReviewDVD = 1 "
					Else
					strSQL = strSQL & ", PtToReviewDVD = 0 "
					End If
					
					If Request.Form("txtREMMyfortic") = 1 Then
					strSQL = strSQL & ", REMMyfortic = 1 "
					Else
					strSQL = strSQL & ", REMMyfortic = 0 "
					End If				
					
					strSQL = strSQL & ", PlanOther = '"& Cstr(newstr(Request.Form("txtPlanOther"))) & "'"
					strSQL = strSQL & ", FinOther = '"& Cstr(newstr(Request.Form("txtFinOther"))) & "'"
					strSQL = strSQL & ", HospOther = '"& Cstr(newstr(Request.Form("txtHospOther"))) & "'"
					strSQL = strSQL & ", PharmPlanOther = '"& Cstr(newstr(Request.Form("txtPharmPlanOther"))) & "'"
					strSQL = strSQL & ", SuccessOther = '"& Cstr(newstr(Request.Form("txtSuccessOther"))) & "'"
					strSQL = strSQL & ", MedsOther = '"& Cstr(newstr(Request.Form("txtMedsOther"))) & "'"
					strSQL = strSQL & ", PMH = '"& Cstr(newstr(Request.Form("txtPMH"))) & "'"
					strSQL = strSQL & ", ClinicalIssue = '"& Cstr(newstr(Request.Form("txtClinicalIssue"))) & "'"
					strSQL = strSQL & ", Pharmacy = '"& Cstr(newstr(Request.Form("txtPharmacy"))) & "'"
					strSQL = strSQL & ", Allergies = '"& Cstr(newstr(Request.Form("txtAllergies"))) & "'"
					strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"))) & "'"
					strSQL = strSQL & ", Insurance = '"& Cstr(newstr(Request.Form("txtInsurance"))) & "'"
					strSQL = strSQL & ", Vitals = '"& Cstr(newstr(Request.Form("txtVitals"))) & "'"
					strSQL = strSQL & ", ImmunoPlan = '"& Cstr(newstr(Request.Form("txtImmunoPlan"))) & "'"
					strSQL = strSQL & ", Labs = '"& Cstr(newstr(Request.Form("txtLabs"))) & "'"
					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					
					
					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" & Request.QueryString("EduID")&") "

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

				objRS2.Requery

				End If


				If Request.Form("Action") = "Save and Authenticate"  Then


'******************************************************************************************************************
'Here below create the authenticated document to upload to Mind/ORCA with Orcaflex
'
'******************************************************************************************************************
						%>

						<form action="PharmEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

					<%		

						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Pre-tx Class" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Patient Pharmacy Instructions/Education - Pre-"&objRS2("Program")&" Transplant Education Class-Medications"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

                            PeopleAtEdu=""
                            If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and care giver(s)"
                            If Len(objRS2("OtherEdu"))>0 then PeopleAtEdu = PeopleAtEdu&", "&objRS2("OtherEdu")
                            
                            note = note & "<p><br><b><font size=+1>Pre-"&objRS2("Program")&" Transplant Education Class</font></b>"
                            
                                                       
                            note = note & "<p>The patient "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" attended the Pre-Transplant Class, including the Medication Education session, as part ot the pre-transplant evaluation and education process." 
                            
                            note = note & "<br><br><b>Preparing for transplant</b>"
                            If objRS2("PlanMonitoringVS") then note = note & "<br>I discussed pre-transplant preparation issues such as obtaining equipment for monitoring vital signs post-transplant"
                            If objRS2("PlanReadManual") then note = note & " and to read medication section of the Guide to Your "&objRS2("Program")&" Transplant education manual."
                            If Len(objRS2("PlanOther"))>0 then note = note &"<br>"&objRS2("PlanOther")
                            
                             note = note & "<br><br><b>Financial planning for medications</b>"
                            If objRS2("FinMedsBenefits") then note = note & "<br>I discussed insurance and financial issues regarding paying for medications. I emphasized that patients should understand their prescription benefits"
                            If objRS2("FinCosts") then note = note & " and be financially prepared to pay for medications."
                            If objRS2("FinMultiIns") then note = note & "<br>I discussed that if a patient has multiple insurances that not all pharmacies are able to coordinate benefits between insurance carriers, and that it is important they discuss this with their pharmacy, or may necessitate changing to a pharmacy that is able."
                            If objRS2("FinAffordCopays") then note = note & "<br>I discussed the issue of copays and deductables and their various stuctures (i.e. flat rate vs percentage), and that understanding this is paramount to calculating out of pocket costs."
                            If objRS2("FinMilitary") then note = note & "<br>I discussed that if anyone is eligible for military prescription benefits that they sign up for this prior to transplant to assist with coverage of medications."
                            If objRS2("FinBenefitHelp") then note = note & "<br>I discussed that in order to understand pharmacy benefit information, the patient may contact their insurance case worker, speak to their community pharmacist, or contact the transplant financial services."
                            If objRS2("FinKeepUpCoverage") then note = note & "<br>I discussed that it is important that the patient stay current on what their prescription benefits are and any plan changes."
                            If objRS2("FinLostCoverage") then note = note & " In the event that the patient looses prescription benefits before transplant, they should contact the transplant program.  Also, I explained that post-transplant, if they should loose prescription coverage or have difficulties paying for medications that they contact the transplant service."
                            If objRS2("FinWebsites") then note = note & " I also discussed the availability of medication assistance resource websites,"
                            If objRS2("FinManufacturerAssist") then note = note & " manufacturer patient assistance programs,"
                            If objRS2("FinMedicareMeds") then note = note & " and implications of Medicare part B and D on paying for transplant medications."
                            If Len(objRS2("FinOther"))>0 then note = note &"<br>"&objRS2("FinOther")
                            
                            note = note & "<br><br><b>Transplant medication education in the hospital</b>"
                            If objRS2("HospOneOnOne") then note = note & "<br>I discussed the education process post-transplant including the provision of one-on-one teaching by the transplant pharmacist,"
                            If objRS2("HospMedBox") then note = note & " provision of a medication list and mediset,"
                            If objRS2("HospSelfAdmin") then note = note & " and the taking of self-administered medications while in the hospital."
                            If objRS2("HospInvolveFamily") then note = note & "<br>I explained that during the medication education, a family member or care-giver must be present for the medication teaching."
                            If Len(objRS2("HospOther"))>0 then note = note &"<br>"&objRS2("HospOther")
                            
                             note = note & "<br><br><b>Pharmacy planning</b>"
                            If objRS2("PharmPlanProvision") then note = note & "<br>I discussed the discharge process including the provision of discharge prescriptions"
                            If objRS2("PharmPlanRefill") then note = note & " and the need to have a pharmacy plan for filling them."
                            If objRS2("PharmPreferred") then note = note & "<br>I discussed that it is important to find out if their prescription insurance coverage requires that they use any specific pharmacies or mail order pharmacy.  I explained that we prefer for the first month or two to use a pharmacy locally because of the rapid turn around time required but that eventually can transition to mail order or other preferred pharmacy."
                            If objRS2("PharmUWMC") then note = note & "<br>I explained that not all pharmacies are contracted with all insurance carriers including UWMC pharmacy.  The inpatient pharmacist will work with them to ensure the outside filling pharmacy can process prescriptions through the patient's insurance plan."
                            If objRS2("PharmWhileInSeattle") then note = note & " If the patient lives outside of the Seattle area and is staying locally, I explained that we will help you to find a pharmacy convenient to your location while you are here."
                            If objRS2("PharmMilitary") then note = note & "<br>I explained that if the patient expects to fill medications through the military (i.e. VA Pharmacy), that they will need a provider within the VA system to write the orders to be filled because outside provider orders are not accepted by them."
                            If Len(objRS2("PharmPlanOther"))>0 then note = note &"<br>"&objRS2("PharmPlanOther")
                            
                            note = note & "<br><br><b>Transplant success</b>"
                            If objRS2("SuccessEarlyRefill") then note = note & "<br>I discussed general prescription-filling practices that will ensure success, such as: planning ahead for refills,"
                            If objRS2("SuccessSamePharmacy") then note = note & " filling at the same pharmacy,"
                            If objRS2("SuccessUptodateList") then note = note & " keeping an up-to-date medication list,"
                            If objRS2("SuccessNoHerbal") then note = note & " avoiding natural and herbal medications,"
                            If objRS2("SuccessAlertMD") then note = note & " alerting other health care providers of current medications,"
                            If objRS2("SuccessOTCMeds") then note = note & " asking for advice on OTC medications to avoid drug interactions,"
                            If objRS2("SuccessMissedMeds") then note = note & " what to do for missed or skipped doses."
                            If objRS2("SuccessCarryMeds") then note = note & "<br>I emphasized that after transplant, it is important that you always have access to your medications, particularly your immunosuppressive drugs, and that if you travel you should carry an adequate supply with you and also enough in case of emergency (i.e. if you go away for a weekend, bring with you a week's worth of medication)."
                            If objRS2("SuccessFURequired") then note = note & "<br>I discussed the obligations of the transplant recipient and medication-related follow-up required in the post-transplant follow-up period."
                            If Len(objRS2("SuccessOther"))>0 then note = note &"<br>"&objRS2("SuccessOther")
                            
                            
    
                            note = note & "<br><br><b>General medication education</b>"
                            If objRS2("SuccessImmuno") then note = note & "<br>I discussed the meaning, need, and importance, and life-long commitment for taking immunosuppressive drugs post-transplant."
                            If objRS2("MedsEffectsImmuno") then note = note & " I specifically discussed the function, dosing, length of therapy, cost, and side effects of the following immunosuppressive drugs: Simulect, Thymoglobulin, Prograf, Myfortic, prednisone."
                            If objRS2("MedsFirstMonthsInfection") then note = note & "<br><br>I discussed the possibility of infection in the first 3-6 months"
                            If objRS2("MedsInfection") then note = note & " and the life-long increased susceptibility to infection."
                            If objRS2("MedsEffectsOther") then note = note & " I specifically discussed the function, dosing, length of therapy, cost, and side effects of the following antibiotic, antifungal, antiviral drugs: clotrimazole, ganciclovir, trimethoprim/sulfamethoxazole."
                            
        
                            If objRS2("MedsEffectsSupplements") then note = note & "<br><br>I discussed the function, dosing, length of therapy, cost, and side effects of ranitidine, docusate, multivitamin, calcium, vitamin D, ferrous sulfate, magnesium."
                            If Len(objRS2("MedsOther"))>0 then note = note &"<br>"&objRS2("MedsOther")
                            
                            note = note & "<br><br><b>When you are called for transplant</b>"
                            If objRS2("WhenCalledIn") then note = note & "<br>I explained when you are called in for transplant, to bring your patient manual (pre-liver transplant manual), all equipment for home drug monitoring (blood pressure cuff, blood glucose monitors, etc), a list of your medications doses and frequencies, all your medication bottles and pharmacy insurance cards."
                            
                            note = note & "<br><br><b>Resources provided for medication education</b>"
                            If objRS2("HandoutUWMCMedCosts") then note = note & "<br>The patient was given the following handout entitled 'University of Washington Medical Center - Liver, Kidney, Pancreas Transplant Out-Patient Medication Costs'"
                            If objRS2("HandoutPowerpoint") then note = note & " and a copy of the powerpoint presentation of this class."
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br>ADDITIONAL TOPICS: "&objRS2("SpecIssues")&"."
                             
                           							 											 
                            note = note & "<br><br>University of Washington Medical Center - Liver, Kidney, Pancreas Transplant Out-Patient Medication Costs 4/2011*</b></center></p>"


note = note & "- Your medication regimen will ONLY include a select number of the medications listed below. "
note = note & "<br>- Use the list as a guide and discuss your medication coverage with your insurance provider.<br><br>"


note = note &"<Table border=1 cellpadding=0 cellspacing=0 width=100>"

note = note &"<tr>"
note = note & "<td>Medication: Generic Name</td>"
note = note & "<td>Medication: Brand Name</td>"
note = note & "<td>$/month*</td>"
note = note & "<td>How Long?</td>"
note = note & "<td>Generic Available?</td>"
note = note & "<td>Purpose</td>"
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Cyclosporine</td> "
note = note & "<td>Neoral, Gengraf</td> "
note = note & "<td>$750-1500</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Immunosuppressant prevents rejection</td> "
note = note &"</tr>"


note = note &"<tr>"
note = note & "<td>Tacrolimus</td> "
note = note & "<td>Prograf, FK506</td> "
note = note & "<td>$500-1000</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Immunosuppressant prevents rejection</td> "
note = note &"</tr>"



note = note &"<tr>"
note = note & "<td>Prednisone</td> "
note = note & "<td>Deltasone</td> "
note = note & " <td>$10</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Immunosuppressant used to prevent or treat rejection</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Sirolimus</td> "
note = note & "<td>Rapamune</td> "
note = note & "<td>$500-1200</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>No</td> "
note = note & "<td>Immunosuppressant prevents rejection</td> "
note = note &"</tr>"


note = note &"<tr>"
note = note & "<td>Azathioprine</td> "
note = note & "<td>Azasan, Imuran</td> "
note = note & "<td>$15-100</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Immunosuppressant prevents rejection</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Lefunomide</td> "
note = note & "<td>Arava</td> "
note = note & "<td>$20-150</td> "
note = note & "<td>Indefinitely</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Immunosuppressant Anti-viral</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Clotrimazole</td> "
note = note & "<td>Mycelex</td> "
note = note & "<td>$80-120</td> "
note = note & "<td>3 months (kidney, liver)</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Prevents oral fungal infections</td> "
note = note &"</tr>"


note = note &"<tr>"
note = note & "<td>Ranitidine</td> "
note = note & "<td>Zantac</td> "
note = note & "<td>$10</td> "
note = note & "<td>3 months</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Reduces stomach acid to prevent reflux and gastric ulcers</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Valganciclovir</td> "
note = note & "<td>Valcyte</td> "
note = note & "<td>$2500</td> "
note = note & "<td>3 months</td> "
note = note & "<td>No</td> "
note = note & "<td>Prevents viral infections related to immunosuppression</td> "
note = note &"</tr>"


note = note &"<tr>"
note = note & "<td>Amlodipine</td> "
note = note & "<td>Norvasc</td> "
note = note & "<td>$50</td> "
note = note & "<td>As needed</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Reduces blood pressure</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Metoprolol</td> "
note = note & "<td>Lopressor</td> "
note = note & "<td>$10-30</td> "
note = note & "<td>A needed</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Reduces blood pressure</td> "
note = note &"</tr>"

note = note &"<tr>"
note = note & "<td>Ursodiol</td> "
note = note & "<td>Actigall</td> "
note = note & "<td>$50-150</td> "
note = note & "<td>As needed</td> "
note = note & "<td>Yes</td> "
note = note & "<td>Thin bile</td> "
note = note &"</tr>"


note = note & "<tr>"
note = note & "<td>Mycophenolate Mofetil <br>-OR-<br>Mycophenolate Sodium</td>"
note = note & "<td>Cellcept<br><br>Myfortic</td>"
note = note & "<td>$500-700<br><br>$500-700</td>"
note = note & "<td>Indefinitely</td>"
note = note & "<td>Yes<br><br>No</td>"
note = note & "<td >Immunosuppressant prevents rejection</td>"
note = note & "</tr>"



note = note & "<tr>"
note = note & "<td>Trimethoprim/Sulfa</td>"
note = note & "<td>Septra, Bactrim</td>"
note = note & "<td>$5</td>"
note = note & "<td>6 months - indefinitely</td>"
note = note & "<td>Yes</td>"
note = note & "<td >Prevents bacterial infections</td>"
note = note & "</tr>"

note = note & "<tr>"
note = note & "<td>Fluconazole</td>"
note = note & "<td>Diflucan</td>"
note = note & "<td>$20-200</td>"
note = note & "<td>3 months (pancr, liver)</td>"
note = note & "<td>Yes</td>"
note = note & "<td >Prevents yeast infections</td>"
note = note & "</tr>"


note = note & "<tr>"
note = note & "<td>Pantoprazole<br>Or<br>Omeprazole</td>"
note = note & "<td>Protonix<br><br>Prilosec</td>"
note = note & "<td>$20-40</td>"
note = note & "<td>3 months</td>"
note = note & "<td>Yes</td>"
note = note & "<td >Reduces stomach acid to prevent reflux and gastric ulcers</td>"
note = note & "</tr>"

note = note & "<tr>"
note = note & "<td>Aspirin (enteric coated)</td>"
note = note & "<td>Bayer aspirin</td>"
note = note & "<td>$5</td>"
note = note & "<td>Indefinitely (kidney, pancr)</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Protects the heart and prevents blood clots</td>"
note = note & "</tr>"


note = note & "<tr>"
note = note & "<td>Calcium carbonate</td>"
note = note & "<td>Tums</td>"
note = note & "<td>$5-20</td>"
note = note & "<td>Indefinitely</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Calcium supplement to prevent osteoporosis related to prednisone</td>"
note = note & "</tr>"

note = note & "<tr>"
note = note & "<td>Calcitriol<br>-OR-<br>Cholecalciferol</td>"
note = note & "<td>Vitamin D</td>"
note = note & "<td>$30<br><br>$5-20</td>"
note = note & "<td>Indefinitely</td>"
note = note & "<td>Yes<br><br>Yes/OTC</td>"
note = note & "<td >Vitamin D supplement</td>"
note = note & "</tr>"

note = note & "<tr>"
note = note & "<td>Multivitamin w/ Folate</td>"
note = note & "<td>Prenatal vitamin</td>"
note = note & "<td>$10</td>"
note = note & "<td>Indefinitely</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Vitamin D supplement</td>"
note = note & "</tr>"





note = note & "<tr>"
note = note & "<td>Magnesium oxide</td>"
note = note & "<td>-</td>"
note = note & "<td>$15</td>"
note = note & "<td>As needed</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Magnesium supplement</td>"
note = note & "</tr>"

note = note & "<tr>"
note = note & "<td>Docusate</td>"
note = note & "<td>Colace</td>"
note = note & "<td>$5</td>"
note = note & "<td>3 months</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Treats constipation - as needed</td>"
note = note & "</tr>"



note = note & "<tr>"
note = note & "<td>Ferrous sulfate (Iron)</td>"
note = note & "<td>-</td>"
note = note & "<td>$5</td>"
note = note & "<td>3 months (liver)</td>"
note = note & "<td>Yes/OTC</td>"
note = note & "<td >Iron supplement treats and prevents anemia</td>"
note = note & "</tr>"




note = note & "</table>"

 
note = note & "Definitions: OTC: 'over the counter' medications; i.e. medications you can purchase without a prescription"

note = note & "<br><b>* Estimated medication costs based on UWMC Outpatient Pharmacy pricing. Prices may vary at other pharmacies and depend on dose prescribed.</b>"

note = note & "<br><br><br><u><b>Pre-Transplant Planning:</u></b>"
note = note & "<br><br><u><b>Medicare and Transplant</u></b>"
note = note & "<br><b>Medicare part A =</b> Pays for hospital stay"
note = note & "<br><b>Medicare part B =</b> Pays for out-patient visits and supplies such as equipment, dialysis, diabetic supplies, drugs administered in an out-patient hospital setting, </b>"

note = note & "<br><b>Part B also helps pay for (80%) immmunosuppressive drug prescriptions (20% copay) if Medicare is primary insurance at the time of transplant.</b>  Benefit is for at least 3 years. Your pharmacy is required to bill part B (if enrolled) for these drugs. <b>You must verify your pharmacy can bill for you</b></p>"

note = note & "<br><b>Medicare part D =</b> prescription drug plans"

note = note & "<li>Administered by private insurance companies</li>"
note = note & "<li>Will not pay for Immunosuppressive drug prescriptions if enrolled in part B</li>"
note = note & "<li><b>May not</b> pay for 20% copay after part B is billed for immunosuppressive drugs</li>"

note = note & "<br><br><u><b>Mail-Order Pharmacies</u></b>"
note = note & "<br><br><b>Check with your insurer </b>to determine if you have mailorder services that can provide your prescriptions with lower copayments and/or larger fill quantities. If not available, there are a number of <b>retail</b> mail-order pharmacies that are available to transplant patients (and others) as an option or alternative to your usual walk-up retail or clinic pharmacy. These are particularly attractive for patients who live in rural areas or who <b>need to have immunosuppressive meds billed to Medicare. </b>Services offered include prescription and non-prescription medication fill and refill; some offer equipment (blood pressure cuff, thermometers, glucometers, etc.) at no cost. Prescriptions may be phoned in or faxed by your physician or mailed. Automatic refill service may also be offered. The pharmacies generally accept direct payment from the patient's insurance company. Medicare may also be billed directly, but the patient may still be responsible for the 20% not covered. Some companies may accept state medicaid programs (coupons). The patient is usually responsible for and is billed for any copayments or insurance deductibles. Processing and delivery of new or refilled prescriptions is made directly to the patient's home by express mail companies."
note = note & "<br><br>Check with individual pharmacy for services offered and <b>eligibility</b> or ask your transplant social worker, nurse coordinator, or pharmacist for further information/ brochures."

note = note & "<br><br><i><u><b>Transplant Medication Financial Assistance Web Sources </b></i>"

note = note & "<br><br>www.rxhelpforwa.org"

note = note & "<br>www.accesstobenefits.org"

note = note & "<br>www.together-rx.com"

note = note & "<br>www.rxoutreach.com"

note = note & "<br>www.medicare.gov/prescription/home.asp"

note = note & "<br>www.institute-dc.org"

note = note & "<br>www.needymeds.org"

note = note & "<br>www.themedicineprogram.com"

note = note & "<br>www.phrma.org/patients"

note = note & "<br>www.helpingpatients.org"

note = note & "<br>www.rxhope.com"

note = note & "<br>www.rxassist.org</u>"




note = note & "<br><br><b>Manufacturer Patient Assistance Programs:</b>"

note = note & "<br>UWMC program coordinator<strong>: </strong>206-598-3958"

note = note & "<br>Prograf (Astellas): 1-800-477-6472"

note = note & "<br>Cellcept, Valcyte(Roche): 1-800-772-5790"

note = note & "<br>Rapamune;(Wyeth-Ayerst): 1-877-472-7268"
note = note & "<br>Neoral Sandimmune, Myfortic (Novartis): 1-800-277-2254"


                                                      
                             note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"                       
                            
							
							response.Write note%>
					     
					        <%

						End If
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Inpatient Teaching" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Pharmacy Progress Note - Inpt Record"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("PartneratEdu") then PeopleAtEdu = PeopleAtEdu&" and partner, "&objRS2("PartnerEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

                            note = note & "<p><br><b><font size=+1>Transplant Patient Medication Education</font></b>"
                            
                            note = note & "<p><b>Education Topics and Resources</b>"
                            
                            note = note & "<p>PERSON(S) EDUCATED: patient "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"." 
                            
                            note = note & "<br><br>BARRIERS TO LEARNING: "
                            If objRS2("BarrierNone") then note = note & "none."
                            If objRS2("BarrierPain") then note = note & "pain, "
                            If objRS2("BarrierCognitive") then note = note & "cognitive, "
                            If objRS2("BarrierHandCoord") then note = note & "lacks hand coordination, "
                            If objRS2("BarrierCommunication") then note = note & "communication, "
                            If objRS2("BarrierVision") then note = note & "vision, "
                            If objRS2("BarrierHearing") then note = note & "hearing, "
                            If objRS2("BarrierTolerance") then note = note & "decreased activity tolerance, "
                            If objRS2("BarrierAlertness") then note = note & "decreased level of alertness, "
                            If Len(objRS2("BarrierOther"))>0 then note = note &objRS2("BarrierOther")&"."
                            
                            note = note & "<br><br>TOPICS TAUGHT: "
                            If objRS2("TaughtAdherence") then note = note & "<br>I discussed the rationale and importance of immunosuppression following organ transplantation.  I emphasized that immunotherapy is lifelong unless specifically modified by their medical provider who is knowledgeable and experienced in transplant medicine."
                            If objRS2("TaughtMediset") then note = note & "<br><br>A current patient-friendly medication profile and medication organizer (mediset) was provided.  We reviewed the appropriate use of each.  I discussed the importance of maintaining an up to date medication list and importance of strict adherence to the prescribed medication regime.  I reviewed which of their pre-transplant medications are to be stopped and which are to continue.  I emphasized that they only take the medications listed on their current medication profile and to discuss with their provider if there are questions about restarting any other medications. "
                            If objRS2("TaughtMedRegime") then note = note & "<br><br>I reviewed their current medication regimen including name (both generic and trade names), visual identification of each medication, and the importance of strength and dosage, frequency of administration, recommended times of day to administer, purpose of each medication, , what to do with missed doses, timing of medication administration in relation to blood draws, and expected duration of therapy of each. "
                            If objRS2("TaughtSideEffects") then note = note & "<br><br>I discussed the potential short term and long term side effects of the current immunosuppressants currently being used which may include (but are not limited to)  headaches, night sweats, tremors, seizures, hypertension, hyperglycemia, hypertriglyceridemia, renal insufficiency, hair loss or growth, nausea, vomiting, diarrhea, pancytopenia, osteoporosis, and increased risk of infection and malignancies. "
                            If objRS2("TaughtInteractionOTC") then note = note & "<br><br>I discussed the potential for drug-drug interactions and drug-food interactions as they apply to their immunosuppressants.  I specifically discussed avoidance of over-the-counter products and any herbal or natural supplements as these may affect the immunosuppression regimen (reduce efficacy or enhanced toxicity).  "
                            If objRS2("TaughtTeratogenicity") then note = note & "<br><br>I discussed the potential teratogenicity and miscarriage due to mycophenolate to an unborn baby if taken during pregnancy or if pregnancy occurs within 6 weeks of stopping.  I discussed that unless abstinence from sexual activity (with a male partner) is chosen, it is recommended that acceptable forms of birth control be used.   I discussed the importance of discussing with her doctor should she be thinking about having a baby during treatment with mycophenolate.  I discussed that she should inform her doctor right away if she becomes pregnant while on mycophenolate.  I provided a Mycophenolate REMS Overview booklet to supplement our discussion.  I have asked the patient (and her parent or guardian) if she has any questions regarding her treatment and have answered those questions to the best of my ability."
                            If objRS2("TaughtDiabetic") then note = note & "<br><br>We reviewed the appropriate use of insulin or other hypoglycemic agents currently being used , chemsticks, signs and symptoms of hypo- and hyper-glycemia and prevention and treatment thereof.  See separate note for more detail on insulin teaching. " 
                            If objRS2("TaughtIns") then note = note & "<br><br>I discussed the plan for filling and billing of prescriptions at an outpatient pharmacy, performed and insurance assessment and gave an estimate of the cost of their medications.  I also pointed out the over-the-counter, non-prescription items that may not be covered by insurance. "
                            If objRS2("TaughtContact") then note = note & "<br><br>I discussed who to contact in the event of drug therapy related side effects or medication acquisition issues. "
                            If objRS2("TaughtFU") then note = note & "<br><br>I discussed the clinic process, reminding them to bring their medications, bottles, mediset, profile, and health information log to all clinic visits for review by the clinic providers. "
                            If Len(objRS2("TaughtOther"))>0 then note = note &objRS2("TaughtOther")&"." 
                            
                            note = note & "<br><br>TEACHING METHODS USED: "
                            If objRS2("MethodOne") then note = note & "one on one teaching, "
                            If objRS2("MethodWritten") then note = note & "written materials, provided medication list and calendar, "
                            If objRS2("MethodVerbal") then note = note & "addressed concerns and answered patient and caregiver's questions. "
                            If Len(objRS2("MethodOther"))>0 then note = note &objRS2("MethodOther")&"." 
                            
                            note = note & "<br><br>TEACHING OUTCOME: "
                            If objRS2("OutcomeUnderstand") then note = note & "voiced understanding, "
                            If objRS2("OutcomeReturnDemo") then note = note & "returned demonstration and filled mediset without issues, "
                            If objRS2("OutcomeMediset") then note = note & "filled mediset with assistance. "
                            If objRS2("OutcomeNotUnderstand") then note = note & "unable to understand, "
                            If objRS2("OutcomeNotLearn") then note = note & "not ready to learn, "
                            If objRS2("OutcomeReinformcmt") then note = note & "requires further teaching for reinforcement. "
                            If Len(objRS2("OutcomeOther"))>0 then note = note &objRS2("OutcomeOther")&"."
                            
                            note = note & "<br><br>FOLLOW UP: "
                            If objRS2("FUPharm") then note = note & "pharmacy will follow up with the patient and answer questions as needed, "
                            If objRS2("FUMedChange") then note = note & "pharmacy/RN to advise patient of daily medication changes, "
                            If objRS2("FU7DSupply") then note = note & "patient was provided with a 7 day supply of medications, "
                            If objRS2("FURequest") then note = note & "nursing to request refill of SAMs PRN by using physician order sheet, "
                            If objRS2("FUSupervise") then note = note & "nursing to supervise and assist patient while on self-administered medication program and provide additional education PRN, "
                            If objRS2("FUPatient") then note = note & "patient instructed to follow up with pharmacist or RN coordinator for further questions and concerns. "
                            If Len(objRS2("FUOther"))>0 then note = note &objRS2("FUOther")&"."
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br>ADDITIONAL TOPICS: "&objRS2("SpecIssues")&"."
                            
                            note = note & "<br><br>TIME SPENT TEACHING: "&objRS2("EducationMinutes")&" min."

							
							note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"
							
							response.Write note

						End If
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pharmacy Pre-living donor tx" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")
							note = note & "<br>Pharmacy Progress Note - Pre-transplant Medication Review"
							note = note & "<br>Service Date: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("PartneratEdu") then PeopleAtEdu = PeopleAtEdu&" and partner, "&objRS2("PartnerEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

                            note = note & "<p><br><b><font size=+1>Transplant Pharmacist Clinic Note: Pre-Transplant Medication Review</font></b>"
                            
                            
                            note = note & "<p>PERSON(S) EDUCATED: patient "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"." 
                            
                             If Len(objRS2("PMH"))>0 then note = note &"<br><br><b>PMH:</b><br>"&Replace(objRS2("PMH"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("ClinicalIssue"))>0 then note = note &"<br><br><b>Clinic Issue:</b><br>"&Replace(objRS2("ClinicalIssue"),vbCrLf,"<BR>")&"."
                            
                            If Len(objRS2("Insurance"))>0 then note = note &"<br><br><b>Insurance:</b><br>"&Replace(objRS2("Insurance"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Pharmacy"))>0 then note = note &"<br><br><b>Pharmacy:</b><br>"&Replace(objRS2("Pharmacy"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Allergies"))>0 then note = note &"<br><br><b>Allergies:</b><br>"&Replace(objRS2("Allergies"),vbCrLf,"<BR>")&"." 
                            
                            If Len(objRS2("Medications"))>0 then note = note &"<br><br><b>Medications:</b><br>"&Replace(objRS2("Medications"),vbCrLf,"<BR>")&"."
                            
                            If Len(objRS2("Vitals"))>0 then note = note &"<br><br><b>Vitals:</b><br>"&Replace(objRS2("Vitals"),vbCrLf,"<BR>")&"."
                            
                            If Len(objRS2("Labs"))>0 then note = note &"<br><br><b>Labs:</b><br>"&Replace(objRS2("Labs"),vbCrLf,"<BR>")&"."
                            
                            If Len(objRS2("PlanOther"))>0 then note = note &"<br><br><b>Assessment/Plan:</b><br>"&Replace(objRS2("PlanOther"),vbCrLf,"<BR>")&"."
                            
                            If Len(objRS2("ImmunoPlan"))>0 then note = note &"<br><br><b>Immuno:</b><br>"&Replace(objRS2("ImmunoPlan"),vbCrLf,"<BR>")&"."
                             
                            note = note & "<br><br><b>Medication compliance and education: </b>"
                            If objRS2("WhenCalledIn") then note = note & "<br>Patient to bring home medications to transplant for review by transplant pharmacist in hospital. "
                            If objRS2("EducationInHospital") then note = note & "<br>Discussed patient education by pharmacist and nursing in hospital; be prepared for teaching on Thursday or Friday; discharge home potential on weekend. "
                            If objRS2("PtToReviewDVD") then note = note & "<br>Patient to review educational DVD (class) and transplant manual previously distributed. "
                            If objRS2("HandoutUWMCMedCosts") then note = note & "<br>Gave handout of <i>UWMC Liver, Kidney and Pancreas transplant Out-Patient Med Costs</i>; reviewed likely home medications. "
                            If objRS2("PharmPlanProvision") then note = note & "<br>Discussed discharge planning and Rx's; need for pharmacy plan. "
                            If objRS2("TaughtTox") then note = note & "<br>Discussed tacrolimus and Myfortic dosing, side effects; given Rx for starting pre-transplant. "
                            If objRS2("REMMyfortic") then note = note & "<br>Discussed REM for Myfortic. "
                            
                            
                            If Len(objRS2("SpecIssues"))>0 then note = note & "<BR><br>ADDITIONAL TOPICS: "&objRS2("SpecIssues")&"."
                            
                            note = note & "<br><br>TIME SPENT TEACHING: "&objRS2("EducationMinutes")&" min."

							
							note = note & "<p><b>Signature Line</b>"
							note = note & "<br>Electronically Reviewed/Signed On: "&objRS2("EduAuthenticatedDate")
                            note = note & "<br>______________________________________________________"
							note = note & "<br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>UWMC HMC Pharmacy Services"
							note = note & "<br>Box 356015"
							note = note & "<br></html>"
							
							response.Write note

						End If
				
						
						

					%>
				<input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
				<%Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							 <td><form action="PharmEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtEduUpdates value=<%=objRS2("EduUpdates")%> >

							</td>
							 <td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td><p>Type: <font color="Red"><%=objRS2("EducationType")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
            <%

			if objRS2("EducationType")="Pharmacy Pre-tx Class" then	
			    If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text3"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text4"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> >Patient</td>
								<td colspan="2"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> >Care giver(s):<input type=text name=txtOtherEdu maxlength=50 size=50 value="<%=objRS2("OtherEdu")%>" ID="Text11"></td>
						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Preparing for Transplant</font></p></td>
						</tr>
						<tr>
							<td width="13%"><font face="Arial Black">Items</font></td>
							<td width="40%"><input type=checkbox name="txtPlanMonitoringVS" value=1 <%if objRS2("PlanMonitoringVS") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Obtain equipmt. for monitoring VS</td>
							<td width="47%"><input type=checkbox name="txtPlanReadManual" value=1 <%if objRS2("PlanReadManual") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Read education manual</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" >
								<%end If%>
								</td>
							
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtPlanOther ID="Textarea7"><%=objRS2("PlanOther")%></textarea></td>

						</tr>
					
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Financial Planning for Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinMedsBenefits" value=1 <%if objRS2("FinMedsBenefits") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox65">Check pharmacy benefits for meds</td>
						    <td><input type=checkbox name="txtFinCosts" value=1 <%if objRS2("FinCosts") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox64">Costs of transplant drugs</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinWebsites" value=1 <%if objRS2("FinWebsites") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox66">Meds assistance websites</td>
						    <td><input type=checkbox name="txtFinManufacturerAssist" value=1 <%if objRS2("FinManufacturerAssist") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox67">Manufacturer assistance program</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinMultiIns" value=1 <%if objRS2("FinMultiIns") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox61">Multiple ins and billing</td>
						    <td><input type=checkbox name="txtFinAffordCopays" value=1 <%if objRS2("FinAffordCopays") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox62">Affordability of copays</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinMilitary" value=1 <%if objRS2("FinMilitary") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox63">Military pharm benefits</td>
						    <td><input type=checkbox name="txtFinBenefitHelp" value=1 <%if objRS2("FinBenefitHelp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox69">Help with benefit determination</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinKeepUpCoverage" value=1 <%if objRS2("FinKeepUpCoverage") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox70">Keep up on coverage</td>
						    <td><input type=checkbox name="txtFinLostCoverage" value=1 <%if objRS2("FinLostCoverage") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox71">If lost benefits prior transplant</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFinMedicareMeds" value=1 <%if objRS2("FinMedicareMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox68">Medicare part B and D plans</td>
						    <td></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtFinOther ID="Textarea8"><%=objRS2("FinOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Medication Education in the Hospital</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHospOneOnOne" value=1 <%if objRS2("HospOneOnOne") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox24">One on one teaching with pharmacist</td>
						<td><input type=checkbox name="txtHospMedBox" value=1 <%if objRS2("HospMedBox") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox25">Provision of med list and medbox</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtHospSelfAdmin" value=1 <%if objRS2("HospSelfAdmin") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox26">Self-administrated meds</td>
						    <td><input type=checkbox name="txtHospInvolveFamily" value=1 <%if objRS2("HospInvolveFamily") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox72">Involve family</td>
						    
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtHospOther ID="Textarea3"><%=objRS2("HospOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Pharmacy Planning</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPharmPlanProvision" value=1 <%if objRS2("PharmPlanProvision") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox52">Provision of discharge meds</td>
						<td><input type=checkbox name="txtPharmPlanRefill" value=1 <%if objRS2("PharmPlanRefill") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox53">Prescription refill plan</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtPharmPreferred" value=1 <%if objRS2("PharmPreferred") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox73">Preferred pharmacies and mail orders</td>
						<td><input type=checkbox name="txtPharmUWMC" value=1 <%if objRS2("PharmUWMC") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox74">UWMC and pharmacy benefit</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPharmWhileInSeattle" value=1 <%if objRS2("PharmWhileInSeattle") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox75">Planning if out of area</td>
						<td><input type=checkbox name="txtPharmMilitary" value=1 <%if objRS2("PharmMilitary") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox76">Military hospitals</td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtPharmPlanOther ID="Textarea4"><%=objRS2("PharmPlanOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Post-Transplant Success</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSuccessImmuno" value=1 <%if objRS2("SuccessImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox33">Life-long commitment to immuno</td>
						<td><input type=checkbox name="txtSuccessEarlyRefill" value=1 <%if objRS2("SuccessEarlyRefill") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox34">Refill early</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtSuccessSamePharmacy" value=1 <%if objRS2("SuccessSamePharmacy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox35">Use same pharmacy</td>
						<td><input type=checkbox name="txtSuccessUptodateList" value=1 <%if objRS2("SuccessUptodateList") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox36">Keep up-to-date med list</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSuccessNoHerbal" value=1 <%if objRS2("SuccessNoHerbal") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox37">Avoid natural and herbal meds</td>
						<td><input type=checkbox name="txtSuccessAlertMD" value=1 <%if objRS2("SuccessAlertMD") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox44">Alert other health-care providers</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSuccessOTCMeds" value=1 <%if objRS2("SuccessOTCMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox32">OTC and drug interactions</td>
						<td><input type=checkbox name="txtSuccessMissedMeds" value=1 <%if objRS2("SuccessMissedMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox47">Missed or skipped doses</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSuccessCarryMeds" value=1 <%if objRS2("SuccessCarryMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox48">Travel with meds</td>
						    <td><input type=checkbox name="txtSuccessFURequired" value=1 <%if objRS2("SuccessFURequired") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox77">Follow-up required</td>
						    
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtSuccessOther ID="Textarea6"><%=objRS2("SuccessOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">General Medication Education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMedsFirstMonthsInfection" value=1 <%if objRS2("MedsFirstMonthsInfection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox49">Infection in first 3-6 months</td>
						<td><input type=checkbox name="txtMedsInfection" value=1 <%if objRS2("MedsInfection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox50">Susceptibility to infection</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtMedsEffectsImmuno" value=1 <%if objRS2("MedsEffectsImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox51">Specific immuno education</td>
						<td><input type=checkbox name="txtMedsEffectsOther" value=1 <%if objRS2("MedsEffectsOther") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox57">Specific other meds education</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMedsEffectsSupplements" value=1 <%if objRS2("MedsEffectsSupplements") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox58">Specific supplements education</td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtMedsOther ID="Textarea9"><%=objRS2("MedsOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">When you are Called for Transplant</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtWhenCalledIn" value=1 <%if objRS2("WhenCalledIn") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox78">Bring manual, equipment for monitoring at home, medications, insurance cards</td>
						
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources Provided to Patient</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHandoutPowerpoint" value=1 <%if objRS2("HandoutPowerpoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Powerpoint presentation</td>
						<td><input type=checkbox name="txtHandoutUWMCMedCosts" value=1 <%if objRS2("HandoutUWMCMedCosts") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox60">UWMC Outpatient Med Costs</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=2 cols=60 name=txtSpecIssues ID="Textarea2"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit9">
										<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" >
										<input type=submit name="Action" value="Save and Authenticate" >
										<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td colspan="2"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Preparing for Transplant</font></p></td>
						</tr>
						<tr>
							<td width="13%"><font face="Arial Black">Items</font></td>
							<td width="40%"><%if objRS2("PlanMonitoringVS") then Response.Write "&#9632"%>Obtain equipmt. for monitoring VS</td>
							<td width="47%"><%if objRS2("PlanReadManual")  then Response.Write "&#9632"%>Read education manual</td>
						</tr>
						
								
					
						<tr>
							<td></td>
							<td  colspan="2" ><%If len(objRS2("PlanOther"))>0 then response.write "Other: "&objRS2("PlanOther")%></td>

						</tr>
					    <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Financial Planning for Medications</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("FinMedsBenefits") then Response.Write "&#9632"%>Check pharmacy benefits for meds</td>
						    <td><%if objRS2("FinCosts") then Response.Write "&#9632"%>Costs of transplant drugs</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FinWebsites") then Response.Write "&#9632"%>Meds assistance websites</td>
						    <td><%if objRS2("FinManufacturerAssist") then Response.Write "&#9632"%>Manufacturer assistance program</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FinMultiIns")  then Response.Write "&#9632"%>Multiple ins and billing</td>
						    <td><%if objRS2("FinAffordCopays") then Response.Write "&#9632"%>Affordability of copays</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FinMilitary")  then Response.Write "&#9632"%>Military pharm benefits</td>
						    <td><%if objRS2("FinBenefitHelp")  then Response.Write "&#9632"%>Help with benefit determination</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FinKeepUpCoverage")  then Response.Write "&#9632"%>Keep up on coverage</td>
						    <td><%if objRS2("FinLostCoverage")  then Response.Write "&#9632"%>If lost benefits prior transplant</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FinMedicareMeds") then Response.Write "&#9632"%>Medicare part B and D plans</td>
						    <td></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("FinOther"))>0 then response.write "Other: "&objRS2("FinOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Medication Education in the Hospital</font></p></td>
						</tr>
						
                        <tr>
							<td></td>
							<td><%if objRS2("HospOneOnOne") then Response.Write "&#9632"%>One on one teaching with pharmacist</td>
						<td><%if objRS2("HospMedBox") then Response.Write "&#9632"%>Provision of med list and medbox</td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("HospSelfAdmin") then Response.Write "&#9632"%>Self-administrated meds</td>
						     <td><%if objRS2("HospInvolveFamily") then Response.Write "&#9632"%> ID="Checkbox73">Involve family</td>
						    
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("HospOther"))>0 then response.write "Other: "&objRS2("HospOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Pharmacy Planning</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PharmPlanProvision") then Response.Write "&#9632" %>Provision of discharge meds</td>
						    <td><%if objRS2("PharmPlanRefill") then Response.Write "&#9632" %>Prescription refill plan</td>
						</tr>
                        <tr>
							<td></td>
							<td><%if objRS2("PharmPreferred") then Response.Write "&#9632"%>Preferred pharmacies and mail orders</td>
						<td><%if objRS2("PharmUWMC")  then Response.Write "&#9632"%>UWMC and pharmacy benefit</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PharmWhileInSeattle") then Response.Write "&#9632"%>Planning if out of area</td>
						<td><%if objRS2("PharmMilitary") then Response.Write "&#9632"%>Military hospitals</td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" ><%If len(objRS2("PharmPlanOther"))>0 then response.write "Other: "&objRS2("PharmPlanOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Post-Transplant Success</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SuccessImmuno") then Response.Write "&#9632"%>Life-long commitment to immuno</td>
						    <td><%if objRS2("SuccessEarlyRefill") then Response.Write "&#9632"%>Refill early</td>
						</tr>
                        <tr>
							<td></td>
							<td><%if objRS2("SuccessSamePharmacy") then Response.Write "&#9632"%>Use same pharmacy</td>
						<td><%if objRS2("SuccessUptodateList") then Response.Write "&#9632"%>Keep up-to-date med list</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SuccessNoHerbal") then Response.Write "&#9632"%>Avoid natural and herbal meds</td>
						<td><%if objRS2("SuccessAlertMD") then Response.Write "&#9632"%>Alert other health-care providers</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SuccessOTCMeds") then Response.Write "&#9632"%>OTC and drug interactions</td>
						<td><%if objRS2("SuccessMissedMeds") then Response.Write "&#9632"%>Missed or skipped doses</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SuccessCarryMeds") then Response.Write "&#9632"%>Travel with meds</td>
							<td><%if objRS2("SuccessFURequired") then Response.Write "&#9632"%>Follow-up required</td>
						   
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" ><%If len(objRS2("SuccessOther"))>0 then response.write "Other: "&objRS2("SuccessOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">General Medication Education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MedsFirstMonthsInfection") then Response.Write "&#9632"%>Infection in first 3-6 months</td>
						<td><%if objRS2("MedsInfection") then Response.Write "&#9632"%>Susceptibility to infection</td>
						</tr>
                        <tr>
							<td></td>
							<td><%if objRS2("MedsEffectsImmuno") then Response.Write "&#9632"%>Specific immuno education</td>
						<td><%if objRS2("MedsEffectsOther") then Response.Write "&#9632"%>Specific other meds education</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MedsEffectsSupplements") then Response.Write "&#9632"%>Specific supplements education</td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" ><%If len(objRS2("MedsOther"))>0 then response.write "Other: "&objRS2("MedsOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">When you are Called for Transplant</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("WhenCalledIn") then Response.Write "&#9632"%>Bring manual, equipment for monitoring at home, medications, insurance cards</td>
						
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources Provided to Patient</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("HandoutPowerpoint") then Response.Write "&#9632"%>Powerpoint presentation</td>
						<td><%if objRS2("HandoutUWMCMedCosts") then Response.Write "&#9632"%>UWMC Outpatient Med Costs</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table32">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit13">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If

			Elseif objRS2("EducationType")="Pharmacy Inpatient Teaching" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text22"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text23"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Patient</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox13">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text24"></td>
								<td><input type=checkbox name="txtPartneratEdu" value=1 <%if objRS2("PartneratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Partner:<input type=text name=txtPartnerEdu maxlength=50 size=22 value="<%=objRS2("PartnerEdu")%>" ID="Text25"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text26"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox22">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text27"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox38">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text28"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox23">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text1"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox39">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text29"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<%if len(objRS2("EducationMinutes"))>0 then %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text30">
								<%else %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="45" ID="Text2">
								<%end if %>
								minutes spent with patient.
								</td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Barriers to learning</font></p></td>
						</tr>
						<tr>
							<td width="13%"><font face="Arial Black">Items</font></td>
							<td width="40%"><input type=checkbox name="txtBarrierNone" value=1 <%if objRS2("BarrierNone") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox40">None</td>
							<td width="47%"><input type=checkbox name="txtBarrierCognitive" value=1 <%if objRS2("BarrierCognitive")  then Response.Write "CHECKED"%> ID="Checkbox41">Cognitive</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit12">
								<%end If%>
								</td>
							<td><input type=checkbox name="txtBarrierHandCoord" value=1 <%if objRS2("BarrierHandCoord") then Response.Write "CHECKED"%> ID="Checkbox84">Lacks hand coordination</td>
							<td><input type=checkbox name="txtBarrierCommunication" value=1 <%if objRS2("BarrierCommunication")  then Response.Write "CHECKED"%> ID="Checkbox85">Communication</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBarrierVision" value=1 <%if objRS2("BarrierVision")  then Response.Write "CHECKED"%> ID="Checkbox1">Vision</td>
						<td><input type=checkbox name="txtBarrierHearing" value=1 <%if objRS2("BarrierHearing")  then Response.Write "CHECKED"%> ID="Checkbox2">Hearing</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBarrierTolerance" value=1 <%if objRS2("BarrierTolerance")  then Response.Write "CHECKED"%> ID="Checkbox3">Decreased activity tolerance</td>
						<td><input type=checkbox name="txtBarrierAlertness" value=1 <%if objRS2("BarrierAlertness")  then Response.Write "CHECKED"%> ID="Checkbox4">Decreased level of alertness</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBarrierPain" value=1 <%if objRS2("BarrierPain")  then Response.Write "CHECKED"%> ID="Checkbox5">Pain</td>
						<td></td>
						</tr>
					
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtBarrierOther ID="Textarea1"><%=objRS2("BarrierOther")%></textarea></td>

						</tr>
					
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Topic taught</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTaughtMedRegime" value=1 <%if objRS2("TaughtMedRegime") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox42">Medication regimen</td>
						<td><input type=checkbox name="txtTaughtSideEffects" value=1 <%if objRS2("TaughtSideEffects") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox43">Side effects</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTaughtAdherence" value=1 <%if objRS2("TaughtAdherence") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox45">Rationale of Immunosup</td>
							<td><input type=checkbox name="txtTaughtMediset" value=1 <%if objRS2("TaughtMediset") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox46">Medication profile and mediset</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTaughtInteractionOTC" value=1 <%if objRS2("TaughtInteractionOTC") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox10">Interactions w/ OTC/herbal</td>
							<td><input type=checkbox name="txtTaughtTeratogenicity" value=1 <%if objRS2("TaughtTeratogenicity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox11">Teratogenicity of mycophenolate</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTaughtDiabetic" value=1 <%if objRS2("TaughtDiabetic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox15">Diabetic teaching</td>
							<td><input type=checkbox name="txtTaughtFU" value=1 <%if objRS2("TaughtFU") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox16">Clinic F/U</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTaughtContact" value=1 <%if objRS2("TaughtContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox6">Who to contact</td>
							<td><input type=checkbox name="txtTaughtIns" value=1 <%if objRS2("TaughtIns") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox18">Insurance/payment/filling issues</td>

						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtTaughtOther ID="Textarea5"><%=objRS2("TaughtOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Teaching methods used</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMethodOne" value=1 <%if objRS2("MethodOne") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox24">One on one teaching</td>
						<td><input type=checkbox name="txtMethodWritten" value=1 <%if objRS2("MethodWritten") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox25">Written materials</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtMethodVerbal" value=1 <%if objRS2("MethodVerbal") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox26">Verbal</td>
						    <td></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtMethodOther ID="Textarea3"><%=objRS2("MethodOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Teaching outcome</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtOutcomeUnderstand" value=1 <%if objRS2("OutcomeUnderstand") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox52">Voiced understanding</td>
						<td><input type=checkbox name="txtOutcomeReturnDemo" value=1 <%if objRS2("OutcomeReturnDemo") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox53">Returned demonstration</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtOutcomeMediset" value=1 <%if objRS2("OutcomeMediset") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox27">Filled mediset wit assistance</td>
						<td><input type=checkbox name="txtOutcomeNotUnderstand" value=1 <%if objRS2("OutcomeNotUnderstand")  then Response.Write "CHECKED"%> ID="Checkbox28">Unable to understand</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtOutcomeNotLearn" value=1 <%if objRS2("OutcomeNotLearn") then Response.Write "CHECKED"%> ID="Checkbox29">Not ready to learn</td>
						<td><input type=checkbox name="txtOutcomeReinformcmt" value=1 <%if objRS2("OutcomeReinformcmt") then Response.Write "CHECKED"%> ID="Checkbox30">Requires further teaching for reinforcement</td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtOutcomeOther ID="Textarea4"><%=objRS2("OutcomeOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow up</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUPharm" value=1 <%if objRS2("FUPharm") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox33">Pharm will F/U</td>
						<td><input type=checkbox name="txtFUMedChange" value=1 <%if objRS2("FUMedChange") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox34">Daily med changes</td>
						</tr>
                        <tr>
							<td></td>
							<td><input type=checkbox name="txtFU7DSupply" value=1 <%if objRS2("FU7DSupply") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox35">Patient has 7 day supply</td>
						<td><input type=checkbox name="txtFURequest" value=1 <%if objRS2("FURequest") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox36">Nursing to request</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUSupervise" value=1 <%if objRS2("FUSupervise") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox37">Nursing to supervise</td>
						<td><input type=checkbox name="txtFUPatient" value=1 <%if objRS2("FUPatient") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox44">Patient to F/U with Pharm or RN</td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >Other:
							<textarea rows=2 cols=60 name=txtFUOther ID="Textarea6"><%=objRS2("FUOther")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=2 cols=60 name=txtSpecIssues ID="Textarea2"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit9">
										<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit10">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit11">
										<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("PartneratEdu") then Response.Write "&#9632"%>Partner: <%=objRS2("PartnerEdu")%></td>
						</tr>
						 
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient. </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Barriers to learning</font></p></td>
						</tr>
						<tr>
							<td width="13%"><font face="Arial Black">Items</font></td>
							<td width="40%"><%if objRS2("BarrierNone")  then Response.Write "&#9632"%>None</td>
							<td width="47%"><%if objRS2("BarrierCognitive")  then Response.Write "&#9632"%>Cognitive</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("BarrierHandCoord")  then Response.Write "&#9632"%>Lacks hand coordination</td>
							<td><%if objRS2("BarrierCommunication") then Response.Write "&#9632"%>Communication</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("BarrierVision") then Response.Write "&#9632"%>Vision</td>
						<td><%if objRS2("BarrierHearing") then Response.Write "&#9632"%>Hearing</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("BarrierTolerance")  then Response.Write "&#9632"%>Decreased activity tolerance</td>
						<td><%if objRS2("BarrierAlertness") then Response.Write "&#9632"%>Decreased level of alertness</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("BarrierPain") then Response.Write "&#9632"%>Pain</td>
						<td></td>
						</tr>
					
						<tr>
							<td></td>
							<td  colspan="2" ><%If len(objRS2("BarrierOther"))>0 then response.write "Other: "&objRS2("BarrierOther")%></td>

						</tr>
					    <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Topic taught</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TaughtMedRegime") then Response.Write "&#9632"%>Medication regimen</td>
						<td><%if objRS2("TaughtSideEffects") then Response.Write "&#9632"%>Side effects</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TaughtAdherence") then Response.Write "&#9632"%>Rationale of Immunosup</td>
							<td><%if objRS2("TaughtMediset") then Response.Write "&#9632"%>Medication profile and mediset</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("TaughtInteractionOTC") then Response.Write "&#9632"%>Interactions w/ OTC/herbal</td>
							<td><%if objRS2("TaughtTeratogenicity") then Response.Write "&#9632"%>Teratogenicity of mycophenolate</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TaughtDiabetic") then Response.Write "&#9632"%>Diabetic teaching</td>
							<td><%if objRS2("TaughtFU") then Response.Write "&#9632"%>Clinic F/U</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TaughtContact") then Response.Write "&#9632"%>Who to contact</td>
							<td><%if objRS2("TaughtIns") then Response.Write "&#9632"%>Insurance/payment/filling issues</td>

						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("TaughtOther"))>0 then response.write "Other: "&objRS2("TaughtOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Teaching methods used</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MethodOne")  then Response.Write "&#9632"%>One on one teaching</td>
						<td><%if objRS2("MethodWritten")  then Response.Write "&#9632"%>Written materials</td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("MethodVerbal")  then Response.Write "&#9632"%>Verbal</td>
						    <td></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("MethodOther"))>0 then response.write "Other: "&objRS2("MethodOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Teaching outcome</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("OutcomeUnderstand")  then Response.Write "&#9632"%>Voiced understanding</td>
						<td><%if objRS2("OutcomeReturnDemo")  then Response.Write "&#9632"%>Returned demonstration</td>
						</tr>
                        <tr>
							<td></td>
							<td><%if objRS2("OutcomeMediset")  then Response.Write "&#9632"%>Filled mediset wit assistance</td>
						<td><%if objRS2("OutcomeNotUnderstand")  then Response.Write "&#9632"%>Unable to understand</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("OutcomeNotLearn")  then Response.Write "&#9632"%>Not ready to learn</td>
						<td><%if objRS2("OutcomeReinformcmt")  then Response.Write "&#9632"%>Requires further teaching for reinforcement</td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("OutcomeOther"))>0 then response.write "Other: "&objRS2("OutcomeOther")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow up</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FUPharm")  then Response.Write "&#9632"%>Pharm will F/U</td>
						<td><%if objRS2("FUMedChange")  then Response.Write "&#9632"%>Daily med changes</td>
						</tr>
                        <tr>
							<td></td>
							<td><%if objRS2("FU7DSupply")  then Response.Write "&#9632"%>Patient has 7 day supply</td>
						<td><%if objRS2("FURequest")  then Response.Write "&#9632"%>Nursing to request</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FUSupervise")  then Response.Write "&#9632"%>Nursing to supervise</td>
						<td><%if objRS2("FUPatient")  then Response.Write "&#9632"%>Patient to F/U with Pharm or RN</td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%If len(objRS2("FUOther"))>0 then response.write "Other: "&objRS2("FUOther")%></td>

						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table32">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit13">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If
				
		Elseif objRS2("EducationType")="Pharmacy Pre-living donor tx" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Pharm' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPharmID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("PharmID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("EmployFName")&" "& objRS3("EmployLName")%></option>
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
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text5"></td>
								<td width="22%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="26%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text6"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtPatientEdu" value=1 <%if objRS2("PatientEdu") then Response.Write "CHECKED"%> ID="Checkbox31">Patient</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox54">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text7"></td>
								<td><input type=checkbox name="txtPartneratEdu" value=1 <%if objRS2("PartneratEdu") then Response.Write "CHECKED"%> ID="Checkbox55">Partner:<input type=text name=txtPartnerEdu maxlength=50 size=22 value="<%=objRS2("PartnerEdu")%>" ID="Text8"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox56">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text9"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox79">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text10"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox80">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text12"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox81">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text13"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox82">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text14"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<%if len(objRS2("EducationMinutes"))>0 then %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text15">
								<%else %>
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="45" ID="Text16">
								<%end if %>
								minutes spent with patient.
								</td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td>
								</td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPMH ID="Textarea10"><%=objRS2("PMH")%></textarea></td>
						</tr>
										
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
					
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtClinicalIssue ID="Textarea11"><%=objRS2("ClinicalIssue")%></textarea></td>

						</tr>
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Insurance</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtInsurance ID="Textarea16"><%=objRS2("Insurance")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtPharmacy ID="Textarea12"><%=objRS2("Pharmacy")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtAllergies ID="Textarea13"><%=objRS2("Allergies")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medications</font></p></td>
						</tr>
												
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtMedications ID="Textarea14"><%=objRS2("Medications")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Vitals</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtVitals ID="Textarea17"><%=objRS2("Vitals")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Labs</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" >
							<textarea rows=4 cols=60 name=txtLabs ID="Textarea18"><%=objRS2("Labs")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" ><textarea rows=4 cols=60 name=txtPlanOther ID="Textarea19"><%=objRS2("PlanOther")%></textarea></td></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Immuno</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td  colspan="2" ><textarea rows=4 cols=60 name=txtImmunoPlan ID="Textarea20"><%=objRS2("ImmunoPlan")%></textarea></td></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Medication compliance and education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWhenCalledIn" value=1 <%if objRS2("WhenCalledIn") then Response.Write "CHECKED"%> >Bring meds on transplant day</td>
							<td><input type=checkbox name="txtEducationInHospital" value=1 <%if objRS2("EducationInHospital") then Response.Write "CHECKED"%> >Patient education while in hospital</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPtToReviewDVD" value=1 <%if objRS2("PtToReviewDVD") then Response.Write "CHECKED"%> >Review of DVD and transplant manual</td>
							<td><input type=checkbox name="txtHandoutUWMCMedCosts" value=1 <%if objRS2("HandoutUWMCMedCosts") then Response.Write "CHECKED"%> >Handout UWMC Outpatient Med Costs</td>
						
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPharmPlanProvision" value=1 <%if objRS2("PharmPlanProvision") then Response.Write "CHECKED"%> >Discharge planning and Rx's</td>
							<td><input type=checkbox name="txtTaughtTox" value=1 <%if objRS2("TaughtTox") then Response.Write "CHECKED"%> >S/S tacrolimus/cyclosporine tox; given Rx for pre-tx</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtREMMyfortic" value=1 <%if objRS2("REMMyfortic") then Response.Write "CHECKED"%> >REM and Myfortic</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2">
							<textarea rows=4 cols=60 name=txtSpecIssues ID="Textarea15"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit2">
										<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit3">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit4">
										<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%" ></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Education:</td>
								<td width="18%"><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
                        <tr>
								<td colspan="4" ><font face="Arial Black">Present for Education</font></td>
						</tr>
						<tr>
								<td width="13%" ></td>
								<td ><%if objRS2("PatientEdu") then Response.Write "&#9632"%>Patient</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("PartneratEdu") then Response.Write "&#9632"%>Partner: <%=objRS2("PartnerEdu")%></td>
						</tr>
						 
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient. </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">PMH</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td  colspan="2" ><%=objRS2("PMH")%></td>

						</tr>
					    <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Clinic Issue</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("ClinicalIssue")%></td>
						</tr>
						 <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Insurance</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Insurance")%></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Pharmacy</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Pharmacy")%></td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Allergies</font></p></td>
						</tr>
						
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Allergies")%></td>

						</tr>
						 <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Medications</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Medications")%></td>
						</tr>
						 <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Vitals</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Vitals")%></td>
						</tr>
						 <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Labs</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("Labs")%></td>
						</tr>
						 <tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Assessment/Plan</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("PlanOther")%></td>
						</tr>
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" ><p><font face="Arial Black">Immuno</font></p></td>
						</tr>
						<tr>
							<td></td>
                            <td  colspan="2" ><%=objRS2("ImmunoPlan")%></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Medication compliance and education</font></p></td>
						</tr>
										
						<tr>
							<td></td>
							<td><%if objRS2("WhenCalledIn") then Response.Write "&#9632"%>Bring meds on transplant day</td>
							<td><%if objRS2("EducationInHospital") then Response.Write "&#9632"%>Patient education while in hospital</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PtToReviewDVD") then Response.Write "&#9632"%>Review of DVD and transplant manual</td>
							<td><%if objRS2("HandoutUWMCMedCosts") then Response.Write "&#9632"%>Handout UWMC Outpatient Med Costs</td>
						
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PharmPlanProvision") then Response.Write "&#9632"%>Discharge planning and Rx's</td>
							<td><%if objRS2("TaughtTox") then Response.Write "&#9632"%>S/S tacrolimus/cyclosporine tox; given Rx for pre-tx</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("REMMyfortic") then Response.Write "&#9632"%>REM and Myfortic</td>
							<td></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb"><p><font face="Arial Black">Other Discussion</font></p></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2"><%If len(objRS2("SpecIssues"))>0 then  response.Write objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit5">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If
				
				End if

			End If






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