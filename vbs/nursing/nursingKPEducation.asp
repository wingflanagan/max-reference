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
					Dim PatientTitle
					PatientTitle = ""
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
					objCmd2.CommandText = "qpagePatientKPEducation"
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

                    If objRS2("Gender")="M" then 
                    PatientTitle = "Mr."
                    Elseif objRS2("Gender")="F" then 
                    PatientTitle = "Ms."
                    End If

' *******************************************************************************************************
' * Step1: Display the Education data of a selected KP Recipient from Nursing.asp screen
' *******************************************************************************************************
		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Hosp Discharge Teaching" then
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"DISCHINST^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PIEOUTPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				ENd If
		End If

			If Request.Form("Action") = "Save" or  Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE NursingEducation SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtEducationDate"))=0 Then
						strSQL = strSQL & ", EducationDate = Null"
					Else
						strSQL = strSQL & ", EducationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"
					End If
					strSQL = strSQL & ", NurseID = '" &Cstr(Request.Form("txtNurseID")) & "' "
					strSQL = strSQL & ", EducationTime = '" &Cstr(Request.Form("txtEducationTime")) & "' "
					strSQL = strSQL & ", EducationMinutes = '" &Cstr(Request.Form("txtEducationMinutes")) & "' "
					strSQL = strSQL & ", KorPDiscussed = '" &Cstr(Request.Form("txtKorPDiscussed")) & "' "
                    strSQL = strSQL & ", EducationFormat = '" &Cstr(Request.Form("txtEducationFormat")) & "' "
                    strSQL = strSQL & ", FunctionalStatus = '" &Cstr(Request.Form("txtFunctionalStatus")) & "' "


					If Request.Form("txtNoOneatEdu") = 1 Then
					strSQL = strSQL & ", NoOneatEdu = 1 "
					Else
					strSQL = strSQL & ", NoOneatEdu = 0 "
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

					If Request.Form("txtInterpreteratEdu") = 1 Then
					strSQL = strSQL & ", InterpreteratEdu = 1 "
					Else
					strSQL = strSQL & ", InterpreteratEdu = 0 "
					End If
					strSQL = strSQL & ", InterpreterEdu = '" &Cstr(newstr(Request.Form("txtInterpreterEdu"))) & "' "
                     strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "' "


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


				'Start building the SQL string to update insurance table
				strSQL = "UPDATE max_adm.NursingKPEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & " EduID = "&Request.QueryString("EduID")& " "
					If Request.Form("txtProtocol") = 1 Then
					strSQL = strSQL & ", Protocol = 1 "
					Else
					strSQL = strSQL & ", Protocol = 0 "
					End If
					If Request.Form("txtWUReceived") = 1 Then
					strSQL = strSQL & ", WUReceived = 1 "
					Else
					strSQL = strSQL & ", WUReceived = 0 "
					End If
					If Request.Form("txtAddWURequired") = 1 Then
					strSQL = strSQL & ", AddWURequired = 1 "
					Else
					strSQL = strSQL & ", AddWURequired = 0 "
					End If
					If Request.Form("txtIndTesting") = 1 Then
					strSQL = strSQL & ", IndTesting = 1 "
					Else
					strSQL = strSQL & ", IndTesting = 0 "
					End If
					If Request.Form("txtIndAssist") = 1 Then
					strSQL = strSQL & ", IndAssist = 1 "
					Else
					strSQL = strSQL & ", IndAssist = 0 "
					End If

					If Request.Form("txtResponsibilityWU") = 1 Then
					strSQL = strSQL & ", ResponsibilityWU = 1 "
					Else
					strSQL = strSQL & ", ResponsibilityWU = 0 "
					End If
					If Request.Form("txtResponsibilityListed") = 1 Then
					strSQL = strSQL & ", ResponsibilityListed = 1 "
					Else
					strSQL = strSQL & ", ResponsibilityListed = 0 "
					End If
					If Request.Form("txtFinance") = 1 Then
					strSQL = strSQL & ", Finance = 1 "
					Else
					strSQL = strSQL & ", Finance = 0 "
					End If
					If Request.Form("txtContactForQuestion") = 1 Then
					strSQL = strSQL & ", ContactForQuestion = 1 "
					Else
					strSQL = strSQL & ", ContactForQuestion = 0 "
					End If
					If Request.Form("txtDualListing") = 1 Then
					strSQL = strSQL & ", DualListing = 1 "
					Else
					strSQL = strSQL & ", DualListing = 0 "
					End If
					If Request.Form("txtLivingDonor") = 1 Then
					strSQL = strSQL & ", LivingDonor = 1 "
					Else
					strSQL = strSQL & ", LivingDonor = 0 "
					End If
					
					If Request.Form("txtPurposeEval") = 1 Then
					strSQL = strSQL & ", PurposeEval = 1 "
					Else
					strSQL = strSQL & ",PurposeEval = 0 "
					End If
					
					If Request.Form("txtUseDrugsEtoh") = 1 Then
					strSQL = strSQL & ", UseDrugsEtoh = 1 "
					Else
					strSQL = strSQL & ",UseDrugsEtoh = 0 "
					End If
					
					If Request.Form("txtTalkRandomScreen") = 1 Then
					strSQL = strSQL & ", TalkRandomScreen = 1 "
					Else
					strSQL = strSQL & ",TalkRandomScreen = 0 "
					End If
					
					If Request.Form("txtConsentRandomScreen") = 1 Then
					strSQL = strSQL & ",ConsentRandomScreen  = 1 "
					Else
					strSQL = strSQL & ",ConsentRandomScreen = 0 "
					End If
					
					If Request.Form("txtPossibleSmokingCessation") = 1 Then
					strSQL = strSQL & ",PossibleSmokingCessation  = 1 "
					Else
					strSQL = strSQL & ", PossibleSmokingCessation = 0 "
					End If
					
					If Request.Form("txtResourcesSmokingCessation") = 1 Then
					strSQL = strSQL & ", ResourcesSmokingCessation = 1 "
					Else
					strSQL = strSQL & ", ResourcesSmokingCessation = 0 "
					End If
					
					If Request.Form("txtSelectionCommitteeProcess") = 1 Then
					strSQL = strSQL & ", SelectionCommitteeProcess  = 1 "
					Else
					strSQL = strSQL & ", SelectionCommitteeProcess = 0 "
					End If
					
					If Request.Form("txtUWSelectionCriteria") = 1 Then
					strSQL = strSQL & ", UWSelectionCriteria = 1 "
					Else
					strSQL = strSQL & ", UWSelectionCriteria = 0 "
					End If
					
					If Request.Form("txtPtAcknowledgmt") = 1 Then
					strSQL = strSQL & ", PtAcknowledgmt  = 1 "
					Else
					strSQL = strSQL & ", PtAcknowledgmt = 0 "
					End If
					
					If Request.Form("txtUWBehaviorPolicy") = 1 Then
					strSQL = strSQL & ", UWBehaviorPolicy = 1 "
					Else
					strSQL = strSQL & ", UWBehaviorPolicy = 0 "
					End If
					
					
					If Request.Form("txtMultipleListing") = 1 Then
					strSQL = strSQL & ", MultipleListing = 1 "
					Else
					strSQL = strSQL & ", MultipleListing = 0 "
					End If
					

					If Request.Form("txtDVDMaterial") = 1 Then
					strSQL = strSQL & ", DVDMaterial = 1 "
					Else
					strSQL = strSQL & ", DVDMaterial = 0 "
					End If

					If Request.Form("txtManualMaterial") = 1 Then
					strSQL = strSQL & ", ManualMaterial = 1 "
					Else
					strSQL = strSQL & ", ManualMaterial = 0 "
					End If

					If Request.Form("txtMedRefills") = 1 Then
					strSQL = strSQL & ", MedRefills = 1 "
					Else
					strSQL = strSQL & ", MedRefills = 0 "
					End If

					If Request.Form("txtTxTeamConsult") = 1 Then
					strSQL = strSQL & ", TxTeamConsult = 1 "
					Else
					strSQL = strSQL & ", TxTeamConsult = 0 "
					End If

					If Request.Form("txtPCNephAppoint") = 1 Then
					strSQL = strSQL & ", PCNephAppoint = 1 "
					Else
					strSQL = strSQL & ", PCNephAppoint = 0 "
					End If

					If Request.Form("txtRoutineFU") = 1 Then
					strSQL = strSQL & ", RoutineFU = 1 "
					Else
					strSQL = strSQL & ", RoutineFU = 0 "
					End If

					If Request.Form("txtRecordsToPCNeph") = 1 Then
					strSQL = strSQL & ", RecordsToPCNeph = 1 "
					Else
					strSQL = strSQL & ", RecordsToPCNeph = 0 "
					End If

					
					If Request.Form("txtPregnancy") = 1 Then
					strSQL = strSQL & ", Pregnancy = 1 "
					Else
					strSQL = strSQL & ", Pregnancy = 0 "
					End If
					If Request.Form("txtScreenings") = 1 Then
					strSQL = strSQL & ", Screenings = 1 "
					Else
					strSQL = strSQL & ", Screenings = 0 "
					End If
					If Request.Form("txtMedicare") = 1 Then
					strSQL = strSQL & ", Medicare = 1 "
					Else
					strSQL = strSQL & ", Medicare = 0 "
					End If
					If Request.Form("txtVaccinations") = 1 Then
					strSQL = strSQL & ", Vaccinations = 1 "
					Else
					strSQL = strSQL & ", Vaccinations = 0 "
					End If
					If Request.Form("txtTraveling") = 1 Then
					strSQL = strSQL & ", Traveling = 1 "
					Else
					strSQL = strSQL & ", Traveling = 0 "
					End If
					If Request.Form("txtTravelMeds") = 1 Then
					strSQL = strSQL & ", TravelMeds = 1 "
					Else
					strSQL = strSQL & ", TravelMeds = 0 "
					End If
					If Request.Form("txtDentalCare") = 1 Then
					strSQL = strSQL & ", DentalCare = 1 "
					Else
					strSQL = strSQL & ", DentalCare = 0 "
					End If

					If Request.Form("txtNonCompliantOutcome") = 1 Then
					strSQL = strSQL & ", NonCompliantOutcome = 1 "
					Else
					strSQL = strSQL & ", NonCompliantOutcome = 0 "
					End If
					If Request.Form("txtThankDonorFamily") = 1 Then
					strSQL = strSQL & ", ThankDonorFamily = 1 "
					Else
					strSQL = strSQL & ", ThankDonorFamily = 0 "
					End If
					If Request.Form("txtSkinCare") = 1 Then
					strSQL = strSQL & ", SkinCare = 1 "
					Else
					strSQL = strSQL & ", SkinCare = 0 "
					End If

					If Request.Form("txtClinicLocation") = 1 Then
					strSQL = strSQL & ", ClinicLocation = 1 "
					Else
					strSQL = strSQL & ", ClinicLocation = 0 "
					End If
					If Request.Form("txtFUAppoint") = 1 Then
					strSQL = strSQL & ", FUAppoint = 1 "
					Else
					strSQL = strSQL & ", FUAppoint = 0 "
					End If
					If Request.Form("txtClinicFreq") = 1 Then
					strSQL = strSQL & ", ClinicFreq = 1 "
					Else
					strSQL = strSQL & ", ClinicFreq = 0 "
					End If

					If Request.Form("txtBringtoFUclinic") = 1 Then
					strSQL = strSQL & ", BringtoFUclinic = 1 "
					Else
					strSQL = strSQL & ", BringtoFUclinic = 0 "
					End If
					If Request.Form("txtEmergencyNum") = 1 Then
					strSQL = strSQL & ", EmergencyNum = 1 "
					Else
					strSQL = strSQL & ", EmergencyNum = 0 "
					End If
					If Request.Form("txtCoordContact") = 1 Then
					strSQL = strSQL & ", CoordContact = 1 "
					Else
					strSQL = strSQL & ", CoordContact = 0 "
					End If
					If Request.Form("txtAppointLine") = 1 Then
					strSQL = strSQL & ", AppointLine = 1 "
					Else
					strSQL = strSQL & ", AppointLine = 0 "
					End If
					If Request.Form("txtRefillContact") = 1 Then
					strSQL = strSQL & ", RefillContact = 1 "
					Else
					strSQL = strSQL & ", RefillContact = 0 "
					End If
					If Request.Form("txtNopostDriving") = 1 Then
					strSQL = strSQL & ", NopostDriving = 1 "
					Else
					strSQL = strSQL & ", NopostDriving = 0 "
					End If
					If Request.Form("txtReadmission") = 1 Then
					strSQL = strSQL & ", Readmission = 1 "
					Else
					strSQL = strSQL & ", Readmission = 0 "
					End If
					If Request.Form("txtLifetimeImmuno") = 1 Then
					strSQL = strSQL & ", LifetimeImmuno = 1 "
					Else
					strSQL = strSQL & ", LifetimeImmuno = 0 "
					End If
					
					If Request.Form("txtLocalMedRefill") = 1 Then
					strSQL = strSQL & ", LocalMedRefill = 1 "
					Else
					strSQL = strSQL & ", LocalMedRefill = 0 "
					End If
					
					If Request.Form("txtLabOrdersPacket") = 1 Then
					strSQL = strSQL & ", LabOrdersPacket = 1 "
					Else
					strSQL = strSQL & ", LabOrdersPacket = 0 "
					End If
					
					

					If Request.Form("txtRejection") = 1 Then
					strSQL = strSQL & ", Rejection = 1 "
					Else
					strSQL = strSQL & ", Rejection = 0 "
					End If

					If Request.Form("txtImmunoTiming") = 1 Then
					strSQL = strSQL & ", ImmunoTiming = 1 "
					Else
					strSQL = strSQL & ", ImmunoTiming = 0 "
					End If
					If Request.Form("txtTxViruses") = 1 Then
					strSQL = strSQL & ", TxViruses = 1 "
					Else
					strSQL = strSQL & ", TxViruses = 0 "
					End If
					If Request.Form("txtCoordinateImmuno") = 1 Then
					strSQL = strSQL & ", CoordinateImmuno = 1 "
					Else
					strSQL = strSQL & ", CoordinateImmuno = 0 "
					End If

					If Request.Form("txtImmunoAndLabs") = 1 Then
					strSQL = strSQL & ", ImmunoAndLabs = 1 "
					Else
					strSQL = strSQL & ", ImmunoAndLabs = 0 "
					End If

					If Request.Form("txtImmunoPrograf") = 1 Then
					strSQL = strSQL & ", ImmunoPrograf = 1 "
					Else
					strSQL = strSQL & ", ImmunoPrograf = 0 "
					End If

					If Request.Form("txtImmunoRapamune") = 1 Then
					strSQL = strSQL & ", ImmunoRapamune = 1 "
					Else
					strSQL = strSQL & ", ImmunoRapamune = 0 "
					End If

					If Request.Form("txtImmunoMyfortic") = 1 Then
					strSQL = strSQL & ", ImmunoMyfortic = 1 "
					Else
					strSQL = strSQL & ", ImmunoMyfortic = 0 "
					End If

					If Request.Form("txtImmunoCellcept") = 1 Then
					strSQL = strSQL & ", ImmunoCellcept = 1 "
					Else
					strSQL = strSQL & ", ImmunoCellcept = 0 "
					End If
					If Request.Form("txtImmunoSideEffects") = 1 Then
					strSQL = strSQL & ", ImmunoSideEffects = 1 "
					Else
					strSQL = strSQL & ", ImmunoSideEffects = 0 "
					End If
					
					If Request.Form("txtTeratogenicity") = 1 Then
					strSQL = strSQL & ", Teratogenicity = 1 "
					Else
					strSQL = strSQL & ", Teratogenicity = 0 "
					End If

					If Request.Form("txtTemperature") = 1 Then
					strSQL = strSQL & ", Temperature = 1 "
					Else
					strSQL = strSQL & ", Temperature = 0 "
					End If


					If Request.Form("txtVomiting") = 1 Then
					strSQL = strSQL & ", Vomiting = 1 "
					Else
					strSQL = strSQL & ", Vomiting = 0 "
					End If

					If Request.Form("txtNotKeepingMeds") = 1 Then
					strSQL = strSQL & ", NotKeepingMeds = 1 "
					Else
					strSQL = strSQL & ", NotKeepingMeds = 0 "
					End If

					If Request.Form("txtAcuteAbdPain") = 1 Then
					strSQL = strSQL & ", AcuteAbdPain = 1 "
					Else
					strSQL = strSQL & ", AcuteAbdPain = 0 "
					End If

					If Request.Form("txtConditionChange") = 1 Then
					strSQL = strSQL & ", ConditionChange = 1 "
					Else
					strSQL = strSQL & ", ConditionChange = 0 "
					End If

					If Request.Form("txtUrinationPain") = 1 Then
					strSQL = strSQL & ", UrinationPain = 1 "
					Else
					strSQL = strSQL & ", UrinationPain = 0 "
					End If
					If Request.Form("txtWoundCare") = 1 Then
					strSQL = strSQL & ", WoundCare = 1 "
					Else
					strSQL = strSQL & ", WoundCare = 0 "
					End If

					If Request.Form("txtShortBreath") = 1 Then
					strSQL = strSQL & ", ShortBreath = 1 "
					Else
					strSQL = strSQL & ", ShortBreath = 0 "
					End If

					If Request.Form("txtNeuroComplaints") = 1 Then
					strSQL = strSQL & ", NeuroComplaints = 1 "
					Else
					strSQL = strSQL & ", NeuroComplaints = 0 "
					End If

					If Request.Form("txtNoOTC") = 1 Then
					strSQL = strSQL & ", NoOTC = 1 "
					Else
					strSQL = strSQL & ", NoOTC = 0 "
					End If

					If Request.Form("txtTylenol") = 1 Then
					strSQL = strSQL & ", Tylenol = 1 "
					Else
					strSQL = strSQL & ", Tylenol = 0 "
					End If

					If Request.Form("txtNoNonSteroids") = 1 Then
					strSQL = strSQL & ", NoNonSteroids = 1 "
					Else
					strSQL = strSQL & ", NoNonSteroids = 0 "
					End If
					If Request.Form("txtNutritionPlan") = 1 Then
					strSQL = strSQL & ", NutritionPlan = 1 "
					Else
					strSQL = strSQL & ", NutritionPlan = 0 "
					End If
					If Request.Form("txtInsulin") = 1 Then
					strSQL = strSQL & ", Insulin = 1 "
					Else
					strSQL = strSQL & ", Insulin = 0 "
					End If

					If Request.Form("txtHandWash") = 1 Then
					strSQL = strSQL & ", HandWash = 1 "
					Else
					strSQL = strSQL & ", HandWash = 0 "
					End If

					If Request.Form("txtBPandTemp") = 1 Then
					strSQL = strSQL & ", BPandTemp = 1 "
					Else
					strSQL = strSQL & ", BPandTemp = 0 "
					End If
					If Request.Form("txtShowerWound") = 1 Then
					strSQL = strSQL & ", ShowerWound = 1 "
					Else
					strSQL = strSQL & ", ShowerWound = 0 "
					End If

					If Request.Form("txtExercise") = 1 Then
					strSQL = strSQL & ", Exercise = 1 "
					Else
					strSQL = strSQL & ", Exercise = 0 "
					End If

					If Request.Form("txtSexActivity") = 1 Then
					strSQL = strSQL & ", SexActivity = 1 "
					Else
					strSQL = strSQL & ", SexActivity = 0 "
					End If
					If Request.Form("txtFoodstoAvoid") = 1 Then
					strSQL = strSQL & ", FoodstoAvoid = 1 "
					Else
					strSQL = strSQL & ", FoodstoAvoid = 0 "
					End If
					If Request.Form("txtCoordOfCare") = 1 Then
					strSQL = strSQL & ", CoordOfCare = 1 "
					Else
					strSQL = strSQL & ", CoordOfCare = 0 "
					End If

					If Request.Form("txtSignsRejection") = 1 Then
					strSQL = strSQL & ", SignsRejection = 1 "
					Else
					strSQL = strSQL & ", SignsRejection = 0 "
					End If
					If Request.Form("txtInfPrevention") = 1 Then
					strSQL = strSQL & ", InfPrevention = 1 "
					Else
					strSQL = strSQL & ", InfPrevention = 0 "
					End If
					If Request.Form("txtPIssues") = 1 Then
					strSQL = strSQL & ", PIssues = 1 "
					Else
					strSQL = strSQL & ", PIssues = 0 "
					End If
					If Request.Form("txtHydration") = 1 Then
					strSQL = strSQL & ", Hydration = 1 "
					Else
					strSQL = strSQL & ", Hydration = 0 "
					End If
					If Request.Form("txtGardening") = 1 Then
					strSQL = strSQL & ", Gardening = 1 "
					Else
					strSQL = strSQL & ", Gardening = 0 "
					End If
					If Request.Form("txtUTI") = 1 Then
					strSQL = strSQL & ", UTI = 1 "
					Else
					strSQL = strSQL & ", UTI = 0 "
					End If
					If Request.Form("txtStent") = 1 Then
					strSQL = strSQL & ", Stent = 1 "
					Else
					strSQL = strSQL & ", Stent = 0 "
					End If
					If Request.Form("txtWhenCall911") = 1 Then
					strSQL = strSQL & ", WhenCall911 = 1 "
					Else
					strSQL = strSQL & ", WhenCall911 = 0 "
					End If
                    
                    If Request.Form("txtImmunoRegime") = 1 Then
					strSQL = strSQL & ", ImmunoRegime = 1 "
					Else
					strSQL = strSQL & ", ImmunoRegime = 0 "
					End If
					
					If Request.Form("txtLabResults") = 1 Then
					strSQL = strSQL & ", LabResults = 1 "
					Else
					strSQL = strSQL & ", LabResults = 0 "
					End If
					 If Request.Form("txtOngoingCom") = 1 Then
					strSQL = strSQL & ", OngoingCom = 1 "
					Else
					strSQL = strSQL & ", OngoingCom = 0 "
					End If
					
					If Request.Form("txtNextVisit") = 1 Then
					strSQL = strSQL & ", NextVisit = 1 "
					Else
					strSQL = strSQL & ", NextVisit = 0 "
					End If
					
					If Request.Form("txtMedCoverage") = 1 Then
					strSQL = strSQL & ", MedCoverage = 1 "
					Else
					strSQL = strSQL & ", MedCoverage = 0 "
					End If
					
					If Request.Form("txtTransitionLetter") = 1 Then
					strSQL = strSQL & ", TransitionLetter = 1 "
					Else
					strSQL = strSQL & ", TransitionLetter = 0 "
					End If


					strSQL = strSQL & ", BarriersLearning = '"& Cstr(newstr(Request.Form("txtBarriersLearning"))) & "'"
					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					strSQL = strSQL & ", SpecGenHealth = '"& Cstr(newstr(Request.Form("txtSpecGenHealth"))) & "'"
					strSQL = strSQL & ", BarriersTx = '"& Cstr(newstr(Request.Form("txtBarriersTx"))) & "'"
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

						<form action="nursingKPEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

					<%
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pre-tx Workup Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Kidney Transplant Work-Up Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing "&objRS2("KorPDiscussed")&" transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."

																											
							If objRS2("Protocol") then note = note & "<br><br>I discussed the transplant work-up process within the guidelines set forth by the University of Washington's "&objRS2("KorPDiscussed")&" Transplant Program."

							If objRS2("ContactForQuestion")  then note = note & "<br><br>I discussed telephone contacts including Transplant Coordinator office telephone numbers, fax numbers. "
							
							note = note & "<br><br>The Transplant Evaluation process was discussed in detail. "
							If objRS2("PurposeEval") then note = note & "The discussion included the purpose of the evaluation. "
							If objRS2("IndTesting") then note = note & "What medical tests could be expected at the UWMC including blood draw for the following serologic testing: HIV, Hepatitis A, B, C, Syphillis, and TB. "
							If objRS2("IndAssist") then note = note & "What testing would need to be completed through their primary care physician's office."

							If objRS2("ResponsibilityListed") then note = note & "<br><br>I discussed what patients could anticipate as we evaluate their transplant candidacy. "
							If objRS2("ResponsibilityWU") then note = note & "I also discussed that additional testing may be required at UWMC which would entail additional visits to Seattle."

                            If objRS2("LivingDonor") then note = note & "<br><br>I emphasized and discussed the benefits from a living donor."

							If objRS2("UseDrugsEtoh") then note = note & "<br><br>I discussed the University of Washington's policy of no tolerance use of illicit drugs and alcohol. "
							If objRS2("TalkRandomScreen") then note = note & "Random screening for nicotine and cotinine was discussed; "
							If objRS2("ConsentRandomScreen") then note = note & "the patient consented to random screening today at this initial visit. "
							
							If objRS2("PossibleSmokingCessation") then note = note & "<br><br>I discussed the importance of smoking cessation and stated that some patients will be required to stop smoking based upon their medical evaluation. "
							If objRS2("ResourcesSmokingCessation") then note = note & "Resources for smoking cessation were offered."

							If objRS2("SelectionCommitteeProcess") then note = note & "<br><br>I discussed what happens when all testing is completed including the selection committee review process for all transplant candidates. "

							If objRS2("UWSelectionCriteria")  then note = note & "A copy of the UWMC Selection Criteria for "&objRS2("KorPDiscussed")&" Transplantation was reviewed."

							If objRS2("PtAcknowledgmt") then note = note & "<br><br>I discussed the 'The Patient Acknowledgement for "&objRS2("KorPDiscussed")&" Transplant' with the patient. The discussion included purpose, process, testing, risks and benefits of  "&objRS2("KorPDiscussed")&" transplant. "

							If objRS2("MultipleListing") then note = note & "<br><br>I discussed the UNOS Multiple Listing and Waiting Time Transfer with the patient. "
							
							If objRS2("UWBehaviorPolicy") then note = note & "<br><br>I discussed the University of Washington Medical Center Behavior Policy. "
							
							
							If objRS2("DVDMaterial")  then note = note & "<p>The patient watched the Kidney and Pancreas Transplant Education Class DVD."
							If objRS2("ManualMaterial")  then note = note & "<p>The patient read the Guide to Your Kidney Transplant manual."

							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>We discussed "&objRS2("SpecIssues")&"."
							If Len(objRS2("BarriersTx"))>0 then note = note & "<p>We discussed "&objRS2("BarriersTx")&"."
							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")

							TextComp=""


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If


                        If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pre-op Living Donor Tx Note" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: "&objRS2("KorPDiscussed")&" Transplant Outpatient Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing the Pre-op teaching for Living Kidney transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."

							If objRS2("FoodstoAvoid") then note = note & "<p>I discussed the pre-op preparation required such as dietary modification (clear liquid and fasting), skin prep/shower, removal of dentures or jewelry, care of valuables, family waiting area, and insertion of intravenous access."

							If objRS2("TxTeamConsult") then note = note & "<p>I discussed information regarding post-anesthesia care unit, frequent post-operative monitoring of vital signs, drains, intravenous fluids, lab work and transfer to transplant floor(7SA)."

							If objRS2("AcuteAbdPain")  then note = note & "<p>I discussed pain rating scales which will be used during postoperative period and pain management."

							If objRS2("Exercise") then note = note & "<p>I discussed importance of early mobilization to help protect against clot formation, decrease the risk of respiratory complications, reduce the risk of pressure injury formation, and promote return of bowel peristalsis."

							If objRS2("WoundCare") then note = note & "<p>I discussed importance of deep breathing and coughing exercises postoperatively and use of compression devices (SCDs and TED stockings). I also discussed diet, incision care, and dressing changes."

							If objRS2("FUAppoint") then note = note & "<p>I discussed average length of stay, and outpatient post-op visit including frequency of clinic visits with labs and what to bring to appointments."
							
							If objRS2("ImmunoSideEffects") then note = note & "<p>I discussed impact of immunosuppression and symptoms/clinical concerns that require immediate reporting to post nurse coordinator or care line."
							
							If objRS2("ManualMaterial") then note = note & "<p>Written pre-op information and a bottle of Chlorhexidine solution/wipes provided to patient."
							
							
							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>"&objRS2("SpecIssues")&"."

							TextComp=""


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If


						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Outpatient Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: "&objRS2("KorPDiscussed")&" Transplant Outpatient Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing "&objRS2("KorPDiscussed")&" transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."

							If objRS2("NonCompliantOutcome") then note = note & "<p>We discussed the meaning of non-compliance. Non-compliance may result in rejection, graft failure, poor health and possibly resuming dialysis."

							If objRS2("ThankDonorFamily") then note = note & "<p>We discussed how to write a 'thank you' letter to the donor family."

							If Len(objRS2("SpecGenHealth"))>0 then note = note & "<p>"&objRS2("SpecGenHealth")

							If objRS2("SkinCare") then note = note & "<p><b>Protect Your Skin</b><br>Being on immunosuppressant medicines puts you at a higher risk for skin cancers. Whenever you go outside:<br>- Use sunscreen with an SPF 30 or higher. Reapply it every 2 hours.<br>- use lip balm or chapstick with SPF.<br>- Wear protective clothing such as a hat and long sleeves.<br>- See a dermatologist (skin doctor) at least once a year.<br>If you do not have a dermatologist, ask your nephrologist for a referral. It is very important for you to see a skin doctor regularly.<br>If you see a patch of skin that looks unusual or causes you concern, see a dermatologist right away."

							If objRS2("Pregnancy") then note = note & "<p><b>Avoid Unplanned Pregnancies</b><br>Having a baby after a kidney transplant can cause health risks for both you and your unborn child. Some transplant medicines can cause birth defects. These medicines need to be changed before pregnancy. If you:<br>- Want to get pregnant or are thinking about it, talk with your nephrologist (kidney doctor) before you try to get pregnant.<br>- Are sexually active, you must use 2 forms of birth control.<br>- Become pregnant OR think that you may be pregnant, call your nephrologist right away."

							If objRS2("Screenings") then note = note & "<p><b>See ALL Your Doctors As Advised</b><br>- Be sure you have a primary care provider (PCP). Keep seeing your PCP for all routine care and screenings or exam that are advised for someone your age.<br>- Follow the advice of all of your specialty doctors about regular visits.<br>- Keep having cancer screenings such as a colonoscopy, pap smear, and mammogram. Taking immunosuppressant medicines puts you at higher risk for some cancers."
							
							If objRS2("Vaccinations") then note = note & "<p><b>Vaccinations</b><br>There are 2 types of vaccinations: dead vaccines and live vaccines. After kidney transplant, you can have most dead vaccines. But, do NOT have live vaccines. To make sure you are safe, we advise you to ask the Transplant Program about any new vaccinations you want to have.<br>Keep getting:<br>- Flu shot every year. We advise you wait until 3 months after your transplant before you get a flu shot.<br>- Pneumonia vaccine every 10 years.<br>- Tetanus vaccine every 10 years."

							If objRS2("Traveling") then note = note & "<p><b>Traveling</b><br>If you plan to travel outside the United States or Canada, we advise you to wait until 1 year after your transplant. We also suggest that you go to a Travel Clinic before you travel. Travel Clinics will be able to tell you what safety precautions you need to take when traveling.<br>If you want an appointment with our UWMC Travel Clinic, please talk with your transplant coordinator."

							If objRS2("TravelMeds") then note = note & "<p><b>Travel Medicines</b><br>When traveling:<br>- Always bring more medicines than the days that you are gone.<br>- Always carry your medicines on your person and in the original pill bottles with the phone number of your doctors and your pharmacy<br>- Never put your medicines in your checked luggage. "

							If objRS2("DentalCare") then note = note & "<p><b>Dentist Visits</b><br>- Keep seeing the dentist 2 times a year.<br>- Wait until 4 months after your transplant before you visit the dentist.<br>- You may or may not need antibiotics for dental cleanings. <br>- Before your first visit, tell your dentist you have had a transplant.<br>- Give your dentist a list of all your medicines.<br>- If you need urgent dental care within the first 4 months after transplant, call your transplant team. You will need antibiotics before you see the dentist. "
                            
                            If objRS2("Medicare") then note = note & "<p><b>If You Have Medicare</b><br>If you are under age 65 and you have Medicare for your primary insurance, be aware that it stops coverage 3 years after transplant. You must prepare for this.<br>You will need to find new insurance before your 3-year transplant anniversary, unless you are permanently disabled or over age 65 by that time.<br>Please talk with your Transplant Social Worker if you have more questions about Medicare benefits. UWMV Kidney Transplant social workers are:<br>- Jeff Harder: 206-598-4676<br>- Bethany Zornes: 206-597-3791"

							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>"&objRS2("SpecIssues")&"."

							TextComp=""


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If

						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Post-tx Checkout Education" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Post-Kidney Transplant Clinic Checkout Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") then PeopleAtEdu = PeopleAtEdu&" and Interpreter, "&objRS2("InterpreterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing "&objRS2("KorPDiscussed")&" transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."

							TextComp = ""
							If objRS2("MedRefills") then TextComp = " that medication refills are through PC nephrologist"
							If objRS2("TxTeamConsult") then TextComp = TextComp&", that the transplant team is a consult"
							If objRS2("PCNephAppoint") then TextComp = TextComp&", the appointment for PC nephrologist"
							If objRS2("RoutineFU") then TextComp = TextComp&", awareness and understanding of routine and follow-up in transplant clinic"
							If objRS2("RecordsToPCNeph") then TextComp = TextComp&", that records will be forwarded to PC nephrologist"

							note = note & "<p>We discussed"& TextComp&"."
							
							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>"&objRS2("SpecIssues")&"."

							TextComp=""


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If

						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Hosp Discharge Teaching" then

							'File name and path we are creating/writing to
							patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							note = note & "<br>Nurse Education Note: Hospital Discharge Teaching"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>To insure a safe discharge and good outcome, I spent "&objRS2("EducationMinutes")&" minutes on "&objRS2("EducationDate")&"  with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" discussing the inpatient Transplant Discharge Instructions. "
							If objRS2("ClinicLocation") then note = note & "<br><br>I discussed the location of Transplant Clinic in the Medical-Specialty Center and the timing of the 1st clinic appointment. "
							If objRS2("FUAppoint") then note = note & "How to make follow-up appointments was reviewed."

							If objRS2("CoordContact") and objRS2("AppointLine") then note = note & "<br><br>I discussed telephone contacts including Transplant Coordinator office telephone numbers. "
							If objRS2("EmergencyNum") and objRS2("Readmission") then note = note & "We reviewed what are the appropriate uses of the Transplant Coordinator on call line, who to contact in case of an emergency, renal transplant fellow on call through the paging operator, readmissions and the use of the emergency room. "
							if objRS2("ClinicFreq") then note = note & "<br><br>I discussed the potential frequency of clinic appointments and laboratory testing. We discussed when and where their first clinic appointment will occur. "
							If objRS2("BringtoFUclinic") then note = note & "We reviewed what they are required to bring with them each time he/she comes to the clinic including the medication list, medications including insulin and syringes, medication box, vital signs records and breakfast snacks."

							If objRS2("RefillContact") then note = note & "<br><br>I discussed the process of how to obtain refill of pain medications if necessary."
							If objRS2("NopostDriving") then note = note & "The patient was informed that there is no driving for 4-6 weeks secondary to narcotic use and safety post transplant."

							If objRS2("TxViruses") then note = note & "<br><br>I discussed possible viral infections seen in transplant kidney/kidney pancreas patients. Screeing will be done frequently to monitor reactivation or active infection of these viruses. "

							If objRS2("LifetimeImmuno") then note = note & "<br><br>I discussed life-time immunosuppression and what it does to the body's immune system. "
							If objRS2("Rejection") then note = note & "The discussion included rejection and graft dysfunction as a result of inadequate or sub-optimal immunosuppression levels. "

							If objRS2("ImmunoTiming") then note = note & "<br><br>I discussed the need for accurate timing of taking their immunosuppression/drugs daily, "
							If objRS2("CoordinateImmuno") then note = note & "how to coordinate with lab draws and clinic visits."

							if objRS2("ImmunoSideEffects") then note = note & "<br><br>I discussed the potential side effects of the prescribed immunosuppressant agents currently being used which may include (but are not limited to) headaches, night sweats, tremors, seizures, hypertension, hyperglycemia, renal insufficiency, hair loss or growth, nausea, vomiting, diarrhea, pancytopenia, and increased risk of infection and malignancies. I discussed the avoidance of herbal supplements and OTC drugs except Tylenol up to 3 grams per day, no use of non-steroidal anti-inflammatory medications."

                            if objRS2("Teratogenicity") then note = note & "<br><br>I discussed the potential teratogenicity and miscarriage due to mycophenolate to an unborn baby if taken during pregnancy or if pregnancy occurs within 6 weeks of stopping.  I discussed that unless abstinence from sexual activity with a man is chosen, it is recommended that acceptable forms of birth control be used.   I discussed the importance of discussing with her doctor should she be thinking about having a baby during treatment with mycophenolate.  I discussed that she should inform her doctor right away if she becomes pregnant while on mycophenolate.  I have asked the patient (and her parent or guardian) if she has any questions regarding her treatment and have answered those questions to the best of my ability."


							if objRS2("Temperature") then note = note & "<br><br>I discussed patient warning signs to be aware of in order to update their coordinator or On-Call staff about including temperatures greater than 101, "
							If objRS2("NotKeepingMeds") then note = note & "inability to keep their medications down, "
							If objRS2("WoundCare") then note = note & "wound care, "
							If objRS2("UrinationPain") then note = note & "inability to void, painful urination or decreased urination, "
							If objRS2("ShortBreath") then note = note & "shortness of breath, "
							If objRS2("Vomiting") then note = note & "vomiting or diarrhea greater than 24 hours, "
							If objRS2("AcuteAbdPain") then note = note & "acute abdominal pain or pain over organ graft, "
							If objRS2("ConditionChange") then note = note & "sudden changes in condition, "
							If objRS2("NeuroComplaints") then note = note & "neurological complaints of new onset of worsening severity, "
							If objRS2("WhenCall911") then note = note & "and when to call 911. "

							if objRS2("NutritionPlan") then note = note & "<br><br>I discussed following the recommendations made by the inpatient/outpatient nutritionists evaluation and plan. "

							if objRS2("SignsRejection") then note = note & "<br><br>I also discussed signs and symptoms of kidney rejection- fever, decreased urine output, sudden weight gain, bloody urine, proteinuria, flu-like symptoms, hypertension, pain and/or swelling over kidney graft site, and increased creatinine. I provided patient with written list of rejection signs. We discussed to call medical team if these signs occur. I provided the patient with a written list of rejection signs. "
							if objRS2("SignsRejection") and ( objRS2("KorPDiscussed")="Pancreas" or objRS2("KorPDiscussed")="Kidney and Pancreas" ) then note = note & "<br><br>I discussed signs and symptoms of pancreas rejection- fever, flu-like symptoms, pain and/or swelling over pancreas graft site, and elevated blood sugars. I provided patient with written list of rejection signs. We discussed to call medical team if these signs occur. I provided the patient with a written list of rejection signs. "


							if objRS2("NoOTC") and objRS2("Tylenol") then note = note & "<br><br>I discussed the avoidance of herbal supplements and OTC drugs except Tylenol up to 2 grams per day, "
							If objRS2("NoNonSteroids") then note = note & "no use of non-steroidals. "
							If objRS2("Insulin") then note = note & "We reviewed the use of insulin, timing of testing and dosing. "


							if objRS2("HandWash") then note = note & "<br><br>I discussed the coordination of the activities of daily living, importance of hand washing and to avoid sick/contagious persons, "
							If objRS2("InfPrevention") then note = note & "the increased risk of infection the first three months post transplant and or during times of rejection treatment. "
							If objRS2("ShowerWound") then note = note & "The discussion also included daily bathing and incision care, "
							If objRS2("BPandTemp") then note = note & "taking twice daily blood pressures, heart rate and temperatures. "
							if objRS2("PIssues") and ( objRS2("KorPDiscussed")="Pancreas" or objRS2("KorPDiscussed")="Kidney and Pancreas" )   then note = note & "<br>I discussed possible orthostatic hypotension post pancreas transplant and that it is pertinent for the patient to maintain adequate blood pressures. Call your medical team if you cannot maintain adequate blood pressures, medications may need to be prescribed. Try salty broth to help increase blood pressure. Sometimes low blood pressures with or without orthostatic hypotension can risk a clot to the pancreas artery. If sudden abdominal pain at pancreas site, call medical team immediately. "
							If objRS2("Hydration") then note = note & "<br>We discussed the importance of hydration post transplant and that dehydration stress the kidney. At least 2 liters of fluid daily at a minimum. Notified patient that caffeinated beverages in excess can cause dehydration, so suggested moderation of caffeine beverages and to drink extra water to prevent dehydration. "
							If objRS2("UTI") then note = note & "<br>We discussed with the patient that you may urinate more often and in larger amounts, especially at night. At first you may have to empty your bladder very frequently especially if you produced very little urine before transplant, as your bladder capacity is small. Within weeks, your bladder will enlarge and you will not have to urinate as often. For now, you should attempt to urinate at least every three to four hours. Frequent bladder emptying and staying hydration helps as well to prevent UTIs. "

							If objRS2("SexActivity") then note = note & "<br>We discussed sexual activity "
							If objRS2("Pregnancy") then note = note &"and pregnancy. "
							If objRS2("FoodstoAvoid") then note = note &"Food and activities to avoid were also reviewed. "
							If objRS2("Gardening") then note = note &"<br>We discussed risks for infection while gardening/yard work due to bacteria and fungus in soil. Patient needs to not garden for six months post transplant or after recent rejection treatment. Patient should be authorized by MD prior to yard work. Wear mask and leather gloves while doing such activities. "

							if objRS2("Exercise") then note = note & "<br><br>I discussed no lifting over 10 lbs. for the 6 weeks then nothing over 15 lbs. for the next 6 weeks. Start activities slowly and do not want to lie in bed all day. Begin by walking around the house frequently throughout out the day and gradually walk a little farther each day. Walking is the best form of activity immediately post transplant. Walking helps to prevent blood clots, pneumonia and constipation. No swimming until incision healed. "

							if objRS2("Stent") then note = note & "<br><br>I discussed that the surgery required a ureteral stent. This will be taken out in 4-6 weeks post transplant as an outpatient procedure. Antibiotics are required for stent removal."

							if objRS2("CoordOfCare") then note = note & "<br><br>I discussed with the patient and caregiver the potentiality of the discharge process and home care process becoming overwhelming. The Coordinator encouraged the patient and family to call the coordinator, social worker, emergency line or discuss with the physician at time of the visit."

							if objRS2("ManualMaterial") then note = note & "<br><br>The patient has the Transplant Manual and was given hospital discharge packet to read. "

							If Len(objRS2("SpecIssues"))>0 then note = note & "<p>"&objRS2("SpecIssues")&"."

							note = note & "<br><br>The patient and caregivers verbalized understanding of their medication regime, laboratory and clinic schedules, potential complications to be aware of and how to reach staff in case of emergency. The patient and caregivers stated that they felt safe to be discharged at this time. The patient verbalized that all questions had been answered to their satisfaction."
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="LTFU Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							note = note & "<br>Nurse Education Note: Kidney/Pancreas Transplant Long Term Followup Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							if Request.Form("Action") = "Save and Authenticate" then
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
                            End If

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today "&FormatDateTime(objRS2("EducationDate"),1)&", I spent "&objRS2("EducationMinutes")&" minutes with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu
							If objRS2("EducationFormat")="in person" then 
							    note = note & " meeting in person during clinic visit."
						    End If
													    
							If objRS2("EducationFormat")="by telephone" then 
							    note = note & " talking on the phone. "
							    
					    	End If
							
                            If Len(objRS2("BarriersLearning"))>0 then note = note & "<p>Barriers to learning: "&objRS2("BarriersLearning")&"."

                                                        
							                                                                               
                            If objRS2("ImmunoRegime") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&"'s current immune-suppression regime was confirmed with Orca's Pharmacy Reconciliation records. "
                            If objRS2("MedCoverage") then note = note & "I confirmed with the patient there are not any financial issues related to obtaining the immuno-suppressive medications."
                            
                            If objRS2("LabResults") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&" was given the opportunity to review the laboratory results and then provided a hard copy of the lab values."
                                                        
                          
                            
                            If objRS2("OngoingCom") then note = note & "<p>I reviewed the importance of ongoing communication with the Transplant Team.  I confirmed the patient's understanding of transplant nurse coordinator contact information, and key telephone contacts for both urgent and routine calls."
                            
                            If objRS2("EducationFormat")="in person" then 
                            If objRS2("TransitionLetter") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&" was given the transitionning letter outlining the information and role of the new nurse coordinator."
                            End If
                            If objRS2("EducationFormat")="by telephone" then 
                            If objRS2("TransitionLetter") then note = note & "<p>The transitionning letter outlining the information and role of the new nurse coordinator was mailed to "&PatientTitle&" "&objRS2("LastName")&"."
                            End If
                                                       
                            If objRS2("LifetimeImmuno") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&" was provided with new immunosuppressant medication refills."
                            
                            If objRS2("LabOrdersPacket") then note = note & "<p>I discussed with "&PatientTitle&" "&objRS2("LastName")&" to anticipate receiving a packet of lab orders to be done at a local lab. Current transplant labs will streamline the appointment and allow the Transplant Nephrologist to provide a complete comprehensive care."
                            
                            
                            If objRS2("LocalMedRefill") then note = note & "<p>I suggested "&PatientTitle&" "&objRS2("LastName")&" to continue to contact the Primary (or Local) Nephrologist for medication refills."
                            
                            If objRS2("NextVisit") then note = note & "<p>The need for ongoing annual followup at the UWMC was discussed with the patient."
                               
							
																					
							If Len(objRS2("SpecIssues"))>0  then note = note & "<p>We discussed "&objRS2("SpecIssues")&"."
							
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If

					%>
				<input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
				<%Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="nursingKPEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name=txtEduUpdates value=<%=objRS2("EduUpdates")%> >

							</td>
							<td>Gender: <font color="Red"><%=objRS2("Gender")%></font></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td><p>Type: <font color="Red"><%=objRS2("EducationType")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">


				<%If objRS2("EducationType")="Pre-tx Workup Education" then%>
				<%If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%>></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%>>Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox1">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text1"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>">
								minutes spent with patient discussing <Select name=txtKorPDiscussed ID="Select4">
											<Option <% If objRS2("KorPDiscussed")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS2("KorPDiscussed")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS2("KorPDiscussed")="Kidney and Pancreas" Then Response.Write "Selected"%>>Kidney and Pancreas
											</Select> transplant.</td>

						</tr>

						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>

							<td colspan="2"><input type=checkbox name="txtProtocol" value=1 <%if objRS2("Protocol")  then Response.Write "CHECKED"%> >Work-up process within the UW guidelines</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtContactForQuestion" value=1 <%if objRS2("ContactForQuestion") then Response.Write "CHECKED"%>>Tx coordinator phone and fax</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation Process:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPurposeEval" value=1 <%if objRS2("PurposeEval")  then Response.Write "CHECKED"%> >Purpose of the evaluation</td>
						<td><input type=checkbox name="txtIndTesting" value=1 <%if objRS2("IndTesting") then Response.Write "CHECKED"%> >Testing/Blood drawn at UW</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtIndAssist" value=1 <%if objRS2("IndAssist") then Response.Write "CHECKED"%> >Testing at primary care physician</td>
							<td><input type=checkbox name="txtResponsibilityListed" value=1 <%if objRS2("ResponsibilityListed")  then Response.Write "CHECKED"%> >Anticipations of transplant candidacy</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtResponsibilityWU" value=1 <%if objRS2("ResponsibilityWU")  then Response.Write "CHECKED"%> >Additional testing and visits required</td>
							<td><input type=checkbox name="txtLivingDonor" value=1 <%if objRS2("LivingDonor") then Response.Write "CHECKED"%> >Living donors</td>
						</tr>
					    <tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW's Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><input type=checkbox name="txtUseDrugsEtoh" value=1 <%if objRS2("UseDrugsEtoh") then Response.Write "CHECKED"%> >No tolerance use of drugs and alcohol</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTalkRandomScreen" value=1 <%if objRS2("TalkRandomScreen") then Response.Write "CHECKED"%> >Discussed random screenings</td>
						<td><input type=checkbox name="txtConsentRandomScreen" value=1 <%if objRS2("ConsentRandomScreen") then Response.Write "CHECKED"%> >Consent to random screening at this visit</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPossibleSmokingCessation" value=1 <%if objRS2("PossibleSmokingCessation")  then Response.Write "CHECKED"%> >Possible smoking cessation</td>
						<td><input type=checkbox name="txtResourcesSmokingCessation" value=1 <%if objRS2("ResourcesSmokingCessation") then Response.Write "CHECKED"%> >Resources for smoking cessation</td>
							</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSelectionCommitteeProcess" value=1 <%if objRS2("SelectionCommitteeProcess") then Response.Write "CHECKED"%> >Selection committee review process</td>
						<td><input type=checkbox name="txtUWSelectionCriteria" value=1 <%if objRS2("UWSelectionCriteria")  then Response.Write "CHECKED"%> >UWMC Selection Criteria for Kidney Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPtAcknowledgmt" value=1 <%if objRS2("PtAcknowledgmt") then Response.Write "CHECKED"%> ID="Checkbox108">"Patient Acknowledgement for Kidney Tx" given</td>
						    <td><input type=checkbox name="txtUWBehaviorPolicy" value=1 <%if objRS2("UWBehaviorPolicy")  then Response.Write "CHECKED"%> >"UWMC Behavior Policy" given</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMultipleListing" value=1 <%if objRS2("MultipleListing")  then Response.Write "CHECKED"%> >"Multiple Listing Policy" given</td>
						    <td></td>
						</tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center" ><p><font face="Arial Black">Education Material</font></p></td>
                        </tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtDVDMaterial" value=1 <%if objRS2("DVDMaterial") then Response.Write "CHECKED"%> ID="Checkbox2">KP Transplant Education Class DVD watched</td>
							<td><input type=checkbox name="txtManualMaterial" value=1 <%if objRS2("ManualMaterial") then Response.Write "CHECKED"%> ID="Checkbox3">Guide to Your Kidney Transplant manual read</td>
						</tr>

					</table>

					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><textarea rows=2 cols=50 name=txtSpecIssues><%=objRS2("SpecIssues")%></textarea></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Barriers to transplant:</td>
							<td  ><textarea rows=2 cols=50 name=txtBarriersTx ><%=objRS2("BarriersTx")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Comments:</td>
							<td  ><textarea rows=2 cols=50 name=txtComments ><%=objRS2("Comments")%></textarea></td>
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

				<%ElseIf CDate(objRS2("EduAuthenticatedDate"))<"5/15/2014" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing <%=objRS2("KorPDiscussed")%> transplant.</td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>
							<td><%if objRS2("Protocol") then Response.Write "&#9632"%>Protocol for work up and listing</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WUReceived") then Response.Write "&#9632"%>Work up received</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AddWURequired") then Response.Write "&#9632"%>Additional work up required</td>
								</tr>
						<tr>
							<td></td>
							<td><%if objRS2("IndTesting") then Response.Write "&#9632"%>Individualized testing</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("IndAssist") then Response.Write "&#9632"%>Individualized assistance</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ResponsibilityWU") then Response.Write "&#9632"%>Responsibilities during the work up</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ResponsibilityListed") then Response.Write "&#9632"%>Responsibilities while listed</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Finance") then Response.Write "&#9632"%>Financial implications</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ContactForQuestion") then Response.Write "&#9632"%>Who to contact with questions</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DualListing") then Response.Write "&#9632"%>Dual listing</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LivingDonor") then Response.Write "&#9632"%>Living donors</td>
						</tr>

					</table>

					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Education Material</font></p></td>

							<td><%if objRS2("DVDMaterial") then Response.Write "&#9632"%>KP Transplant Education Class DVD watched</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ManualMaterial") then Response.Write "&#9632"%>Guide to Your Kidney Transplant manual read</td>
							</tr>

					</table>
				<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Barriers to transplant:</td>
							<td  ><%=objRS2("BarriersTx")%></td>
						</tr>
						<tr></tr>
                   <tr>
							<td  bgcolor="#dbdbdb">Comments:</td>
							<td  ><%=objRS2("Comments")%></td>
						</tr>

					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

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

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
					
				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing <%=objRS2("KorPDiscussed")%> transplant.</td>
						</tr>
						</table>
					<hr>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>
							<td colspan="2"><%if objRS2("Protocol")  then Response.Write "&#9632"%>Work-up process within the UW guidelines</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("ContactForQuestion") then Response.Write "&#9632"%>Tx coordinator phone and fax</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation Process:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PurposeEval")  then Response.Write "&#9632"%>Purpose of the evaluation</td>
						<td><%if objRS2("IndTesting") then Response.Write "&#9632"%>Testing/Blood drawn at UW</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("IndAssist") then Response.Write "&#9632"%>Testing at primary care physician</td>
							<td><%if objRS2("ResponsibilityListed")  then Response.Write "&#9632"%>Anticipations of transplant candidacy</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ResponsibilityWU")  then Response.Write "&#9632"%>Additional testing and visits required</td>
							<td><%if objRS2("LivingDonor") then Response.Write "&#9632"%>Living donors</td>
						</tr>
					    <tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW's Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><%if objRS2("UseDrugsEtoh") then Response.Write "&#9632"%>No tolerance use of drugs and alcohol</td>
						    
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TalkRandomScreen") then Response.Write "&#9632"%>Discussed random screenings</td>
						<td><%if objRS2("ConsentRandomScreen") then Response.Write "&#9632"%>Consent to random screening at this visit</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("PossibleSmokingCessation")  then Response.Write "&#9632"%>Possible smoking cessation</td>
						<td><%if objRS2("ResourcesSmokingCessation") then Response.Write "&#9632"%>Resources for smoking cessation</td>
							</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SelectionCommitteeProcess") then Response.Write "&#9632"%>Selection committee review process</td>
						<td><%if objRS2("UWSelectionCriteria")  then Response.Write "&#9632"%>UWMC Selection Criteria for Kidney Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PtAcknowledgmt") then Response.Write "&#9632"%> "Patient Acknowledgement for Kidney
							 Tx" given</td>
						    <td><%if objRS2("UWBehaviorPolicy")  then Response.Write "&#9632"%> "UWMC Behavior Policy" given</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("MultipleListing")  then Response.Write "&#9632"%> "Multiple Listing Policy" given</td>
						    <td></td>
						</tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center" ><p><font face="Arial Black">Education Material</font></p></td>
                        </tr>

                        <tr><td></td>
							<td><%if objRS2("DVDMaterial") then Response.Write "&#9632"%>KP Transplant Education Class DVD watched</td>
							<td><%if objRS2("ManualMaterial") then Response.Write "&#9632"%>Guide to Your Kidney Transplant manual read</td>
							</tr>

					</table>
				<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Barriers to transplant:</td>
							<td  ><%=objRS2("BarriersTx")%></td>
						</tr>
                    <tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Comments:</td>
							<td  ><%=objRS2("Comments")%></td>
						</tr>

					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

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

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->	
					
				<%End If
			ELseif objRS2("EducationType")="Pre-tx Class" then
			
			Elseif objRS2("EducationType")="Pre-op Living Donor Tx Note" then
			        If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>
			        
			        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%>></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%>>Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox44">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text31"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>">
								minutes spent with patient discussing Pre-Op teaching for Living Kidney transplant.</td>

						</tr>

						</table>
					<hr>
					
					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussed</font></p></td>
                            <td><input type=checkbox name="txtFoodstoAvoid" value=1 <%if objRS2("FoodstoAvoid") then Response.Write "CHECKED"%> >Preparation requirements (diet, skin prep, valuables, waiting room, IV access)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxTeamConsult" value=1 <%if objRS2("TxTeamConsult") then Response.Write "CHECKED"%> >Post-anesthesia care monitoring and transfer to tx floor</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAcuteAbdPain" value=1 <%if objRS2("AcuteAbdPain")  then Response.Write "CHECKED"%> >Pain rating scales</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtExercise" value=1 <%if objRS2("Exercise") then Response.Write "CHECKED"%> >Importance of early mobilization</td>
								</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") then Response.Write "CHECKED"%> ID="Checkbox50">Postoperative breathing exercises, compression devices, wound care</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") then Response.Write "CHECKED"%> ID="Checkbox111">Length of stay and post-op visit</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS2("ImmunoSideEffects")  then Response.Write "CHECKED"%> ID="Checkbox112">Immunosuppression impact and clinical concerns to report to NC</td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtManualMaterial" value=1 <%if objRS2("ManualMaterial")  then Response.Write "CHECKED"%> ID="Checkbox113">Written pre-op info and wipes given to patient</td>
						</tr>

						
					</table>


					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><textarea rows=2 cols=50 name=txtSpecIssues ID="Textarea5"><%=objRS2("SpecIssues")%></textarea></td>
						</tr>

					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table25">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit20">
										<Input Type="reset" Value="Reset" ID="Reset9" NAME="Reset1">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit21">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit22">
										<Input Type="reset" Value="Reset" ID="Reset10" NAME="Reset2">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>
			        
			        <%Else%>
			         
			         <Table border=0 cellpadding="0" cellspacing="0" width="100%">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing Pre-Op teaching for Living Kidney transplant.</td>
						</tr>
						</table>
					<hr>
					    
					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table40">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussed</font></p></td>
                            <td><%if objRS2("FoodstoAvoid") then Response.Write "&#9632"%>Preparation requirements (diet, skin prep, valuables, waiting room, IV access)</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TxTeamConsult") then Response.Write "&#9632"%>Post-anesthesia care monitoring and transfer to tx floor</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("AcuteAbdPain")  then Response.Write "&#9632"%>Pain rating scales</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Exercise") then Response.Write "&#9632"%>Importance of early mobilization</td>
								</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WoundCare") then Response.Write "&#9632"%>Postoperative breathing exercises, compression devices, wound care</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("FUAppoint") then Response.Write "&#9632"%>Length of stay and post-op visit</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ImmunoSideEffects")  then Response.Write "&#9632"%>Immunosuppression impact and clinical concerns to report to NC</td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("ManualMaterial")  then Response.Write "&#9632"%>Written pre-op info and wipes given to patient</td>
						</tr>

						
					</table>


					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table42">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>

					</table>
					
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table43">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit23">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
			        
			        <%end if
			

			Elseif objRS2("EducationType")="Hosp Discharge Teaching" then
			 If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select5">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text23"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox13">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text24"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text25"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text26"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox22">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text27"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox38">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text28"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox39">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text29"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text30">
								minutes spent with patient discussing <Select name=txtKorPDiscussed ID="Select6">
											<Option <% If objRS2("KorPDiscussed")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS2("KorPDiscussed")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS2("KorPDiscussed")="Kidney and Pancreas" Then Response.Write "Selected"%>>Kidney and Pancreas
											</Select> transplant.
								</td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtClinicLocation" value=1 <%if objRS2("ClinicLocation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox40">Clinic location</td>
							<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox41">Clinic appt and lab time</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit12">
								<%end If%>
								</td>
							<td><input type=checkbox name="txtClinicFreq" value=1 <%if objRS2("ClinicFreq") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox84">Frequency of clinic visits with labs</td>
							<td><input type=checkbox name="txtBringtoFUclinic" value=1 <%if objRS2("BringtoFUclinic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox85">What to bring</td>
						</tr>
						<tr>
							<td>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox42">Emergency</td>
						<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox43">Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox45">Appointments</td>
						<td><input type=checkbox name="txtRefillContact" value=1 <%if objRS2("RefillContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox46">Prescription Refills</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoPostDriving" value=1 <%if objRS2("NoPostDriving") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox47">No driving for 4-6 weeks</td>

							<td ><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox48">Readmissions to the hospital</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Impact of Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox49">Medication for suppression and Life time usage</td>
							<td><input type=checkbox name="txtTxViruses" value=1 <%if objRS2("TxViruses") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox86">Potential tx viruses BK/CMV</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRejection" value=1 <%if objRS2("Rejection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox51">Rejection</td>
						    <td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">How to take Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoTiming" value=1 <%if objRS2("ImmunoTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox52">Timing of immuno dosing</td>
						<td><input type=checkbox name="txtCoordinateImmuno" value=1 <%if objRS2("CoordinateImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox53">How to coord meds on clinic days</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtImmunoAndLabs" value=1 <%if objRS2("ImmunoAndLabs") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox54">Fasting Labs</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">What are the potential side effects of:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoPrograf" value=1 <%if objRS2("ImmunoPrograf") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox55">Prograf or Cyclosporine</td>
						<td><input type=checkbox name="txtImmunoRapamune" value=1 <%if objRS2("ImmunoRapamune") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox56">Rapamune</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoMyfortic" value=1 <%if objRS2("ImmunoMyfortic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox57">Myfortic</td>
						<td><input type=checkbox name="txtImmunoCellcept" value=1 <%if objRS2("ImmunoCellcept") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox58">Cellcept</td>
						</tr>
						<tr><td></td>
							<td ><input type=checkbox name="txtTeratogenicity" value=1 <%if objRS2("Teratogenicity") or (Request.Form("Action") = "Check-all"  and objRS2("Gender")="F") then Response.Write "CHECKED"%> ID="Checkbox103">Teratogenicity of Mycophenolate</td>
							<td><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS2("ImmunoSideEffects") or Request.Form("Action") = "Check-all"  then Response.Write "CHECKED"%> ID="Checkbox59">Potential side effects of non compliance or inappropriate dosing</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinical Concers to contact your coordinator or on call line:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTemperature" value=1 <%if objRS2("Temperature") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox60">Temperature >101F(38.0C)</td>
						<td><input type=checkbox name="txtVomiting" value=1 <%if objRS2("Vomiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox61">Vomiting or diarrhea greater than 24 hours</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNotKeepingMeds" value=1 <%if objRS2("NotKeepingMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox62">Inability to keep medications down</td>
						<td><input type=checkbox name="txtAcuteAbdPain" value=1 <%if objRS2("AcuteAbdPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox63">Acute abdominal pain</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtConditionChange" value=1 <%if objRS2("ConditionChange") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox64">Sudden changes in condition</td>
						<td><input type=checkbox name="txtUrinationPain" value=1 <%if objRS2("UrinationPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox65">Inability to urinate or painful urination</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtShortBreath" value=1 <%if objRS2("ShortBreath") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox66">Shortness of breath</td>
						<td><input type=checkbox name="txtNeuroComplaints" value=1 <%if objRS2("NeuroComplaints") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox67">Neurological complaints</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox68">Wound Care</td>

							<td ><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox69">Emergencies to call 911</td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtNutritionPlan" value=1 <%if objRS2("NutritionPlan") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox70">Nutritionist Plan</td>
							<td ><input type=checkbox name="txtSignsRejection" value=1 <%if objRS2("SignsRejection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox87">Signs & symptoms of rejection</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Medications:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoOTC" value=1 <%if objRS2("NoOTC") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox71">No OTC including herbals</td>
						<td><input type=checkbox name="txtTylenol" value=1 <%if objRS2("Tylenol") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox72">Tylenol up to 2 Grams daily</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoNonSteroids" value=1 <%if objRS2("NoNonSteroids") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox73">No non-steroidals</td>

							<td ><input type=checkbox name="txtInsulin" value=1 <%if objRS2("Insulin") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox75">Insulin schedule and documentation</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtInfPrevention" value=1 <%if objRS2("InfPrevention") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox74">Infection prevention</td>
							<td><input type=checkbox name="txtPIssues" value=1 <%if objRS2("PIssues") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox88">Pancreas Issues</td>
							</tr>

						<tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHandWash" value=1 <%if objRS2("HandWash") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox76">Hand washing</td>
							<td><input type=checkbox name="txtBPandTemp" value=1 <%if objRS2("BPandTemp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox77">Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtShowerWound" value=1 <%if objRS2("ShowerWound") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox78">Shower and wound care</td>
						<td><input type=checkbox name="txtExercise" value=1 <%if objRS2("Exercise") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox79">Exercise by PT/OT plan</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSexActivity" value=1 <%if objRS2("SexActivity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox80">Sexual activity</td>
						<td><input type=checkbox name="txtPregnancy" value=1 <%if objRS2("Pregnancy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox81">Pregnancy</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFoodstoAvoid" value=1 <%if objRS2("FoodstoAvoid") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox82">Foods to avoid</td>
						<td><input type=checkbox name="txtHydration" value=1 <%if objRS2("Hydration") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox89">Hydration</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtGardening" value=1 <%if objRS2("Gardening") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox90">Gardening risks</td>
						<td><input type=checkbox name="txtUTI" value=1 <%if objRS2("UTI") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox91">Urine output/UTI prevention</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtCoordOfCare" value=1 <%if objRS2("CoordOfCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox83">Overwhelming coordination of care</td>
							<td ><input type=checkbox name="txtStent" value=1 <%if objRS2("Stent") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox92">Ureteral Stent</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Education Material:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><input type=checkbox name="txtManualMaterial" value=1 <%if objRS2("ManualMaterial") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox93">Tx Manual and discharge packet given</td>

						</tr>
							<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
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
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing <%=objRS2("KorPDiscussed")%> transplant. </td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS2("ClinicLocation") then Response.Write "&#9632"%>Clinic location</td>
							<td><%if objRS2("FUAppoint") then Response.Write "&#9632"%>Clinic appt and lab time</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ClinicFreq") then Response.Write "&#9632"%>Frequency of clinic visits with labs</td>
							<td><%if objRS2("BringtoFUclinic") then Response.Write "&#9632"%>What to bring</td>
							</tr>
						<tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("EmergencyNum") then Response.Write "&#9632"%>Emergency</td>
						<td><%if objRS2("CoordContact") then Response.Write "&#9632"%>Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AppointLine") then Response.Write "&#9632"%>Appointments</td>
						<td><%if objRS2("RefillContact") then Response.Write "&#9632"%>Prescription Refills</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NoPostDriving") then Response.Write "&#9632"%>No driving for 4-6 weeks</td>

							<td ><%if objRS2("Readmission") then Response.Write "&#9632"%>Readmissions to the hospital</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Impact of Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LifetimeImmuno") then Response.Write "&#9632"%>Medication for suppression and Life time usage</td>
							<td><%if objRS2("TxViruses") then Response.Write "&#9632"%>Potential tx viruses BK/CMV</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Rejection") then Response.Write "&#9632"%>Rejection</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">How to take Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ImmunoTiming") then Response.Write "&#9632"%>Timing of immuno dosing</td>
						<td><%if objRS2("CoordinateImmuno") then Response.Write "&#9632"%>How to coord meds on clinic days</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("ImmunoAndLabs") then Response.Write "&#9632"%>Fasting Labs</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">What are the potential side effects of:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ImmunoPrograf") then Response.Write "&#9632"%>Prograf or Cyclosporine</td>
						<td><%if objRS2("ImmunoRapamune") then Response.Write "&#9632"%>Rapamune</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("ImmunoMyfortic") then Response.Write "&#9632"%>Myfortic</td>
						<td><%if objRS2("ImmunoCellcept") then Response.Write "&#9632"%>Cellcept</td>
						</tr>
						<tr><td></td>
							<td ><%if objRS2("Teratogenicity") then Response.Write "&#9632"%>Teratogenicity of Mycophenolate</td>
							<td ><%if objRS2("ImmunoSideEffects") then Response.Write "&#9632"%>Potential side effects of non compliance or inappropriate dosing</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinical Concers to contact your coordinator or on call line:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Temperature") then Response.Write "&#9632"%>Temperature >101F(38.0C)</td>
						<td><%if objRS2("Vomiting") then Response.Write "&#9632"%>Vomiting or diarrhea greater than 24 hours</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("NotKeepingMeds") then Response.Write "&#9632"%>Inability to keep medications down</td>
						<td><%if objRS2("AcuteAbdPain") then Response.Write "&#9632"%>Acute abdominal pain</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ConditionChange") then Response.Write "&#9632"%>Sudden changes in condition</td>
						<td><%if objRS2("UrinationPain") then Response.Write "&#9632"%>Inability to urinate or painful urination</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ShortBreath") then Response.Write "&#9632"%>Shortness of breath</td>
						<td><%if objRS2("NeuroComplaints") then Response.Write "&#9632"%>Neurological complaints</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WoundCare") then Response.Write "&#9632"%>Wound Care</td>

							<td ><%if objRS2("WhenCall911") then Response.Write "&#9632"%>Emergencies to call 911</td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("NutritionPlan") then Response.Write "&#9632"%>Nutritionist Plan</td>
						<td ><%if objRS2("SignsRejection") then Response.Write "&#9632"%>Signs & symptoms of rejection</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Medications:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NoOTC") then Response.Write "&#9632"%>No OTC including herbals</td>
						<td><%if objRS2("Tylenol") then Response.Write "&#9632"%>Tylenol up to 2 Grams daily</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("NoNonSteroids") then Response.Write "&#9632"%>No non-steroidals</td>

							<td ><%if objRS2("Insulin") then Response.Write "&#9632"%>Insulin schedule and documentation</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("InfPrevention") then Response.Write "&#9632"%>Infection prevention</td>
							<td><%if objRS2("PIssues") then Response.Write "&#9632"%>Pancreas Issues</td>
							</tr>

						<tr>
						<tr>
							<td></td>
							<td><%if objRS2("HandWash") then Response.Write "&#9632"%>Hand washing</td>
						<td><%if objRS2("BPandTemp") then Response.Write "&#9632"%>Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("ShowerWound") then Response.Write "&#9632"%>Shower and wound care</td>
						<td><%if objRS2("Exercise") then Response.Write "&#9632"%>Exercise by PT/OT plan</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SexActivity") then Response.Write "&#9632"%>Sexual activity</td>
						<td><%if objRS2("Pregnancy") then Response.Write "&#9632"%>Pregnancy</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FoodstoAvoid") then Response.Write "&#9632"%>Foods to avoid</td>
						<td><%if objRS2("Hydration") then Response.Write "&#9632"%>Hydration</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Gardening") then Response.Write "&#9632"%>Gardening risks</td>
						<td><%if objRS2("UTI") then Response.Write "&#9632"%>Urine output/UTI prevention</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("CoordOfCare") then Response.Write  "&#9632"%>Overwhelming coordination of care</td>
							<td ><%if objRS2("Stent") then Response.Write  "&#9632"%>Ureteral Stent</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Education Material:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><%if objRS2("ManualMaterial") then Response.Write  "&#9632"%>Tx Manual and discharge packet given</td>

						</tr>
							<td></td>
							<td colspan="2"><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("SpecIssues")%></td>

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

			Elseif objRS2("EducationType")="Outpatient Education" then
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text2"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text3"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox4">Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox5">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text4"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox6">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text5"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox7">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text6"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text7"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox9">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text8"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox10">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text9"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox11">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text10"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text11">
								minutes spent with patient discussing <Select name=txtKorPDiscussed >
											<Option <% If objRS2("KorPDiscussed")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS2("KorPDiscussed")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS2("KorPDiscussed")="Kidney and Pancreas" Then Response.Write "Selected"%>>Kidney and Pancreas
											</Select> transplant.</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Learning Barrier:<input type=text name=txtBarriersLearning  size=65 value="<%=objRS2("BarriersLearning")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<Select name=txtFunctionalStatus >
											<Option <%if objRS2("FunctionalStatus")="" then Response.Write "Selected" %>>
											<Option <%if objRS2("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" then Response.Write "Selected" %>>100%-Normal, no complaints, no evidence of disease
											<Option <%if objRS2("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" then Response.Write "Selected" %>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" then Response.Write "Selected" %>>80%-Normal activity with effort: some symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then Response.Write "Selected" %>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <%if objRS2("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then Response.Write "Selected" %>>60%-Requires occasional assistance but is able to care for needs
											<Option <%if objRS2("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then Response.Write "Selected" %>>50%-Requires considerable assistance and frequent medical care
											<Option <%if objRS2("FunctionalStatus")="40%-Disabled: requires special care and assistance" then Response.Write "Selected" %>>40%-Disabled: requires special care and assistance
											<Option <%if objRS2("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then Response.Write "Selected" %>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <%if objRS2("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then Response.Write "Selected" %>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <%if objRS2("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then Response.Write "Selected" %>>10%-Moribund, fatal processes progressing rapidly
											<Option <%if objRS2("FunctionalStatus")="Unknown" then Response.Write "Selected" %>>Unknown
											</Select></td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>

							<td><input type=checkbox name="txtNonCompliantOutcome" value=1 <%if objRS2("NonCompliantOutcome") then Response.Write "CHECKED"%> ID="Checkbox23">Outcome of non-compliance (rejection, graft failure, poor health)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtThankDonorFamily" value=1 <%if objRS2("ThankDonorFamily") then Response.Write "CHECKED"%> ID="Checkbox24">Thank you letter to the donor family</td>
						</tr>
						<tr>
							<td></td>
							<td><b>General health promotion</b></td>
						</tr>
						<tr>
						    <td></td>
						    <td><textarea rows=5 cols=55 name="txtSpecGenHealth" ><%=objRS2("SpecGenHealth")%></textarea></td>
						</tr>
						

						<tr>
							<td></td>
							<td><input type=checkbox name="txtSkinCare" value=1 <%if objRS2("SkinCare") then Response.Write "CHECKED"%> >Skin Care</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPregnancy" value=1 <%if objRS2("Pregnancy") then Response.Write "CHECKED"%> >Pregnancy</td>
								</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtScreenings" value=1 <%if objRS2("Screenings") then Response.Write "CHECKED"%> ID="Checkbox15">Screenings</td>
						</tr>
						
						<tr>
							<td></td>
							<td><input type=checkbox name="txtVaccinations" value=1 <%if objRS2("Vaccinations") then Response.Write "CHECKED"%> ID="Checkbox17">Vaccinations</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTraveling" value=1 <%if objRS2("Traveling") then Response.Write "CHECKED"%> ID="Checkbox18">Traveling outside the US</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTravelMeds" value=1 <%if objRS2("TravelMeds") then Response.Write "CHECKED"%> ID="Checkbox19">Traveling and medications</td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtDentalCare" value=1 <%if objRS2("DentalCare") then Response.Write "CHECKED"%> ID="Checkbox21">Dental Care</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMedicare" value=1 <%if objRS2("Medicare") then Response.Write "CHECKED"%> ID="Checkbox16">Medicare coverage</td>
						</tr>

					</table>


					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><textarea rows=2 cols=50 name=txtSpecIssues ID="Textarea1"><%=objRS2("SpecIssues")%></textarea></td>
						</tr>

					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit1">
										<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit2">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit3">
										<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset2">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing <%=objRS2("KorPDiscussed")%> transplant.</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Learning Barrier:<%=objRS2("BarriersLearning")%></td>
						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<%=objRS2("FunctionalStatus")%></td>
						</tr>    
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>

							<td><%if objRS2("NonCompliantOutcome") then Response.Write "&#9632"%>Outcome of non-compliance (rejection, graft failure, poor health)</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ThankDonorFamily") then Response.Write "&#9632"%>Thank you letter to the donor family</td>
						</tr>
						<tr>
							<td></td>
							<td><b>General health promotion</b></td>
						</tr>
						<tr>
						    <td></td>
						    <td><%=objRS2("SpecGenHealth")%></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SkinCare") then Response.Write "&#9632"%>SkinCare</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Pregnancy") then Response.Write "&#9632"%>Pregnancy</td>
								</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Screenings") then Response.Write "&#9632"%>Screenings</td>
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("Vaccinations") then Response.Write "&#9632"%>Vaccinations</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Traveling") then Response.Write "&#9632"%>Traveling outside the US</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TravelMeds") then Response.Write "&#9632"%>Traveling and medications</td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("DentalCare") then Response.Write "&#9632"%>Dental Care</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Medicare") then Response.Write "&#9632"%>Medicare coverage</td>
						</tr>

					</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" >

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>


					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit4">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<!--<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
					-->
				<%End If



			Elseif objRS2("EducationType")="Post-tx Checkout Education" then
					If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text12"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text13"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table17">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox25">Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox26">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text14"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox27">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text15"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox28">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text16"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox29">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text17"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox30">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text18"></td>
								<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox31">Interpreter:<input type=text name=txtInterpreterEdu maxlength=50 size=20 value="<%=objRS2("InterpreterEdu")%>" ID="Text19"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox32">Other(s):<input type=text name=txtOtherEdu maxlength=50 size=69 value="<%=objRS2("OtherEdu")%>" ID="Text20"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text21">
								minutes spent with patient discussing <Select name=txtKorPDiscussed ID="Select3">
											<Option <% If objRS2("KorPDiscussed")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS2("KorPDiscussed")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS2("KorPDiscussed")="Kidney and Pancreas" Then Response.Write "Selected"%>>Kidney and Pancreas
											</Select> transplant.</td>

						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<Select name=txtFunctionalStatus >
											<Option <%if objRS2("FunctionalStatus")="" then Response.Write "Selected" %>>
											<Option <%if objRS2("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" then Response.Write "Selected" %>>100%-Normal, no complaints, no evidence of disease
											<Option <%if objRS2("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" then Response.Write "Selected" %>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" then Response.Write "Selected" %>>80%-Normal activity with effort: some symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then Response.Write "Selected" %>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <%if objRS2("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then Response.Write "Selected" %>>60%-Requires occasional assistance but is able to care for needs
											<Option <%if objRS2("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then Response.Write "Selected" %>>50%-Requires considerable assistance and frequent medical care
											<Option <%if objRS2("FunctionalStatus")="40%-Disabled: requires special care and assistance" then Response.Write "Selected" %>>40%-Disabled: requires special care and assistance
											<Option <%if objRS2("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then Response.Write "Selected" %>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <%if objRS2("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then Response.Write "Selected" %>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <%if objRS2("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then Response.Write "Selected" %>>10%-Moribund, fatal processes progressing rapidly
											<Option <%if objRS2("FunctionalStatus")="Unknown" then Response.Write "Selected" %>>Unknown
											</Select></td>
						</tr>
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>

							<td><input type=checkbox name="txtMedRefills" value=1 <%if objRS2("MedRefills") then Response.Write "CHECKED"%> ID="Checkbox33">Med refills through PC Nephrologist</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxTeamConsult" value=1 <%if objRS2("TxTeamConsult") then Response.Write "CHECKED"%> ID="Checkbox34">Transplant team is consult</td>
							</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPCNephAppoint" value=1 <%if objRS2("PCNephAppoint") then Response.Write "CHECKED"%> ID="Checkbox35">Appointment for PC Nephrologist</td>
								</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRoutineFU" value=1 <%if objRS2("RoutineFU") then Response.Write "CHECKED"%> ID="Checkbox36">Routine and follow-up in transplant clinic</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRecordsToPCNeph" value=1 <%if objRS2("RecordsToPCNeph") then Response.Write "CHECKED"%> ID="Checkbox37">Records will be forwarded to PC Nephrologist</td>
						</tr>

					</table>
					<hr>
					

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table20">

						<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><textarea rows=2 cols=50 name=txtSpecIssues ID="Textarea3"><%=objRS2("SpecIssues")%></textarea></td>
						</tr>

					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table21">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit5">
										<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit6">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit7">
										<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table23">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td><%if objRS2("InterpreteratEdu") then Response.Write "&#9632"%>Interpreter:<%=objRS2("InterpreterEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing <%=objRS2("KorPDiscussed")%> transplant.</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<%=objRS2("FunctionalStatus")%></td>
						</tr> 
						</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table24">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Reviewed</font></p></td>
							<td><%if objRS2("MedRefills") then Response.Write "&#9632"%>Med refills through PC Nephrologist</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TxTeamConsult") then Response.Write "&#9632"%>Transplant team is consult</td>
							</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PCNephAppoint") then Response.Write "&#9632"%>Appointment for PC Nephrologist</td>
								</tr>
						<tr>
							<td></td>
							<td><%if objRS2("RoutineFU") then Response.Write "&#9632"%>Routine and follow-up in transplant clinic</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("RecordsToPCNeph") then Response.Write "&#9632"%>Records will be forwarded to PC Nephrologist</td>
						</tr>


					</table>

					<hr>

					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">

					<tr>
							<td width="26%" bgcolor="#dbdbdb">Specific issues to be addressed:</td>
							<td width="74%" ><%=objRS2("SpecIssues")%></td>
						</tr>



					</table>
					<hr>
					Authenticated by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table27">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit8">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
				<%End If
				
				Elseif  objRS2("EducationType")="LTFU Education" then
				
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

               	
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table33">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select7">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS2("NurseID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'EducationDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text37"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text38"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table34">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox94">Pt only</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox95">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text39"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox96">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text40"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox97">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text41"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox98">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text42"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox99">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text43"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox100">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text44"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text45">
								minutes spent with patient 
								<Select name="txtEducationFormat" >
											<Option <% If objRS2("EducationFormat")="in person" Then Response.Write "Selected"%>>in person
											<Option <% If objRS2("EducationFormat")="by telephone" Then Response.Write "Selected"%>>by telephone
											</Select>.
								</td>

						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Learning Barrier:<input type=text name=txtBarriersLearning  size=65 value="<%=objRS2("BarriersLearning")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<Select name=txtFunctionalStatus >
											<Option <%if objRS2("FunctionalStatus")="" then Response.Write "Selected" %>>
											<Option <%if objRS2("FunctionalStatus")="100%-Normal, no complaints, no evidence of disease" then Response.Write "Selected" %>>100%-Normal, no complaints, no evidence of disease
											<Option <%if objRS2("FunctionalStatus")="90%-Able to carry on normal activity: minor symptoms of disease" then Response.Write "Selected" %>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="80%-Normal activity with effort: some symptoms of disease" then Response.Write "Selected" %>>80%-Normal activity with effort: some symptoms of disease
											<Option <%if objRS2("FunctionalStatus")="70%-Cares for self: unable to carry on normal activity or active work" then Response.Write "Selected" %>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <%if objRS2("FunctionalStatus")="60%-Requires occasional assistance but is able to care for needs" then Response.Write "Selected" %>>60%-Requires occasional assistance but is able to care for needs
											<Option <%if objRS2("FunctionalStatus")="50%-Requires considerable assistance and frequent medical care" then Response.Write "Selected" %>>50%-Requires considerable assistance and frequent medical care
											<Option <%if objRS2("FunctionalStatus")="40%-Disabled: requires special care and assistance" then Response.Write "Selected" %>>40%-Disabled: requires special care and assistance
											<Option <%if objRS2("FunctionalStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then Response.Write "Selected" %>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <%if objRS2("FunctionalStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then Response.Write "Selected" %>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <%if objRS2("FunctionalStatus")="10%-Moribund, fatal processes progressing rapidly" then Response.Write "Selected" %>>10%-Moribund, fatal processes progressing rapidly
											<Option <%if objRS2("FunctionalStatus")="Unknown" then Response.Write "Selected" %>>Unknown
											</Select></td>
						</tr>
						</table>
					<hr>
					   
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table36">
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							
						<td ><input type=checkbox name="txtOngoingCom" value=1 <%if objRS2("OngoingCom") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox101">Ongoing communication/contacts</td>
						<td ><input type=checkbox name="txtTransitionLetter" value=1 <%if objRS2("TransitionLetter") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox102">Transitionning Letter given</td>
						
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtLabResults" value=1 <%if objRS2("LabResults") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox105">Lab results</td>
						<td ><input type=checkbox name="txtImmunoRegime" value=1 <%if objRS2("ImmunoRegime") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox104">Immuno regime</td>
						</tr>
						
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit19">
								<%end If%>
							</td>
							<td><input type=checkbox name="txtNextVisit" value=1 <%if objRS2("NextVisit") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox109">Annual followup</td>
						<td><input type=checkbox name="txtMedCoverage" value=1 <%if objRS2("MedCoverage") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox110">Medical coverage</td>
						</tr>
						<tr>
							<td></td>
						
						    <td><input type=checkbox name="txtLabOrdersPacket" value=1 <%if objRS2("LabOrdersPacket") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox106">Packet of lab orders</td>
						    <td><input type=checkbox name="txtLocalMedRefill" value=1 <%if objRS2("LocalMedRefill") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox107">Local meds refills</td>
						    
						</tr>
						<tr>
							<td></td>
						
						    <td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox114">Immuno refills provided</td>
						    <td></td>
						</tr>
						
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtSpecIssues ID="Textarea4"><%=objRS2("SpecIssues")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table37">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit14">
										<Input Type="reset" Value="Reset" ID="Reset7" NAME="Reset1">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit15">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit17">
										<Input Type="reset" Value="Reset" ID="Reset8" NAME="Reset2">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%
				
				Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table38">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table39">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Pt only</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient <%=objRS2("EducationFormat")%>.
								</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Learning Barrier:<%=objRS2("BarriersLearning")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" >Functional Status:<%=objRS2("FunctionalStatus")%></td>
						</tr> 
						</table>
					<hr>

                       
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table41">
						
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td ><%if objRS2("OngoingCom")  then Response.Write "&#9632"%>Ongoing communication/contacts</td>
						<td ><%if objRS2("TransitionLetter") then Response.Write "&#9632"%>Transitionning Letter given</td>
						
						
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS2("LabResults")  then Response.Write "&#9632"%>Lab results</td>
						<td><%if objRS2("ImmunoRegime") then Response.Write "&#9632"%>Immuno regime</td>
						
						</tr>
						
						<tr>
							<td></td>
							<td><%if objRS2("NextVisit") then Response.Write "&#9632"%>Annual followup</td>
						<td><%if objRS2("MedCoverage") then Response.Write "&#9632"%>Medical coverage</td>
						</tr>
						<tr>
							<td></td>
							
						    <td><%if objRS2("LabOrdersPacket") then Response.Write  "&#9632"%>Packet of lab orders</td>
						    <td><%if objRS2("LocalMedRefill")  then Response.Write  "&#9632"%>Local meds refills</td>
						    
					   </tr>
						<tr>
							<td></td>
							
						    <td><%if objRS2("LifetimeImmuno") then Response.Write  "&#9632"%>Immuno refills</td>
						    <td></td>
						    
					   </tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("SpecIssues")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table35">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit18">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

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
