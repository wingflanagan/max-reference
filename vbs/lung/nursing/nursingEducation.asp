<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim MRN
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
					objCmd2.CommandText = "qpagePatientLungEducation"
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
	                UserID.Open "Select * from LungEmployees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3


                    If objRS2("Gender")="M" then
                    PatientTitle = "Mr."
                    Elseif objRS2("Gender")="F" then
                    PatientTitle = "Ms."
                    End If
                    MRN = "U"&Replace(objRS2("HospitalNum"),"-","")

' *******************************************************************************************************
' * Step: Display the Education data of a selected liver Recipient from nursing.asp
' *******************************************************************************************************

		If Request.Form("NewAction") = "SEND Note"  Then
				patno = "U" &Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
				If objRS2("EducationType")="Hosp Discharge Teaching" Or objRS2("EducationType")="Discharge Planning Progress" then
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"DISCHINST^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),Request.Form("txtSaveNote"),"PIEOUTPT^flex","Transplant Services",objRS2("EducationDate"),"","","","","",""
				ENd If
		End If

			If Request.Form("Action") = "Save and Review" or Request.Form("Action") = "Save" or Request.Form("Action") = "Check-all" or Request.Form("Action") = "Save and Authenticate"  Then


					'Set required variables
					adCmdText = 1

					strSQL = "UPDATE LungNursingEducation SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtEducationDate"))=0 Then
						strSQL = strSQL & ", EducationDate = Null"
					Else
						strSQL = strSQL & ", EducationDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"
					End If
					strSQL = strSQL & ", NurseID = '" &Cstr(Request.Form("txtNurseID")) & "' "
					strSQL = strSQL & ", OtherTeachers = '" &Cstr(Request.Form("txtOtherTeachers")) & "' "
					strSQL = strSQL & ", EducationTime = '" &Cstr(Request.Form("txtEducationTime")) & "' "
					strSQL = strSQL & ", EducationMinutes = '" &Cstr(Request.Form("txtEducationMinutes")) & "' "
					strSQL = strSQL & ", EducationFormat = '" &Cstr(Request.Form("txtEducationFormat")) & "' "
					strSQL = strSQL & ", EduType = '" &Cstr(Request.Form("txtEduType")) & "' "

					strSQL = strSQL & ", FunctionalStatus = '" &Cstr(Request.Form("txtFunctionalStatus")) & "' "

					strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "' "

					If Request.Form("txtNoOneatEdu") = 1 Then
					strSQL = strSQL & ", NoOneatEdu = 1 "
					Else
					strSQL = strSQL & ", NoOneatEdu = 0 "
					End If
					strSQL = strSQL & ", RelName1 = '" & Request.Form("txtRelName1") & "'"
					strSQL = strSQL & ", RelName2 = '" & Request.Form("txtRelName2") & "'"
					strSQL = strSQL & ", RelName3 = '" & Request.Form("txtRelName3") & "'"
					strSQL = strSQL & ", RelName4 = '" & Request.Form("txtRelName4") & "'"
					strSQL = strSQL & ", RelName5 = '" & Request.Form("txtRelName5") & "'"
					strSQL = strSQL & ", RelName6 = '" & Request.Form("txtRelName6") & "'"
					strSQL = strSQL & ", RelName7 = '" & Request.Form("txtRelName7") & "'"
					strSQL = strSQL & ", RelName8 = '" & Request.Form("txtRelName8") & "'"

					strSQL = strSQL & ", RelType1 = '" & Request.Form("txtRelType1") & "'"
					strSQL = strSQL & ", RelType2 = '" & Request.Form("txtRelType2") & "'"
					strSQL = strSQL & ", RelType3 = '" & Request.Form("txtRelType3") & "'"
					strSQL = strSQL & ", RelType4 = '" & Request.Form("txtRelType4") & "'"
					strSQL = strSQL & ", RelType5 = '" & Request.Form("txtRelType5") & "'"
					strSQL = strSQL & ", RelType6 = '" & Request.Form("txtRelType6") & "'"
					strSQL = strSQL & ", RelType7 = '" & Request.Form("txtRelType7") & "'"
					strSQL = strSQL & ", RelType8 = '" & Request.Form("txtRelType8") & "'"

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

					If Request.Form("txtInterpreteratEdu") = 1 Then
						strSQL = strSQL & ", InterpreteratEdu = 1 "
						strSQL = strSQL & ", InterpreterEdu = '" & newstr(Request.Form("txtInterpreterEdu")) & "' "
					Else
						strSQL = strSQL & ", InterpreteratEdu = 0 "
						strSQL = strSQL & ", InterpreterEdu = null "
					End If

					If Request.Form("txtOtheratEdu") = 1 Then
					strSQL = strSQL & ", OtheratEdu = 1 "
					Else
					strSQL = strSQL & ", OtheratEdu = 0 "
					End If
					strSQL = strSQL & ", OtherEdu = '" &Cstr(newstr(Request.Form("txtOtherEdu"))) & "' "

					strSQL = strSQL & ", Nurses = '" &Cstr(newstr(Request.Form("txtNurses"))) & "' "
					strSQL = strSQL & ", NurseManagers = '" &Cstr(newstr(Request.Form("txtNurseManagers"))) & "' "
					strSQL = strSQL & ", TxCoordinators = '" &Cstr(newstr(Request.Form("txtTxCoordinators"))) & "' "
					strSQL = strSQL & ", ThoracicSurgeons = '" &Cstr(newstr(Request.Form("txtThoracicSurgeons"))) & "' "
					strSQL = strSQL & ", PulmonaryTx = '" &Cstr(newstr(Request.Form("txtPulmonaryTx"))) & "' "
					strSQL = strSQL & ", SWs = '" &Cstr(newstr(Request.Form("txtSWs"))) & "' "
					strSQL = strSQL & ", OTs = '" &Cstr(newstr(Request.Form("txtOTs"))) & "' "
					strSQL = strSQL & ", PTs = '" &Cstr(newstr(Request.Form("txtPTs"))) & "' "
					strSQL = strSQL & ", RTs = '" &Cstr(newstr(Request.Form("txtRTs"))) & "' "
					strSQL = strSQL & ", Pharmacists = '" &Cstr(newstr(Request.Form("txtPharmacists"))) & "' "
					strSQL = strSQL & ", Others = '" &Cstr(newstr(Request.Form("txtOthers"))) & "' "
					If Len(Request.Form("txtDiscMedTeach")) > 0 Then strSQL = strSQL & ",DiscMedTeach = '" & Request.Form("txtDiscMedTeach") & "'"
					strSQL = strSQL & ",DiscMedTeachCom = '" & newstr(Request.Form("txtDiscMedTeachCom")) & "'"
					If Len(Request.Form("txtDiscPFTs")) > 0 Then strSQL = strSQL & ",DiscPFTs = '" & Request.Form("txtDiscPFTs") & "'"
					strSQL = strSQL & ",DiscPFTsCom = '" & newstr(Request.Form("txtDiscPFTsCom")) & "'"
					If Len(Request.Form("txtDiscPT")) > 0 Then strSQL = strSQL & ",DiscPT = '" & Request.Form("txtDiscPT") & "'"
					strSQL = strSQL & ",DiscPTCom = '" & newstr(Request.Form("txtDiscPTCom")) & "'"
					If Len(Request.Form("txtDiscOT")) > 0 Then strSQL = strSQL & ",DiscOT = '" & Request.Form("txtDiscOT") & "'"
					strSQL = strSQL & ",DiscOTCom = '" & newstr(Request.Form("txtDiscOTCom")) & "'"
					If Len(Request.Form("txtDiscRT")) > 0 Then strSQL = strSQL & ",DiscRT = '" & Request.Form("txtDiscRT") & "'"
					strSQL = strSQL & ",DiscRTCom = '" & newstr(Request.Form("txtDiscRTCom")) & "'"
					If Len(Request.Form("txtDiscNutrition")) > 0 Then strSQL = strSQL & ",DiscNutrition = '" & Request.Form("txtDiscNutrition") & "'"
					strSQL = strSQL & ",DiscNutritionCom = '" & newstr(Request.Form("txtDiscNutritionCom")) & "'"
					If Len(Request.Form("txtDiscSW")) > 0 Then strSQL = strSQL & ",DiscSW = '" & Request.Form("txtDiscSW") & "'"
					strSQL = strSQL & ",DiscSWCom = '" & newstr(Request.Form("txtDiscSWCom")) & "'"
					If Len(Request.Form("txtDiscTxCoord")) > 0 Then strSQL = strSQL & ",DiscTxCoord = '" & Request.Form("txtDiscTxCoord") & "'"
					strSQL = strSQL & ",DiscTxCoordCom = '" & newstr(Request.Form("txtDiscTxCoordCom")) & "'"
					If Len(Request.Form("txtDiscEndocrine")) > 0 Then strSQL = strSQL & ",DiscEndocrine = '" & Request.Form("txtDiscEndocrine") & "'"
					strSQL = strSQL & ",DiscEndocrineCom = '" & newstr(Request.Form("txtDiscEndocrineCom")) & "'"
					If Request.Form("txtDiscAddr") = 1 Then
						strSQL = strSQL & ", DiscAddr = 1 "
					Else
						strSQL = strSQL & ", DiscAddr = 0 "
					End If
					If Request.Form("txtDiscZip") = 1 Then
						strSQL = strSQL & ", DiscZip = 1 "
					Else
						strSQL = strSQL & ", DiscZip = 0 "
					End If
					If Request.Form("txtDiscListLtr") = 1 Then
						strSQL = strSQL & ", DiscListLtr = 1 "
					Else
						strSQL = strSQL & ", DiscListLtr = 0 "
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
				strSQL = "UPDATE NursingLungEdu SET "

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
					If Request.Form("txtClinicRoutine") = 1 Then
						strSQL = strSQL & ", ClinicRoutine = 1 "
					Else
						strSQL = strSQL & ", ClinicRoutine = 0 "
					End If
					If Request.Form("txtBring") = 1 Then
						strSQL = strSQL & ", Bring = 1 "
					Else
						strSQL = strSQL & ", Bring = 0 "
					End If
					If Request.Form("txtChangeMeds") = 1 Then
						strSQL = strSQL & ", ChangeMeds = 1 "
					Else
						strSQL = strSQL & ", ChangeMeds = 0 "
					End If
					If Request.Form("txtVitals") = 1 Then
						strSQL = strSQL & ", Vitals = 1 "
					Else
						strSQL = strSQL & ", Vitals = 0 "
					End If
					If Request.Form("txtSpirometry") = 1 Then
						strSQL = strSQL & ", Spirometry = 1 "
					Else
						strSQL = strSQL & ", Spirometry = 0 "
					End If
					If Request.Form("txtSternal") = 1 Then
						strSQL = strSQL & ", Sternal = 1 "
					Else
						strSQL = strSQL & ", Sternal = 0 "
					End If
					If Request.Form("txtHandbook") = 1 Then
						strSQL = strSQL & ", Handbook = 1 "
					Else
						strSQL = strSQL & ", Handbook = 0 "
					End If
					If Request.Form("txtTxManual") = 1 Then
						strSQL = strSQL & ", TxManual = 1 "
					Else
						strSQL = strSQL & ", TxManual = 0 "
					End If
					If Request.Form("txtImmunosup") = 1 Then
						strSQL = strSQL & ", Immunosup = 1 "
					Else
						strSQL = strSQL & ", Immunosup = 0 "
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
						strSQL = strSQL & ", SRTRRpt = '" & newstr(Request.Form("txtSRTRRpt")) & "' "
					Else
						strSQL = strSQL & ", SRTRData = 0 "
						strSQL = strSQL & ", SRTRRpt = null "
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

					If Request.Form("txtTxSurg") = 1 Then
						strSQL = strSQL & ", TxSurg = 1 "
					Else
						strSQL = strSQL & ", TxSurg = 0 "
					End If
					If Request.Form("txtDonorRisk") = 1 Then
						strSQL = strSQL & ", DonorRisk = 1 "
					Else
						strSQL = strSQL & ", DonorRisk = 0 "
					End If
					If Request.Form("txtHighRiskDonor") = 1 Then
						strSQL = strSQL & ", HighRiskDonor = 1 "
					Else
						strSQL = strSQL & ", HighRiskDonor = 0 "
					End If
					If Request.Form("txtRisksComps") = 1 Then
						strSQL = strSQL & ", RisksComps = 1 "
					Else
						strSQL = strSQL & ", RisksComps = 0 "
					End If
					If Request.Form("txtICUExpDevMon") = 1 Then
						strSQL = strSQL & ", ICUExpDevMon = 1 "
					Else
						strSQL = strSQL & ", ICUExpDevMon = 0 "
					End If
					If Request.Form("txtRecResp") = 1 Then
						strSQL = strSQL & ", RecResp = 1 "
					Else
						strSQL = strSQL & ", RecResp = 0 "
					End If
					If Request.Form("txtComVis") = 1 Then
						strSQL = strSQL & ", ComVis = 1 "
					Else
						strSQL = strSQL & ", ComVis = 0 "
					End If
					If Request.Form("txtTeachDisch") = 1 Then
						strSQL = strSQL & ", TeachDisch = 1 "
					Else
						strSQL = strSQL & ", TeachDisch = 0 "
					End If
					If Request.Form("txtPostTxComp") = 1 Then
						strSQL = strSQL & ", PostTxComp = 1 "
					Else
						strSQL = strSQL & ", PostTxComp = 0 "
					End If
					If Request.Form("txtHomeMonCare") = 1 Then
						strSQL = strSQL & ", HomeMonCare = 1 "
					Else
						strSQL = strSQL & ", HomeMonCare = 0 "
					End If
					If Request.Form("txtHomePrep") = 1 Then
						strSQL = strSQL & ", HomePrep = 1 "
					Else
						strSQL = strSQL & ", HomePrep = 0 "
					End If
					If Request.Form("txtThreeMthStay") = 1 Then
						strSQL = strSQL & ", ThreeMthStay = 1 "
					Else
						strSQL = strSQL & ", ThreeMthStay = 0 "
					End If
					If Request.Form("txtPhysRec") = 1 Then
						strSQL = strSQL & ", PhysRec = 1 "
					Else
						strSQL = strSQL & ", PhysRec = 0 "
					End If
					If Request.Form("txtHomeRoutine") = 1 Then
						strSQL = strSQL & ", HomeRoutine = 1 "
					Else
						strSQL = strSQL & ", HomeRoutine = 0 "
					End If
					If Request.Form("txtDischFUCare") = 1 Then
						strSQL = strSQL & ", DischFUCare = 1 "
					Else
						strSQL = strSQL & ", DischFUCare = 0 "
					End If
					If Request.Form("txtInfPrev") = 1 Then
						strSQL = strSQL & ", InfPrev = 1 "
					Else
						strSQL = strSQL & ", InfPrev = 0 "
					End If
					If Request.Form("txtInfDx") = 1 Then
						strSQL = strSQL & ", InfDx = 1 "
					Else
						strSQL = strSQL & ", InfDx = 0 "
					End If
					If Request.Form("txtRejAcute") = 1 Then
						strSQL = strSQL & ", RejAcute = 1 "
					Else
						strSQL = strSQL & ", RejAcute = 0 "
					End If
					If Request.Form("txtRejTreat") = 1 Then
						strSQL = strSQL & ", RejTreat = 1 "
					Else
						strSQL = strSQL & ", RejTreat = 0 "
					End If
					If Request.Form("txtReadmit") = 1 Then
						strSQL = strSQL & ", Readmit = 1 "
					Else
						strSQL = strSQL & ", Readmit = 0 "
					End If
					If Request.Form("txtOtherComp") = 1 Then
						strSQL = strSQL & ", OtherComp = 1 "
					Else
						strSQL = strSQL & ", OtherComp = 0 "
					End If
					If Request.Form("txtSurvival") = 1 Then
						strSQL = strSQL & ", Survival = 1 "
					Else
						strSQL = strSQL & ", Survival = 0 "
					End If
					If Request.Form("txtLifeQual") = 1 Then
						strSQL = strSQL & ", LifeQual = 1 "
					Else
						strSQL = strSQL & ", LifeQual = 0 "
					End If
					If Request.Form("txtTxSelCrit") = 1 Then
						strSQL = strSQL & ", TxSelCrit = 1 "
					Else
						strSQL = strSQL & ", TxSelCrit = 0 "
					End If
					If Request.Form("txtTxPatAck") = 1 Then
						strSQL = strSQL & ", TxPatAck = 1 "
					Else
						strSQL = strSQL & ", TxPatAck = 0 "
					End If
					If Request.Form("txtMultiList") = 1 Then
						strSQL = strSQL & ", MultiList = 1 "
					Else
						strSQL = strSQL & ", MultiList = 0 "
					End If
					If Request.Form("txtHSRiskDonor") = 1 Then
						strSQL = strSQL & ", HSRiskDonor = 1 "
					Else
						strSQL = strSQL & ", HSRiskDonor = 0 "
					End If
					If Request.Form("txtClassAtt") = 1 Then
						strSQL = strSQL & ", ClassAtt = 1 "
					Else
						strSQL = strSQL & ", ClassAtt = 0 "
					End If
					If Request.Form("txtClassAck") = 1 Then
						strSQL = strSQL & ", ClassAck = 1 "
					Else
						strSQL = strSQL & ", ClassAck = 0 "
					End If
					If Request.Form("txtPatEmpower") = 1 Then
						strSQL = strSQL & ", PatEmpower = 1 "
					Else
						strSQL = strSQL & ", PatEmpower = 0 "
					End If
					If Request.Form("txtPatSat") = 1 Then
						strSQL = strSQL & ", PatSat = 1 "
					Else
						strSQL = strSQL & ", PatSat = 0 "
					End If

					strSQL = strSQL & ", TestsComment = '" &Cstr(newstr(Request.Form("txtTestsComment"))) & "' "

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


						'Sent notification email

						   Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Patient Education"
							myMail.From=UserID("Email")
							myMail.Cc=UserID("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update


							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" communication note from patient LTFU education note:  "&Request.Form("txtComments")


							'myMail.To="jowill@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							'myMail.Send



							set myMail=nothing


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
				If Request.Form("Action") = "Save and Authenticate" Then%>
				<form action="nursingEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>

				<%elseif Request.Form("Action") = "Save and Review" then%>
				<form action="nursingEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >

				<input onclick = "window.print();" value="Print" type="button"/>
				<br><br>

				<%End If



					If objRS2("EducationType")="Pre-tx Workup Education" then

							'File name and path we are creating/writing to
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")

							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Lung Transplant Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")


								PeopleAtEdu=""
								If objRS2("SpouseatEdu") then  PeopleAtEdu = " and spouse, "&objRS2("SpouseEdu")
								If objRS2("MotheratEdu") then PeopleAtEdu = PeopleAtEdu&" and mother, "&objRS2("MotherEdu")
								If objRS2("FatheratEdu") then PeopleAtEdu = PeopleAtEdu&" and father, "&objRS2("FatherEdu")
								If objRS2("SonatEdu") then PeopleAtEdu = PeopleAtEdu&" and son(s), "&objRS2("SonEdu")
								If objRS2("DaughteratEdu") then PeopleAtEdu = PeopleAtEdu&" and daughter(s), "&objRS2("DaughterEdu")
								If objRS2("OtheratEdu") then PeopleAtEdu = PeopleAtEdu&" and other(s), "&objRS2("OtherEdu")

								note = note & "<p>Today, I spent "&objRS2("EducationMinutes")&" minutes discussing Lung transplantation with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&"."


							If objRS2("UWProtocol") then note = note & "<br><br>I discussed the transplant work-up process within the guidelines set forth by the University of Washington's Lung Transplant Program."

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

							If objRS2("UWSelectionCriteria")  then note = note & "A copy of the UWMC Selection Criteria for Lung Transplantation was given to the patient, signed and returned."

							If objRS2("PtAcknowledgmt") then note = note & "<br><br>I discussed the 'The Patient Acknowledgement for Lung Transplant' with the patient. The discussion included purpose, process, testing, risks and benefits of liver transplant, risks of medical non-compliance, information concerning higher than standard risk donor, and information regarding donation after cardiac death (DCD). The patient signed and returned the document at the time of the class. "

							If objRS2("MultipleListing") then note = note & "<br><br>I discussed the UNOS Multiple Listing and Waiting Time Transfer with the patient. The patient signed and returned the document at the time of the class. "
							If objRS2("LabsForMeld") then note = note & "I discussed the UNOS brochure 'Questions and Answers about Meld-Peld' with the patient."

							If objRS2("UWBehaviorPolicy") then note = note & "<br><br>I discussed the University of Washington Medical Center Behavior Policy. The patient signed and returned the document at the time of the class. "
							If objRS2("UNOSLetterCopy") then note = note & "A copy of the UNOS letter of patient services, data access and transplant policy was given to the patient."



							If objRS2("WebsitesForLearning") then note = note & "<br><br>Websites for patient learning and resources were also provided."

							If Len(objRS2("Comments"))>0  then note = note & "<br><br>"&objRS2("Comments")

							note = note & "<p>This information was provided by: <br><br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")&"."
							note = note & "<br>"&objRS2("Title")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							response.Write note
						End If

						If objRS2("EducationType") = "Pre-Listing Education" Then
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Note: Pre-Listing Education"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
							note = note & "<br><br><u>Present</u>"
							If objRS2("NoOneatEdu") Then note = note & "<br>Patient"
							If objRS2("SpouseatEdu") Then note = note & "<br>Spouse: " & objRS2("SpouseEdu")
							If objRS2("MotheratEdu") Then note = note & "<br>Mother: " & objRS2("MotherEdu")
							If objRS2("FatheratEdu") Then note = note & "<br>Father: " & objRS2("FatherEdu")
							If objRS2("SonatEdu") Then note = note & "<br>Son(s): " & objRS2("SonEdu")
							If objRS2("DaughteratEdu") Then note = note & "<br>Daughter(s): " & objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") Then note = note & "<br>" & objRS2("InterpreterEdu") & " Interpreter"
							If objRS2("OtheratEdu") Then note = note & "<br>Other(s): " & objRS2("OtherEdu")
							note = note & "<br><br>The following topics were discussed."
							If objRS2("CoordContact") Then note = note & "<br><br><u>Patient readiness for active listing</u>"
							If objRS2("ReviewObjectives") Then note = note & "<br><br><u>Placement on waiting list process</u>"
							If objRS2("AppointLine") Then note = note & "<br><br><u>Contact numbers</u>"
							If objRS2("DiscAddr") Then note = note & "<br><br><u>Local address</u>"
							If objRS2("DiscZip") Then note = note & "<br><br><u>Verify zip code</u><li>permanent or temporary"
							If objRS2("WhenCall911") Then
								note = note & "<br><br><u>Travel plan</u>"
								note = note & "<li>preferred route (ground vs air)"
								note = note & "<li>estimated travel time(s)"
							End If
							If objRS2("EvalTiming") Then
								note = note & "<br><br><u>Importance of notifying transplant team promptly for any event/change that may affect readiness or ability to be transplanted including (but not limited to):</u>"
								note = note & "<li>Symptoms of active infection such as fever, chills, changes in productive cough, N/V/D or any other symptoms that may indicate active infection"
								note = note & "<li>Changes in or loss of insurance coverage"
								note = note & "<li>Changes in caregiver plan or availability of caregivers"
								note = note & "<li>Changes in travel plan"
								note = note & "<li>Hospital admission"
								note = note & "<li>New medical diagnosis"
								note = note & "<li>Need for surgical procedure"
								note = note & "<li>Any event or change that would impact their ability to undergo transplant"
								note = note & "<li>Travel plans that would take you away from your listed address/change travel time"
								note = note & "<li>New, progressive or worsening symptoms or an acute exacerbation"
								If Len(objRS2("TestsComment")) > 0 Then note = note & "<li>Others:<br>" & Replace(objRS2("TestsComment"),vbcrlf,"<br>")
							End If
							If objRS2("PtContractAgreemt") Then note = note & "<br><br><u>Waiting List Overview</u>"
							If objRS2("PurposeTesting") Then note = note & "<br><br><u>UWMC Lung Tx appointments, diagnostic and laboratory testing updates</u>"
							If objRS2("TestsRequired") Then note = note & "<br><br><u>Maintain regular, ongoing care with current providers such as PCP, Pulmonary MD</u>"
							If objRS2("IntvsExtStudies") Then note = note & "<br><br><u>Continue other health maintenance such as exercise, dental care</u>"
							If objRS2("DiscListLtr") Then note = note & "<br><br><u>Listing Letter with date of placement on waiting list</u>"
							If Len(objRS2("Comments")) > 0 Then note = note & "<br><br><u>Patient Questions:</u><br>" & Replace(objRS2("Comments"),vbcrlf,"<br>")
							note = note & "<br><br>" & objRS2("FirstName") & " " & objRS2("LastName") & " was provided an opportunity for questions and indicated understanding of the information provided. There were no barriers to understanding or learning identified. Education was provided taking into consideration " & objRS2("FirstName") & "'s learning abilities, readiness to learn and cultural beliefs."
							note = note & "<br><br>This information was provided by: <br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							response.Write note

						ElseIf objRS2("EducationType") = "Pre-Tx Class" Then
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Tx Class"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
							note = note & "<br><br><u>Present</u>"
							If objRS2("NoOneatEdu") Then note = note & "<br>Patient"
							If Len(objRS2("RelName1")) > 0 Then note = note & "<br>" & objRS2("RelType1") & ": " & objRS2("RelName1")
							If Len(objRS2("RelName2")) > 0 Then note = note & "<br>" & objRS2("RelType2") & ": " & objRS2("RelName2")
							If Len(objRS2("RelName3")) > 0 Then note = note & "<br>" & objRS2("RelType3") & ": " & objRS2("RelName3")
							If Len(objRS2("RelName4")) > 0 Then note = note & "<br>" & objRS2("RelType4") & ": " & objRS2("RelName4")
							If Len(objRS2("RelName5")) > 0 Then note = note & "<br>" & objRS2("RelType5") & ": " & objRS2("RelName5")
							If Len(objRS2("RelName6")) > 0 Then note = note & "<br>" & objRS2("RelType6") & ": " & objRS2("RelName6")
							If Len(objRS2("RelName7")) > 0 Then note = note & "<br>" & objRS2("RelType7") & ": " & objRS2("RelName7")
							If Len(objRS2("RelName8")) > 0 Then note = note & "<br>" & objRS2("RelType8") & ": " & objRS2("RelName8")
							If objRS2("InterpreteratEdu") Then note = note & "<br>" & objRS2("InterpreterEdu") & " Interpreter"
							note = note & "<br><br>The Class is provided as part of the evaluation process to insure a safe outcome and preparation for transplant listing."
							note = note & "<br><br><b>Discussion Items</b>"
							note = note & "<br><br><u>Transplant and Program Overview</u>"
							If objRS2("ReviewObjectives") Then note = note & "<li>General transplant overview"
							If objRS2("CoordContact") Then note = note & "<li>UWMC Lung Tx program"
							If objRS2("AppointLine") Then note = note & "<li>Transplant volume"
							If objRS2("WhenCall911") Then note = note & "<li>Indications for Bilateral and Single Lung Transplant"
							note = note & "<br><br><u>Transplant Evaluation</u>"
							If objRS2("EvalTiming") Then note = note & "<li>Timing of evaluation"
							If objRS2("PurposeTesting") Then note = note & "<li>Purpose of testing"
							If objRS2("TestsRequired") Then note = note & "<li>What medical tests are required for evaluation"
							If objRS2("IntvsExtStudies") Then note = note & "<li>Internal vs. external studies"
							If objRS2("PtContractAgreemt") Then note = note & "<li>Transplant Committee Review/Decision"
							If objRS2("SocialSupport") Then note = note & "<li>Social support"
							If objRS2("Compliance") Then note = note & "<li>Compliance issues"
							note = note & "<br><br><u>Approval for Transplant</u>"
							If objRS2("AfterApproved") Then note = note & "<li>Insurance Prior Authorization"
							If objRS2("RegionListed") Then note = note & "<li>General health maintenance"
							If objRS2("MELDSystem") Then note = note & "<li>Placement on the waiting List"
							If objRS2("LabsForMELD") Then note = note & "<li>Waiting Time"
							If objRS2("PrepForCall") Then note = note & "<li>Travel time guidelines/requirements"
							If objRS2("WhileWaiting") Then note = note & "<li>Importance of maintaining care with current providers (PCP, Pulm)"
							If objRS2("UWSelectionCriteria") Then note = note & "<li>Importance of keeping Tx program informed/updated"
							If objRS2("MultipleListing") Then note = note & "<li>Multiple Listing Policy"
							If objRS2("PtAcknowledgmt") Then note = note & "<li>Lung Allocation System/Score"
							If objRS2("LifetimeImmuno") Then note = note & "<li>UNOS Overview/Regions"
							note = note & "<br><br><u>Transplant Event</u>"
							If objRS2("HospitalLOS") Then note = note & "<li>Donor Types - Brain Death and DCD"
							If objRS2("RecoveryTime") Then note = note & "<li>XVIVO"
							If objRS2("TimeInClinic") Then note = note & "<li>Recipient Selection"
							If objRS2("TimeInSeattle") Then note = note & "<li>Organ Recovery"
							If objRS2("TxSurg") Then note = note & "<li>Transplant Surgery"
							If objRS2("DonorRisk") Then note = note & "<li>Donor-Related Risks"
							If objRS2("HighRiskDonor") Then note = note & "<li>Higher-than-Standard Risk Donor"
							If objRS2("RisksComps") Then note = note & "<li>Risks and Complications"
							note = note & "<br><br><u>Post-Transplant Inpatient Care/Teaching</u>"
							If objRS2("Complication") Then note = note & "<li>ICU and Hospital LOS"
							If objRS2("Readmission") Then note = note & "<li>Caregiver Roles"
							If objRS2("ICUExpDevMon") Then note = note & "<li>ICU experience/devices/monitoring"
							If objRS2("RecResp") Then note = note & "<li>Recipient Responsibilities"
							If objRS2("ComVis") Then note = note & "<li>Communication/Visitors"
							If objRS2("TeachDisch") Then note = note & "<li>Teaching/Prep for Discharge"
							If objRS2("PostTxComp") Then note = note & "<li>Post-Transplant Complications"
							If objRS2("HomeMonCare") Then note = note & "<li>Home Monitoring & Care"
							If objRS2("HomePrep") Then note = note & "<li>Preparation to Go Home"
							If objRS2("ThreeMthStay") Then note = note & "<li>3 month Minimum Stay in Seattle"
							If objRS2("PhysRec") Then note = note & "<li>Physical Recovery"
							If objRS2("WoundCare") Then note = note & "<li>Wound Care"
							If objRS2("HomeRoutine") Then note = note & "<li>Daily Home Routine"
							If objRS2("DischFUCare") Then note = note & "<li>After Discharge F/U Care"
							note = note & "<br><br><u>Potential Complications</u>"
							If objRS2("FurtherLToxicity") Then note = note & "<li>Infection"
							If objRS2("InfPrev") Then note = note & "<li>Infection Prevention"
							If objRS2("InfDx") Then note = note & "<li>Infection Diagnosis/Treatment"
							If objRS2("RejAcute") Then note = note & "<li>Rejection - Acute & Chronic"
							If objRS2("RejTreat") Then note = note & "<li>Rejection Treatment/Prevention"
							If objRS2("Readmit") Then note = note & "<li>Hospital Readmissions"
							If objRS2("OtherComp") Then note = note & "<li>Other Complications"
							note = note & "<br><br><u>Outcome Data</u>"
							If objRS2("WebsitesForLearning") Then note = note & "<li>Goals of Lung Tx"
							If objRS2("Survival") Then note = note & "<li>Survival"
							If objRS2("SRTRData") Then note = note & "<li>SRTR Data<br>" & Replace(objRS2("SRTRRpt"),vbcrlf,"<br>")
							If objRS2("LifeQual") Then note = note & "<li>Quality of Life"
							note = note & "<br><br><u>Documentation</u>"
							note = note & "<br>" & objRS2("FirstName") & " " & objRS2("LastName") & " received,  signed and received a copy of the following documents:"
							If objRS2("TxSelCrit") Then note = note & "<li>UWMC Selection Criteria for Lung Tx"
							If objRS2("TxPatAck") Then note = note & "<li>Patient Acknowledgement for Single Lung, Bilateral Lung or Heart/Lung Tx"
							If objRS2("MultiList") Then note = note & "<li>Multiple Listing"
							If objRS2("HSRiskDonor") Then note = note & "<li>Higher-than-Standard Risk Donor"
							If objRS2("ClassAtt") Then note = note & "<li>Class Attendance Form"
							If objRS2("ClassAck") Then note = note & "<li>Class Acknowledgement of Educational Materials"
							note = note & "<br><br><u>Resources</u>"
							If objRS2("PatEmpower") Then note = note & "<li>Websites for patient learning and empowerment"
							If objRS2("PatSat") Then note = note & "<li>Patient Satisfaction Resources"
							note = note & "<br><br>" & Replace(objRS2("Comments"),vbcrlf,"<br>")
							note = note & "<br><br>" & objRS2("FirstName") & " " & objRS2("LastName") & " was provided an opportunity for questions and indicated understanding of the information provided. There were no barriers to understanding or learning identified. Education was provided taking into consideration " & objRS2("FirstName") & "'s learning abilities, readiness to learn and cultural beliefs."
							note = note & "<br><br>This information was provided by: <br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							response.Write note

						ElseIf objRS2("EducationType") = "Pre-Tx Pharmacy Class" Then
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Nurse Education Note: Pre-Tx Pharmacy Class"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
							note = note & "<br><br><u>Present</u>"
							If objRS2("NoOneatEdu") Then note = note & "<br>Patient"
							If Len(objRS2("RelName1")) > 0 Then note = note & "<br>" & objRS2("RelType1") & ": " & objRS2("RelName1")
							If Len(objRS2("RelName2")) > 0 Then note = note & "<br>" & objRS2("RelType2") & ": " & objRS2("RelName2")
							If Len(objRS2("RelName3")) > 0 Then note = note & "<br>" & objRS2("RelType3") & ": " & objRS2("RelName3")
							If Len(objRS2("RelName4")) > 0 Then note = note & "<br>" & objRS2("RelType4") & ": " & objRS2("RelName4")
							If Len(objRS2("RelName5")) > 0 Then note = note & "<br>" & objRS2("RelType5") & ": " & objRS2("RelName5")
							If Len(objRS2("RelName6")) > 0 Then note = note & "<br>" & objRS2("RelType6") & ": " & objRS2("RelName6")
							If Len(objRS2("RelName7")) > 0 Then note = note & "<br>" & objRS2("RelType7") & ": " & objRS2("RelName7")
							If Len(objRS2("RelName8")) > 0 Then note = note & "<br>" & objRS2("RelType8") & ": " & objRS2("RelName8")
							If objRS2("InterpreteratEdu") Then note = note & "<br>" & objRS2("InterpreterEdu") & " Interpreter"
							note = note & "<br><br>The Class is provided as part of the evaluation process to insure a safe outcome and preparation for transplant listing."
							note = note & "<br><br><b>Discussion Items:</b>"
							note = note & "<br><br><b>Preparing for Transplant</b>"
							If objRS2("ReviewObjectives") Then note = note & "<br><u>Medication Section of Guide to Your Transplant Education - provided and reviewed</u>"
							note = note & "<br><br><b>Financial Planning</b>"
							If objRS2("EvalTiming") Then
								note = note & "<br><u>Insurance and financial issues related to paying for medications</u>" & _
								"<li>Understand your prescription benefits" & _
								"<li>Be financially prepared to pay for medications" & _
								"<li>Understand your co-pays and deductibles" & _
								"<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Especially for high cost medications such as Valcyte</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Prior Authorization need/process</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Estimate your out-of-pocket expenses for medications</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Medicare B and D plans</td></tr>" & _
								"</table>" & _
								"<li>Contact your insurance case manager, speak with your local pharmacy and/or contact Tx financial counseling for additional information/resources" & _
								"<li>Be alert to any changes in your coverage - contact the transplant financial counselor right away if your insurance changes" & _
								"<li>Patient Assistance Programs - provided handout"
							End If
							note = note & "<br><br><b>Transplant Medication Education in the Hospital</b>"
							If objRS2("TestsRequired") Then
								note = note & "<br><u>Education process post-transplant including:</u>" & _
								"<li>One-on-one teaching with the transplant pharmacist" & _
								"<li>Provision of Mediset" & _
								"<li>Primary caregiver and/or family member MUST participate in this teaching" & _
								"<li>Primary caregiver and patient will fill mediset on day of discharge"
							End If
							note = note & "<br><br><b>Pharmacy Planning</b>"
							If objRS2("IntvsExtStudies") Then
								note = note & "<br><u>Discharge process including:</u>" & _
								"<li>Provision of discharge prescriptions" & _
								"<li>Need to have a pharmacy plan to have prescriptions filled" & _
								"<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>UWMC Pharmacy may be used if insurance permits to allow for facilitation of PA/Financial assistance if needs arise (Not all prescription coverage plans are contracted with UWMC Pharmacy)</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Determine if your prescription insurance coverage requires a specific pharmacy or mail order pharmacy</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Local pharmacy or UWMC preferred during first 1-2 months due to rapid turn-around time and frequent med changes/adjustments</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>We will assist patient with identifying local pharmacy for post-transplant medications</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Mail Order Pharmacy may generally utilized after first 1-2 months</td></tr>" & _
								"</table>"
							End If
							note = note & "<br><b>General Medication Education</b>"
							If objRS2("PtContractAgreemt") Then note = note & "<br><u>Meaning, need, importance and life-long commitment to taking immunosuppressive medications after transplant</u>"
							If objRS2("SocialSupport") Then
								note = note & "<br><u>Function, dosing, length of therapy, cost and side effects of:</u>" & _
								"<li>Tacrolimus" & _
								"<li>Mycophenolate mofetil (Cellcept or Myfortic)" & _
								"<li>Prednisone"
							End If
							If objRS2("Compliance") Then note = note & "<br><u>Reviewed possibility of alternative immunosuppressive medications such as Azathioprine, Sirolimus and Cyclosporine</u>"
							If objRS2("AfterApproved") Then
								note = note & "<br><u>Infection Risk:</u>" & _
								"<li>First 3-6 months and lifelong increased susceptibility to infection" & _
								"<li>Function, dosing, length of therapy, cost and side effects of:" & _
								"<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Clotrimazole</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Valganciclovir/Acyclovir</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Trimethoprim/Sulfamethoxazole</td></tr>" & _
								"</table>"
							End If
							If objRS2("RegionListed") Then
								note = note & "<u>Additional Medications</u>" & _
								"<li>Brief review of function, dosing, length of therapy, cost and side effects of:" & _
								"<table border=0 cellpadding=0 cellspacing=0 style='font:10pt Arial'>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Pantoprazole/Omeprazole</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Docusate</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Multivitamin</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Calcium</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Vitamin D</td></tr>" & _
								"<tr valign=top><td width=20></td><td width=20>o</td><td>Magnesium</td></tr>" & _
								"</table>"
							End If
							If objRS2("MELDSystem") Then
								note = note & "<u>Diabetes post-transplant</u>" & _
								"<li>Possibility of needing insulin and/or other diabetic medications/care"
							End If
							note = note & "<br><br><b>Resources</b>"
							If objRS2("LabsForMELD") Then
								note = note & "<br><u>Patient was provided with:</u>" & _
								"<li>UWMC Transplant Outpatient Medication Costs" & _
								"<li>UWMC Medicines After Your Lung Transplant"
							End If
							note = note & "<br><br>" & Replace(objRS2("Comments"),vbcrlf,"<br>")
							note = note & "<br><br>" & objRS2("FirstName") & " " & objRS2("LastName") & " was provided an opportunity for questions and indicated understanding of the information provided. There were no barriers to understanding or learning identified. Education was provided taking into consideration " & objRS2("FirstName") & "'s learning abilities, readiness to learn and cultural beliefs."
							note = note & "<br><br>This information was provided by: <br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							response.Write note

						ElseIf objRS2("EducationType")="Hosp Discharge Teaching" then
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							note = note & "<br>Nurse Education Note: Hospital Discharge Teaching"
							note = note & "<br>Date/Time: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
							note = note & "<br><br><u>Present</u>"
							If objRS2("NoOneatEdu") Then note = note & "<br>Patient"
							If objRS2("SpouseatEdu") Then note = note & "<br>Spouse: " & objRS2("SpouseEdu")
							If objRS2("MotheratEdu") Then note = note & "<br>Mother: " & objRS2("MotherEdu")
							If objRS2("FatheratEdu") Then note = note & "<br>Father: " & objRS2("FatherEdu")
							If objRS2("SonatEdu") Then note = note & "<br>Son(s): " & objRS2("SonEdu")
							If objRS2("DaughteratEdu") Then note = note & "<br>Daughter(s): " & objRS2("DaughterEdu")
							If objRS2("InterpreteratEdu") Then note = note & "<br>" & objRS2("InterpreterEdu") & " Interpreter"
							If objRS2("OtheratEdu") Then note = note & "<br>Other(s): " & objRS2("OtherEdu")
							note = note & "<br><br>To insure a safe discharge and good outcome, I spent "&objRS2("EducationMinutes")&" minutes on "&objRS2("EducationDate")&"  with "&objRS2("FirstName")&" "& objRS2("LastName")&PeopleAtEdu&" discussing the inpatient Transplant Discharge Instructions."
							note = note & "<br><br><b>Discussion Items</b>"
							note = note & "<br><br><u>Clinic Visits</u>"
							If objRS2("ClinicLocation") Then note = note & "<li>Location"
							If objRS2("FUAppoint") Then note = note & "<li>Frequency of visits"
							If objRS2("ClinicRoutine") Then note = note & "<li>Clinic routine: labs, CXR, PFTs"
							If objRS2("Bring") Then note = note & "<li>What to bring"
							note = note & "<br><br><u>Telephone Numbers</u>"
							If objRS2("EmergencyNum") Then note = note & "<li>After hours/Emergency"
							If objRS2("CoordContact") Then note = note & "<li>Coordinator(s)"
							If objRS2("AppointLine") Then note = note & "<li>Appointments"
							If objRS2("RefillContact") Then note = note & "<li>Prescriptions"
							note = note & "<br><br><u>When To Call</u>"
							If objRS2("Temperature") Then note = note & "<li>Changes in Vital Signs: HR, BP, Temperature"
							If objRS2("Vomiting") Then note = note & "<li>Changes in GI function: nausea, vomiting, diarrhea"
							If objRS2("NotKeepingMeds") Then note = note & "<li>Inability to take your medications"
							If objRS2("ChangeMeds") Then note = note & "<li>Changes to your medications"
							If objRS2("ConditionChange") Then note = note & "<li>Other symptoms: fevers, chills, headaches, seizures, muscle/joint pain, swelling"
							If objRS2("ShortBreath") Then note = note & "<li>Changes in breathing: shortness of breath, wheezing, cough, decrease spirometry"
							If objRS2("WoundCare") Then note = note & "<li>Changes in incision: redness, swelling, pain, bleeding, drainage"
							note = note & "<br><br><u>Daily Self-Monitoring at Home</u>"
							If objRS2("Vitals") Then note = note & "<li>Check weight, vital signs, blood sugars (if applicable)"
							If objRS2("Spirometry") Then note = note & "<li>Check Home Spirometry"
							If objRS2("Sternal") Then note = note & "<li>Sternal precautions and activity restrictions"
							If objRS2("Handbook") Then note = note & "<li>Provide patient with ''Post-Lung Transplant Patient Handbook'' and review guidelines for self-monitoring"
							note = note & "<br><br><u>Lung Transplant Overview</u>"
							If objRS2("TxManual") Then note = note & "<li>Provide patient with ''Lung Transplantation Resource Manual''"
							If objRS2("Immunosup") Then note = note & "<li>Review immunosuppression: purpose, potential side effects & interventions, non-compliance"
							If objRS2("Infection") Then note = note & "<li>Review Infection Control: handwashing, use of a mask, and general infection prevention"
							note = note & "<br><br>" & Replace(objRS2("Comments"),vbcrlf,"<br>")
							note = note & "<br><br>The patient and caregivers verbalized understanding of their medication regime, laboratory and clinic schedules, potential complications to be aware of and how to reach staff in case of emergency. The patient and caregivers stated that they felt safe to be discharged at this time. The patient verbalized that all questions had been answered to their satisfaction."
							note = note & "<br><br>This information was provided by: <br>"&objRS2("EmployFName")&" "& objRS2("EmployLName")&", "&objRS2("Prefixe")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							response.Write note

						ElseIf objRS2("EducationType")="Discharge Planning Progress" then
							patno = "U" & Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS2("EduUpdates")
							note = "<html><body bgcolor=white style='font:10pt Arial'>"
							note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")
							note = note & "<br>DOB: "&objRS2("DOB")&", Gender: "&objRS2("Gender")&"<br>UWMC Transplant Program - Inpatient Record"
							note = note & "<br>Nurse Education Note: Discharge Planning Progress Report"
							note = note & "<br>MAX Clinic Note authenticated by "&objRS2("EduAuthenticatedBy")&" on "&objRS2("EduAuthenticatedDate")
							note = note & "<br><b>Meeting Date</b>: "&objRS2("EducationDate")&" "&objRS2("EducationTime")
							note = note & "<br><br><b>Present:</b>"
							If Len(Trim(objRS2("Nurses"))) > 0 Then note = note & "<br>Nurses: " & objRS2("Nurses")
							If Len(Trim(objRS2("NurseManagers"))) > 0 Then note = note & "<br>Nurse Managers: " & objRS2("NurseManagers")
							If Len(Trim(objRS2("TxCoordinators"))) > 0 Then note = note & "<br>Transplant Coordinators: " & objRS2("TxCoordinators")
							If Len(Trim(objRS2("ThoracicSurgeons"))) > 0 Then note = note & "<br>Thoracic Surgeons: " & objRS2("ThoracicSurgeons")
							If Len(Trim(objRS2("PulmonaryTx"))) > 0 Then note = note & "<br>Pulmonary Transplant: " & objRS2("PulmonaryTx")
							If Len(Trim(objRS2("SWs"))) > 0 Then note = note & "<br>Social Workers: " & objRS2("SWs")
							If Len(Trim(objRS2("OTs"))) > 0 Then note = note & "<br>OTs: " & objRS2("OTs")
							If Len(Trim(objRS2("PTs"))) > 0 Then note = note & "<br>PTs: " & objRS2("PTs")
							If Len(Trim(objRS2("RTs"))) > 0 Then note = note & "<br>RTs: " & objRS2("RTs")
							If Len(Trim(objRS2("Pharmacists"))) > 0 Then note = note & "<br>Pharmacists: " & objRS2("Pharmacists")
							If Len(Trim(objRS2("Others"))) > 0 Then note = note & "<br>Others: " & objRS2("Others")
							note = note & "<br><br><b>Discussion Items:</b>"
							If Len(objRS2("DiscMedTeach")) > 0 Or Len(Trim(objRS2("DiscMedTeachCom"))) > 0 Then
								note = note & "<br><br><u>Medication Teaching - Patient and Caregivers</u>: "
								If objRS2("DiscMedTeach") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscMedTeach") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscMedTeach") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscMedTeachCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscMedTeachCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscPFTs")) > 0 Or Len(Trim(objRS2("DiscPFTsCom"))) > 0 Then
								note = note & "<br><br><u>PFTs</u>: "
								If objRS2("DiscPFTs") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscPFTs") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscPFTs") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscPFTsCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscPFTsCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscPT")) > 0 Or Len(Trim(objRS2("DiscPTCom"))) > 0 Then
								note = note & "<br><br><u>PT Teaching - Patient and Caregiver</u>: "
								If objRS2("DiscPT") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscPT") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscPT") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscPTCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscPTCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscOT")) > 0 Or Len(Trim(objRS2("DiscOTCom"))) > 0 Then
								note = note & "<br><br><u>OT Teaching - Patient and Caregiver</u>: "
								If objRS2("DiscOT") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscOT") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscOT") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscOTCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscOTCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscRT")) > 0 Or Len(Trim(objRS2("DiscRTCom"))) > 0 Then
								note = note & "<br><br><u>RT Microspirometry Teaching</u>: "
								If objRS2("DiscRT") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscRT") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscRT") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscRTCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscRTCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscNutrition")) > 0 Or Len(Trim(objRS2("DiscNutritionCom"))) > 0 Then
								note = note & "<br><br><u>Nutrition</u>: "
								If objRS2("DiscNutrition") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscNutrition") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscNutrition") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscNutritionCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscNutritionCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscSW")) > 0 Or Len(Trim(objRS2("DiscSWCom"))) > 0 Then
								note = note & "<br><br><u>Social Work</u>: "
								If objRS2("DiscSW") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscSW") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscSW") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscSWCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscSWCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscTxCoord")) > 0 Or Len(Trim(objRS2("DiscTxCoordCom"))) > 0 Then
								note = note & "<br><br><u>Transplant Coordinator Teaching - Patient and Caregiver</u>: "
								If objRS2("DiscTxCoord") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscTxCoord") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscTxCoord") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscTxCoordCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscTxCoordCom"),vbcrlf,"<br>")
							End If
							If Len(objRS2("DiscEndocrine")) > 0 Or Len(Trim(objRS2("DiscEndocrineCom"))) > 0 Then
								note = note & "<br><br><u>Endocrine</u>: "
								If objRS2("DiscEndocrine") = "C" Then
									note = note & "Completed"
								ElseIf objRS2("DiscEndocrine") = "P" Then
									note = note & "In Process"
								ElseIf objRS2("DiscEndocrine") = "N" Then
									note = note & "Not Appropriate/Not Applicable"
								End If
								If Len(Trim(objRS2("DiscEndocrineCom"))) > 0 Then note = note & "<br>" & Replace(objRS2("DiscEndocrineCom"),vbcrlf,"<br>")
							End If
							If Len(Trim(objRS2("Comments"))) > 0 Then note = note & "<br><br><b>Plan:</b><br>" & Replace(objRS2("Comments"),vbcrlf,"<br>")
							note = note & "<br><br>This information was provided by:<br>" & objRS2("EmployFName")&" "&objRS2("EmployLName")&", "&objRS2("Prefixe")
							note = note & "<br>University of Washington Medical Center"
							note = note & "</body></html>"
							Response.Write note
						End If
				%>
				<input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
				<%Else%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form action="nursingEducation.asp?EduID=<%=Request.QueryString("EduID")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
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
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0 Order by EmployLName, EmployFName", Oconn, 1, 3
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
								minutes spent with patient discussing Lung transplant.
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
						<td><input type=checkbox name="txtUWSelectionCriteria" value=1 <%if objRS2("UWSelectionCriteria") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UWMC Selection Criteria for Lung Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWebsitesForLearning" value=1 <%if objRS2("WebsitesForLearning") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Websites for patient learning and resources</td>
							<td><input type=checkbox name="txtPtAcknowledgmt" value=1 <%if objRS2("PtAcknowledgmt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox60">"Patient Acknowledgement for Lung Tx" given</td>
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
								<td colspan="3" bgcolor="#dbdbdb"><%=objRS2("EducationMinutes")%>	minutes spent with patient discussing Lung transplant. <%=objRS2("EducationFormat")%></td>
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
						<td><%if objRS2("UWSelectionCriteria") then Response.Write "&#9632"%>UWMC Selection Criteria for Lung Transplantation given</td>
						</tr>
						<tr>
							<td></td>
							<td><%if objRS2("WebsitesForLearning") then Response.Write "&#9632"%>Websites for patient learning and resources</td>
						<td><%if objRS2("PtAcknowledgmt") then Response.Write "&#9632"%>"Patient Acknowledgement for Lung Tx" given</td>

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

			Elseif objRS2("EducationType")="Pre-Listing Education" then%>
					<Table border=0 cellpadding="1" cellspacing="1" width="100%" ID="Table9">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By Whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where EmployeeLogin in ('khoffman','amybaker','pederk','nweat','birvine','stenwall','gipson','birvine') Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td><select name=txtNurseID >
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
							<td bgcolor="#dbdbdb" nowrap>Type of Education:</td>
							<td><select name=txtEduType>
							<option></option>
							<option <%If objRS2("EduType") = "On-on-one" Then Response.Write "selected"%>>On-on-one</option>
							<option <%If objRS2("EduType") = "Telephone" Then Response.Write "selected"%>>Telephone</option>
							</select></td>
						</tr>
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
								<td><font face="Arial Black">Present&nbsp;&nbsp;&nbsp;&nbsp;</font></td>
								<td colspan="2"><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Patient</td>
								<td><input type=checkbox name="txtSpouseatEdu" value=1 <%if objRS2("SpouseatEdu") then Response.Write "CHECKED"%> ID="Checkbox10">Spouse/SO:<input type=text name=txtSpouseEdu maxlength=50 size=20 value="<%=objRS2("SpouseEdu")%>" ID="Text12"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2"><input type=checkbox name="txtMotheratEdu" value=1 <%if objRS2("MotheratEdu") then Response.Write "CHECKED"%> ID="Checkbox11">Mother:<input type=text name=txtMotherEdu maxlength=50 size=22 value="<%=objRS2("MotherEdu")%>" ID="Text13"></td>
								<td><input type=checkbox name="txtFatheratEdu" value=1 <%if objRS2("FatheratEdu") then Response.Write "CHECKED"%> ID="Checkbox12">Father:<input type=text name=txtFatherEdu maxlength=50 size=22 value="<%=objRS2("FatherEdu")%>" ID="Text14"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="2" nowrap><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox13">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text15"></td>
								<td nowrap><input type=checkbox name="txtSonatEdu" value=1 <%if objRS2("SonatEdu") then Response.Write "CHECKED"%> ID="Checkbox63">Son(s):<input type=text name=txtSonEdu maxlength=50 size=32 value="<%=objRS2("SonEdu")%>" ID="Text16"></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Interpreter -
								Language:<input type=text name=txtInterpreterEdu maxlength=50 size=15 value="<%=objRS2("InterpreterEdu")%>" ID="Text16"></td>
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
								minutes spent with patient discussing Lung transplant.
								<Select name="txtEducationFormat" ID="Select6">
											<Option <% If objRS2("EducationFormat")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EducationFormat")="One on one" Then Response.Write "Selected"%>>One on one
											<Option <% If objRS2("EducationFormat")="Class" Then Response.Write "Selected"%>>Class
											</Select></td>

						</tr>

						</table>
					<hr>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr valign=top>
							<td><font face="Arial Black">Discussion</font></td>
							<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>
							Patient readiness for active listing</td>
							<td><input type=checkbox name="txtReviewObjectives" value=1 <%if objRS2("ReviewObjectives") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>
							Placement on waiting list process</td>
						</tr>
						<tr valign=top>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >
							Contact numbers (<a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/demographic.asp&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>>update in MAX</a>)</td>
							<td><input type=checkbox name="txtDiscAddr" value=1 <%if objRS2("DiscAddr") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >
							Local address (update in Epic)</td>
						</tr>
						<tr valign=top>
							<td></td>
							<td><input type=checkbox name="txtDiscZip" value=1 <%if objRS2("DiscZip") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >
							Verify zip code (update in Epic)
							<li>permanent or temporary</td>
							<td><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >
							Travel plan (<a target=_blank href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/demographic.asp&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>>update in MAX</a>)
							<li>preferred route (ground vs air)
							<li>estimated travel time(s)</td>
						</tr>
						<tr valign=top>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit13">
								<%end If%>
							</td>
							<td colspan=2><input type=checkbox name="txtEvalTiming" value=1 <%if objRS2("EvalTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Importance of notifying transplant team promptly for any event/change that may affect readiness or ability to be transplanted including (but not limited to):<br>
							<li>Symptoms of active infection such as fever, chills, changes in productive cough, N/V/D or any other symptoms that may indicate active infection
							<li>Changes in or loss of insurance coverage
							<li>Changes in caregiver plan or availability of caregivers
							<li>Changes in travel plan
							<li>Hospital admission
							<li>New medical diagnosis
							<li>Need for surgical procedure
							<li>Any event or change that would impact their ability to undergo transplant
							<li>Travel plans that would take you away from your listed address/change travel time
							<li>New, progressive or worsening symptoms or an acute exacerbation
							<li>Others:<br><textarea rows=3 cols=85 name=txtTestsComment style="font:10pt Arial"><%=objRS2("TestsComment")%></textarea>
							</td>
						</tr>
						<tr valign=top>
							<td></td>
							<td><input type=checkbox name="txtPtContractAgreemt" value=1 <%if objRS2("PtContractAgreemt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Waiting List Overview</td>
							<td><input type=checkbox name="txtPurposeTesting" value=1 <%if objRS2("PurposeTesting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UWMC Lung Tx appointments, diagnostic and laboratory testing updates</td>
						</tr>
						<tr valign=top>
							<td></td>
							<td><input type=checkbox name="txtTestsRequired" value=1 <%if objRS2("TestsRequired") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Maintain regular, ongoing care with current providers such as PCP, Pulmonary MD</td>
							<td><input type=checkbox name="txtIntvsExtStudies" value=1 <%if objRS2("IntvsExtStudies") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Continue other health maintenance such as exercise, dental care</td>
						</tr>
						<tr valign=top>
							<td></td>
							<td colspan=2><input type=checkbox name="txtDiscListLtr" value=1 <%if objRS2("DiscListLtr") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%>>Listing Letter with date of placement on waiting list</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Patient Questions:<br><textarea rows=5 cols=85 name=txtComments style="font:10pt Arial"><%=objRS2("Comments")%></textarea></td>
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

			<%Elseif objRS2("EducationType")="Pre-Tx Class" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where EmployeeLogin in ('khoffman','amybaker','pederk','nweat','birvine','stenwall','gipson','birvine') Order by EmployLName, EmployFName", Oconn, 1, 3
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
						<Table border=0 cellpadding="1" cellspacing="0" width="100%" ID="Table10">

						<tr>
							<td><font face="Arial Black">Present&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></td>
							<td><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Patient</td>
							<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Interpreter -
							Language:<input type=text name=txtInterpreterEdu maxlength=50 size=15 value="<%=objRS2("InterpreterEdu")%>" ID="Text16"></td>
						</tr>
						<tr>
							<td></td><td nowrap>
							<input type=text name=txtRelName1 maxlength=50 size=22 value="<%=objRS2("RelName1")%>">
							<select name=txtRelType1><option></option>
							<%Set objRS3 = oConn.Execute("SELECT RelType FROM LungNursingEduRelation")
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType1") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName2 maxlength=50 size=22 value="<%=objRS2("RelName2")%>">
							<select name=txtRelType2><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType2") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName3 maxlength=50 size=22 value="<%=objRS2("RelName3")%>">
							<select name=txtRelType3><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType3") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName4 maxlength=50 size=22 value="<%=objRS2("RelName4")%>">
							<select name=txtRelType4><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType4") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select></td>
							<td nowrap>
							<input type=text name=txtRelName5 maxlength=50 size=22 value="<%=objRS2("RelName5")%>">
							<select name=txtRelType5><option></option>
							<%Set objRS3 = oConn.Execute("SELECT RelType FROM LungNursingEduRelation")
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType5") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName6 maxlength=50 size=22 value="<%=objRS2("RelName6")%>">
							<select name=txtRelType6><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType6") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName7 maxlength=50 size=22 value="<%=objRS2("RelName7")%>">
							<select name=txtRelType7><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType7") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName8 maxlength=50 size=22 value="<%=objRS2("RelName8")%>">
							<select name=txtRelType8><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType8") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select></td>
							<%objRS3.Close
							Set objRS3 = Nothing%>
						</tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text18">
								minutes spent with patient discussing Lung transplant.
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
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant and Program Overview</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtReviewObjectives" value=1 <%if objRS2("ReviewObjectives") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >General transplant overview</td>
							<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UWMC Lung Tx program</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Transplant volume</td>
							<td><input type=checkbox name="txtWhenCall911" value=1 <%if objRS2("WhenCall911") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Indications for Bilateral and Single Lung Transplant</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit13">
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Evaluation</font></p></td>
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
							<td><input type=checkbox name="txtPtContractAgreemt" value=1 <%if objRS2("PtContractAgreemt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Transplant Committee Review/Decision</td>
							<td><input type=checkbox name="txtSocialSupport" value=1 <%if objRS2("SocialSupport") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Social support</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtCompliance" value=1 <%if objRS2("Compliance") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Compliance issues</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Approval for Transplant</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAfterApproved" value=1 <%if objRS2("AfterApproved") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Insurance Prior Authorization</td>
							<td><input type=checkbox name="txtRegionListed" value=1 <%if objRS2("RegionListed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >General health maintenance</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMELDSystem" value=1 <%if objRS2("MELDSystem") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Placement on the waiting List</td>
							<td><input type=checkbox name="txtLabsForMELD" value=1 <%if objRS2("LabsForMELD") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Waiting Time</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPrepForCall" value=1 <%if objRS2("PrepForCall") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Travel time guidelines/requirements</td>
							<td><input type=checkbox name="txtWhileWaiting" value=1 <%if objRS2("WhileWaiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Importance of maintaining care with current providers (PCP, Pulm)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtUWSelectionCriteria" value=1 <%if objRS2("UWSelectionCriteria") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox56">Importance of keeping Tx program informed/updated</td>
							<td><input type=checkbox name="txtMultipleListing" value=1 <%if objRS2("MultipleListing") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox58">Multiple Listing Policy</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPtAcknowledgmt" value=1 <%if objRS2("PtAcknowledgmt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox61">Lung Allocation System/Score</td>
							<td><input type=checkbox name="txtLifetimeImmuno" value=1 <%if objRS2("LifetimeImmuno") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox61">UNOS Overview/Regions</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Event</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHospitalLOS" value=1 <%if objRS2("HospitalLOS") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Donor Types - Brain Death and DCD</td>
							<td><input type=checkbox name="txtRecoveryTime" value=1 <%if objRS2("RecoveryTime") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >XVIVO</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTimeInClinic" value=1 <%if objRS2("TimeInClinic") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Recipient Selection</td>
							<td><input type=checkbox name="txtTimeInSeattle" value=1 <%if objRS2("TimeInSeattle") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Organ Recovery</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxSurg" value=1 <%if objRS2("TxSurg") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Transplant Surgery</td>
							<td><input type=checkbox name="txtDonorRisk" value=1 <%if objRS2("DonorRisk") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Donor-Related Risks</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHighRiskDonor" value=1 <%if objRS2("HighRiskDonor") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Higher-than-Standard Risk Donor</td>
							<td><input type=checkbox name="txtRisksComps" value=1 <%if objRS2("RisksComps") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Risks and Complications</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Post-Transplant Inpatient Care/Teaching</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComplication" value=1 <%if objRS2("Complication") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >ICU and Hospital LOS</td>
							<td><input type=checkbox name="txtReadmission" value=1 <%if objRS2("Readmission") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Caregiver Roles</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtICUExpDevMon" value=1 <%if objRS2("ICUExpDevMon") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >ICU experience/devices/monitoring</td>
							<td><input type=checkbox name="txtRecResp" value=1 <%if objRS2("RecResp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Recipient Responsibilities</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtComVis" value=1 <%if objRS2("ComVis") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Communication/Visitors</td>
							<td><input type=checkbox name="txtTeachDisch" value=1 <%if objRS2("TeachDisch") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Teaching/Prep for Discharge</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPostTxComp" value=1 <%if objRS2("PostTxComp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Post-Transplant Complications</td>
							<td><input type=checkbox name="txtHomeMonCare" value=1 <%if objRS2("HomeMonCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Home Monitoring & Care</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHomePrep" value=1 <%if objRS2("HomePrep") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Preparation to Go Home</td>
							<td><input type=checkbox name="txtThreeMthStay" value=1 <%if objRS2("ThreeMthStay") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >3 month Minimum Stay in Seattle</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPhysRec" value=1 <%if objRS2("PhysRec") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Physical Recovery</td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Wound Care</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtHomeRoutine" value=1 <%if objRS2("HomeRoutine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Daily Home Routine</td>
							<td><input type=checkbox name="txtDischFUCare" value=1 <%if objRS2("DischFUCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >After Discharge F/U Care</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Potential Complications</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtFurtherLToxicity" value=1 <%if objRS2("FurtherLToxicity") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Infection</td>
							<td><input type=checkbox name="txtInfPrev" value=1 <%if objRS2("InfPrev") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Infection Prevention</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtInfDx" value=1 <%if objRS2("InfDx") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Infection Diagnosis/Treatment</td>
							<td><input type=checkbox name="txtRejAcute" value=1 <%if objRS2("RejAcute") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Rejection - Acute & Chronic</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtRejTreat" value=1 <%if objRS2("RejTreat") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Rejection Treatment/Prevention</td>
							<td><input type=checkbox name="txtReadmit" value=1 <%if objRS2("Readmit") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Hospital Readmissions</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtOtherComp" value=1 <%if objRS2("OtherComp") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Other Complications</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Outcome Data</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWebsitesForLearning" value=1 <%if objRS2("WebsitesForLearning") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Goals of Lung Tx</td>
							<td><input type=checkbox name="txtSurvival" value=1 <%if objRS2("Survival") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Survival</td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtSRTRData" value=1 <%if objRS2("SRTRData") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">SRTR Data
							<textarea rows=3 cols=85 name=txtSRTRRpt style="font:10pt Arial"><%=objRS2("SRTRRpt")%></textarea></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtLifeQual" value=1 <%if objRS2("LifeQual") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Quality of Life</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Documentation</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxSelCrit" value=1 <%if objRS2("TxSelCrit") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >UWMC Selection Criteria for Lung Tx</td>
							<td><input type=checkbox name="txtTxPatAck" value=1 <%if objRS2("TxPatAck") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Patient Acknowledgement for Single Lung, Bilateral Lung or Heart/Lung Tx</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtMultiList" value=1 <%if objRS2("MultiList") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Multiple Listing</td>
							<td><input type=checkbox name="txtHSRiskDonor" value=1 <%if objRS2("HSRiskDonor") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Higher-than-Standard Risk Donor</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtClassAtt" value=1 <%if objRS2("ClassAtt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Class Attendance Form</td>
							<td><input type=checkbox name="txtClassAck" value=1 <%if objRS2("ClassAck") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Class Acknowledgement of Educational Materials</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtPatEmpower" value=1 <%if objRS2("PatEmpower") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Websites for patient learning and empowerment</td>
							<td><input type=checkbox name="txtPatSat" value=1 <%if objRS2("PatSat") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox59">Patient Satisfaction Resources</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Other Discussion:<br><textarea rows=3 cols=85 name=txtComments style="font:10pt Arial"><%=objRS2("Comments")%></textarea></td>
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

			<%Elseif objRS2("EducationType")="Pre-Tx Pharmacy Class" then%>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table9">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where EmployeeLogin in ('khoffman','amybaker','pederk','nweat','birvine','stenwall','gipson','birvine') Order by EmployLName, EmployFName", Oconn, 1, 3
								%>
							<td colspan="3"><select name=txtNurseID >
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
							</select>
							Others:<input type=text name=txtOtherTeachers maxlength=50 size=25 value="<%=objRS2("OtherTeachers")%>"></td>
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
						<Table border=0 cellpadding="1" cellspacing="0" width="100%" ID="Table10">
						<tr>
							<td><font face="Arial Black">Present&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</font></td>
							<td><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox8">Patient</td>
							<td><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Interpreter -
							Language:<input type=text name=txtInterpreterEdu maxlength=50 size=15 value="<%=objRS2("InterpreterEdu")%>" ID="Text16"></td>
						</tr>
						<tr>
							<td></td><td nowrap>
							<input type=text name=txtRelName1 maxlength=50 size=22 value="<%=objRS2("RelName1")%>">
							<select name=txtRelType1><option></option>
							<%Set objRS3 = oConn.Execute("SELECT RelType FROM LungNursingEduRelation")
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType1") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName2 maxlength=50 size=22 value="<%=objRS2("RelName2")%>">
							<select name=txtRelType2><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType2") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName3 maxlength=50 size=22 value="<%=objRS2("RelName3")%>">
							<select name=txtRelType3><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType3") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName4 maxlength=50 size=22 value="<%=objRS2("RelName4")%>">
							<select name=txtRelType4><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType4") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select></td>
							<td nowrap>
							<input type=text name=txtRelName5 maxlength=50 size=22 value="<%=objRS2("RelName5")%>">
							<select name=txtRelType5><option></option>
							<%Set objRS3 = oConn.Execute("SELECT RelType FROM LungNursingEduRelation")
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType5") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName6 maxlength=50 size=22 value="<%=objRS2("RelName6")%>">
							<select name=txtRelType6><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType6") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName7 maxlength=50 size=22 value="<%=objRS2("RelName7")%>">
							<select name=txtRelType7><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType7") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select><br>
							<input type=text name=txtRelName8 maxlength=50 size=22 value="<%=objRS2("RelName8")%>">
							<select name=txtRelType8><option></option>
							<%objRS3.Requery
							Do While Not objRS3.EOF%>
								<option value="<%=objRS3(0)%>" <%If objRS2("RelType8") = objRS3(0) Then Response.Write "selected"%>><%=objRS3(0)%>
								<%objRS3.MoveNext
							Loop%>
							</select></td>
							<%objRS3.Close
							Set objRS3 = Nothing%>
						</tr>
						<tr>
								<td ></td>
								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEducationMinutes  maxlength=10 size=5 value="<%=objRS2("EducationMinutes")%>" ID="Text18">
								minutes spent with patient discussing Lung transplant.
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
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Preparing for Transplant</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td colspan=2><input type=checkbox name="txtReviewObjectives" value=1 <%if objRS2("ReviewObjectives") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Medication Section of Guide to Your Transplant Education - provided and reviewed</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit13">
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Financial Planning</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtEvalTiming" value=1 <%if objRS2("EvalTiming") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Insurance and financial issues related to paying for medications
							<li>Understand your prescription benefits
							<li>Be financially prepared to pay for medications
							<li>Understand your co-pays and deductibles
							<table border=0 cellpadding=0 cellspacing=0>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Especially for high cost medications such as Valcyte</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Prior Authorization need/process</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Estimate your out-of-pocket expenses for medications</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Medicare B and D plans</td></tr>
							</table>
							<li>Contact your insurance case manager, speak with your local pharmacy and/or contact Tx financial counseling for additional information/resources
							<li>Be alert to any changes in your coverage - contact the transplant financial counselor right away if your insurance changes
							<li>Patient Assistance Programs - provided handout
							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Transplant Medication Education in the Hospital</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtTestsRequired" value=1 <%if objRS2("TestsRequired") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Education process post-transplant including:
							<li>One-on-one teaching with the transplant pharmacist
							<li>Provision of Mediset
							<li>Primary caregiver and/or family member MUST participate in this teaching
							<li>Primary caregiver and patient will fill mediset on day of discharge
							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Pharmacy Planning</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtIntvsExtStudies" value=1 <%if objRS2("IntvsExtStudies") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Discharge process including:
							<li>Provision of discharge prescriptions
							<li>Need to have a pharmacy plan to have prescriptions filled
							<table border=0 cellpadding=0 cellspacing=0>
							<tr valign=top><td width=20></td><td width=20>o</td><td>UWMC Pharmacy may be used if insurance permits to allow for facilitation of PA/Financial assistance if needs arise (Not all prescription coverage plans are contracted with UWMC Pharmacy)</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Determine if your prescription insurance coverage requires a specific pharmacy or mail order pharmacy</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Local pharmacy or UWMC preferred during first 1-2 months due to rapid turn-around time and frequent med changes/adjustments</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>We will assist patient with identifying local pharmacy for post-transplant medications</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Mail Order Pharmacy may generally utilized after first 1-2 months</td></tr>
							</table>
							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">General Medication Education</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtPtContractAgreemt" value=1 <%if objRS2("PtContractAgreemt") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Meaning, need, importance and life-long commitment to taking immunosuppressive medications after transplant
							<br><input type=checkbox name="txtSocialSupport" value=1 <%if objRS2("SocialSupport") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Function, dosing, length of therapy, cost and side effects of:
							<li>Tacrolimus
							<li>Mycophenolate mofetil (Cellcept or Myfortic)
							<li>Prednisone
							<br><input type=checkbox name="txtCompliance" value=1 <%if objRS2("Compliance") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Reviewed possibility of alternative immunosuppressive medications such as Azathioprine, Sirolimus and Cyclosporine
							<br><input type=checkbox name="txtAfterApproved" value=1 <%if objRS2("AfterApproved") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Infection Risk:
							<li>First 3-6 months and lifelong increased susceptibility to infection
							<li>Function, dosing, length of therapy, cost and side effects of:
							<table border=0 cellpadding=0 cellspacing=0>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Clotrimazole</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Valganciclovir/Acyclovir</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Trimethoprim/Sulfamethoxazole</td></tr>
							</table>
							<input type=checkbox name="txtRegionListed" value=1 <%if objRS2("RegionListed") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Additional Medications
							<li>Brief review of function, dosing, length of therapy, cost and side effects of:
							<table border=0 cellpadding=0 cellspacing=0>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Pantoprazole/Omeprazole</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Docusate</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Multivitamin</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Calcium</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Vitamin D</td></tr>
							<tr valign=top><td width=20></td><td width=20>o</td><td>Magnesium</td></tr>
							</table>
							<input type=checkbox name="txtMELDSystem" value=1 <%if objRS2("MELDSystem") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Diabetes post-transplant
							<li>Possibility of needing insulin and/or other diabetic medications/care
							</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Resources</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td colspan=2><input type=checkbox name="txtLabsForMELD" value=1 <%if objRS2("LabsForMELD") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Patient was provided with:
							<li>UWMC Transplant Outpatient Medication Costs
							<li>UWMC Medicines After Your Lung Transplant
							</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Other Discussion:<br><textarea rows=3 cols=85 name=txtComments style="font:10pt Arial"><%=objRS2("Comments")%></textarea></td>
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

			<%ElseIf objRS2("EducationType")="Hosp Discharge Teaching" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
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
								<td><font face="Arial Black">Present&nbsp;&nbsp;&nbsp;</font></td>
								<td ><input type=checkbox name="txtNoOneatEdu" value=1 <%if objRS2("NoOneatEdu") then Response.Write "CHECKED"%> ID="Checkbox15">Patient</td>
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
								<td colspan="2" nowrap><input type=checkbox name="txtDaughteratEdu" value=1 <%if objRS2("DaughteratEdu") then Response.Write "CHECKED"%> ID="Checkbox20">Daughter(s):<input type=text name=txtDaughterEdu maxlength=50 size=27 value="<%=objRS2("DaughterEdu")%>" ID="Text25"></td>
								<td nowrap></td>
						</tr>
						<tr>
								<td></td>
								<td colspan="3"><input type=checkbox name="txtInterpreteratEdu" value=1 <%if objRS2("InterpreteratEdu") then Response.Write "CHECKED"%> ID="Checkbox14">Interpreter -
								Language:<input type=text name=txtInterpreterEdu maxlength=50 size=15 value="<%=objRS2("InterpreterEdu")%>" ID="Text16"></td>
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
								minutes spent with patient discussing Lung transplant.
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
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Clinic Visits</font></p></td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</font></td>
							<td><input type=checkbox name="txtClinicLocation" value=1 <%if objRS2("ClinicLocation") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Location</td>
							<td><input type=checkbox name="txtFUAppoint" value=1 <%if objRS2("FUAppoint") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Frequency of visits</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtClinicRoutine" value=1 <%if objRS2("ClinicRoutine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Clinic routine: labs, CXR, PFTs</td>
							<td><input type=checkbox name="txtBring" value=1 <%if objRS2("Bring") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >What to bring</td>
						</tr>
						<tr>
							<td><%If FullAccess and Len(Request.Form("Action"))=0 then%>
								<input type=submit name="Action" value="Check-all" ID="Submit12">
								<%end If%>
							</td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Telephone Numbers</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtEmergencyNum" value=1 <%if objRS2("EmergencyNum") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox23">After hours/Emergency</td>
							<td><input type=checkbox name="txtCoordContact" value=1 <%if objRS2("CoordContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox24">Coordinator(s)</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtAppointLine" value=1 <%if objRS2("AppointLine") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox22">Appointments</td>
							<td><input type=checkbox name="txtRefillContact" value=1 <%if objRS2("RefillContact") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox41">Prescriptions</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">When To Call</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTemperature" value=1 <%if objRS2("Temperature") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Changes in Vital Signs: HR, BP, Temperature</td>
							<td><input type=checkbox name="txtVomiting" value=1 <%if objRS2("Vomiting") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Changes in GI function: nausea, vomiting, diarrhea</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtNotKeepingMeds" value=1 <%if objRS2("NotKeepingMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Inability to take your medications</td>
							<td><input type=checkbox name="txtChangeMeds" value=1 <%if objRS2("ChangeMeds") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Changes to your medications</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtConditionChange" value=1 <%if objRS2("ConditionChange") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Other symptoms: fevers, chills, headaches, seizures, muscle/joint pain, swelling</td>
							<td><input type=checkbox name="txtShortBreath" value=1 <%if objRS2("ShortBreath") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Changes in breathing: shortness of breath, wheezing, cough, decrease spirometry</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtWoundCare" value=1 <%if objRS2("WoundCare") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox28">Changes in incision: redness, swelling, pain, bleeding, drainage</td>
							<td></td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Daily Self-Monitoring at Home</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtVitals" value=1 <%if objRS2("Vitals") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Check weight, vital signs, blood sugars (if applicable)</td>
							<td><input type=checkbox name="txtSpirometry" value=1 <%if objRS2("Spirometry") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Check Home Spirometry</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtSternal" value=1 <%if objRS2("Sternal") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Sternal precautions and activity restrictions</td>
							<td><input type=checkbox name="txtHandbook" value=1 <%if objRS2("Handbook") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Provide patient with "Post-Lung Transplant Patient Handbook" and review guidelines for self-monitoring</td>
						</tr>
						<tr>
							<td></td>
							<td colspan="2" bgcolor="#dbdbdb" align="center"><p><font face="Arial Black">Lung Transplant Overview</font></p></td>
						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtTxManual" value=1 <%if objRS2("TxManual") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Provide patient with "Lung Transplantation Resource Manual"</td>
							<td><input type=checkbox name="txtImmunosup" value=1 <%if objRS2("Immunosup") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> ID="Checkbox68">Review immunosuppression: purpose, potential side effects & interventions, non-compliance</td>

						</tr>
						<tr>
							<td></td>
							<td><input type=checkbox name="txtInfection" value=1 <%if objRS2("Infection") or Request.Form("Action") = "Check-all" then Response.Write "CHECKED"%> >Review Infection Control: handwashing, use of a mask, and general infection prevention</td>
							<td></td>
						</tr>
						<tr><td>&nbsp;</td></tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Other Discussion:<br><textarea rows=3 cols=85 name=txtComments style="font:10pt Arial"><%=objRS2("Comments")%></textarea></td>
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

			<%ElseIf objRS2("EducationType")="Discharge Planning Progress" then%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
						<tr>
								<td width="15%"><font face="Arial Black">Discharge</td>
								<td bgcolor="#dbdbdb">By Whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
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
						<tr>
								<td><font face="Arial Black">Planning</td>
								<td width="21%" bgcolor="#dbdbdb">Meeting Date:</td>
								<td colspan=3><input type=text name=txtEducationDate onBlur="validate_date(this,'TalkDate')" maxlength=10 size=10 value=<%=objRS2("EducationDate")%> ID="Text19">
								Time:<input type=text name=txtEducationTime maxlength=50 size=7 value="<%=objRS2("EducationTime")%>" ID="Text20"></td>
						</tr>
						</table><hr>
						<Table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table16">
						<tr><td width="15%"><font face="Arial Black">Present</td><td bgcolor="#dbdbdb">Nurses:</td><td><input type=text name=txtNurses size=60 value="<%=objRS2("Nurses")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Nurse Managers:</td><td><input type=text name=txtNurseManagers size=60 value="<%=objRS2("NurseManagers")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Tx Coordinators:</td><td><input type=text name=txtTxCoordinators size=60 value="<%=objRS2("TxCoordinators")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Thoracic Surgeons:</td><td><input type=text name=txtThoracicSurgeons size=60 value="<%=objRS2("ThoracicSurgeons")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Pulmonary Tx:</td><td><input type=text name=txtPulmonaryTx size=60 value="<%=objRS2("PulmonaryTx")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Social Workers:</td><td><input type=text name=txtSWs size=60 value="<%=objRS2("SWs")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">OTs:</td><td><input type=text name=txtOTs size=60 value="<%=objRS2("OTs")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">PTs:</td><td><input type=text name=txtPTs size=60 value="<%=objRS2("PTs")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">RTs:</td><td><input type=text name=txtRTs size=60 value="<%=objRS2("RTs")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Pharmacists:</td><td><input type=text name=txtPharmacists size=60 value="<%=objRS2("Pharmacists")%>" ID="Text21"></td></tr>
						<tr><td></td><td bgcolor="#dbdbdb">Others:</td><td><input type=text name=txtOthers size=60 value="<%=objRS2("Others")%>" ID="Text21"></td></tr>
						</table><hr>
						<table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table16">
						<tr>
							<td width="15%"><font face="Arial Black">Discussion</td>
							<td bgcolor="#dbdbdb">Medication Teaching - Patient and Caregivers</td>
						</tr>
						<tr>
							<td><font face="Arial Black">Items</td>
							<td><input type=radio name="txtDiscMedTeach" value="C" <%If objRS2("DiscMedTeach") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscMedTeach" value="P" <%If objRS2("DiscMedTeach") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscMedTeach" value="N" <%If objRS2("DiscMedTeach") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscMedTeachCom style='font:10pt Arial'><%=objRS2("DiscMedTeachCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">PFTs</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscPFTs" value="C" <%If objRS2("DiscPFTs") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscPFTs" value="P" <%If objRS2("DiscPFTs") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscPFTs" value="N" <%If objRS2("DiscPFTs") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscPFTsCom style='font:10pt Arial'><%=objRS2("DiscPFTsCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">PT Teaching - Patient and Caregiver</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscPT" value="C" <%If objRS2("DiscPT") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscPT" value="P" <%If objRS2("DiscPT") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscPT" value="N" <%If objRS2("DiscPT") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscPTCom style='font:10pt Arial'><%=objRS2("DiscPTCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">OT Teaching - Patient and Caregiver</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscOT" value="C" <%If objRS2("DiscOT") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscOT" value="P" <%If objRS2("DiscOT") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscOT" value="N" <%If objRS2("DiscOT") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscOTCom style='font:10pt Arial'><%=objRS2("DiscOTCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">RT Microspirometry Teaching</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscRT" value="C" <%If objRS2("DiscRT") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscRT" value="P" <%If objRS2("DiscRT") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscRT" value="N" <%If objRS2("DiscRT") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscRTCom style='font:10pt Arial'><%=objRS2("DiscRTCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Nutrition</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscNutrition" value="C" <%If objRS2("DiscNutrition") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscNutrition" value="P" <%If objRS2("DiscNutrition") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscNutrition" value="N" <%If objRS2("DiscNutrition") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscNutritionCom style='font:10pt Arial'><%=objRS2("DiscNutritionCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Social Work</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscSW" value="C" <%If objRS2("DiscSW") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscSW" value="P" <%If objRS2("DiscSW") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscSW" value="N" <%If objRS2("DiscSW") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscSWCom style='font:10pt Arial'><%=objRS2("DiscSWCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Tx Coordinator Teaching - Patient and Caregiver</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscTxCoord" value="C" <%If objRS2("DiscTxCoord") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscTxCoord" value="P" <%If objRS2("DiscTxCoord") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscTxCoord" value="N" <%If objRS2("DiscTxCoord") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscTxCoordCom style='font:10pt Arial'><%=objRS2("DiscTxCoordCom")%></textarea><br>&nbsp;</td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb">Endocrine</td>
						</tr>
						<tr>
							<td></td>
							<td><input type=radio name="txtDiscEndocrine" value="C" <%If objRS2("DiscEndocrine") = "C" Then Response.Write "checked"%>>Completed
							<input type=radio name="txtDiscEndocrine" value="P" <%If objRS2("DiscEndocrine") = "P" Then Response.Write "checked"%>>In Process
							<input type=radio name="txtDiscEndocrine" value="N" <%If objRS2("DiscEndocrine") = "N" Then Response.Write "checked"%>>Not Appropriate/Not Applicable</td>
						</tr>
						<tr>
							<td></td>
							<td><textarea rows=2 cols=80 name=txtDiscEndocrineCom style='font:10pt Arial'><%=objRS2("DiscEndocrineCom")%></textarea><br>&nbsp;</td>
						</tr>
						</table><hr>
						<table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table16">
						<tr valign=top>
							<td width="15%"><font face="Arial Black">Plan</td>
							<td><textarea rows=2 cols=80 name=txtComments style='font:10pt Arial'><%=objRS2("Comments")%></textarea></td>
						</tr>
						</table><hr>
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
			<%ElseIf objRS2("EducationType")="Post-tx Checkout Education" then
				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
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
								minutes spent with patient discussing Lung transplant.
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
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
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
								minutes spent with patient discussing Lung transplant.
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

				Elseif  objRS2("EducationType")="LTFU Education" then



				If Len(objRS2("EduAuthenticatedBy"))=0 or ISNULL(objRS2("EduAuthenticatedBy")) or Request.Form("Action") = "Change"  then

                Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where PatientID ="&Request.QueryString("ID")&"  and VisitDate='"&CStr(objRS2("EducationDate"))&"' " , oConn, 1, 3%>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table30">
						<tr>
								<td ><font face="Arial Black">Education</font></td>
								<td   bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * from LungEmployees Where Job='Nurse' and Inactive =0  Order by EmployLName, EmployFName", Oconn, 1, 3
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
								minutes spent with patient discussing Lung transplant.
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
