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
					Dim UserID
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
					Dim myMail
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
					objCmd2.CommandText = "qpagePatientLEducation"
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
					
					Set UserID =  Server.CreateObject("ADODB.Recordset")
	                UserID.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


                    If objRS2("Gender")="M" then 
                    PatientTitle = "Mr."
                    Elseif objRS2("Gender")="F" then 
                    PatientTitle = "Ms."
                    End If


' *******************************************************************************************************
' * Step: Display the Education data of a selected liver Recipient from nursing.asp
' *******************************************************************************************************

		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U" &Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Hosp Discharge Teaching" or objRS2("EducationType")="Interdisciplinary Rounding Note" then
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"DISCHINST^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PIEOUTPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				ENd If
		End If

			If Request.Form("Action") = "Save and Review" or Request.Form("Action") = "Save" or Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then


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
					strSQL = strSQL & ", EducationFormat = '" &Cstr(Request.Form("txtEducationFormat")) & "' "
					
					strSQL = strSQL & ", FunctionalStatus = '" &Cstr(Request.Form("txtFunctionalStatus")) & "' "

					strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "' "

					If Request.Form("txtNoOneatEdu") = 1 Then
					strSQL = strSQL & ", NoOneatEdu = 1 "
					Else
					strSQL = strSQL & ", NoOneatEdu = 0 "
					End If

					If Request.Form("txtNoPatientatEdu") = 1 Then
					strSQL = strSQL & ", NoPatientatEdu = 1 "
					Else
					strSQL = strSQL & ", NoPatientatEdu = 0 "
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


					If Request.Form("txtOtheratEdu") = 1 Then
					strSQL = strSQL & ", OtheratEdu = 1 "
					Else
					strSQL = strSQL & ", OtheratEdu = 0 "
					End If
					strSQL = strSQL & ", OtherEdu = '" &Cstr(newstr(Request.Form("txtOtherEdu"))) & "' "
					
					
					If Request.Form("txtSurgeon") = 1 Then
					strSQL = strSQL & ", Surgeon = 1 "
					Else
					strSQL = strSQL & ", Surgeon = 0 "
					End If
					
					If Request.Form("txtPA") = 1 Then
					strSQL = strSQL & ", PA = 1 "
					Else
					strSQL = strSQL & ", PA = 0 "
					End If
					
					If Request.Form("txtNC") = 1 Then
					strSQL = strSQL & ", NC = 1 "
					Else
					strSQL = strSQL & ", NC = 0 "
					End If
					
					If Request.Form("txtPharmacist") = 1 Then
					strSQL = strSQL & ", Pharmacist = 1 "
					Else
					strSQL = strSQL & ", Pharmacist = 0 "
					End If
					
					If Request.Form("txtHepatologist") = 1 Then
					strSQL = strSQL & ", Hepatologist = 1 "
					Else
					strSQL = strSQL & ", Hepatologist = 0 "
					End If
					
					If Request.Form("txtNephrologist") = 1 Then
					strSQL = strSQL & ", Nephrologist = 1 "
					Else
					strSQL = strSQL & ", Nephrologist = 0 "
					End If
					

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
				strSQL = "UPDATE max_adm.NursingLEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & " EduID = "&Request.QueryString("EduID")& " "
					If Request.Form("txtUWProtocol") = 1 Then
					strSQL = strSQL & ", UWProtocol = 1 "
					Else
					strSQL = strSQL & ", UWProtocol = 0 "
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
					If Request.Form("txtTimeCompleteOutsideWU") = 1 Then
					strSQL = strSQL & ", TimeCompleteOutsideWU = 1 "
					Else
					strSQL = strSQL & ", TimeCompleteOutsideWU = 0 "
					End If
					If Request.Form("txtPurposeEval") = 1 Then
					strSQL = strSQL & ", PurposeEval = 1 "
					Else
					strSQL = strSQL & ", PurposeEval = 0 "
					End If
					If Request.Form("txtTesting") = 1 Then
					strSQL = strSQL & ", Testing = 1 "
					Else
					strSQL = strSQL & ", Testing = 0 "
					End If
					If Request.Form("txtPCCTesting") = 1 Then
					strSQL = strSQL & ", PCCTesting = 1 "
					Else
					strSQL = strSQL & ", PCCTesting = 0 "
					End If
					If Request.Form("txtTxCandidacy") = 1 Then
					strSQL = strSQL & ", TxCandidacy = 1 "
					Else
					strSQL = strSQL & ", TxCandidacy = 0 "
					End If
					If Request.Form("txtAddtestsVisits") = 1 Then
					strSQL = strSQL & ", AddtestsVisits = 1 "
					Else
					strSQL = strSQL & ", AddtestsVisits = 0 "
					End If
					If Request.Form("txtUseDrugsEtoh") = 1 Then
					strSQL = strSQL & ", UseDrugsEtoh = 1 "
					Else
					strSQL = strSQL & ", UseDrugsEtoh = 0 "
					End If
					If Request.Form("txtSignAbstAgreemt") = 1 Then
					strSQL = strSQL & ", SignAbstAgreemt = 1 "
					Else
					strSQL = strSQL & ", SignAbstAgreemt = 0 "
					End If
					If Request.Form("txtConsentRandomScreen") = 1 Then
					strSQL = strSQL & ", ConsentRandomScreen = 1 "
					Else
					strSQL = strSQL & ", ConsentRandomScreen = 0 "
					End If
					If Request.Form("txtTalkRandomScreen") = 1 Then
					strSQL = strSQL & ", TalkRandomScreen = 1 "
					Else
					strSQL = strSQL & ", TalkRandomScreen = 0 "
					End If
					If Request.Form("txtDenialPosScreen") = 1 Then
					strSQL = strSQL & ", DenialPosScreen = 1 "
					Else
					strSQL = strSQL & ", DenialPosScreen = 0 "
					End If
					If Request.Form("txtPossibleSmokingCessation") = 1 Then
					strSQL = strSQL & ", PossibleSmokingCessation = 1 "
					Else
					strSQL = strSQL & ", PossibleSmokingCessation = 0 "
					End If
					If Request.Form("txtResourcesSmokingCessation") = 1 Then
					strSQL = strSQL & ", ResourcesSmokingCessation = 1 "
					Else
					strSQL = strSQL & ", ResourcesSmokingCessation = 0 "
					End If
					If Request.Form("txtSelectionCommitteeProcess") = 1 Then
					strSQL = strSQL & ", SelectionCommitteeProcess = 1 "
					Else
					strSQL = strSQL & ", SelectionCommitteeProcess = 0 "
					End If
					If Request.Form("txtUWSelectionCriteria") = 1 Then
					strSQL = strSQL & ", UWSelectionCriteria = 1 "
					Else
					strSQL = strSQL & ", UWSelectionCriteria = 0 "
					End If
					If Request.Form("txtWebsitesForLearning") = 1 Then
					strSQL = strSQL & ", WebsitesForLearning = 1 "
					Else
					strSQL = strSQL & ", WebsitesForLearning = 0 "
					End If
					If Request.Form("txtReviewObjectives") = 1 Then
					strSQL = strSQL & ", ReviewObjectives = 1 "
					Else
					strSQL = strSQL & ", ReviewObjectives = 0 "
					End If
					If Request.Form("txtEmergencyNum") = 1 Then
					strSQL = strSQL & ", EmergencyNum = 1 "
					Else
					strSQL = strSQL & ", EmergencyNum = 0 "
					End If

					If Request.Form("txtMultiDisciplCare") = 1 Then
					strSQL = strSQL & ", MultiDisciplCare = 1 "
					Else
					strSQL = strSQL & ", MultiDisciplCare = 0 "
					End If
					If Request.Form("txtAcutevsChronic") = 1 Then
					strSQL = strSQL & ", AcutevsChronic = 1 "
					Else
					strSQL = strSQL & ", AcutevsChronic = 0 "
					End If
					If Request.Form("txtSignsCirrhosis") = 1 Then
					strSQL = strSQL & ", SignsCirrhosis = 1 "
					Else
					strSQL = strSQL & ", SignsCirrhosis = 0 "
					End If
					If Request.Form("txtWhenCall911") = 1 Then
					strSQL = strSQL & ", WhenCall911 = 1 "
					Else
					strSQL = strSQL & ", WhenCall911 = 0 "
					End If
					If Request.Form("txtEvalTiming") = 1 Then
					strSQL = strSQL & ", EvalTiming = 1 "
					Else
					strSQL = strSQL & ", EvalTiming = 0 "
					End If
					If Request.Form("txtPurposeTesting") = 1 Then
					strSQL = strSQL & ", PurposeTesting = 1 "
					Else
					strSQL = strSQL & ", PurposeTesting = 0 "
					End If
					If Request.Form("txtTestsRequired") = 1 Then
					strSQL = strSQL & ", TestsRequired = 1 "
					Else
					strSQL = strSQL & ", TestsRequired = 0 "
					End If
					If Request.Form("txtIntvsExtStudies") = 1 Then
					strSQL = strSQL & ", IntvsExtStudies = 1 "
					Else
					strSQL = strSQL & ", IntvsExtStudies = 0 "
					End If
					If Request.Form("txtPtContractAgreemt") = 1 Then
					strSQL = strSQL & ", PtContractAgreemt = 1 "
					Else
					strSQL = strSQL & ", PtContractAgreemt = 0 "
					End If
					If Request.Form("txtSocialSupport") = 1 Then
					strSQL = strSQL & ", SocialSupport = 1 "
					Else
					strSQL = strSQL & ", SocialSupport = 0 "
					End If
					If Request.Form("txtCompliance") = 1 Then
					strSQL = strSQL & ", Compliance = 1 "
					Else
					strSQL = strSQL & ", Compliance = 0 "
					End If
					If Request.Form("txtAfterApproved") = 1 Then
					strSQL = strSQL & ", AfterApproved = 1 "
					Else
					strSQL = strSQL & ", AfterApproved = 0 "
					End If
					If Request.Form("txtRegionListed") = 1 Then
					strSQL = strSQL & ", RegionListed = 1 "
					Else
					strSQL = strSQL & ", RegionListed = 0 "
					End If
					If Request.Form("txtMELDSystem") = 1 Then
					strSQL = strSQL & ", MELDSystem = 1 "
					Else
					strSQL = strSQL & ", MELDSystem = 0 "
					End If
					If Request.Form("txtLabsForMELD") = 1 Then
					strSQL = strSQL & ", LabsForMELD = 1 "
					Else
					strSQL = strSQL & ", LabsForMELD = 0 "
					End If
					If Request.Form("txtPrepForCall") = 1 Then
					strSQL = strSQL & ", PrepForCall = 1 "
					Else
					strSQL = strSQL & ", PrepForCall = 0 "
					End If
					If Request.Form("txtWhileWaiting") = 1 Then
					strSQL = strSQL & ", WhileWaiting = 1 "
					Else
					strSQL = strSQL & ", WhileWaiting = 0 "
					End If
					If Request.Form("txtHospitalLOS") = 1 Then
					strSQL = strSQL & ", HospitalLOS = 1 "
					Else
					strSQL = strSQL & ", HospitalLOS = 0 "
					End If
					If Request.Form("txtRecoveryTime") = 1 Then
					strSQL = strSQL & ", RecoveryTime = 1 "
					Else
					strSQL = strSQL & ", RecoveryTime = 0 "
					End If
					If Request.Form("txtTimeInClinic") = 1 Then
					strSQL = strSQL & ", TimeInClinic = 1 "
					Else
					strSQL = strSQL & ", TimeInClinic = 0 "
					End If
					If Request.Form("txtLifetimeImmuno") = 1 Then
					strSQL = strSQL & ", LifetimeImmuno = 1 "
					Else
					strSQL = strSQL & ", LifetimeImmuno = 0 "
					End If
					If Request.Form("txtTimeInSeattle") = 1 Then
					strSQL = strSQL & ", TimeInSeattle = 1 "
					Else
					strSQL = strSQL & ", TimeInSeattle = 0 "
					End If
					If Request.Form("txtComplication") = 1 Then
					strSQL = strSQL & ", Complication = 1 "
					Else
					strSQL = strSQL & ", Complication = 0 "
					End If
					If Request.Form("txtReadmission") = 1 Then
					strSQL = strSQL & ", Readmission = 1 "
					Else
					strSQL = strSQL & ", Readmission = 0 "
					End If
					If Request.Form("txtFurtherLToxicity") = 1 Then
					strSQL = strSQL & ", FurtherLToxicity = 1 "
					Else
					strSQL = strSQL & ", FurtherLToxicity = 0 "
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


					If Request.Form("txtRefillContact") = 1 Then
					strSQL = strSQL & ", RefillContact = 1 "
					Else
					strSQL = strSQL & ", RefillContact = 0 "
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

					If Request.Form("txtNarcotics") = 1 Then
					strSQL = strSQL & ", Narcotics = 1 "
					Else
					strSQL = strSQL & ", Narcotics = 0 "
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

					If Request.Form("txtPregnancy") = 1 Then
					strSQL = strSQL & ", Pregnancy = 1 "
					Else
					strSQL = strSQL & ", Pregnancy = 0 "
					End If

					If Request.Form("txtFoodstoAvoid") = 1 Then
					strSQL = strSQL & ", FoodstoAvoid = 1 "
					Else
					strSQL = strSQL & ", FoodstoAvoid = 0 "
					End If

					If Request.Form("txtWoundCare") = 1 Then
					strSQL = strSQL & ", WoundCare = 1 "
					Else
					strSQL = strSQL & ", WoundCare = 0 "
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

					If Request.Form("txtNutritionPlan") = 1 Then
					strSQL = strSQL & ", NutritionPlan = 1 "
					Else
					strSQL = strSQL & ", NutritionPlan = 0 "
					End If

					If Request.Form("txtNopostDriving") = 1 Then
					strSQL = strSQL & ", NopostDriving = 1 "
					Else
					strSQL = strSQL & ", NopostDriving = 0 "
					End If

					If Request.Form("txtCoordOfCare") = 1 Then
					strSQL = strSQL & ", CoordOfCare = 1 "
					Else
					strSQL = strSQL & ", CoordOfCare = 0 "
					End If

					If Request.Form("txtNotifyTestResults") = 1 Then
					strSQL = strSQL & ", NotifyTestResults = 1 "
					Else
					strSQL = strSQL & ", NotifyTestResults = 0 "
					End If

					If Request.Form("txtLocalProvider") = 1 Then
					strSQL = strSQL & ", LocalProvider = 1 "
					Else
					strSQL = strSQL & ", LocalProvider = 0 "
					End If

					If Request.Form("txtLocalSchedule") = 1 Then
					strSQL = strSQL & ", LocalSchedule = 1 "
					Else
					strSQL = strSQL & ", LocalSchedule = 0 "
					End If

					If Request.Form("txtInfections") = 1 Then
					strSQL = strSQL & ", Infections = 1 "
					Else
					strSQL = strSQL & ", Infections = 0 "
					End If

					If Request.Form("txtDentalCare") = 1 Then
					strSQL = strSQL & ", DentalCare = 1 "
					Else
					strSQL = strSQL & ", DentalCare = 0 "
					End If

					If Request.Form("txtSkinCare") = 1 Then
					strSQL = strSQL & ", SkinCare = 1 "
					Else
					strSQL = strSQL & ", SkinCare = 0 "
					End If

					If Request.Form("txtImmunization") = 1 Then
					strSQL = strSQL & ", Immunization = 1 "
					Else
					strSQL = strSQL & ", Immunization = 0 "
					End If

					If Request.Form("txtTraveling") = 1 Then
					strSQL = strSQL & ", Traveling = 1 "
					Else
					strSQL = strSQL & ", Traveling = 0 "
					End If
					If Request.Form("txtCancerSurveillance") = 1 Then
					strSQL = strSQL & ", CancerSurveillance = 1 "
					Else
					strSQL = strSQL & ", CancerSurveillance = 0 "
					End If

					If Request.Form("txtLocalImmunoCare") = 1 Then
					strSQL = strSQL & ", LocalImmunoCare = 1 "
					Else
					strSQL = strSQL & ", LocalImmunoCare = 0 "
					End If

					If Request.Form("txtLifestyleChanges") = 1 Then
					strSQL = strSQL & ", LifestyleChanges = 1 "
					Else
					strSQL = strSQL & ", LifestyleChanges = 0 "
					End If

					If Request.Form("txtRisksofActivities") = 1 Then
					strSQL = strSQL & ", RisksofActivities = 1 "
					Else
					strSQL = strSQL & ", RisksofActivities = 0 "
					End If

					If Request.Form("txtSRTRData") = 1 Then
					strSQL = strSQL & ", SRTRData = 1 "
					Else
					strSQL = strSQL & ", SRTRData = 0 "
					End If

					If Request.Form("txtPost3mosAgreemnt") = 1 Then
					strSQL = strSQL & ", Post3mosAgreemnt = 1 "
					Else
					strSQL = strSQL & ", Post3mosAgreemnt = 0 "
					End If
					
					If Request.Form("txtDischargeQuiz") = 1 Then
					strSQL = strSQL & ", DischargeQuiz = 1 "
					Else
					strSQL = strSQL & ", DischargeQuiz = 0 "
					End If
					
					If Request.Form("txtSatisfactionSurvey") = 1 Then
					strSQL = strSQL & ", SatisfactionSurvey = 1 "
					Else
					strSQL = strSQL & ", SatisfactionSurvey = 0 "
					End If
					
					If Request.Form("txtQualitySurvey") = 1 Then
					strSQL = strSQL & ", QualitySurvey = 1 "
					Else
					strSQL = strSQL & ", QualitySurvey = 0 "
					End If

					If Request.Form("txtMultipleListing") = 1 Then
					strSQL = strSQL & ", MultipleListing = 1 "
					Else
					strSQL = strSQL & ", MultipleListing = 0 "
					End If

					If Request.Form("txtPtAcknowledgmt") = 1 Then
					strSQL = strSQL & ", PtAcknowledgmt = 1 "
					Else
					strSQL = strSQL & ", PtAcknowledgmt = 0 "
					End If

					If Request.Form("txtUWBehaviorPolicy") = 1 Then
					strSQL = strSQL & ", UWBehaviorPolicy = 1 "
					Else
					strSQL = strSQL & ", UWBehaviorPolicy = 0 "
					End If

					If Request.Form("txtUNOSLetterCopy") = 1 Then
					strSQL = strSQL & ", UNOSLetterCopy = 1 "
					Else
					strSQL = strSQL & ", UNOSLetterCopy = 0 "
					End If
					
					strSQL = strSQL & ", BarriersLearning = '" &Cstr(newstr(Request.Form("txtBarriersLearning"))) & "' "
					strSQL = strSQL & ", VitalSigns = '" &Cstr(newstr(Request.Form("txtVitalSigns"))) & "' "
					
					If Request.Form("txtNonCompliance") = 1 Then
					strSQL = strSQL & ", NonCompliance = 1 "
					Else
					strSQL = strSQL & ", NonCompliance = 0 "
					End If
					
					If Request.Form("txtSeenRN") = 1 Then
					strSQL = strSQL & ", SeenRN = 1 "
					Else
					strSQL = strSQL & ", SeenRN = 0 "
					End If
					
					If Request.Form("txtSeenMA") = 1 Then
					strSQL = strSQL & ", SeenMA = 1 "
					Else
					strSQL = strSQL & ", SeenMA = 0 "
					End If
					
					If Request.Form("txtNotSeenRN") = 1 Then
					strSQL = strSQL & ", NotSeenRN = 1 "
					Else
					strSQL = strSQL & ", NotSeenRN = 0 "
					End If
					
					If Request.Form("txtCurrentConcerns") = 1 Then
					strSQL = strSQL & ", CurrentConcerns = 1 "
					Else
					strSQL = strSQL & ", CurrentConcerns = 0 "
					End If
					
					If Request.Form("txtPainStatus") = 1 Then
					strSQL = strSQL & ", PainStatus = 1 "
					Else
					strSQL = strSQL & ", PainStatus = 0 "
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
					
					If Request.Form("txtInfection") = 1 Then
					strSQL = strSQL & ", Infection = 1 "
					Else
					strSQL = strSQL & ", Infection = 0 "
					End If
					
					If Request.Form("txtExerciseDaily") = 1 Then
					strSQL = strSQL & ", ExerciseDaily = 1 "
					Else
					strSQL = strSQL & ", ExerciseDaily = 0 "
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
					
					If Request.Form("txtBrochure3mos") = 1 Then
					strSQL = strSQL & ", Brochure3mos = 1 "
					Else
					strSQL = strSQL & ", Brochure3mos = 0 "
					End If
					
					If Request.Form("txtAllergies") = 1 Then
					strSQL = strSQL & ", Allergies = 1 "
					Else
					strSQL = strSQL & ", Allergies = 0 "
					End If
					
					If Request.Form("txtMedPrescribed") = 1 Then
					strSQL = strSQL & ", MedPrescribed = 1 "
					Else
					strSQL = strSQL & ", MedPrescribed = 0 "
					End If
					
					If Request.Form("txtTestsOrdered") = 1 Then
					strSQL = strSQL & ", TestsOrdered = 1 "
					Else
					strSQL = strSQL & ", TestsOrdered = 0 "
					End If
					
					strSQL = strSQL & ", TestsComment = '" &Cstr(newstr(Request.Form("txtTestsComment"))) & "' "
					
					If Request.Form("txtMobileWorkingPT") = 1 Then
					strSQL = strSQL & ", MobileWorkingPT = 1 "
					Else
					strSQL = strSQL & ", MobileWorkingPT = 0 "
					End If
					
					If Request.Form("txtMobileWorkingOT") = 1 Then
					strSQL = strSQL & ", MobileWorkingOT = 1 "
					Else
					strSQL = strSQL & ", MobileWorkingOT = 0 "
					End If
					
					If Request.Form("txtMobileIndpt") = 1 Then
					strSQL = strSQL & ", MobileIndpt = 1 "
					Else
					strSQL = strSQL & ", MobileIndpt = 0 "
					End If
					
					If Request.Form("txtOralDiet") = 1 Then
					strSQL = strSQL & ", OralDiet = 1 "
					Else
					strSQL = strSQL & ", OralDiet = 0 "
					End If
					
					If Request.Form("txtTubeFeed") = 1 Then
					strSQL = strSQL & ", TubeFeed = 1 "
					Else
					strSQL = strSQL & ", TubeFeed = 0 "
					End If
					
					If Request.Form("txtTPN") = 1 Then
					strSQL = strSQL & ", TPN = 1 "
					Else
					strSQL = strSQL & ", TPN = 0 "
					End If
					
					If Request.Form("txtPCA") = 1 Then
					strSQL = strSQL & ", PCA = 1 "
					Else
					strSQL = strSQL & ", PCA = 0 "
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
					
					
			If  Request.Form("Action") = "Save and Authenticate" then
			
			
			       If objRS2("EducationType")="Post-tx Checkout Education" then
			        
			       'insert lab checks for post liver patients from 3mos to 1yr out
			       
			        oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",14,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",28,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",42,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",56,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",70,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'2 Weeks Lab Due','"&Cstr(DateAdd("d",84,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",4,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",5,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",6,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",7,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",8,Date()))&"','Crystal Xie')")
			    	oConn.Execute("INSERT INTO Reminder (PatientID,Reminder,ReminderDate,ReminderFor)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Monthly Lab Due','"&Cstr(DateAdd("m",9,Date()))&"','Crystal Xie')")
			        
			       End IF
			
			       If objRS2("EducationType")="LTFU Education" and Len(Request.Form("txtComments"))>0 Then
			        
			             strInsert = "INSERT INTO Communication (PatientID, Type, ComDate, EmployeeID, Message"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Medical info','" &Date &"', '"& Cstr(UserID("EmployeeID"))&"','"&Cstr(newstr(Request.Form("txtComments")))&"'  "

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
					
					If Request.Form("txtDischargeQuiz") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Transplant Clinic Discharge Quiz','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					If Request.Form("txtPost3mosAgreemnt") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Post Care Agreement at 3 months','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					If Request.Form("txtSatisfactionSurvey") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Satisfaction Survey','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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
					
					If Request.Form("txtQualitySurvey") = 1 Then
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Quality of Life Survey','" & Cstr(Request.Form("txtEducationDate"))&"', '"& Cstr(UserRS("UserName"))&"'  "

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

				objRS2.Requery

				End If


				If Request.Form("Action") = "Save and Authenticate" or Request.Form("Action") = "Save and Review" Then
'******************************************************************************************************************
'Here below create the authenticated document to upload to Mind/ORCA with Orcaflex
'
'******************************************************************************************************************
				If Request.Form("Action") = "Save and Authenticate" and objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") Then%>
				<form action="nursingLEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

				<%elseif Request.Form("Action") = "Save and Review" then%>
				<form action="nursingLEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						
				<input onclick = "window.print();" value="Print" type="button"/>
				<br><br>
				
				<%End If
				
				
				
					If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pre-tx Workup Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Liver Transplant Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")


								PeopleAtEdu=""
								If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
								If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
								If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
								If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
								If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
								If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

								note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing Liver transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."


							If objRS2("UWProtocol") then note = note & "<br><br>I discussed the transplant work-up process within the guidelines set forth by the University of Washington's Liver Transplant Program."

							If objRS2("CoordContact") and objRS2("AppointLine") then note = note & "<br><br>I discussed telephone contacts including Transplant Coordinator office telephone numbers, fax numbers, and appointment scheduling contact numbers. "
							If objRS2("TimeCompleteOutsideWU") then note = note & "Approximate time frames were given as to when work-up testing with outside providers should be completed."

							note = note & "<br><br>The Transplant Evaluation process was discussed in detail. "
							If objRS2("PurposeEval") then note = note & "The discussion included the purpose of the evaluation. "
							If objRS2("Testing") then note = note & "What medical tests could be expected at the UWMC including blood draw for the following serologic testing: HIV, Hepatitis A, B, C, Syphillis, and TB. "
							If objRS2("PCCTesting") then note = note & "What testing would need to be completed through their primary care physician's office."

							If objRS2("TxCandidacy") then note = note & "<br><br>I discussed what patients could anticipate as we evaluate their transplant candidacy. "
							If objRS2("AddtestsVisits") then note = note & "I also discussed that additional testing may be required at UWMC which would entail additional visits to Seattle."

							If objRS2("UseDrugsEtoh") then note = note & "<br><br>I discussed the University of Washington's policy of no tolerance use of illicit drugs and alcohol. "
							If objRS2("SignAbstAgreemt") then note = note & "A policy agreeing to abstain from illicit drugs and alcohol was signed and placed in the patient's medical record chart. "
							If objRS2("TalkRandomScreen") then note = note & "Random drug and alcohol screenings were discussed; "
							If objRS2("ConsentRandomScreen") then note = note & "the patient consented to random drug screening at this initial visit. "
							If objRS2("DenialPosScreen") then note = note & "An automatic denial for transplant was discussed in the event there was either a positive toxicology screen or failure to complete a toxicology screen as requested."

							If objRS2("PossibleSmokingCessation") then note = note & "<br><br>I discussed the importance of smoking cessation and stated that some patients will be required to stop smoking based upon their medical evaluation. "
							If objRS2("ResourcesSmokingCessation") then note = note & "Resources for smoking cessation were offered."

							If objRS2("SelectionCommitteeProcess") then note = note & "<br><br>I discussed what happens when all testing is completed including the selection committee review process for all transplant candidates. "

							If objRS2("UWSelectionCriteria")  then note = note & "A copy of the UWMC Selection Criteria for Liver Transplantation was given to the patient, signed and returned."

							If objRS2("PtAcknowledgmt") then note = note & "<br><br>I discussed the 'The Patient Acknowledgement for Liver Transplant' with the patient. The discussion included purpose, process, testing, risks and benefits of liver transplant, risks of medical non-compliance, information concerning PHS criteria for Increased Risk Donor, and information regarding donation after cardiac death (DCD). The patient signed and returned the document at the time of the class. "

							If objRS2("MultipleListing") then note = note & "<br><br>I discussed the UNOS Multiple Listing and Waiting Time Transfer with the patient. The patient signed and returned the document at the time of the class. "
							If objRS2("LabsForMeld") then note = note & "I discussed the UNOS brochure 'Questions and Answers about Meld-Peld' with the patient."

							If objRS2("UWBehaviorPolicy") then note = note & "<br><br>I discussed the University of Washington Medical Center Behavior Policy. The patient signed and returned the document at the time of the class. "
							If objRS2("UNOSLetterCopy") then note = note & "A copy of the UNOS letter of patient services, data access and transplant policy was given to the patient."



							If objRS2("WebsitesForLearning") then note = note & "<br><br>Websites for patient learning and resources were also provided."

							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")


							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If


					If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Pre-tx Class" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Liver Transplant Class Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							If objRS2("NoPatientatEdu") then
								PeopleAtEdu=""
								If objRS2("SpouseatEdu") then  PeopleAtEdu = " patient's spouse, "&objRS2("SpouseEdu")
								If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" patient's mother, "&objRS2("MotherEdu")
								If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" patient's father, "&objRS2("FatherEdu")
								If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" patient's son(s), "&objRS2("SonEdu")
								If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" patient's daughter(s), "&objRS2("DaughterEdu")
								If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&"  other(s), "&objRS2("OtherEdu")

								note = note & "<p>The "&PeopleAtEdu&" attended the Pre-Transplant Class including the Pharmacy presentation. "

							Else

								PeopleAtEdu=""
								If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
								If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
								If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
								If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
								If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
								If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

								note = note & "<p>The patient "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" attended the Pre-Transplant Class including the Pharmacy presentation. "
							End If

							If objRS2("ReviewObjectives") then note = note & "The Class is provided as part of the evaluation process to insure a safe outcome and preparation for transplant listing. "

							If objRS2("MultiDisciplCare") then note = note & "<br><br>We discussed the team approach to the transplant care process within the University Liver Transplant Program. Current patient outcome statistics were presented. "

							If objRS2("CoordContact") and objRS2("AppointLine") then note = note & "<br><br>We discussed telephone contacts including Transplant Coordinator office telephone numbers and appointment scheduling telephone numbers. "
							If objRS2("EmergencyNum") then note = note & "We reviewed what are the appropriate uses of the Transplant Coordinator on call line and who to contact in case of an emergency including the use of the 911 Emergency system. "

							If objRS2("AcutevsChronic") then note = note & "<br><br>We discussed acute versus chronic disease processes responsible for end stage liver disease. "
							If objRS2("SignsCirrhosis") then note = note & "We discussed what patients could anticipate as their disease progresses while waiting for liver transplant. "

							If objRS2("EvalTiming") then note = note & "<br><br>The Transplant Evaluation process was discussed in detail. The discussion included how the determination was made to begin the evaluation, "
							If objRS2("PurposeTesting") then note = note & "the purpose of the evaluation, "
							If objRS2("TestsRequired") then note = note & "what medical tests could be expected, "
							If objRS2("IntvsExtStudies")  then note = note & "what testing could be completed through their primary care physician office. "
							if objRS2("PtContractAgreemt") then note = note & "I emphasized the importance of adherence to medical requests."
							if objRS2("Compliance") then note = note & "<br><br>We discussed in detail the University of Washington no tolerance policy of use of drugs or alcohol. Random drug and alcohol screens were discussed. An automatic denial for transplant was discussed in the event there was either a positive screen or failure to complete to screen as requested."

							if objRS2("MultipleListing") then note = note & "<br><br>I explained the multiple listing policy by UNOS and gave an information brochure regarding the said policy. "
							If objRS2("PtAcknowledgmt") then note = note & "I discussed the 'The Patient Acknowledgement for Liver Transplant'. The discussion included purpose, process, testing, risks and benefits of liver transplant, risks of medical non-compliance, information concerning PHS criteria for Increased Risk Donor, and information regarding donation after cardiac death (DCD). "


							if objRS2("AfterApproved") then note = note & "<br><br>The committee review process for transplant candidacy was discussed. We discussed what happens after the patient is approved and listed for transplant. "
							if objRS2("LabsForMELD") then note = note & "The Meld scoring system was discussed in conjunction with the timing of the required UNOS labs."

							if objRS2("PrepForCall") then note = note & "<br><br>I discussed what the patient could anticipate once he/she was called in for transplant. I explained that they could potentially be sent home when call in the event the donor organ was not transplantable. "
							if objRS2("TimeInSeattle") then note = note & "The class was informed that if they do not live in this area, they may be required to set up housing in the Seattle area for 3 months or longer if necessary. And I made the class aware of the transplant house. "
							if objRS2("LifetimeImmuno") then note = note & "Once the patient is ready for discharge, the class was informed of the need to take life time immunosuppression."

							if objRS2("Complication") then note = note & "<br><br>Potential short term and long term medical complication risks were discussed."
							If objRS2("UWSelectionCriteria") then note = note & "<br><br>The UWMC Selection Criteria for Liver Transplantation was discussed with all participants."

							if objRS2("FurtherLToxicity") then note = note & "<br><br>The class was instructed to avoid herbal supplements secondary to the hepato-toxic to the liver. The class was also instructed what foods to avoid."

							If objRS2("WebsitesForLearning") then note = note & "<br><br>Websites for patient learning and resources were also provided."
							if objRS2("SRTRData") then note = note & "<br><br>We discussed the current outcome data provided by SRTR."
							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")


							note = note & "<br><br>The patient(s) and caregiver(s) present verbalized understanding the information provided during the class. They verbalized that all questions had been answered to their satisfaction."

							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If

						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Hosp Discharge Teaching" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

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
							If objRS2("EmergencyNum") and objRS2("Readmission") then note = note & "We reviewed what are the appropriate uses of the Transplant Coordinator on call line, who to contact in case of an emergency, use of the paging operator, readmissions and the use of the emergency room. "

							If objRS2("RefillContact") then note = note & "<br><br>I discussed the process of how to obtain refill of pain medications if necessary."
							If objRS2("NopostDriving") then note = note & "The patient was informed that there is no driving for a minimum of 2-3 months secondary to narcotic use and safety post transplant."

							If objRS2("LifetimeImmuno") then note = note & "<br><br>I discussed life-time immunosuppression and what it does to the body's immune system. "
							If objRS2("Rejection") then note = note & "The discussion included rejection and graft dysfunction as a result of inadequate or sub-optimal immunosuppression levels. "

							If objRS2("ImmunoTiming") then note = note & "<br><br>I discussed the need for accurate timing of taking their immunosuppression/drugs daily, "
							If objRS2("CoordinateImmuno") then note = note & "how to coordinate with lab draws and clinic visits."

							if objRS2("ImmunoSideEffects") then note = note & "<br><br>I discussed the potential side effects of the prescribed immunosuppressant agents currently being used including renal insufficiency, night sweats, tremors, hypertension, hyperglycemia, nausea, vomiting, diarrhea, pancytopenia, hair growth or loss and seizures."

							if objRS2("Temperature") then note = note & "<br><br>I discussed patient warning signs to be aware of in order to update their coordinator or On-Call staff about including temperatures greater than 101, "
							If objRS2("NotKeepingMeds") then note = note & "inability to keep their medications down, "
							If objRS2("WoundCare") then note = note & "wound care, "
							If objRS2("UrinationPain") then note = note & "inability to void or painful urination, "
							If objRS2("ShortBreath") then note = note & "shortness of breath, "
							If objRS2("Vomiting") then note = note & "vomiting or diarrhea greater than 24 hours, "
							If objRS2("AcuteAbdPain") then note = note & "acute abdominal pain, "
							If objRS2("ConditionChange") then note = note & "sudden changes in condition, "
							If objRS2("NeuroComplaints") then note = note & "neurological complaints of new onset of worsening severity, "
							If objRS2("WhenCall911") then note = note & "and when to call 911. "

							if objRS2("NutritionPlan") then note = note & "<br><br>I discussed following the recommendations made by the inpatient/outpatient nutritionists their evaluation and plan. "

							if objRS2("NoOTC") and objRS2("Tylenol") then note = note & "<br><br>I discussed the avoidance of herbal supplements and OTC drugs except Tylenol up to 2 grams per day, "
							If objRS2("NoNonSteroids") then note = note & "no use of non-steroidals. "
							If objRS2("Insulin") then note = note & "We reviewed the use of insulin, timing of testing and dosing. "
							If objRS2("Narcotics") then note = note & "I discussed how to obtain refill of narcotics. "

							if objRS2("HandWash") then note = note & "<br><br>I discussed the coordination of the activities of daily living, hand washing, "
							If objRS2("ShowerWound") then note = note & "daily bathing and incision care. "
							If objRS2("BPandTemp") then note = note & "The discussion included taking twice daily blood pressures and temperatures. "
							If objRS2("SexActivity") then note = note & "We discussed sexual activity "
							If objRS2("Pregnancy") then note = note &"and pregnancy. "
							If objRS2("FoodstoAvoid") then note = note &"Food and activities to avoid were also reviewed."

							if objRS2("Exercise") then note = note & "<br><br>I discussed the need to be out of the house three times per day walking and increasing the patient's endurance.It was recommended for safety purpose that a family member participate in the out of the house walking activity. The patient was instructed to follow PT/OT evaluation and recommendations."

							if objRS2("CoordOfCare") then note = note & "<br><br>I discussed with the patient and caregiver the potentiality of the discharge process and home care process becoming overwhelming. The Coordinator encouraged the patient and family to call the coordinator, social worker, emergency line or discuss with the physician at time of the visit."

							if objRS2("NotifyTestResults") then note = note & "<br><br>You will be contacted by phone and/or letter by the Transplant Team with your laboratory results and /or immunosuppression medication changes."

							if objRS2("ClinicFreq") then note = note & "<br><br>I discussed the potential frequency of clinic appointments and laboratory testing. We discussed when and where their first clinic appointment will occur. "
							If objRS2("BringtoFUclinic") then note = note & "We reviewed what they are required to bring with them each time he/she comes to the clinic including the medication list, medications including insulin and syringes, medication box, vital signs records and breakfast snacks."

							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")

							note = note & "<br><br>The patient and caregivers verbalized understanding of their medication regime, laboratory and clinic schedules, potential complications to be aware of and how to reach staff in case of emergency. The patient and caregivers stated that they felt safe to be discharged at this time. The patient verbalized that all questions had been answered to their satisfaction."
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						If objRS2("EduAuthenticatedBy")=objRS2("EmployFName")&" "& objRS2("EmployLName") and objRS2("EducationType")="Post-tx Checkout Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Post-Transplant Clinic Checkout Teaching"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")

							PeopleAtEdu=""
							If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
							If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
							If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
							If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
							If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
							If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

							note = note & "<p>Today "&objRS2("EducationDate")&", "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu
							If objRS2("EducationFormat")="Class" then note = note & " attended the Transplant Clinic Discharge Class presentation in preparation for a safe and successful transition back to his local provider. "
							If objRS2("EducationFormat")="One on one" then note = note & " received an one on one Transplant Educational Discharge session in preparation for a safe and successful transition back to his local provider. "
							note = note & "<br><br>Over the course of "&objRS2("EducationMinutes")&" minutes, Post Transplant Patient Guidelines were discussed."

							If objRS2("CoordContact") and objRS2("AppointLine") then note = note & "<br><br>We re-reviewed key telephone contacts within the Transplant Program including contacting their Nurse Coordinator, Patient Care Coordinator for scheduling appointments "
							If objRS2("EmergencyNum")  then note = note & "and when to use the Emergency On-Call line. "
							If objRS2("WhenCall911") then note = note & "We discussed clinical reasons to access the 911 Emergency Systems. "
							note = note & "The importance of ongoing communication was identified as one of the key elements in their success in transitioning home."

							if objRS2("NotifyTestResults") then note = note & "<br><br>You will be contacted by phone and/or letter by the Transplant Team with your laboratory results and /or immunosuppression medication changes."


							If objRS2("LocalProvider") then note = note & "<br><br>We discussed the need to schedule an appointment with their local physician within two weeks. "
							If objRS2("LocalSchedule") then note = note & "We provided a laboratory and clinic time line schedule for local care. "
							If objRS2("FUAppoint") then note = note & "The patient understands that they will be returning to the Transplant Clinic in 3 months for routine follow-up. "
							If objRS2("Readmission") then note = note & "In the event that the patient experiences a significant clinical issue, the patient understands the need to be hospitalized here at the University. "

							if objRS2("HandWash") then note = note & "<br><br>Good hand washing was re-reviewed as the main means of protection against infection. "

							If objRS2("BPandTemp") then note = note & "<br><br>We discussed current clinical recommendations for taking temperatures and blood pressures daily for lifetime. "
							if objRS2("Temperature") then note = note & "We reviewed fevers and what they should do if they occur, "
							if objRS2("Infections") then note = note & "potential viral and fungal infections, "
							if objRS2("DentalCare") then note = note & "dental care prophylaxis, "
							if objRS2("SkinCare") then note = note & "annual Dermatology visits, sun screen usage, "
							if objRS2("Immunization") then note = note & "immunizations, "
							if objRS2("Traveling") then note = note & "and travel outside of the country. "

							If objRS2("Pregnancy") then note = note &"<br><br>We re-reviewed the impact of immunosuppression and potential future pregnancies risks. "
							If objRS2("LifetimeImmuno") then note = note & "<br><br>We discussed life-time immunosuppression and what it does to the body's immune system. "
							If objRS2("Rejection") then note = note & "The discussion included rejection and graft dysfunction as a result of inadequate or sub-optimal immunosuppression levels. "

							If objRS2("ImmunoTiming") then note = note & "<br><br>We discussed the need for accurate timing of taking their immunosuppression/drugs daily, "
							If objRS2("CoordinateImmuno") then note = note & "how to coordinate with lab draws and clinic visits."

							if objRS2("ImmunoSideEffects") then note = note & "<br><br>We discussed the potential side effects of the prescribed immunosuppressant agents currently being used including renal insufficiency, night sweats, tremors, hypertension, hyperglycemia, nausea, vomiting, diarrhea, pancytopenia, hair growth or loss, seizure, elevated lipids, cancer, osteoporosis."
                            
                            If objRS2("Allergies") then note = note & "<p>I reviewed the current allergies listed in the Medication Reconciliation with "&PatientTitle&" "&objRS2("LastName")&" for accuracy."
                            If objRS2("MedPrescribed") then note = note & " I explained the indication and timing of the new medication(s) prescribed by the attending in the clinic today."
                            
							If objRS2("CancerSurveillance") then note = note &"<br><br>We re-reviewed the need for ongoing cancer surveillance and the timing of protocol abdominal cat scans. "
							If objRS2("LocalImmunoCare") then note = note & "We discussed that we will be working closely with their local care team in care management options."

							if objRS2("LifestyleChanges") then note = note & "<br><br>Lifestyle changes were re-reviewed including the need to exercise daily, no tobacco, alcohol or illicit drug usage. "
							If objRS2("RisksofActivities") then note = note & "Recommendations and risks regarding activities including caring for pets, gardening, hunting, employment or construction were discussed."

							If objRS2("Narcotics") then note = note & "<br><br>The patient was informed that all future prescriptions refills must be completed by their local physicians except for their immunosuppression drugs. "

							if objRS2("SRTRData") then note = note & "<br><br>The patient was provided current outcome data from SRTR/UWMC."
							if objRS2("DischargeQuiz") then note = note & "<br><br>The patient completed the clinic discharge post education quiz. "
                            if objRS2("SatisfactionSurvey") then note = note & "<br><br>The Satisfaction Survey was given to the patient. "
                            if objRS2("QualitySurvey") then note = note & "<br><br>The Quality of Life Survey was given to the patient. "
                            if objRS2("Post3mosAgreemnt") then note = note & "<br><br>The patient signed the Post Care Agreement at 3 months. "
                            
							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")

							note = note & "<br><br>The patient and caregivers asked appropriate questions. They verbalized their understanding of the process of transitioning back to their local physicians. They verbalized their understanding their coordinator will be mailing all clinical and transitional care information to ther local physicians. They also verbalized of their care requirements including laboratory schedule, drug regimes and clinic visits. Prior to discharge from the clinic, the patient verbalized their desire to return to their local area. "
							If objRS2("EducationFormat")="Class" then note = note & "The patient and caregivers demonstrated their understanding by completing the Clinic Discharge Quiz. "
							note = note & "The patient verbalized that all questions had been answered to their satisfaction."
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						If  objRS2("EducationType")="Outpatient Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Liver Transplant Outpatient Education"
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

							note = note & "<p>Today "&FormatDateTime(objRS2("EducationDate"),1)&", I spent "&objRS2("EducationMinutes")&" minutes with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" meeting one on one prior to the physician visit."
                            If Len(objRS2("BarriersLearning"))>0 then note = note & "<p>Barriers to learning: "&objRS2("BarriersLearning")&"."

                            If Len(objRS2("VitalSigns"))>0 then note = note & "<p>Vital Signs: "&objRS2("VitalSigns")
                            
							If objRS2("CurrentConcerns") then note = note & "<p>To prepare "&PatientTitle&" "&objRS2("LastName")&" for the visit with our physician, I reviewed and listed the patient's current medical concerns, "
                            If objRS2("PainStatus") then note = note & "including the patient's perceived current pain status."
                            
                            If objRS2("Allergies") then note = note & "<p>I reviewed the current allergies listed in the Medication Reconciliation with "&PatientTitle&" "&objRS2("LastName")&" for accuracy."
                            If objRS2("MedPrescribed") then note = note & " I explained the indication and timing of the new medication(s) prescribed by the attending in the clinic today."
                            
                            If objRS2("NonCompliance") then note = note & "<p>I reconfirmed "&PatientTitle&" "&objRS2("LastName")&"'s understanding of the risk of non-compliance (rejection, graft failure, poor health)."
                                                                               
                            If objRS2("ImmunoRegime") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&"'s current immune-suppression regime was confirmed with Orca's Pharmacy Reconciliation records. "
                            If objRS2("MedCoverage") then note = note & "I confirmed with the patient there are not any financial issues related to obtaining the immuno-suppressive medications."
                            
                            If objRS2("LabResults") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&" was given the opportunity to review the laboratory results and then provided a hard copy of the lab values."
                                                        
                            If objRS2("Infection") then note = note & "<p>Education was provided regarding the means of protection against infection, including lifetime changes. "
                            If objRS2("ExerciseDaily") then note = note & "The need for daily exercise was emphasized."
                            
                            If objRS2("OngoingCom") then note = note & "<p>I reviewed the importance of ongoing communication with the Transplant Team.  I confirmed the patient's understanding of key telephone contacts for both urgent and routine calls."
                            
                            
                            If objRS2("NextVisit") then note = note & "<p>The patient was given a time for the next scheduled visit with a lab slip.  The patient verbalized understanding of the plan."
                            
                            If objRS2("Brochure3mos") then note = note & "<p>"&PatientTitle&" "&objRS2("LastName")&" was given the Three-Month Checkout Patient Education Brochure which provides an explanation of the process and required testing for transitioning back to the local provider.  The patient verbalized understanding of the plan."
                               
							If objRS2("TestsOrdered") then note = note & "<p>Additional tests ordered by the physician and scheduled for "&PatientTitle&" "&objRS2("LastName")&" in clinic were: "&objRS2("TestsComment")&"."
                            
																					
							If Len(objRS2("Comments"))>0  then note = note & "<p>We discussed "&objRS2("Comments")&"."
							
							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						
						If  objRS2("EducationType")="Interdisciplinary Rounding Note" then
						
						    

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select AdmitDate from InPatients Where PatientID ="&Request.QueryString("ID")&"  Order by AdmitDate desc", Oconn, 1, 3
							if not objRS3.EOF then
							note = note & "<br>Admit Date: "&objRS3("AdmitDate")
							End if
							objRS3.Close
							Set objRS3 = Nothing
							
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select TxDate from Transplants Where PatientID ="&Request.QueryString("ID")&"  and LiverType is not null Order by TxDate desc", Oconn, 1, 3
							if not objRS3.EOF then
							note = note & "<br>Transplant Date: "&objRS3("TxDate")
							End if
							objRS3.Close
							Set objRS3 = Nothing
							
							note = note & "<br><br>Nurse Education Note: Liver Transplant Interdisciplinary Rounding Note"
							note = note & "<br>Rounding Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							if Request.Form("Action") = "Save and Authenticate" then
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
                            End If

							
							If objRS2("SeenRN") then note = note & "<p>The patient was seen in Liver Transplant Interdisciplinary Rounding on "&objRS2("EducationDate")&". Patient was provided the following education in writing and reviewed with the nurse coordinator. Standing lab orders and nurse coordinator information was provided."
                            If objRS2("NotSeenRN") then note = note & "<p>The patient was here in LTFU clinic today. Patient was provided with education in writing and with coordinators contact information. Standing lab orders was provided."
                                
                            note = note & "<p><b>Attendance on Inpatient Round: </b>"
                            If objRS2("Surgeon") then note = note & "<br>Surgeon"
                            If objRS2("PA") then note = note & "<br>Physician Assistant"
                            If objRS2("Pharmacist") then note = note & "<br>Pharmacist"
                            If objRS2("Hepatologist") then note = note & "<br>Hepatologist"
                            If objRS2("NC") then note = note & "<br>Clinical Nurse Coordinator"
                            If objRS2("Nephrologist") then note = note & "<br>Nephrologist"
                            If Len(objRS2("OtherEdu"))>0 then note = note & "<br>"&objRS2("OtherEdu")
                            
                            note = note &"<p><b>Discharge Status/Plan: </b>"
                            note = note & "<br>Mobility: "
                            If objRS2("MobileIndpt") then note = note & "Independent "
                            If objRS2("MobileWorkingPT") then note = note & "Working with Physical Therapy "
                            If objRS2("MobileWorkingOT") then note = note & "Working with Occupational Therapy "
                            
                            note = note & "<br>Nutrition: "
                            If objRS2("OralDiet") then note = note & "Tolerating oral diet "
                            If objRS2("TubeFeed") then note = note & "Tube feeds "
                            If objRS2("TPN") then note = note & "Total parenteral nutrition "
                            
                            note = note & "<br>Pain Control: "
                            If objRS2("PCA") then note = note & "Patient-controlled analgesia "
                            
                            If Len(objRS2("Comments"))>0  then note = note & "<p>"&objRS2("Comments")&"."
														
							note = note & "<p>This information was provided by: <br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "<br></html>"
							response.Write note

						End If
						
						If  objRS2("EducationType")="LTFU Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Liver Transplant Long Term Followup Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							if Request.Form("Action") = "Save and Authenticate" then
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
                            End If

							
							If objRS2("SeenRN") then note = note & "<p>The patient was seen in LTFU clinic today. Patient was provided the following education in writing and reviewed with the nurse coordinator. Standing lab orders and nurse coordinator information was provided."
                            If objRS2("SeenMA") then note = note & "<p>The patient was seen in LTFU clinic today. Patient was provided the following education in writing and reviewed with the medical assistant."
                            If objRS2("NotSeenRN") then note = note & "<p>The patient was here in LTFU clinic today. Patient was provided with education in writing and with coordinators contact information. Standing lab orders was provided."
                                
                            note = note & "<p><b>Lab monitoring: </b>Unless otherwise instructed, you should have your blood drawn and results forwarded to the transplant team every 3 months. This allows us to monitor your immunosuppression levels, your liver function and other labs that may be affected by your medications. It is very important for us to follow these for life to ensure the best possible outcome after your transplant. Labs should be drawn prior to the normal time you take your immunosuppressive medication (Tacrolimus, Cyclosporine)."
                            
                            note = note &"<p><b>Immunosuppression: </b>Your immunosuppressive medication should be taken at the same time each day with 12 hours in between each dose. Labs should be drawn just prior to the normal time you take your medication. If you take your medication at a time other than 8am and and 8pm please notify your transplant coordinator for documentation in your medical record."
                            
                            note = note &"<p><b>Medication refills: </b>We will continue to prescribe your immunosuppression medications. For any refills please have your pharmacy either electronically request refills or have the refill requests faxed to (206)598-5976."
                            
                            note = note &"<p><b>Follow up with PCP/Local MD: </b>We recommend seeing your local provider every 3-6 months.  You should keep up to date on all annual testing recommended for your age group (colonoscopy, mammograms, etc.).  Common complications post-transplant such as high blood pressure, diabetes, hyperlipidemia, and obesity need to be followed by and treated by your local provider.  All new medications should be reported to your transplant coordinator."
                            
                            note = note &"<p><b>Dental Care: </b>Continue to have your routine exams and cleanings with your dentist.  For prophylaxis recommendations your dentist should refer to the American Heart Association guidelines." 
							
							note = note &"<p><b>Dermatology: </b>We recommend that you follow with a dermatologist yearly for skin exams. You are at a higher risk for skin cancers post transplant. Sunscreen (SPF 35 or greater) should be worn routinely. "
																					
							note = note &"<p><b>Vaccinations: </b>We recommend that you keep up to date with all vaccinations. This includes an annual flu shot, a tetanus booster every 10 years, and the pneumonia vaccine as recommended. You cannot have any live virus vaccinations. For any vaccines required for traveling we recommend seeing a travel clinic for appropriate recommendations."
														
							note = note &"<p><b>Guidelines for Taking Medicines: </b>Here is a list of the basics about taking medicines:"
							note = note &"<br>Take <b>only</b> the medicines prescribed for you by your doctor."
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Take your medicines only as prescribed.  Do not take any new medicines without talking with your doctor, transplant coordinator,  or pharmacist.  Do not increase or decrease your dose or stop taking a medicine without consulting your doctor or transplant coordinator.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> If you accidentally miss or skip a dose of medicine, do <b>not</b> double-up. Call your transplant coordinator or doctor for further instructions. </li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> We advise that you do not take over-the-counter or prescribed herbal, natural, or nutritional supplements without talking to your transplant providers.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Know the side effects of your medicines and report them to your doctor or transplant nurse coordinator if they occur.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>Avoid these while taking immunosuppressive drugs: </b>"
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Grapefruit  , pomegranate, star fruit.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Non-steroidal anti-inflammatories, such as ibuprofen, (Advil, Motrin) and naproxen (Aleve).</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Herbal natural medicines, and dietary supplements.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>Plants and Gardening: </b>Wear heavy gloves after transplant while you are gardening to avoid direct contact with the soil. Dirt carries fungus and bacteria. Wear a mask while gardening/working in the yard. "
							
							note = note &"<p><b>Smoking: Do not smoke. </b>Also, avoid secondhand smoke."
							note = note &"<p><b>Alcohol: Do not drink alcohol. </b>It is harmful to your liver."
							note = note &"<p><b>Marijuana or illicit Drugs: Do not use drugs or marijuana in any form. </b>"
							
							note = note &"<p><b>Food safety is important after transplant. Keep these tips in mind:</b>"
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Wash your hands in warm soapy water before eating or preparing food.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Keep raw and cooked food separated in the refrigerator and during meal preparation.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Cook food to the right temperature.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Refrigerate leftovers within 2 hours after cooking.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>There are some foods that are always unsafe to eat after transplant:</b>"
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Unpasteurized juices, ciders, milk and cheeses.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Raw bean sprouts, alfalfa, radish and others.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Raw or undercooked meat, like rare hamburger or steak.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Undercooked eggs.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Raw seafood, oysters, sushi, sashimi.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>Websites on Food safety:</b><br><u>www.foodsafety.gov</u>(food safety information from the United States government), <u>www.fightbac.org</u>"
							
							note = note &"<p><b>Pet safety tips:</b>"
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Patients who have received an organ transplant are more likely to get infections from animals because of their weak immune systems.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Wash your hands thoroughly with running water and soap after handling animals. Please avoid any contact with animal feces.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>Caring for your pet:</b>"
							note = note &"<br><ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> Please check with your veterinarian regarding live vaccines.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> If your pet receives a live vaccine, please make arrangements to avoid contact with your pet for about one week.</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> If you are considering adopting a cat or dog, please choose one that is 1 year or older. (Kittens and puppies are more likely to scratch and bite and are more apt to spreading infections.)</li>"
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> If your pet becomes ill and/or has diarrhea, please seek veterinary care as soon as possible. Many illness associated with diarrhea in animals can easily be transmitted to people who are immunosuppressed.</li>"
							note = note &"</ul>"
							
							note = note &"<p><b>Contact Information:</b>"
							note = note &"<ul style='margin-top:0in' type=disc><li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> <b>Nurse Coordinators:</b>"
							note = note &"<br> Jennifer Boyer, RN and Diana Miller, RN. Phone: 206-598-4920, Fax: 206-598-59766</li>"
							
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> <b>Patient Care Coordinator:</b>"
							
							note = note &"<br> Karisa Johnson. Phone: 206-598-4920, Fax: 206-598-5976</li>"
						
													
							note = note &"<li class=MsoNormal style='mso-list:l0 level1 lfo1;tab-stops:list .5in'> <b>After hours or Holiday emergency line:</b><br> To page the on-call team: 206-598-6190</li>"
							note = note &"</ul>"
							
														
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

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form action="nursingLEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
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



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0 Order by EmployLName, EmployFName", Oconn, 1, 3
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text1"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text2"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox1">Only Patient</td>
								<td ></td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox2">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text3"></td>

						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox3">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text4"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox5">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text6"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox6">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text7"></td>
								<td ><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox4">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text5"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox7">Other(s):<input type=text name=txtOtherEdu  size=69 value="<%=objRS2("OtherEdu")%>" ID="Text8"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text9">
								minutes spent with patient discussing Liver transplant.
								<Select name="txtEducationFormat" ID="Select5">
											<Option <% If objRS2("EducationFormat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EducationFormat")="One on one" Then Response.Write "Selected"%>>One on one
											<Option <% If objRS2("EducationFormat")="Class" Then Response.Write "Selected"%>>Class
											</Select></td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2"><input type=checkbox name="txtUWProtocol" value=1 <%if objRS2("UWProtocol") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Work-up process within the UW guidelines</td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Contacts:</font></p></td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" >
								<%end If%>
							</td>
							<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Tx coordinator phone and fax</td>
						<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>> Appointment line</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtTimeCompleteOutsideWU" value=1 <%if objRS2("TimeCompleteOutsideWU") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Time frames to complete outside work-up</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation Process:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPurposeEval" value=1 <%if objRS2("PurposeEval") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Purpose of the evaluation</td>
						<td><input type=checkbox name="txtTesting" value=1 <%if objRS2("Testing") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Testing/Blood drawn at UW</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPCCTesting" value=1 <%if objRS2("PCCTesting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Testing at primary care physician</td>
							<td><input type=checkbox name="txtTxCandidacy" value=1 <%if objRS2("TxCandidacy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Anticipations of transplant candidacy</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtAddtestsVisits" value=1 <%if objRS2("AddtestsVisits") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Additional testing and visits required</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW's Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtUseDrugsEtoh" value=1 <%if objRS2("UseDrugsEtoh") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >No tolerance use of drugs and alcohol</td>
						<td><input type=checkbox name="txtSignAbstAgreemt" value=1 <%if objRS2("SignAbstAgreemt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Agreement for abstinance signed and filed</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTalkRandomScreen" value=1 <%if objRS2("TalkRandomScreen") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Discussed random screenings</td>
						<td><input type=checkbox name="txtConsentRandomScreen" value=1 <%if objRS2("ConsentRandomScreen") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Consent to random screening at this visit</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtDenialPosScreen" value=1 <%if objRS2("DenialPosScreen") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Tx denial if positive screening or failure to complete screening</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPossibleSmokingCessation" value=1 <%if objRS2("PossibleSmokingCessation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Possible smoking cessation</td>
						<td><input type=checkbox name="txtResourcesSmokingCessation" value=1 <%if objRS2("ResourcesSmokingCessation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Resources for smoking cessation</td>
							</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSelectionCommitteeProcess" value=1 <%if objRS2("SelectionCommitteeProcess") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Selection committee review process</td>
						<td><input type=checkbox name="txtUWSelectionCriteria" value=1 <%if objRS2("UWSelectionCriteria") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UWMC Selection Criteria for Liver Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWebsitesForLearning" value=1 <%if objRS2("WebsitesForLearning") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Websites for patient learning and resources</td>
							<td><input type=checkbox name="txtPtAcknowledgmt" value=1 <%if objRS2("PtAcknowledgmt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox60">"Patient Acknowledgement for Liver Tx" given</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMultipleListing" value=1 <%if objRS2("MultipleListing") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >"Multiple Listing Policy" given</td>
							<td><input type=checkbox name="txtLabsForMeld" value=1 <%if objRS2("LabsForMeld") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Meld/Peld Scoring system</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtUWBehaviorPolicy" value=1 <%if objRS2("UWBehaviorPolicy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >"UWMC Behavior Policy" given</td>
							<td><input type=checkbox name="txtUNOSLetterCopy" value=1 <%if objRS2("UNOSLetterCopy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UNOS letter of patient services given</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate">
										<Input Type="reset" Value="Reset">
									<%Else%>
										<input type=submit name="Action" value="Save" >
										<input type=submit name="Action" value="Save and Authenticate" >
										<Input Type="reset" Value="Reset">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Only patient</td>
								<td ></td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>

						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td ><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing Liver transplant. <%=objRS2("EducationFormat")%></td>
						</tr>
						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2"><%if objRS2("UWProtocol") then Response.Write "&#9632"%>Work-up process within the UW guidelines</td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Contacts:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("CoordContact") then Response.Write "&#9632"%>Tx coordinator phone and fax</td>
							<td><%if objRS2("AppointLine") then Response.Write "&#9632"%>Appointment line</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("TimeCompleteOutsideWU") then Response.Write "&#9632"%> Time frames to complete outside work-up</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation Process:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PurposeEval") then Response.Write "&#9632"%>Purpose of the evaluation</td>
						<td><%if objRS2("Testing") then Response.Write "&#9632"%>Testing/Blood drawn at UW</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PCCTesting") then Response.Write "&#9632"%>Testing at primary care physician</td>
							<td><%if objRS2("TxCandidacy") then Response.Write "&#9632"%>Anticipations of transplant candidacy</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("AddtestsVisits") then Response.Write "&#9632"%>Additional testing and visits required</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW's Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("UseDrugsEtoh") then Response.Write "&#9632"%>No tolerance use of drugs and alcohol</td>
						<td><%if objRS2("SignAbstAgreemt") then Response.Write "&#9632"%>Agreement for abstinance signed and filed</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TalkRandomScreen") then Response.Write "&#9632"%>Discussed random screenings</td>
						<td><%if objRS2("ConsentRandomScreen") then Response.Write "&#9632"%>Consent to random screening at this visit</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("DenialPosScreen") then Response.Write "&#9632"%>Tx denial if positive screening or failure to complete screening</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PossibleSmokingCessation") then Response.Write "&#9632"%>Possible smoking cessation</td>
						<td><%if objRS2("ResourcesSmokingCessation") then Response.Write "&#9632"%>Resources for smoking cessation</td>
							</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("SelectionCommitteeProcess") then Response.Write "&#9632"%>Selection committee review process</td>
						<td><%if objRS2("UWSelectionCriteria") then Response.Write "&#9632"%>UWMC Selection Criteria for Liver Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WebsitesForLearning") then Response.Write "&#9632"%>Websites for patient learning and resources</td>
						<td><%if objRS2("PtAcknowledgmt") then Response.Write "&#9632"%>"Patient Acknowledgement for Liver Tx" given</td>

						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("MultipleListing")  then Response.Write "&#9632"%>"Multiple Listing Policy" given</td>
							<td><%if objRS2("LabsForMeld")  then Response.Write "&#9632"%>Meld/Peld Scoring system</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("UWBehaviorPolicy")  then Response.Write "&#9632"%>"UWMC Behavior Policy" given</td>
							<td><%if objRS2("UNOSLetterCopy")  then Response.Write "&#9632"%>UNOS letter of patient services given</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" >
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
			Elseif objRS2("EducationType")="Pre-tx Class" then
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID >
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text10"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text11"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Only Patient</td>
								<td ><input type=checkbox name="txtNoPatientatEdu" value=1 <%if objRS2("NoPatientatEdu") then Response.Write "CHECKED"%> ID="Checkbox9">Patient NOT present</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox10">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text12"></td>

						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox11">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text13"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text14"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox13">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text15"></td>
								<td ><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox63">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text16"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text17"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text18">
								minutes spent with patient discussing Liver transplant.
								<Select name="txtEducationFormat" ID="Select6">
											<Option <% If objRS2("EducationFormat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EducationFormat")="One on one" Then Response.Write "Selected"%>>One on one
											<Option <% If objRS2("EducationFormat")="Class" Then Response.Write "Selected"%>>Class
											</Select></td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">

						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Introduction and Class Goals:</font></p></td>
						</tr>

						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2"><input type=checkbox name="txtReviewObjectives" value=1 <%if objRS2("ReviewObjectives") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Objectives reviewed</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit13">
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Emergency</td>
						<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Coordinators</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Appointment line</td>
							<td><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >When to access the 911 Emergency System</td>

						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UWMC Liver Care Line Providers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtMultiDisciplCare" value=1 <%if objRS2("MultiDisciplCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Multi-disciplinary approach to care</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Liver Disease:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAcutevsChronic" value=1 <%if objRS2("AcutevsChronic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Acute vs. chronic</td>
						<td><input type=checkbox name="txtSignsCirrhosis" value=1 <%if objRS2("SignsCirrhosis") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Signs and symptoms of cirrhosis</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEvalTiming" value=1 <%if objRS2("EvalTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Timing of evaluation</td>
						<td><input type=checkbox name="txtPurposeTesting" value=1 <%if objRS2("PurposeTesting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Purpose of testing</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTestsRequired" value=1 <%if objRS2("TestsRequired") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >What medical tests are required for evaluation</td>
						<td><input type=checkbox name="txtIntvsExtStudies" value=1 <%if objRS2("IntvsExtStudies") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Internal vs. external studies</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPtContractAgreemt" value=1 <%if objRS2("PtContractAgreemt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Patient contractual agreements</td>
						<td><input type=checkbox name="txtSocialSupport" value=1 <%if objRS2("SocialSupport") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Social support</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtCompliance" value=1 <%if objRS2("Compliance") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Compliance issues</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAfterApproved" value=1 <%if objRS2("AfterApproved") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >What happens when approved</td>
						<td><input type=checkbox name="txtRegionListed" value=1 <%if objRS2("RegionListed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Region listed within</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMELDSystem" value=1 <%if objRS2("MELDSystem") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Meld Scoring system</td>
						<td><input type=checkbox name="txtLabsForMELD" value=1 <%if objRS2("LabsForMELD") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Lab timing schedule based on Meld Score</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPrepForCall" value=1 <%if objRS2("PrepForCall") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Being prepared for the call</td>
						<td><input type=checkbox name="txtWhileWaiting" value=1 <%if objRS2("WhileWaiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >What to do while waiting</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtUWSelectionCriteria" value=1 <%if objRS2("UWSelectionCriteria") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox56">UWMC Selection Criteria for Liver Tx given</td>
						<td><input type=checkbox name="txtMultipleListing" value=1 <%if objRS2("MultipleListing") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox58">Multiple Listing Policy given</td>
						</tr>
						<tr>
							<td></td>
						<td><input type=checkbox name="txtPtAcknowledgmt" value=1 <%if objRS2("PtAcknowledgmt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox61">"Patient Acknowledgement for Liver Tx" given</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Post-Transplant expectations:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHospitalLOS" value=1 <%if objRS2("HospitalLOS") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Hospital LOS</td>
						<td><input type=checkbox name="txtRecoveryTime" value=1 <%if objRS2("RecoveryTime") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Expected recovery time</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTimeInClinic" value=1 <%if objRS2("TimeInClinic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Anticipated amt of time in the UWMC Transplant Clinic</td>
						<td><input type=checkbox name="txtTimeInSeattle" value=1 <%if objRS2("TimeInSeattle") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Expected amt of time to stay with the Seattle area</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Life time immunosuppression</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Potential complication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplication" value=1 <%if objRS2("Complication") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Early vs. late</td>
						<td><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Hospital readmissions</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Food and herbal substance:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtFurtherLToxicity" value=1 <%if objRS2("FurtherLToxicity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Avoidance and prevention of further liver toxicity</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtWebsitesForLearning" value=1 <%if objRS2("WebsitesForLearning") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Websites for patient learning and empowerment</td>
						<td ><input type=checkbox name="txtSRTRData" value=1 <%if objRS2("SRTRData") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">SRTR/UWMC Outcome data</td>
					</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ID="Textarea1"><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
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
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table14">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>Only patient</td>
								<td ><%if objRS2("NoPatientatEdu") then Response.Write "&#9632"%>Patient NOT present</td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632"%>Spouse: <%=objRS2("SpouseEdu")%></td>

						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("MotheratEdu") then Response.Write "&#9632"%>Mother: <%=objRS2("MotherEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632"%>Father:<%=objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632"%>Daughter(s):<%=objRS2("DaughterEdu")%></td>
								<td ><%if objRS2("SonatEdu") then Response.Write "&#9632"%>Son(s):<%=objRS2("SonEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632"%>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant. <%=objRS2("EducationFormat")%></td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table17">

						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Introduction and Class Goals:</font></p></td>
						</tr>

						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2"><%if objRS2("ReviewObjectives") then Response.Write "&#9632"%>Objectives reviewed</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("EmergencyNum") then Response.Write "&#9632"%>Emergency</td>
						<td><%if objRS2("CoordContact") then Response.Write "&#9632"%>Coordinators</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AppointLine") then Response.Write "&#9632"%>Appointment line</td>
							<td><%if objRS2("WhenCall911") then Response.Write "&#9632"%>When to access the 911 Emergency System</td>

						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UWMC Liver Care Line Providers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("MultiDisciplCare") then Response.Write "&#9632"%>Multi-disciplinary approach to care</td>
							<td></td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Liver Disease:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AcutevsChronic") then Response.Write "&#9632"%>Acute vs. chronic</td>
							<td><%if objRS2("SignsCirrhosis") then Response.Write "&#9632"%>Signs and symptoms of cirrhosis</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("EvalTiming") then Response.Write "&#9632"%>Timing of evaluation</td>
							<td><%if objRS2("PurposeTesting") then Response.Write "&#9632"%>Purpose of testing</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TestsRequired") then Response.Write "&#9632"%>What medical tests are required for evaluation</td>
							<td><%if objRS2("IntvsExtStudies") then Response.Write "&#9632"%>Internal vs. external studies</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PtContractAgreemt") then Response.Write "&#9632"%>Patient contractual agreements</td>
						<td><%if objRS2("SocialSupport") then Response.Write "&#9632"%>Social support</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Compliance") then Response.Write "&#9632"%>Compliance issues</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for transplant:</font></p></td>
						</tr>

						<tr>
							<td></td>
							<td><%if objRS2("AfterApproved") then Response.Write "&#9632"%>What happens when approved</td>
						<td><%if objRS2("RegionListed") then Response.Write "&#9632"%>Region listed within</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MELDSystem") then Response.Write "&#9632"%>Meld Scoring system</td>
						<td><%if objRS2("LabsForMELD") then Response.Write "&#9632"%>Lab timing schedule based on Meld Score</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("PrepForCall") then Response.Write "&#9632"%>Being prepared for the call</td>
						<td><%if objRS2("WhileWaiting") then Response.Write "&#9632"%>What to do while waiting</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MultipleListing") then Response.Write "&#9632"%>Multiple Listing Policy given</td>
						<td><%if objRS2("UWSelectionCriteria") then Response.Write "&#9632"%>UWMC Selection Criteria for Liver Tx given</td>
						</tr>
						<tr>
							<td></td>
						<td><%if objRS2("PtAcknowledgmt") then Response.Write "&#9632"%>"Patient Acknowledgement for Liver Tx" given</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Post-Transplant expectations:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("HospitalLOS") then Response.Write "&#9632"%>Hospital LOS</td>
						<td><%if objRS2("RecoveryTime") then Response.Write "&#9632"%>Expected recovery time</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("TimeInClinic") then Response.Write "&#9632"%>Anticipated amt of time in the UWMC Transplant Clinic</td>
						<td><%if objRS2("TimeInSeattle") then Response.Write "&#9632"%>Expected amt of time to stay with the Seattle area</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LifetimeImmuno") then Response.Write "&#9632"%>Life time immunosuppression</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Potential complication:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Complication") then Response.Write "&#9632"%>Early vs. late</td>
						<td><%if objRS2("Readmission") then Response.Write "&#9632"%>Hospital readmissions</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Food and herbal substance:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("FurtherLToxicity") then Response.Write "&#9632"%>Avoidance and prevention of further liver toxicity</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("WebsitesForLearning") then Response.Write "&#9632"%>Websites for patient learning and empowerment</td>
						<td ><%if objRS2("SRTRData") then Response.Write "&#9632"%>SRTR/UWMC Outcome data</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" >
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
			elseIf objRS2("EducationType")="Hosp Discharge Teaching" then%>
				<%If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>



					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text19"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text20"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table16">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox15">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox16">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text21"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox17">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text22"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox18">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text23"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox19">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text24"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text25"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox21">Other(s):<input type=text name=txtOtherEdu  size=69 value="<%=objRS2("OtherEdu")%>" ID="Text26"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text27">
								minutes spent with patient discussing Liver transplant.
								<Select name="txtEducationFormat" ID="Select7">
											<Option <% If objRS2("EducationFormat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EducationFormat")="One on one" Then Response.Write "Selected"%>>One on one
											<Option <% If objRS2("EducationFormat")="Class" Then Response.Write "Selected"%>>Class
											</Select></td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtClinicLocation" value=1 <%if objRS2("ClinicLocation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Clinic location</td>
						<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Clinic appt and lab time</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit12">
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox23">Emergency</td>
						<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox24">Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox22">Appointments</td>
						<td><input type=checkbox name="txtRefillContact" value=1 <%if objRS2("RefillContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox41">Prescription Refills</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoPostDriving" value=1 <%if objRS2("NoPostDriving") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox27">No driving for 2-3 months</td>

							<td ><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox25">Readmissions to the hospital</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Impact of Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox26">Medication for suppression and Life time usage</td>
						    <td><input type=checkbox name="txtRejection" value=1 <%if objRS2("Rejection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Rejection</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">How to take Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoTiming" value=1 <%if objRS2("ImmunoTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Timing of immuno dosing</td>
						<td><input type=checkbox name="txtCoordinateImmuno" value=1 <%if objRS2("CoordinateImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox32">How to coord meds on clinic days</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtImmunoAndLabs" value=1 <%if objRS2("ImmunoAndLabs") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Fasting Labs</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">What are the potential side effects of:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoPrograf" value=1 <%if objRS2("ImmunoPrograf") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Prograf or Cyclosporine</td>
						<td><input type=checkbox name="txtImmunoRapamune" value=1 <%if objRS2("ImmunoRapamune") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Rapamune</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoMyfortic" value=1 <%if objRS2("ImmunoMyfortic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Myfortic</td>
						<td><input type=checkbox name="txtImmunoCellcept" value=1 <%if objRS2("ImmunoCellcept") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Cellcept</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS2("ImmunoSideEffects") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Potential side effects of non compliance or inappropriate dosing</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinical Concers to contact your coordinator or on call line:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTemperature" value=1 <%if objRS2("Temperature") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Temperature >101F(38.0C)</td>
						<td><input type=checkbox name="txtVomiting" value=1 <%if objRS2("Vomiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Vomiting or diarrhea greater than 24 hours</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNotKeepingMeds" value=1 <%if objRS2("NotKeepingMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Inability to keep medications down</td>
						<td><input type=checkbox name="txtAcuteAbdPain" value=1 <%if objRS2("AcuteAbdPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Acute abdominal pain</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtConditionChange" value=1 <%if objRS2("ConditionChange") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Sudden changes in condition</td>
						<td><input type=checkbox name="txtUrinationPain" value=1 <%if objRS2("UrinationPain") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Inability to urinate or painful urination</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtShortBreath" value=1 <%if objRS2("ShortBreath") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Shortness of breath</td>
						<td><input type=checkbox name="txtNeuroComplaints" value=1 <%if objRS2("NeuroComplaints") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Neurological complaints</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox28">Wound Care</td>

							<td ><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Emergencies to call 911</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtNutritionPlan" value=1 <%if objRS2("NutritionPlan") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox29">Nutritionist Plan</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Other Medications:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoOTC" value=1 <%if objRS2("NoOTC") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >No OTC including herbals</td>
						<td><input type=checkbox name="txtTylenol" value=1 <%if objRS2("Tylenol") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Tylenol up to 2 Grams daily</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtNoNonSteroids" value=1 <%if objRS2("NoNonSteroids") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >No non-steroidals</td>
						<td><input type=checkbox name="txtNarcotics" value=1 <%if objRS2("Narcotics") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Refills of Narcotics</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtInsulin" value=1 <%if objRS2("Insulin") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Insulin schedule and documentation</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHandWash" value=1 <%if objRS2("HandWash") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Hand washing</td>
						<td><input type=checkbox name="txtBPandTemp" value=1 <%if objRS2("BPandTemp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtShowerWound" value=1 <%if objRS2("ShowerWound") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Shower and wound care</td>
						<td><input type=checkbox name="txtExercise" value=1 <%if objRS2("Exercise") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Exercise by PT/OT plan</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSexActivity" value=1 <%if objRS2("SexActivity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Sexual activity</td>
						<td><input type=checkbox name="txtPregnancy" value=1 <%if objRS2("Pregnancy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Pregnancy</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFoodstoAvoid" value=1 <%if objRS2("FoodstoAvoid") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Foods to avoid</td>
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtCoordOfCare" value=1 <%if objRS2("CoordOfCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Overwhelming coordination of care</td>
							<td><input type=checkbox name="txtNotifyTestResults" value=1 <%if objRS2("NotifyTestResults") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox68">Not Notified of normal test results</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtClinicFreq" value=1 <%if objRS2("ClinicFreq") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Frequency of clinic visits with labs</td>
						<td><input type=checkbox name="txtBringtoFUclinic" value=1 <%if objRS2("BringtoFUclinic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >What to bring</td>
							</tr>
							<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ID="Textarea2"><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit4">
										<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit5">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit6">
										<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table20">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table21">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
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
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant. <%=objRS2("EducationFormat")%></td>
						</tr>
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table22">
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
							<td><%if objRS2("NoPostDriving") then Response.Write "&#9632"%>No driving for 2-3 months</td>

							<td ><%if objRS2("Readmission") then Response.Write "&#9632"%>Readmissions to the hospital</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Impact of Immunosuppression:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LifetimeImmuno") then Response.Write "&#9632"%>Medication for suppression and Life time usage</td>
						    <td><%if objRS2("Rejection") then Response.Write "&#9632"%>Rejection</td>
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
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("ImmunoSideEffects") then Response.Write "&#9632"%>Potential side effects of non compliance or inappropriate dosing</td>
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
							<td colspan="2"><%if objRS2("NutritionPlan") then Response.Write "&#9632"%>Nutritionist Plan</td>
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
						<td><%if objRS2("Narcotics") then Response.Write "&#9632"%>Refills of Narcotics</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("Insulin") then Response.Write "&#9632"%>Insulin schedule and documentation</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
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
						<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Follow-up Care:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("CoordOfCare") then Response.Write  "&#9632"%>Overwhelming coordination of care</td>
							<td ><%if objRS2("NotifyTestResults") then Response.Write  "&#9632"%>Not Notified of normal test results</td>

						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("ClinicFreq") then Response.Write "&#9632"%>Frequency of clinic visits with labs</td>
						<td><%if objRS2("BringtoFUclinic") then Response.Write "&#9632"%>What to bring</td>
							</tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table23">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit7">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>



			<%End If
			Elseif  objRS2("EducationType")="Post-tx Checkout Education" then
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select3">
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text28"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text29"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table19">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox30">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox31">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text30"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox33">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text31"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox34">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text32"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox35">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text33"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox36">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text34"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox37">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text35"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text36">
								minutes spent with patient discussing Liver transplant.
								<Select name="txtEducationFormat" >
											<Option <% If objRS2("EducationFormat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EducationFormat")="One on one" Then Response.Write "Selected"%>>One on one
											<Option <% If objRS2("EducationFormat")="Class" Then Response.Write "Selected"%>>Class
											</Select></td>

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

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table24">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit14">
								<%end If%>
							</td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox40">Emergency On-Call line</td>
						<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox42">Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox43"> Scheduling Appoints</td>
						<td><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox44">911 Emergency Systems</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtNotifyTestResults" value=1 <%if objRS2("NotifyTestResults") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox69">Not notified of normal test results</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Local Follow-up:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLocalProvider" value=1 <%if objRS2("LocalProvider") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox38">Local Provider</td>
							<td ><input type=checkbox name="txtLocalSchedule" value=1 <%if objRS2("LocalSchedule") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox39">Local Care schedule</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox45">3 Months routine F/U</td>
							<td ><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox46">Readmissions to the UWMC</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHandWash" value=1 <%if objRS2("HandWash") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox74">Hand washing</td>
						<td><input type=checkbox name="txtBPandTemp" value=1 <%if objRS2("BPandTemp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox75">Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtTemperature" value=1 <%if objRS2("Temperature") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox76">Fevers</td>
						<td><input type=checkbox name="txtInfections" value=1 <%if objRS2("Infections") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox77">Viral/Fungal Infections</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtDentalCare" value=1 <%if objRS2("DentalCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox78">Dental Care</td>
						<td><input type=checkbox name="txtSkinCare" value=1 <%if objRS2("SkinCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox79">Skin Care</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunization" value=1 <%if objRS2("Immunization") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox49">Immunization</td>
						<td><input type=checkbox name="txtTraveling" value=1 <%if objRS2("Traveling") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox50">Traveling</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtCancerSurveillance" value=1 <%if objRS2("CancerSurveillance") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox47">Cancer Surveillance</td>
						<td><input type=checkbox name="txtPregnancy" value=1 <%if objRS2("Pregnancy") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox48">Pregnancy risks</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Immunosuppression Drug Management:</font></p></td>
						</tr>

						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox62">Medication for suppression and Life time usage</td>
							<td><input type=checkbox name="txtRejection" value=1 <%if objRS2("Rejection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox65">Rejection</td>
						</tr>


						<tr>
							<td></td>
							<td><input type=checkbox name="txtImmunoTiming" value=1 <%if objRS2("ImmunoTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox66">Timing of immuno dosing</td>
						<td><input type=checkbox name="txtCoordinateImmuno" value=1 <%if objRS2("CoordinateImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox67">How to coord meds on clinic days</td>
						</tr>

						<tr>
							<td></td>
							<td ><input type=checkbox name="txtImmunoSideEffects" value=1 <%if objRS2("ImmunoSideEffects") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox57">Common side effects</td>
							<td><input type=checkbox name="txtLocalImmunoCare" value=1 <%if objRS2("LocalImmunoCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox53">Helping local management</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNarcotics" value=1 <%if objRS2("Narcotics") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox51">Local drug refills except immunosuppression</td>
						    <td><input type=checkbox name="txtAllergies" value=1 <%if objRS2("Allergies") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox121">Allergies in meds reconciliation</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMedPrescribed" value=1 <%if objRS2("MedPrescribed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox122">New meds prescribed by MD</td>
						    <td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Long Term Lifestyle:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtLifestyleChanges" value=1 <%if objRS2("LifestyleChanges") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox54">Lifestyle changes</td>
							<td><input type=checkbox name="txtRisksofActivities" value=1 <%if objRS2("RisksofActivities") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox55">Recommendations/Risks of activities</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtSRTRData" value=1 <%if objRS2("SRTRData") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox52">SRTR/UWMC Outcome data</td>
							<td ><input type=checkbox name="txtDischargeQuiz" value=1 <%if objRS2("DischargeQuiz") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox64">Discharge post education quiz</td>
						</tr>
						<tr>
							<td></td>
							<td ><input type=checkbox name="txtSatisfactionSurvey" value=1 <%if objRS2("SatisfactionSurvey") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox70">Satisfaction Survey</td>
							<td ><input type=checkbox name="txtQualitySurvey" value=1 <%if objRS2("QualitySurvey") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox71">Quality of Life Survey</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><input type=checkbox name="txtPost3mosAgreemnt" value=1 <%if objRS2("Post3mosAgreemnt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox115">Post Care Agreement at 3 months signed</td>
							
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ID="Textarea3"><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table25">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit8">
										<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit9">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit10">
										<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table27">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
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
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant.
								 <%=objRS2("EducationFormat")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3">Functional Status:<%=objRS2("FunctionalStatus")%></td>
						</tr> 
						</table>
					<hr>


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Site:</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Telephone Numbers:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("EmergencyNum") then Response.Write "&#9632"%>Emergency On-Call line</td>
						<td><%if objRS2("CoordContact") then Response.Write "&#9632"%>Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("AppointLine") then Response.Write "&#9632"%>Scheduling Appoints</td>
						<td><%if objRS2("WhenCall911") then Response.Write "&#9632"%>911 Emergency Systems</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("NotifyTestResults")  then Response.Write "&#9632"%>Not notified of normal test results</td>

						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Local Follow-up:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LocalProvider") then Response.Write "&#9632"%>Local Provider</td>
							<td ><%if objRS2("LocalSchedule") then Response.Write "&#9632"%>Local Care schedule</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("FUAppoint") then Response.Write "&#9632"%>3 Months routine F/U</td>
							<td ><%if objRS2("Readmission") then Response.Write "&#9632"%>Readmissions to the UWMC</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Activities of Daily Living:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("HandWash") then Response.Write "&#9632"%>Hand washing</td>
						<td><%if objRS2("BPandTemp") then Response.Write "&#9632"%>Take BP and temp</td>
							</tr>

						<tr>
							<td></td>
							<td><%if objRS2("Temperature") then Response.Write "&#9632"%>Fevers</td>
						<td><%if objRS2("Infections") then Response.Write "&#9632"%>Viral/Fungal Infections</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("DentalCare") then Response.Write "&#9632"%>Dental Care</td>
						<td><%if objRS2("SkinCare") then Response.Write "&#9632"%>Skin Care</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Immunization") then Response.Write "&#9632"%>Immunization</td>
						<td><%if objRS2("Traveling") then Response.Write "&#9632"%>Traveling</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("CancerSurveillance") then Response.Write "&#9632"%>Cancer Surveillance</td>
						<td><%if objRS2("Pregnancy") then Response.Write "&#9632"%>Pregnancy risks</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Immunosuppression Drug Management:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LifetimeImmuno") then Response.Write "&#9632"%>Medication for suppression and Life time usage</td>
							<td><%if objRS2("Rejection") then Response.Write "&#9632"%>Rejection</td>
						</tr>


						<tr>
							<td></td>
							<td><%if objRS2("ImmunoTiming") then Response.Write "&#9632"%>Timing of immuno dosing</td>
						<td><%if objRS2("CoordinateImmuno") then Response.Write "&#9632"%>How to coord meds on clinic days</td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("ImmunoSideEffects") then Response.Write "&#9632"%>Common side effects</td>
							<td><%if objRS2("LocalImmunoCare") then Response.Write "&#9632"%>Helping local management</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Narcotics") then Response.Write "&#9632"%>Local drug refills except immunosuppression</td>
						    <td><%if objRS2("Allergies") then Response.Write "&#9632"%>Allergies in meds reconciliation</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MedPrescribed") then Response.Write "&#9632"%>New meds prescribed by MD</td>
						    <td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Long Term Lifestyle:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("LifestyleChanges") then Response.Write "&#9632"%>Lifestyle changes</td>
							<td><%if objRS2("RisksofActivities") then Response.Write "&#9632"%>Recommendations/Risks of activities</td>
						</tr>

						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("SRTRData") then Response.Write "&#9632"%>SRTR/UWMC Outcome data</td>
							<td ><%if objRS2("DischargeQuiz") then Response.Write "&#9632"%>Discharge post education quiz</td>
						</tr>
						<tr>
							<td></td>
							<td ><%if objRS2("SatisfactionSurvey") then Response.Write "&#9632"%>Satisfaction Survey</td>
							<td ><%if objRS2("QualitySurvey") then Response.Write "&#9632"%>Quality of Life Survey</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">UW Policy:</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2"><%if objRS2("Post3mosAgreemnt") then Response.Write "&#9632"%>Post Care Agreement at 3 months signed</td>
							
						</tr>
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit11">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
				
				Elseif  objRS2("EducationType")="Outpatient Education" then
				
				
				
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then

                Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where PatientID ="&Request.QueryString("ID")&"  and VisitDate='"&CStr(objRS2("EducationDate"))&"' " , oConn, 1, 3%>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table35">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select8">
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
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'EducationDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text46"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Education:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text47"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table36">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox96">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox97">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text48"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox98">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text49"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox99">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text50"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox100">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text51"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox101">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text52"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox102">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text53"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text54">
								minutes spent with patient discussing Liver transplant.
								</td>

						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Learning Barrier:<input type=text name=txtBarriersLearning  size=65 value="<%=objRS2("BarriersLearning")%>"></td>
						</tr>
						 <tr></tr>
						<tr><td></td>
							<td colspan="3">Functional Status:<Select name=txtFunctionalStatus >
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
					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table37">
					    <tr><td width="13%" ><p><font face="Arial Black">Vital Signs</font></p></td>
					        <%if Len(objRS2("VitalSigns"))>0 or Request.Form("Action") = "Check-all" then %>
					            <td><textarea rows=3 cols=50 name=txtVitalSigns><%=objRS2("VitalSigns")%></textarea></td>
					        <%Else %>
					        <%If not objRS.EOF then %>
					        <td><textarea rows=3 cols=50 name=txtVitalSigns>Temperature:<%=objRS("Temperature")%>F, Blood pressure:<%=objRS("BPSystolic")%>/<%=objRS("BPDiastolic")%>, Heart rate:<%=objRS("HeartRate")%>BPM, Weight:<%=objRS("lbsWeight")%>lbs.<%If objRS("kgWeight")>0 Then response.write" or "& Round(objRS("kgWeight"),1)&"kg."%></textarea></td>
					         <%else %>
					         <td><textarea rows=3 cols=50 name=txtVitalSigns>Temperature:, Blood pressure:, Heart rate:, Weight:</textarea></td>
					        <%end If 
					        End If%>
					         </tr>
					    </table>
					    
                    <hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table38">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td><input type=checkbox name="txtNonCompliance" value=1 <%if objRS2("NonCompliance") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox103">Non-compliance outcome</td>
						<td><input type=checkbox name="txtCurrentConcerns" value=1 <%if objRS2("CurrentConcerns") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox104">Med concerns</td>
						
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtPainStatus" value=1 <%if objRS2("PainStatus") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox105">Pain status</td>
						<td><input type=checkbox name="txtImmunoRegime" value=1 <%if objRS2("ImmunoRegime") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox106">Immuno regime</td>
						
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit17">
								<%end If%>
							</td>
							<td><input type=checkbox name="txtLabResults" value=1 <%if objRS2("LabResults") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox107">Lab results</td>
						<td><input type=checkbox name="txtOngoingCom" value=1 <%if objRS2("OngoingCom") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox108">Ongoing communication/contacts</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtInfection" value=1 <%if objRS2("Infection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox109">Infection/lifetime changes</td>
						<td><input type=checkbox name="txtExerciseDaily" value=1 <%if objRS2("ExerciseDaily") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox110">Exercise daily</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNextVisit" value=1 <%if objRS2("NextVisit") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox111">Next visit/plan</td>
						<td><input type=checkbox name="txtMedCoverage" value=1 <%if objRS2("MedCoverage") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox112">Medical coverage</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtBrochure3mos" value=1 <%if objRS2("Brochure3mos") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox113">Three-Month Checkout Brochure</td>
						    <td><input type=checkbox name="txtAllergies" value=1 <%if objRS2("Allergies") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox116">Allergies in meds reconciliation</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMedPrescribed" value=1 <%if objRS2("MedPrescribed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox117">New meds prescribed by MD</td>
						    <td><input type=checkbox name="txtTestsOrdered" value=1 <%if objRS2("TestsOrdered") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox118">Additional tests ordered:</td>
						</tr>
						<tr>
							<td></td>
							<td ></td>
							<td><textarea rows=2 cols=25 name=txtTestsComment ID="Textarea5"><%=objRS2("TestsComment")%></textarea></td>

						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2" >Other Discussion:
							<textarea rows=2 cols=60 name=txtComments ID="Textarea4"><%=objRS2("Comments")%></textarea></td>

						</tr>
					</table>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table39">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit18">
										<Input Type="reset" Value="Reset" ID="Reset7" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save and Review" ID="Submit19">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit20">
										<Input Type="reset" Value="Reset" ID="Reset8" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%objRS.Close
		        Set objRS = Nothing
				
				Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table40">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table41">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632"%>No One</td>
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
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant.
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

                        <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table42">
					    <tr><td width="13%" ><p><font face="Arial Black">Vital Signs</font></p></td>
					        <td><%=objRS2("VitalSigns")%></td>
					         </tr>
					    </table>
					    
                    <hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table43">
						<tr>
							<td width="13%" ><p><font face="Arial Black">Discussion</font></p></td>
							<td><%if objRS2("NonCompliance")  then Response.Write "&#9632"%>Non-compliance outcome</td>
						<td><%if objRS2("CurrentConcerns") then Response.Write "&#9632"%>Med concerns</td>
						
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><%if objRS2("PainStatus") then Response.Write "&#9632"%>Pain status</td>
						<td><%if objRS2("ImmunoRegime") then Response.Write "&#9632"%>Immuno regime</td>
						
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("LabResults")  then Response.Write "&#9632"%>Lab results</td>
						<td><%if objRS2("OngoingCom")  then Response.Write "&#9632"%>Ongoing communication/contacts</td>
						
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Infection") then Response.Write "&#9632"%>Infection/lifetime changes</td>
						<td><%if objRS2("ExerciseDaily") then Response.Write "&#9632"%>Exercise daily</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NextVisit") then Response.Write "&#9632"%>Next visit/plan</td>
						<td><%if objRS2("MedCoverage") then Response.Write "&#9632"%>Medical coverage</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("Brochure3mos") then Response.Write "&#9632"%>Three-Month Checkout Brochure</td>
						    <td><%if objRS2("Allergies") then Response.Write "&#9632"%>Allergies in meds reconciliation</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("MedPrescribed") then Response.Write "&#9632"%>New meds prescribed by MD</td>
						    <td><%if objRS2("TestsOrdered") then Response.Write "&#9632"%>Additional tests ordered: <%= objRS2("TestsComment")%></td>
						</tr>
						
						<tr>
							<td></td>
							<td colspan="2" ><b>Other Discussion:</b> <%response.Write "<br>"&objRS2("Comments")%></td>

						</tr>
					</table>

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table44">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit21">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
				
				Elseif  objRS2("EducationType")="Interdisciplinary Rounding Note" then
				
				
				
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then

                Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where PatientID ="&Request.QueryString("ID")&"  and VisitDate='"&CStr(objRS2("EducationDate"))&"' " , oConn, 1, 3%>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table33">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select9">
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
								<td width="21%" bgcolor="#dbdbdb">Date of Round:</td>
								<td width="18%" ><input type=text name=txtEducationDate onBlur="validate_date(this,'EducationDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text55"></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Round:</td>
								<td width="30%"><input type=text name=txtEducationTime maxlength=50 size=10 value="<%=objRS2("EducationTime")%>" ID="Text56"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table34">
                        <tr>
                            <td colspan="4" ><font face="Arial Black">Attendance on Inpatient Round</font></td>
                        </tr>
						<tr>    <td width="13%"></td>
								<td ><input type=checkbox name="txtSurgeon" value=1 <%if objRS2("Surgeon") then Response.Write "CHECKED"%> ID="Checkbox85">Surgeon</td>
								<td ><input type=checkbox name="txtPA" value=1 <%if objRS2("PA") then Response.Write "CHECKED"%> ID="Checkbox86">Physician Assistant</td>
								<td><input type=checkbox name="txtPharmacist" value=1 <%if objRS2("Pharmacist") then Response.Write "CHECKED"%> ID="Checkbox87">Pharmacist</td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox name="txtHepatologist" value=1 <%if objRS2("Hepatologist") then Response.Write "CHECKED"%> ID="Checkbox114">Hepatologist</td>
								<td><input type=checkbox name="txtNC" value=1 <%if objRS2("NC") then Response.Write "CHECKED"%> ID="Checkbox88">Clinical Nurse Coordinator</td>
								<td><input type=checkbox name="txtNephrologist" value=1 <%if objRS2("Nephrologist") then Response.Write "CHECKED"%> ID="Checkbox89">Nephrologist</td>
						</tr>
						
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox93">Other(s):<input type=text name=txtOtherEdu size=50 value="<%=objRS2("OtherEdu")%>" ID="Text62"></td>
						</tr>
						</table>
                  <hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table45">
						 <tr>
                            <td colspan="2" ><font face="Arial Black">Discharge Status/Plan</font></td>
                        </tr>
						<tr>
							<td width="13%" ></td>
							<td>Mobility: <input type=checkbox name="txtMobileIndpt" value=1 <%if objRS2("MobileIndpt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox94">Independent
							    <input type=checkbox name="txtMobileWorkingPT" value=1 <%if objRS2("MobileWorkingPT") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox120">Working with PT
							    <input type=checkbox name="txtMobileWorkingOT" value=1 <%if objRS2("MobileWorkingOT") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox119">Working with OT</td>
												
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td width="13%" ></td>
							<td>Nutrition: <input type=checkbox name="txtOralDiet" value=1 <%if objRS2("OralDiet") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox95">Tolerating oral diet
							    <input type=checkbox name="txtTubeFeed" value=1 <%if objRS2("TubeFeed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox123">Tube feeds
							    <input type=checkbox name="txtTPN" value=1 <%if objRS2("TPN") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox124">TPN</td>
						</tr>
					    <tr><td><br /></td></tr>
						<tr>
							<td width="13%" ></td>
							<td>Pain Control: <input type=checkbox name="txtPCA" value=1 <%if objRS2("PCA") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox91">PCA</td>
												
						</tr>
						
						
					</table>
					<br />
					<b><font face="Arial Black">Comment</font></b>
					<br /><textarea rows=12 cols=70 name=txtComments ID="Textarea7"><%=objRS2("Comments")%></textarea>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table46">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit15">
										<Input Type="reset" Value="Reset" ID="Reset9" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save" ID="Submit22">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit23">
										<Input Type="reset" Value="Reset" ID="Reset10" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%objRS.Close
		        Set objRS = Nothing
				
				Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table47">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<td colspan="2"><%=objRS2("EmployFName")&" "&objRS2("EmployLName")%></td>
						</tr>
						<tr></tr>
						<tr>
								<td width="13%"></td>
								<td width="21%" bgcolor="#dbdbdb">Date of Round:</td>
								<td width="18%" ><%=objRS2("EducationDate")%></td>
								<td width="18%" bgcolor="#dbdbdb">Time of Round:</td>
								<td width="30%"><%=objRS2("EducationTime")%></td>
						</tr>
						
						
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table48">
                        <tr>
                            <td colspan="4" ><font face="Arial Black">Attendance on Inpatient Round</font></td>
                        </tr>
						<tr>    <td width="13%"></td>
								<td ><input type=checkbox disabled <%if objRS2("Surgeon") then Response.Write "CHECKED"%> ID="Checkbox125">Surgeon</td>
								<td ><input type=checkbox disabled <%if objRS2("PA") then Response.Write "CHECKED"%> ID="Checkbox126">Physician Assistant</td>
								<td><input type=checkbox disabled <%if objRS2("Pharmacist") then Response.Write "CHECKED"%> ID="Checkbox127">Pharmacist</td>
						</tr>
						<tr>
								<td width="13%"></td>
								<td ><input type=checkbox disabled <%if objRS2("Hepatologist") then Response.Write "CHECKED"%> ID="Checkbox128">Hepatologist</td>
								<td><input type=checkbox disabled <%if objRS2("NC") then Response.Write "CHECKED"%> ID="Checkbox129">Clinical Nurse Coordinator</td>
								<td><input type=checkbox disabled <%if objRS2("Nephrologist") then Response.Write "CHECKED"%> ID="Checkbox130">Nephrologist</td>
						</tr>
						
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox disabled <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%>>Other(s):<%=objRS2("OtherEdu")%></td>
						</tr>
						</table>
					
					    
                    <hr>
                    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table51">
						 <tr>
                            <td colspan="2" ><font face="Arial Black">Discharge Status/Plan</font></td>
                        </tr>
						<tr>
							<td width="13%" ></td>
							<td>Mobility: <input type=checkbox disabled <%if objRS2("MobileIndpt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox131">Independent
							    <input type=checkbox disabled <%if objRS2("MobileWorkingPT") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox132">Working with PT
							    <input type=checkbox disabled <%if objRS2("MobileWorkingOT") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox133">Working with OT</td>
												
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td width="13%" ></td>
							<td>Nutrition: <input type=checkbox disabled <%if objRS2("OralDiet") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox134">Tolerating oral diet
							    <input type=checkbox disabled <%if objRS2("TubeFeed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox135">Tube feeds
							    <input type=checkbox disabled <%if objRS2("TPN") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox136">TPN</td>
						</tr>
					    <tr><td><br /></td></tr>
						<tr>
							<td width="13%" ></td>
							<td>Pain Control: <input type=checkbox disabled <%if objRS2("PCA") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox137">PCA</td>
												
						</tr>
						
						
					</table>
					<br />
					<b><font face="Arial Black">Comment</font></b>
					<br /><%=objRS2("Comments")%>
					
						

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table50">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit24">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
				
				Elseif  objRS2("EducationType")="LTFU Education" then
				
				
				
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then

                Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where PatientID ="&Request.QueryString("ID")&"  and VisitDate='"&CStr(objRS2("EducationDate"))&"' " , oConn, 1, 3%>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from Employees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtNurseID ID="Select4">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table31">

						<tr>
								<td width="13%" ><font face="Arial Black">Present for Education</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox72">No One</td>
								<td ><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox73">Spouse:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text39"></td>
								<td><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox80">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text40"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox81">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text41"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox82">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text42"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox83">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text43"></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtOtheratEdu" value=1 <%if objRS2("OtheratEdu") then Response.Write "CHECKED"%> ID="Checkbox84">Other(s):<input type=text name=txtOtherEdu size=69 value="<%=objRS2("OtherEdu")%>" ID="Text44"></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text45">
								minutes spent with patient discussing Liver transplant.
								</td>

						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="3">Learning Barrier:<input type=text name=txtBarriersLearning  size=65 value="<%=objRS2("BarriersLearning")%>"></td>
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
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table32">
						<tr>
							<td width="13%" ></td>
							<td><input type=checkbox name="txtSeenRN" value=1 <%if objRS2("SeenRN") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox90">Patient seen by RN in clinic</td>
						<td></td>
						
						</tr>
						<tr>
							<td width="13%" ></td>
							<td><input type=checkbox name="txtSeenMA" value=1 <%if objRS2("SeenMA") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox138">Patient seen by MA in clinic</td>
						<td></td>
						
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNotSeenRN" value=1 <%if objRS2("NotSeenRN") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox92">Patient NOT seen by RN in clinic</td>
						
						</tr>
						
						
					</table>
					<br />
					<b>Communication Note</b>
					<br /><textarea rows=5 cols=70 name=txtComments ID="Textarea6"><%=objRS2("Comments")%></textarea>
				<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table25">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
									<%If Request.Form("Action") = "Change" then%>
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit8">
										<Input Type="reset" Value="Reset" ID="Reset5" NAME="Reset3">
									<%Else%>
										<input type=submit name="Action" value="Save and Review" ID="Submit9">
										<input type=submit name="Action" value="Save and Authenticate" ID="Submit10">
										<Input Type="reset" Value="Reset" ID="Reset6" NAME="Reset4">

									<%End If%>

								<%end If%>
							</form></td>

						</tr>
					</table>

				<%objRS.Close
		        Set objRS = Nothing
				
				Else%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table26">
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
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table27">

						<tr>
								<td width="13%" ><font face="Arial Black">Present</font></td>
								<td ><%if objRS2("NoOneatEdu") then Response.Write "&#9632  No One"%></td>
								<td ><%if objRS2("SpouseatEdu") then Response.Write "&#9632 Spouse: "&objRS2("SpouseEdu")%></td>
								<td><%if objRS2("MotheratEdu") then Response.Write "&#9632 Mother: "&objRS2("MotherEdu")%></td>
						</tr>
						<tr>
								<td><font face="Arial Black">for Education</font></td>
								<td colspan="2"><%if objRS2("SonatEdu") then Response.Write "&#9632 Son(s): "&objRS2("SonEdu")%></td>
								<td><%if objRS2("FatheratEdu") then Response.Write "&#9632 Father: "&objRS2("FatherEdu")%></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><%if objRS2("DaughteratEdu") then Response.Write "&#9632 Daughter(s): "&objRS2("DaughterEdu")%></td>
								<td></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><%if objRS2("OtheratEdu") then Response.Write "&#9632 Other(s): "&objRS2("OtherEdu")%></td>
						</tr>

						<tr></tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing liver transplant.
								</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3" >Learning Barrier:<%=objRS2("BarriersLearning")%></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="3">Functional Status:<%=objRS2("FunctionalStatus")%></td>
						</tr> 
						</table>
					
					    
                    <hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table28">
						
						<tr>
							<td width="13%" ></td>
							<td><%if objRS2("SeenRN") then Response.Write "&#9632 Patient seen by RN in clinic"%></td>
						<td></td>
						
						</tr>
						<tr>
							<td width="13%" ></td>
							<td><%if objRS2("SeenMA") then Response.Write "&#9632 Patient seen by MA in clinic"%></td>
						<td></td>
						
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("NotSeenRN") then Response.Write "&#9632 Patient NOT seen by RN in clinic"%></td>
						
						</tr>
					</table>	
						<br />
					<b>Communication Note </b>
					<br /><%=objRS2("Comments")%>
					
					
					

					<hr>
					Saved by <%=objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table29">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name="Action" value="Change" ID="Submit11">
								<%end If%>
							</form></td>

						</tr>
					</table>

					<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

				<%End If
			End If
		End IF


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		
		UserID.Close
		Set UserID=Nothing
		
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
