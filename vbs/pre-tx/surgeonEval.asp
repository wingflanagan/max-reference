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
		if (emptyvalidation(txtEvalDate,"The Eval Date is empty")==false) {txtEvalDate.focus(); return false;};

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
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx"  Then

			If Request.Form("Action") = "Save"  Then

			         'Set required variables
					adCmdText = 1

			        Set objRS=  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from PreTxSurgEval where ReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3
					if objRS.EOF then

					    'Start building the SQL string
					    strInsert = "Insert into PreTxSurgEval (PatientID "
					    strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					    'Add the value if present
					     strInsert = strInsert & ", ReferralID"
					    strValues = strValues &", "&Request.QueryString("Referral")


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

					end If

					objRS.Close
					Set objRS = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxSurgEval SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", SurgeonEval = '" &Cstr(Request.Form("txtSurgeonEval")) & "' "
					strSQL = strSQL & ", EvalByWho = '" &Cstr(Request.Form("txtEvalByWho")) & "' "
					strSQL = strSQL & ", EvalTime = '" &Cstr(Request.Form("txtEvalTime")) & "' "
					strSQL = strSQL & ", EvalMinutes = '" &Cstr(Request.Form("txtEvalMinutes")) & "' "
					If Len(Request.Form("txtEvalDate"))=0 Then
						strSQL = strSQL & ", EvalDate = Null"
					Else
						strSQL = strSQL & ", EvalDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtEvalDate")) & "'"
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
					strSQL = strSQL & ", SpouseTalk = '" &Cstr(Request.Form("txtSpouseTalk")) & "' "
					If Request.Form("txtMotheratTalk") = 1 Then
					strSQL = strSQL & ", MotheratTalk = 1 "
					Else
					strSQL = strSQL & ", MotheratTalk = 0 "
					End If
					strSQL = strSQL & ", MotherTalk = '" &Cstr(Request.Form("txtMotherTalk")) & "' "

					If Request.Form("txtFatheratTalk") = 1 Then
					strSQL = strSQL & ", FatheratTalk = 1 "
					Else
					strSQL = strSQL & ", FatheratTalk = 0 "
					End If
					strSQL = strSQL & ", FatherTalk = '" &Cstr(Request.Form("txtFatherTalk")) & "' "

					If Request.Form("txtSonatTalk") = 1 Then
					strSQL = strSQL & ", SonatTalk = 1 "
					Else
					strSQL = strSQL & ", SonatTalk = 0 "
					End If
					strSQL = strSQL & ", SonTalk = '" &Cstr(Request.Form("txtSonTalk")) & "' "

					If Request.Form("txtDaughteratTalk") = 1 Then
					strSQL = strSQL & ", DaughteratTalk = 1 "
					Else
					strSQL = strSQL & ", DaughteratTalk = 0 "
					End If
					strSQL = strSQL & ", DaughterTalk = '" &Cstr(Request.Form("txtDaughterTalk")) & "' "

					If Request.Form("txtInterpretatTalk") = 1 Then
					strSQL = strSQL & ", InterpretatTalk = 1 "
					Else
					strSQL = strSQL & ", InterpretatTalk = 0 "
					End If
					strSQL = strSQL & ", InterpretTalk = '" &Cstr(Request.Form("txtInterpretTalk")) & "' "


					If Request.Form("txtOtheratTalk") = 1 Then
					strSQL = strSQL & ", OtheratTalk = 1 "
					Else
					strSQL = strSQL & ", OtheratTalk = 0 "
					End If
					strSQL = strSQL & ", OtherTalk = '" &Cstr(Request.Form("txtOtherTalk")) & "' "

					strSQL = strSQL & ", ChiefComplaint = '"& Cstr(newstr(Request.Form("txtChiefComplaint"))) & "'"
					If Request.Form("txtChills") = 1 Then
					strSQL = strSQL & ", Chills = 1 "
					Else
					strSQL = strSQL & ", Chills = 0 "
					End If
					If Request.Form("txtFever") = 1 Then
					strSQL = strSQL & ", Fever = 1 "
					Else
					strSQL = strSQL & ", Fever = 0 "
					End If
					If Request.Form("txtDecondition") = 1 Then
					strSQL = strSQL & ", Decondition = 1 "
					Else
					strSQL = strSQL & ", Decondition = 0 "
					End If
                    strSQL = strSQL & ", GeneralDetails = '"& Cstr(newstr(Request.Form("txtGeneralDetails"))) & "'"
					strSQL = strSQL & ", InadequateNutrition = '"& Cstr(Request.Form("txtInadequateNutrition")) & "'"
					strSQL = strSQL & ", NutritionDetails = '"& Cstr(newstr(Request.Form("txtNutritionDetails"))) & "'"
					strSQL = strSQL & ", MalignancyDetails = '"& Cstr(newstr(Request.Form("txtMalignancyDetails"))) & "'"
					strSQL = strSQL & ", HypertensionDetails = '"& Cstr(newstr(Request.Form("txtHypertensionDetails"))) & "'"
					strSQL = strSQL & ", ImmunoDz = '"& Cstr(Request.Form("txtImmunoDz")) & "'"
					strSQL = strSQL & ", ImmunoDzDetails = '"& Cstr(newstr(Request.Form("txtImmunoDzDetails"))) & "'"
					strSQL = strSQL & ", InfectiousDz = '"& Cstr(Request.Form("txtInfectiousDz")) & "'"
					strSQL = strSQL & ", InfectiousDzDetails = '"& Cstr(newstr(Request.Form("txtInfectiousDzDetails"))) & "'"
					strSQL = strSQL & ", NeuroDz = '"& Cstr(Request.Form("txtNeuroDz")) & "'"
					strSQL = strSQL & ", NeuroDzDetails = '"& Cstr(newstr(Request.Form("txtNeuroDzDetails"))) & "'"
					strSQL = strSQL & ", EyeDetails = '"& Cstr(newstr(Request.Form("txtEyeDetails"))) & "'"
					strSQL = strSQL & ", ThyroidDz = '"& Cstr(Request.Form("txtThyroidDz")) & "'"
					strSQL = strSQL & ", ThyroidDzDetails = '"& Cstr(newstr(Request.Form("txtThyroidDzDetails"))) & "'"
					strSQL = strSQL & ", PulmonaryDzDetails = '"& Cstr(newstr(Request.Form("txtPulmonaryDzDetails"))) & "'"
					strSQL = strSQL & ", CVDzDetails = '"& Cstr(newstr(Request.Form("txtCVDzDetails"))) & "'"
					strSQL = strSQL & ", RenalDzDetails = '"& Cstr(newstr(Request.Form("txtRenalDzDetails"))) & "'"
					If Request.Form("txtEyePain") = 1 Then
					strSQL = strSQL & ", EyePain = 1 "
					Else
					strSQL = strSQL & ", EyePain = 0 "
					End If
					If Request.Form("txtVisionChange") = 1 Then
					strSQL = strSQL & ", VisionChange = 1 "
					Else
					strSQL = strSQL & ", VisionChange = 0 "
					End If
					If Request.Form("txtItchyEye") = 1 Then
					strSQL = strSQL & ", ItchyEye = 1 "
					Else
					strSQL = strSQL & ", ItchyEye = 0 "
					End If
					strSQL = strSQL & ", BleedingDz = '"& Cstr(Request.Form("txtBleedingDz")) & "'"
					strSQL = strSQL & ", BleedingDzDetails = '"& Cstr(newstr(Request.Form("txtBleedingDzDetails"))) & "'"
					strSQL = strSQL & ", ClottingDz = '"& Cstr(Request.Form("txtClottingDz")) & "'"
					strSQL = strSQL & ", ClottingDzDetails = '"& Cstr(newstr(Request.Form("txtClottingDzDetails"))) & "'"
					strSQL = strSQL & ", DiabetesDetails = '"& Cstr(newstr(Request.Form("txtDiabetesDetails"))) & "'"
					strSQL = strSQL & ", BoneDzDetails = '"& Cstr(newstr(Request.Form("txtBoneDzDetails"))) & "'"
					If Request.Form("txtSkinRash") = 1 Then
					strSQL = strSQL & ", SkinRash = 1 "
					Else
					strSQL = strSQL & ", SkinRash = 0 "
					End If
					If Request.Form("txtHives") = 1 Then
					strSQL = strSQL & ", Hives = 1 "
					Else
					strSQL = strSQL & ", Hives = 0 "
					End If
					If Request.Form("txtSkinLesion") = 1 Then
					strSQL = strSQL & ", SkinLesion = 1 "
					Else
					strSQL = strSQL & ", SkinLesion = 0 "
					End If
					If Request.Form("txtSkinItch") = 1 Then
					strSQL = strSQL & ", SkinItch = 1 "
					Else
					strSQL = strSQL & ", SkinItch = 0 "
					End If
					strSQL = strSQL & ", SkinDetails = '"& Cstr(newstr(Request.Form("txtSkinDetails"))) & "'"
					strSQL = strSQL & ", OtherReviewSystem = '"& Cstr(newstr(Request.Form("txtOtherReviewSystem"))) & "'"
					strSQL = strSQL & ", Temperature = '"& Cstr(Request.Form("txtTemperature")) & "'"
					strSQL = strSQL & ", Appearance = '"& Cstr(newstr(Request.Form("txtAppearance")))&"'"
					strSQL = strSQL & ", MoodAlert = '"& Cstr(newstr(Request.Form("txtMoodAlert")))&"'"
					strSQL = strSQL & ", MoodConfused = '"& Cstr(newstr(Request.Form("txtMoodConfused")))&"'"
					strSQL = strSQL & ", MoodAnxious = '"& Cstr(newstr(Request.Form("txtMoodAnxious")))&"'"
					strSQL = strSQL & ", MoodOriented = '"& Cstr(newstr(Request.Form("txtMoodOriented")))&"'"
					strSQL = strSQL & ", MoodAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodAcuteDistress")))&"'"
					strSQL = strSQL & ", MoodNoAcuteDistress = '"& Cstr(newstr(Request.Form("txtMoodNoAcuteDistress")))&"'"
					strSQL = strSQL & ", Respiration = '"& Cstr(newstr(Request.Form("txtRespiration")))&"'"
					strSQL = strSQL & ", BPLArm1 = '"& Cstr(newstr(Request.Form("txtBPLArm1")))&"'"
					strSQL = strSQL & ", BPRArm1 = '"& Cstr(newstr(Request.Form("txtBPRArm1")))&"'"
					strSQL = strSQL & ", BPLArm2 = '"& Cstr(newstr(Request.Form("txtBPLArm2")))&"'"
					strSQL = strSQL & ", BPRArm2 = '"& Cstr(newstr(Request.Form("txtBPRArm2")))&"'"
					strSQL = strSQL & ", BPLArm3 = '"& Cstr(newstr(Request.Form("txtBPLArm3")))&"'"
					strSQL = strSQL & ", BPRArm3 = '"& Cstr(newstr(Request.Form("txtBPRArm3")))&"'"
					strSQL = strSQL & ", PulseR= '"& Cstr(newstr(Request.Form("txtPulseR")))&"'"
					strSQL = strSQL & ", PulseL = '"& Cstr(newstr(Request.Form("txtPulseL")))&"'"
					strSQL = strSQL & ", Fundi = '"& Cstr(newstr(Request.Form("txtFundi")))&"'"
					strSQL = strSQL & ", FundiNotSeen = '"& Cstr(newstr(Request.Form("txtFundiNotSeen")))&"'"
					strSQL = strSQL & ", FundiPickList = '"& Cstr(newstr(Request.Form("txtFundiPickList")))&"'"
					strSQL = strSQL & ", Grade = '"& Cstr(newstr(Request.Form("txtGrade")))&"'"
					strSQL = strSQL & ", Sclera = '"& Cstr(newstr(Request.Form("txtSclera")))&"'"
					strSQL = strSQL & ", Conjunctiva = '"& Cstr(newstr(Request.Form("txtConjunctiva")))&"'"
					strSQL = strSQL & ", Oropharynx = '"& Cstr(newstr(Request.Form("txtOropharynx")))&"'"
					strSQL = strSQL & ", ScleraDetail = '"& Cstr(newstr(Request.Form("txtScleraDetail")))&"'"
					strSQL = strSQL & ", ConjunctivaDetail = '"& Cstr(newstr(Request.Form("txtConjunctivaDetail")))&"'"
					strSQL = strSQL & ", OropharynxDetail = '"& Cstr(newstr(Request.Form("txtOropharynxDetail")))&"'"
					strSQL = strSQL & ", Neck = '"& Cstr(newstr(Request.Form("txtNeck")))&"'"
					strSQL = strSQL & ", LymphNodes = '"& Cstr(newstr(Request.Form("txtLymphNodes")))&"'"
					strSQL = strSQL & ", CarotidBruitL = '"& Cstr(newstr(Request.Form("txtCarotidBruitL")))&"'"
					strSQL = strSQL & ", CarotidBruitR = '"& Cstr(newstr(Request.Form("txtCarotidBruitR")))&"'"
					strSQL = strSQL & ", CarotidBruitLDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitLDetail")))&"'"
					strSQL = strSQL & ", CarotidBruitRDetail = '"& Cstr(newstr(Request.Form("txtCarotidBruitRDetail")))&"'"
					strSQL = strSQL & ", Thyroid = '"& Cstr(newstr(Request.Form("txtThyroid")))&"'"
					strSQL = strSQL & ", ThyroidDetail = '"& Cstr(newstr(Request.Form("txtThyroidDetail")))&"'"
					strSQL = strSQL & ", JVP = '"& Cstr(newstr(Request.Form("txtJVP")))&"'"
					strSQL = strSQL & ", JVPDetail = '"& Cstr(newstr(Request.Form("txtJVPDetail")))&"'"
					strSQL = strSQL & ", CardiacS1 = '"& Cstr(newstr(Request.Form("txtCardiacS1")))&"'"
					strSQL = strSQL & ", CardiacS2 = '"& Cstr(newstr(Request.Form("txtCardiacS2")))&"'"
					strSQL = strSQL & ", CardiacRub = '"& Cstr(newstr(Request.Form("txtCardiacRub")))&"'"
					strSQL = strSQL & ", CardiacGallop = '"& Cstr(newstr(Request.Form("txtCardiacGallop")))&"'"
					strSQL = strSQL & ", CardiacMurmur = '"& Cstr(newstr(Request.Form("txtCardiacMurmur")))&"'"
					strSQL = strSQL & ", CardiacDetail = '"& Cstr(newstr(Request.Form("txtCardiacDetail")))&"'"
					strSQL = strSQL & ", LungsSound = '"& Cstr(newstr(Request.Form("txtLungsSound")))&"'"
					strSQL = strSQL & ", LungsSoundDetail = '"& Cstr(newstr(Request.Form("txtLungsSoundDetail")))&"'"
					strSQL = strSQL & ", Lungs = '"& Cstr(newstr(Request.Form("txtLungs")))&"'"
					strSQL = strSQL & ", LungsDetail = '"& Cstr(newstr(Request.Form("txtLungsDetail")))&"'"
					strSQL = strSQL & ", Abdomen = '"& Cstr(newstr(Request.Form("txtAbdomen")))&"'"
					strSQL = strSQL & ", Abdomendetail = '"& Cstr(newstr(Request.Form("txtAbdomendetail")))&"'"
					strSQL = strSQL & ", Liver = '"& Cstr(newstr(Request.Form("txtLiver")))&"'"
					strSQL = strSQL & ", LiverDetail = '"& Cstr(newstr(Request.Form("txtLiverDetail")))&"'"
					strSQL = strSQL & ", Bowel = '"& Cstr(newstr(Request.Form("txtBowel")))&"'"
					strSQL = strSQL & ", BowelDetail = '"& Cstr(newstr(Request.Form("txtBowelDetail")))&"'"
					strSQL = strSQL & ", Renal = '"& Cstr(newstr(Request.Form("txtRenal")))&"'"
					strSQL = strSQL & ", RenalDetail = '"& Cstr(newstr(Request.Form("txtRenalDetail")))&"'"
					strSQL = strSQL & ", Neuro = '"& Cstr(newstr(Request.Form("txtNeuro")))&"'"
					strSQL = strSQL & ", NeuroDetail = '"& Cstr(newstr(Request.Form("txtNeuroDetail")))&"'"
					strSQL = strSQL & ", Reflex = '"& Cstr(newstr(Request.Form("txtReflex")))&"'"
					strSQL = strSQL & ", ReflexDetail = '"& Cstr(newstr(Request.Form("txtReflexDetail")))&"'"
					strSQL = strSQL & ", RectalDetail = '"& Cstr(newstr(Request.Form("txtRectalDetail")))&"'"
					strSQL = strSQL & ", RectalDeferred = '"& Cstr(newstr(Request.Form("txtRectalDeferred")))&"'"
					strSQL = strSQL & ", Extremity = '"& Cstr(newstr(Request.Form("txtExtremity")))&"'"
					strSQL = strSQL & ", ExtremityDetail = '"& Cstr(newstr(Request.Form("txtExtremityDetail")))&"'"
					strSQL = strSQL & ", PulsePopL = '"& Cstr(newstr(Request.Form("txtPulsePopL")))&"'"
					strSQL = strSQL & ", PulsePopR = '"& Cstr(newstr(Request.Form("txtPulsePopR")))&"'"
					strSQL = strSQL & ", PulseDorsalR = '"& Cstr(newstr(Request.Form("txtPulseDorsalR")))&"'"
					strSQL = strSQL & ", PulseDorsalL = '"& Cstr(newstr(Request.Form("txtPulseDorsalL")))&"'"
					strSQL = strSQL & ", ExamOther = '"& Cstr(newstr(Request.Form("txtExamOther")))&"'"
					
					If Len(Request.Form("txtWeightLbs"))=0 Then
						If Len(Request.Form("txtWeightKg"))>0 Then
						strSQL = strSQL & ", WeightLbs = " &CInt(Request.Form("txtWeightKg")*2.2)
						Else
						strSQL = strSQL & ", WeightLbs = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightLbs = "& CDbl(Request.Form("txtWeightLbs"))
					End If
					If Len(Request.Form("txtWeightKg"))=0 Then
						If Len(Request.Form("txtWeightLbs"))>0 Then
						strSQL = strSQL & ", WeightKg = " &CInt(Request.Form("txtWeightLbs")/2.2)
						Else
						strSQL = strSQL & ", WeightKg = Null"
						End IF
					Else
						strSQL = strSQL & ", WeightKg = "& CDbl(Request.Form("txtWeightKg"))
					End If

					
					If Len(Request.Form("txtHeightcm"))=0 Then
						strSQL = strSQL & ", Heightcm = Null"
					Else
						strSQL = strSQL & ", Heightcm = "& CDbl(Request.Form("txtHeightcm"))
					End If
					
					
					strSQL = strSQL & ", CTReview = '"& Cstr(Request.Form("txtCTReview")) & "'"
					strSQL = strSQL & ", CTReviewDetail = '"& Cstr(newstr(Request.Form("txtCTReviewDetail"))) & "'"
					strSQL = strSQL & ", MRIReview = '"& Cstr(Request.Form("txtMRIReview")) & "'"
					strSQL = strSQL & ", MRIReviewDetail = '"& Cstr(newstr(Request.Form("txtMRIReviewDetail"))) & "'"
					strSQL = strSQL & ", ArterioReview = '"& Cstr(Request.Form("txtArterioReview")) & "'"
					strSQL = strSQL & ", ArterioReviewDetail = '"& Cstr(newstr(Request.Form("txtArterioReviewDetail"))) & "'"
					strSQL = strSQL & ", OtherRadiology = '"& Cstr(newstr(Request.Form("txtOtherRadiology"))) & "'"
					strSQL = strSQL & ", SurgImpression = '"& Cstr(Request.Form("txtSurgImpression")) & "'"
					strSQL = strSQL & ", SurgImpressionComment = '"& Cstr(newstr(Request.Form("txtSurgImpressionComment"))) & "'"
					strSQL = strSQL & ", SurgPlan = '"& Cstr(Request.Form("txtSurgPlan")) & "'"
					strSQL = strSQL & ", SurgPlanComment = '"& Cstr(newstr(Request.Form("txtSurgPlanComment"))) & "'"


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

					 Set objRS=  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from Workup where ReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3

					If objRS("Organ")="Liver" then

					    'Start building the SQL string to update insurance table
					    strSQL = "UPDATE PreTxLClinical SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					    strSQL = strSQL & ", PrimDx = '" &Cstr(Request.Form("txtPrimDx")) & "'"
					    strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					    strSQL = strSQL & ", SecDx = '" &Cstr(Request.Form("txtSecDx")) & "'"
					    strSQL = strSQL & ", SecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					    strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"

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

				    ElseIf objRS("Organ")="Intestine" then

					    'Start building the SQL string to update insurance table
					    strSQL = "UPDATE max_adm.PreTxIntestineClinical SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					    strSQL = strSQL & ", PrimDx = '" &Cstr(newstr(Request.Form("txtPrimDx"))) & "'"
					    strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					    strSQL = strSQL & ", SecDx = '" &Cstr(newstr(Request.Form("txtSecDx"))) & "'"
					    strSQL = strSQL & ", SecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					    strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"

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

				Else

					    'Start building the SQL string to update insurance table
					    strSQL = "UPDATE PreTxKPClinical SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					    strSQL = strSQL & ", KPrimDx = '" &Cstr(Request.Form("txtKPrimDx")) & "'"
					    strSQL = strSQL & ", KPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtKPrimDxSpecify"))) & "'"
					    strSQL = strSQL & ", PPrimDx = '" &Cstr(Request.Form("txtPPrimDx")) & "'"
					    strSQL = strSQL & ", PPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPPrimDxSpecify"))) & "'"
					    strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"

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

                objRS.Close
				Set objRS = Nothing
				
				    'Start building the SQL string to update PatientDemo table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " PatientType ='"&Cstr(objRS2("PatientType")) & "' "
					

					strSQL = strSQL & ", Education ='"&Cstr(Request.Form("txtEducation")) & "' "
					strSQL = strSQL & ", Working = '" &Cstr(Request.Form("txtWorking")) & "' "
					strSQL = strSQL & ", EmploymentStatus = '" &Cstr(Request.Form("txtEmplStatus")) & "' "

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
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", LifeSupport = '"& Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", OnVentilator = '"& Cstr(Request.Form("txtOnVentilator")) & "'"
					strSQL = strSQL & ", ArtificialLiver = '"& Cstr(Request.Form("txtArtificialLiver")) & "'"
					strSQL = strSQL & ", OtherMechanism = '"& Cstr(newstr(Request.Form("txtOtherMechanism"))) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHypertension")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					If Request.Form("txtBoneDisease") = 1 Then
					strSQL = strSQL & ", BoneDisease = 1 "
					Else
					strSQL = strSQL & ", BoneDisease = 0 "
					End If
					If Request.Form("txtPulmDisease") = 1 Then
					strSQL = strSQL & ", PulmDisease = 1 "
					Else
					strSQL = strSQL & ", PulmDisease = 0 "
					End If
					If Request.Form("txtCDVDisease") = 1 Then
					strSQL = strSQL & ", CDVDisease = 1 "
					Else
					strSQL = strSQL & ", CDVDisease = 0 "
					End If
					If Request.Form("txtRenalDisease") = 1 Then
					strSQL = strSQL & ", RenalDisease = 1 "
					Else
					strSQL = strSQL & ", RenalDisease = 0 "
					End If
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", FamilyHeartPb = '" &Cstr(Request.Form("txtFamilyHeartPb")) & "'"
					strSQL = strSQL & ", FamilyHeartPbDetail = '" &Cstr(Request.Form("txtFamilyHeartPbDetail")) & "'"
					strSQL = strSQL & ", FamilyAllergy = '" &Cstr(Request.Form("txtFamilyAllergy")) & "'"
					strSQL = strSQL & ", FamilyAllergyDetail = '" &Cstr(Request.Form("txtFamilyAllergyDetail")) & "'"
					strSQL = strSQL & ", FamilyDiabetes = '" &Cstr(Request.Form("txtFamilyDiabetes")) & "'"
					strSQL = strSQL & ", FamilyDiabetesDetail = '" &Cstr(Request.Form("txtFamilyDiabetesDetail")) & "'"
					strSQL = strSQL & ", FamilyCancer = '" &Cstr(Request.Form("txtFamilyCancer")) & "'"
					strSQL = strSQL & ", FamilyCancerDetail = '" &Cstr(Request.Form("txtFamilyCancerDetail")) & "'"
					strSQL = strSQL & ", FamilyBleeding = '" &Cstr(Request.Form("txtFamilyBleeding")) & "'"
					strSQL = strSQL & ", FamilyBleedingDetail = '" &Cstr(Request.Form("txtFamilyBleedingDetail")) & "'"
					strSQL = strSQL & ", FamilyNeurological = '" &Cstr(Request.Form("txtFamilyNeurological")) & "'"
					strSQL = strSQL & ", FamilyNeurologicalDetail = '" &Cstr(Request.Form("txtFamilyNeurologicalDetail")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPb = '" &Cstr(Request.Form("txtFamilyAnesthesiaPb")) & "'"
					strSQL = strSQL & ", FamilyAnesthesiaPbDetail = '" &Cstr(Request.Form("txtFamilyAnesthesiaPbDetail")) & "'"
					strSQL = strSQL & ", FamilyLiverDz = '" &Cstr(Request.Form("txtFamilyLiverDz")) & "'"
					strSQL = strSQL & ", FamilyLiverDzDetail = '" &Cstr(Request.Form("txtFamilyLiverDzDetail")) & "'"
					strSQL = strSQL & ", FamilyRenalDz = '" &Cstr(Request.Form("txtFamilyRenalDz")) & "'"
					strSQL = strSQL & ", FamilyRenalDzDetail = '" &Cstr(Request.Form("txtFamilyRenalDzDetail")) & "'"
                    strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", DrugHx = '" &Cstr(newstr(Request.Form("txtDrugHx"))) & "'"
					If Request.Form("txtFamilyHx") = "1" then
					strSQL = strSQL & ", FamilyHx = 'Unknown'"
					Else
					strSQL = strSQL & ", FamilyHx = ''"
					End If
					strSQL = strSQL & ", FamilyHxDetail = '"& Cstr(newstr(Request.Form("txtFamilyHxDetail"))) & "'"
					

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
				
				If Request.Form("btnSubmit") = "Open and Re-Create Note"  Then
				
				            'Set required variables
				        adCmdText = 1

				    'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxSurgEval SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", EvalAuthenticatedBy = NULL"
					strSQL = strSQL & ", EvalAuthenticatedDate = NULL"
					strSQL = strSQL & ", EvalReAuthent = 0 "
					strSQL = strSQL & ", EvalByWho = NULL"
					strSQL = strSQL & ", EvalDate = NULL"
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
                    
                    objRS2.requery
                    
					Set objRS=  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qSurgeonEval where getReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3

					%>
					
					
					
		            	<%if Len(objRS("EvalAuthenticatedBy"))>0 then%>
			            <font face="Arial Black">Clinic Note Authenticated </font> by <%=objRS("EvalAuthenticatedBy")%> on <%=objRS("EvalAuthenticatedDate")%>
			            <a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			            <br>
			            <form  onsubmit="return formvalidation(this)" action="surgeonEval.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<%If FullAccess then%>
						<input type=submit name="btnSubmit" value="Open and Re-Create Note">
						<%end if %>
						</form>
			            <hr />
			            <%End If%>
            
					<form  onsubmit="return formvalidation(this)" action="surgeonEval.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name="Action" value="Save">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td width="30%" bgcolor="#dbdbdb">Did the patient have a surgical eval for feasibility of Tx?</td>
								<td width="20%"><input type=radio name=txtSurgeonEval value="Yes" <% If objRS("SurgeonEval")="Yes" Then Response.Write "CHECKED"%>> Yes
													<input type=radio name=txtSurgeonEval value="No" <% If objRS("SurgeonEval")="No" Then Response.Write "CHECKED"%>> No</td>
								<td width="20%"  bgcolor="#dbdbdb">By whom:</td>
								<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select FullName, Name from Attendings where Inactive=0 and FullName is not NUll ORDER BY Name", Oconn, 1, 3
								%>
							<td width="30%"><select name=txtEvalByWho>
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("FullName")%>" <% If objRS("EvalByWho")=objRS3("FullName") Then Response.Write "Selected"%>>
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
								<td  bgcolor="#dbdbdb">Date of evaluation:<font color="Red">*</font></td>
								<td  ><input type=text name=txtEvalDate onBlur="validate_date(this,'EvalDate')" maxlength=10 size=10 value=<%=objRS("EvalDate")%>></td>
								<td  bgcolor="#dbdbdb">Time of eval:</td>
								<td ><input type=text name=txtEvalTime maxlength=50 size=10 value="<%=objRS("EvalTime")%>"></td>
						</tr>
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="3"><font face="Arial Black">Present for Evaluation</font></td></tr>
						<tr>
								<td ><input type=checkbox name="txtNoOneatTalk" value=1 <%if objRS("NoOneatTalk") then Response.Write "CHECKED"%>>No One</td>
								<td ><input type=checkbox name="txtSpouseatTalk" value=1 <%if objRS("SpouseatTalk") then Response.Write "CHECKED"%>>Spouse:<input type=text name=txtSpouseTalk maxlength=50 size=20 value="<%=objRS("SpouseTalk")%>"></td>
								<td><input type=checkbox name="txtMotheratTalk" value=1 <%if objRS("MotheratTalk") then Response.Write "CHECKED"%>>Mother:<input type=text name=txtMotherTalk maxlength=50 size=22 value="<%=objRS("MotherTalk")%>"></td>
						</tr>
						<tr>

								<td colspan="2"><input type=checkbox name="txtSonatTalk" value=1 <%if objRS("SonatTalk") then Response.Write "CHECKED"%>>Son(s):<input type=text name=txtSonTalk maxlength=50 size=32 value="<%=objRS("SonTalk")%>"></td>
								<td><input type=checkbox name="txtFatheratTalk" value=1 <%if objRS("FatheratTalk") then Response.Write "CHECKED"%>>Father:<input type=text name=txtFatherTalk maxlength=50 size=22 value="<%=objRS("FatherTalk")%>"></td>
						</tr>
						<tr>

								<td colspan="2"><input type=checkbox name="txtDaughteratTalk" value=1 <%if objRS("DaughteratTalk") then Response.Write "CHECKED"%>>Daughter(s):<input type=text name=txtDaughterTalk maxlength=50 size=27 value="<%=objRS("DaughterTalk")%>"></td>
								<td><input type=checkbox name="txtInterpretatTalk" value=1 <%if objRS("InterpretatTalk") then Response.Write "CHECKED"%>>Interpreter:<input type=text name=txtInterpretTalk maxlength=50 size=20 value="<%=objRS("InterpretTalk")%>"></td>
						</tr>
						<tr>

								<td colspan="3"><input type=checkbox name="txtOtheratTalk" value=1 <%if objRS("OtheratTalk") then Response.Write "CHECKED"%>>Other(s):<input type=text name=txtOtherTalk maxlength=50 size=69 value="<%=objRS("OtherTalk")%>"></td>
						</tr>

						<tr></tr>
						<tr>

								<td colspan="3" bgcolor="#dbdbdb">
								<input type=text name=txtEvalMinutes  maxlength=10 size=5 value="<%=objRS("EvalMinutes")%>">
								minutes spent with patient for transplant evaluation.</td>

						</tr>

						</table>

					<hr>

					<%

					 Set objRS3=  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Workup where ReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3

					If objRS3("Organ")="Liver" then


						%>

					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>	<td width="20%"><font face="Arial Black">Diagnosis</font></td>
								<td width="35%" ></td>
								<td  width="45%"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb">Primary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPrimDx ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PrimDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PrimDxSpecify")%>" ID="Text1"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtSecDx ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("SecDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>


						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td colspan="2"><input type=text name=txtSecDxSpecify maxlength=50 size=44 value="<%=objRS("SecDxSpecify")%>" ID="Text2"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td colspan="2"><input type=text name="txtOtherDx" maxlength=50 size=44 value="<%=objRS("OtherDx")%>" ID="Text3"></td>
						</tr>
						<tr></tr>
						<tr>
									<td colspan="3" bgcolor="#dbdbdb">Chief Complaint - Reason for Transplant Surgical Evaluation:</td>
						</tr>
						<tr><td colspan="3" ><textarea rows=10 cols=75 name=txtChiefComplaint ID="Textarea1"><%=objRS("ChiefComplaint")%></textarea></td>
						</tr>
						</Table>

					<%ElseIf objRS3("Organ")="Intestine" then	%>

					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>	<td width="20%"><font face="Arial Black">Diagnosis</font></td>
								<td width="35%" ></td>
								<td  width="45%"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb">Primary intestine Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPrimDx ID="Select8">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("IDxCode")&" - "& objRS1("IDx")%>" <% If objRS("IntestinePrimDx")=objRS1("IDxCode")&" - "& objRS1("IDx") Then Response.Write "Selected"%>>
							<%=objRS1("IDxCode")&" - "& objRS1("IDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=50 size=44 value="<%=objRS("IntestinePrimDxSpecify")%>" ID="Text85"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Intestine Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtSecDx ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("IDxCode")&" - "& objRS1("IDx")%>" <% If objRS("IntestineSecDx")=objRS1("IDxCode")&" - "& objRS1("IDx") Then Response.Write "Selected"%>>
							<%=objRS1("IDxCode")&" - "& objRS1("IDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>


						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td colspan="2"><input type=text name=txtSecDxSpecify maxlength=50 size=44 value="<%=objRS("IntestineSecDxSpecify")%>" ID="Text86"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td colspan="2"><input type=text name="txtOtherDx" maxlength=50 size=44 value="<%=objRS("IntestineOtherDx")%>" ID="Text87"></td>
						</tr>
						<tr></tr>
						<tr>
									<td colspan="3" bgcolor="#dbdbdb">Chief Complaint - Reason for Transplant Surgical Evaluation:</td>
						</tr>
						<tr><td colspan="3" ><textarea rows=10 cols=75 name=txtChiefComplaint ID="Textarea8"><%=objRS("ChiefComplaint")%></textarea></td>
						</tr>
						</Table>

					<%Else%>

					    <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>	<td width="20%"><font face="Arial Black">Diagnosis</font></td>
								<td width="35%" ></td>
								<td  width="45%"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb">Kidney Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from KDiagnosis order by KDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtKPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("KDxCode")&" - "& objRS1("KDx")%>" <% If objRS("KPrimDx")=objRS1("KDxCode")&" - "& objRS1("KDx") Then Response.Write "Selected"%>>
							<%=objRS1("KDxCode")&" - "& objRS1("KDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtKPrimDxSpecify maxlength=50 size=44 value="<%=objRS("KPrimDxSpecify")%>"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Pancreas Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from PDiagnosis order by PDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("PDxCode")&" - "& objRS1("PDx")%>" <% If objRS("PPrimDx")=objRS1("PDxCode")&" - "& objRS1("PDx") Then Response.Write "Selected"%>>
							<%=objRS1("PDxCode")&" - "& objRS1("PDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PPrimDxSpecify")%>"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td colspan="2"><input type=text name="txtOtherDx" maxlength=50 size=44 value="<%=objRS("KPOtherDx")%>" ID="Text88"></td>
						</tr>

						<tr></tr>
						<tr>
									<td colspan="3" bgcolor="#dbdbdb">Chief Complaint - Reason for Transplant Surgical Evaluation:</td>
						</tr>
						<tr><td colspan="3" ><textarea rows=10 cols=75 name=txtChiefComplaint ID="Textarea9"><%=objRS("ChiefComplaint")%></textarea></td>
						</tr>
						</Table>

					<%End If
					objRS3.Close
					Set objRS3 = Nothing%>

					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr><td colspan="3"><font face="Arial Black">Review of System/Co-morbidities</font></td>
						<td>Description</td>
					</tr>

					<tr><td  bgcolor="#dbdbdb">General:</td>
						<td colspan="2">Chills<input type=checkbox name="txtChills" value=1 <%if objRS("Chills") then Response.Write "CHECKED"%> > Fever<input type=checkbox name="txtFever" value=1 <%if objRS("Fever") then Response.Write "CHECKED"%> ID="Checkbox1"> Deconditioning<input type=checkbox name="txtDecondition" value=1 <%if objRS("Decondition") then Response.Write "CHECKED"%> ID="Checkbox2"></td>
						<td><input type=text name=txtGeneralDetails maxlength=500 size=40 value="<%=objRS("GeneralDetails")%>" ID="Text4"></td>
					</tr>
					<tr><td width="10%"></td>
						<td width="30%">Inadequate Nutrition</td>
						<td width="20%"><input type=radio name=txtInadequateNutrition value="Yes" <% If objRS("InadequateNutrition")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								        <input type=radio name=txtInadequateNutrition value="No" <% If objRS("InadequateNutrition")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>
						<td width="40%"><input type=text name=txtNutritionDetails maxlength=500 size=40 value="<%=objRS("NutritionDetails")%>" ID="Text5"></td>
					</tr>
					<tr><td></td>
						<td>Prior malignancy</td>
						<td><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio11"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio12"> No</td>
						<td><Select name=txtTypeMalignancy ID="Select1">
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
								<input type=text name=txtMalignancyDetails maxlength=500 size=12 value="<%=objRS("MalignancyDetails")%>" ID="Text6">

											</td>
					</tr>

					<tr><td bgcolor="#dbdbdb">Allergy/</td>
						<td>Immunological Disease</td>
						<td><input type=radio name=txtImmunoDz value="Yes" <% If objRS("ImmunoDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtImmunoDz value="No" <% If objRS("ImmunoDz")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No</td>
						<td><input type=text name=txtImmunoDzDetails maxlength=500 size=40 value="<%=objRS("ImmunoDzDetails")%>" ID="Text7"></td>
					</tr>
					<tr></tr>
					<tr><td bgcolor="#dbdbdb">Immuno/<br>Infection:</td>
						<td>Infectious Disorder</td>
						<td><input type=radio name=txtInfectiousDz value="Yes" <% If objRS("InfectiousDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio15"> Yes
								<input type=radio name=txtInfectiousDz value="No" <% If objRS("InfectiousDz")="No" Then Response.Write "CHECKED"%> ID="Radio16"> No</td>
						<td><input type=text name=txtInfectiousDzDetails maxlength=500 size=40 value="<%=objRS("InfectiousDzDetails")%>" ID="Text8"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">Neurological:</td>
						<td>Neurologic Disease</td>
						<td><input type=radio name=txtNeuroDz value="Yes" <% If objRS("NeuroDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio17"> Yes
								<input type=radio name=txtNeuroDz value="No" <% If objRS("NeuroDz")="No" Then Response.Write "CHECKED"%> ID="Radio18"> No</td>
						<td><input type=text name=txtNeuroDzDetails maxlength=500 size=40 value="<%=objRS("NeuroDzDetails")%>" ID="Text9"></td>
					</tr>
					<tr></tr>

					<tr><td   bgcolor="#dbdbdb">Eyes:</td>
						<td colspan="2">Pain<input type=checkbox name="txtEyePain" value=1 <%if objRS("EyePain") then Response.Write "CHECKED"%> ID="Checkbox3"> Vision changes<input type=checkbox name="txtVisionChange" value=1 <%if objRS("VisionChange") then Response.Write "CHECKED"%> ID="Checkbox4"> Itchy<input type=checkbox name="txtItchyEye" value=1 <%if objRS("ItchyEye") then Response.Write "CHECKED"%> ID="Checkbox5"></td>
						<td><input type=text name=txtEyeDetails maxlength=500 size=40 value="<%=objRS("EyeDetails")%>" ID="Text10"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">ENT:</td>
						<td>Thyroid Disease</td>
						<td><input type=radio name=txtThyroidDz value="Yes" <% If objRS("ThyroidDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtThyroidDz value="No" <% If objRS("ThyroidDz")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No</td>
						<td><input type=text name=txtThyroidDzDetails maxlength=500 size=40 value="<%=objRS("ThyroidDzDetails")%>" ID="Text11"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">Respiratory:</td>
						<td>Pulmonary Disease</td>
						<td><input type=radio name=txtPulmDisease value=1 <% If objRS("PulmDisease") Then Response.Write "CHECKED"%> ID="Radio21"> Yes
								<input type=radio name=txtPulmDisease value=0 <% If not objRS("PulmDisease") Then Response.Write "CHECKED"%> ID="Radio22"> No</td>
						<td><input type=text name=txtPulmonaryDzDetails maxlength=500 size=40 value="<%=objRS("PulmonaryDzDetails")%>" ID="Text12"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">Cardiac:</td>
						<td>CardiovascularDisease</td>
						<td><input type=radio name=txtCDVDisease value=1 <% If objRS("CDVDisease") Then Response.Write "CHECKED"%> ID="Radio23"> Yes
								<input type=radio name=txtCDVDisease value=0  <% If not objRS("CDVDisease") Then Response.Write "CHECKED"%> ID="Radio24"> No</td>
						<td><input type=text name=txtCVDzDetails maxlength=500 size=40 value="<%=objRS("CVDzDetails")%>" ID="Text13"></td>
					</tr>
					<tr><td></td>
						<td>Hypertension</td>
						<td><input type=radio name=txtSysHypertension value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> ID="Radio25"> Yes
								<input type=radio name=txtSysHypertension value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%> ID="Radio26"> No</td>
						<td><input type=text name=txtHypertensionDetails maxlength=500 size=40 value="<%=objRS("HypertensionDetails")%>" ID="Text14"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">GI:</td>
						<td>Prior Abdominal Surgery</td>
						<td><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio27"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio28"> No</td>
						<td><textarea rows=2 cols=30 name=txtPrevAbdSurgDetail ID="Textarea3"><%=objRS("PrevAbdSurgDetail")%></textarea></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">GU:</td>
						<td>Renal Disease</td>
						<td><input type=radio name=txtRenalDisease value=1 <% If objRS("RenalDisease") Then Response.Write "CHECKED"%> ID="Radio29"> Yes
								<input type=radio name=txtRenalDisease value=0 <% If not objRS("RenalDisease") Then Response.Write "CHECKED"%> ID="Radio30"> No</td>
						<td><input type=text name=txtRenalDzDetails maxlength=500 size=40 value="<%=objRS("RenalDzDetails")%>" ID="Text15"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">Heme/Lym:</td>
						<td>Bleeding Disorder</td>
						<td><input type=radio name=txtBleedingDz value="Yes" <% If objRS("BleedingDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio31"> Yes
								<input type=radio name=txtBleedingDz value="No" <% If objRS("BleedingDz")="No" Then Response.Write "CHECKED"%> ID="Radio32"> No</td>
						<td><input type=text name=txtBleedingDzDetails maxlength=500 size=40 value="<%=objRS("BleedingDzDetails")%>" ID="Text16"></td>
					</tr>
					<tr><td></td>
						<td>Clotting Disorder</td>
						<td><input type=radio name=txtClottingDz value="Yes" <% If objRS("ClottingDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio33"> Yes
								<input type=radio name=txtClottingDz value="No" <% If objRS("ClottingDz")="No" Then Response.Write "CHECKED"%> ID="Radio34"> No</td>
						<td><input type=text name=txtClottingDzDetails maxlength=500 size=40 value="<%=objRS("ClottingDzDetails")%>" ID="Text17"></td>
					</tr>

					<tr><td bgcolor="#dbdbdb">Endo:</td>
						<td colspan="2">Diabetes
						<Select name=txtDiabetes ID="Select7">
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
						<td><input type=text name=txtDiabetesDetails maxlength=500 size=40 value="<%=objRS("DiabetesDetails")%>" ID="Text18"></td>
					</tr>
					<tr></tr>

					<tr><td bgcolor="#dbdbdb">Msk:</td>
						<td>Bone Disease</td>
						<td><input type=radio name=txtBoneDisease value=1 <% If objRS("BoneDisease") Then Response.Write "CHECKED"%> ID="Radio37"> Yes
								<input type=radio name=txtBoneDisease value=0 <% If not objRS("BoneDisease") Then Response.Write "CHECKED"%> ID="Radio38"> No</td>
						<td><input type=text name=txtBoneDzDetails maxlength=500 size=40 value="<%=objRS("BoneDzDetails")%>" ID="Text19"></td>
					</tr>
					<tr></tr>

					<tr><td  bgcolor="#dbdbdb">Skin:</td>
						<td colspan="2">Rash<input type=checkbox name="txtSkinRash" value=1 <%if objRS("SkinRash") then Response.Write "CHECKED"%> ID="Checkbox6"> Hives<input type=checkbox name="txtHives" value=1 <%if objRS("Hives") then Response.Write "CHECKED"%> ID="Checkbox7"> Lesion<input type=checkbox name="txtSkinLesion" value=1 <%if objRS("SkinLesion") then Response.Write "CHECKED"%> ID="Checkbox8"> Itching<input type=checkbox name="txtSkinItch" value=1 <%if objRS("SkinItch") then Response.Write "CHECKED"%> ID="Checkbox9"></td>
						<td><input type=text name=txtSkinDetails maxlength=500 size=40 value="<%=objRS("SkinDetails")%>" ID="Text20"></td>
					</tr>
					<tr></tr>
					<tr><td  bgcolor="#dbdbdb">Other:</td>
						<td colspan="3"><textarea rows=2 cols=60 name=txtOtherReviewSystem ID="Textarea4"><%=objRS("OtherReviewSystem")%></textarea></td>
					</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td colspan="2"><font face="Arial Black">Social History</font></td>
						</tr>
                        <tr>
							<td width="17%" bgcolor="#dbdbdb">Alcohol History:</td>
							<td width="83%" ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text29"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Illicit Drug History:</td>
							<td width="83%" ><input type=text name=txtDrugHx maxlength=500 size=64 value="<%=objRS("DrugHx")%>" ID="Text31"></td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb">Smoking History:</td>
							<td></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr></tr>
						<tr>	<td width="6%"></td>
								<td width="34%" bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td width="60%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio5"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text30"></td>
						</tr>
						
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">Highest Education Level
							<Select name=txtEducation ID="Select10">
											<Option <% If objRS2("Education")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("Education")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS2("Education")="Grade School (0-8)" Then Response.Write "Selected"%>>Grade School (0-8)
											<Option <% If objRS2("Education")="High School (9-12)" Then Response.Write "Selected"%>>High School (9-12)
											<Option <% If objRS2("Education")="Attended College/Technical School" Then Response.Write "Selected"%>>Attended College/Technical School
											<Option <% If objRS2("Education")="Associate/Bachelor Degree" Then Response.Write "Selected"%>>Associate/Bachelor Degree
											<Option <% If objRS2("Education")="Post-College Graduate Degree" Then Response.Write "Selected"%>>Post-College Graduate Degree
											<Option <% If objRS2("Education")="N/A (<5 yrs old)" Then Response.Write "Selected"%>>N/A (<5 yrs old)
											<Option <% If objRS2("Education")="Unknown" Then Response.Write "Selected"%>>Unknown
										</Select></td>
						
						</tr>
						
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">Working for Income?</font>
							<input type=radio name=txtWorking value=Yes <% If objRS2("Working")="Yes" Then Response.Write "CHECKED"%> ID="Radio6">Yes
							<input type=radio name=txtWorking value=No <% If objRS2("Working")="No" Then Response.Write "CHECKED"%> ID="Radio7">No
							<input type=radio name=txtWorking value=Unk <% If objRS2("Working")="Unk" Then Response.Write "CHECKED"%> ID="Radio8">Unk
							<br>Employment status
							<Select name=txtEmplStatus ID="Select11">
											<Option <% If objRS2("EmploymentStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS2("EmploymentStatus")="Working Full Time" Then Response.Write "Selected"%>>Working Full Time
											<Option <% If objRS2("EmploymentStatus")="Working Part Time by Choice" or objRS2("EmploymentStatus")="Working Part Time due to Patient Choice" Then Response.Write "Selected"%>>Working Part Time due to Patient Choice
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Disease" or objRS2("EmploymentStatus")="Working Part Time due to Demands of Treatment" Then Response.Write "Selected"%>>Working Part Time due to Demands of Treatment
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Disability" Then Response.Write "Selected"%>>Working Part Time due to Disability
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Insurance Conflict" Then Response.Write "Selected"%>>Working Part Time due to Insurance Conflict
											<Option <% If objRS2("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" Then Response.Write "Selected"%>>Working Part Time due to Inability to Find Full Time Work
											<Option <% If objRS2("EmploymentStatus")="Working Part Time Reason Unknown" Then Response.Write "Selected"%>>Working Part Time Reason Unknown
											<Option <% If objRS2("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" Then Response.Write "Selected"%>>Working, Part Time vs. Full Time Unknown
											<Option value="Insurance Conflict" <% If objRS2("EmploymentStatus")="Insurance Conflict" Then Response.Write "Selected"%>>Not Working due to Insurance Conflict
											<Option value="Patient Choice - Homemaker" <% If objRS2("EmploymentStatus")="Patient Choice - Homemaker" Then Response.Write "Selected"%>>Not Working Patient Choice - Homemaker
											<Option value="Patient Choice - Student Full Time/Part Time" <% If objRS2("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" Then Response.Write "Selected"%>>Not Working Patient Choice - Student Full Time/Part Time
											<Option value="Demands of Treatment" <% If objRS2("EmploymentStatus")="Not Working due to Disease" or objRS2("EmploymentStatus")="Demands of Treatment" Then Response.Write "Selected"%>>Not Working Demands of Treatment
											<Option <% If objRS2("EmploymentStatus")="Not Working Unable to find Employment" or objRS2("EmploymentStatus")="Inability to Find Work" Then Response.Write "Selected"%>>Inability to Find Work
											<Option value="Patient Choice - Other" <% If objRS2("EmploymentStatus")="Not Working by Choice" or objRS2("EmploymentStatus")="Patient Choice - Other" Then Response.Write "Selected"%>>Not Working Patient Choice - Other
											<Option <% If objRS2("EmploymentStatus")="Disability" Then Response.Write "Selected"%>>Disability
											<Option <% If objRS2("EmploymentStatus")="Retired" or objRS2("EmploymentStatus")="Patient Choice - Retired" Then Response.Write "Selected"%>>Patient Choice - Retired
											<Option <% If objRS2("EmploymentStatus")="Not Applicable - Hospitalized" Then Response.Write "Selected"%>>Not Applicable - Hospitalized
											<Option <% If objRS2("EmploymentStatus")="Unknown" or objRS2("EmploymentStatus")="Not Working Reason Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
						</table>
							<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr><td colspan="3"><font face="Arial Black">Family History</font></td>
						</tr>
						<tr>
							<td colspan="3"><input type=checkbox name="txtFamilyHx" value=1 <% If objRS("FamilyHx")="Unknown" Then Response.Write "CHECKED"%>>
							Unknown
							<input type=text name=txtFamilyHxDetail  size=60 value="<%=objRS("FamilyHxDetail")%>" ></td>
						</tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb">Condition</td>
							<td width="10%" bgcolor="#dbdbdb">Yes  No</td>
							<td width="45%" bgcolor="#dbdbdb">Description(include relation)</td>
						</tr>
						<tr>
							<td  >Heart problems/murmurs</td>
							<td ><input type=radio name=txtFamilyHeartPb value="Yes" <% If objRS("FamilyHeartPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio35">
								<input type=radio name=txtFamilyHeartPb value="No" <% If objRS("FamilyHeartPb")="No" Then Response.Write "CHECKED"%> ID="Radio36"></td>
							<td><input type=text name=txtFamilyHeartPbDetail  size=40 value="<%=objRS("FamilyHeartPbDetail")%>" ID="Text21"></td>
						</tr>
						<tr>
							<td  >Allergy</td>
							<td ><input type=radio name=txtFamilyAllergy value="Yes" <% If objRS("FamilyAllergy")="Yes" Then Response.Write "CHECKED"%> ID="Radio39">
								<input type=radio name=txtFamilyAllergy value="No" <% If objRS("FamilyAllergy")="No" Then Response.Write "CHECKED"%> ID="Radio40"></td>
							<td><input type=text name=txtFamilyAllergyDetail  size=40 value="<%=objRS("FamilyAllergyDetail")%>" ID="Text22"></td>
						</tr>
						<tr>
							<td  >Diabetes</td>
							<td ><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio41">
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio42"></td>
							<td><input type=text name=txtFamilyDiabetesDetail  size=40 value="<%=objRS("FamilyDiabetesDetail")%>" ID="Text23"></td>
						</tr>
						<tr>
							<td  >Cancer</td>
							<td ><input type=radio name=txtFamilyCancer value="Yes" <% If objRS("FamilyCancer")="Yes" Then Response.Write "CHECKED"%> ID="Radio43">
								<input type=radio name=txtFamilyCancer value="No" <% If objRS("FamilyCancer")="No" Then Response.Write "CHECKED"%> ID="Radio44"></td>
							<td><input type=text name=txtFamilyCancerDetail  size=40 value="<%=objRS("FamilyCancerDetail")%>" ID="Text24"></td>
						</tr>
						<tr>
							<td  >Bleeding disorders</td>
							<td ><input type=radio name=txtFamilyBleeding value="Yes" <% If objRS("FamilyBleeding")="Yes" Then Response.Write "CHECKED"%> ID="Radio45">
								<input type=radio name=txtFamilyBleeding value="No" <% If objRS("FamilyBleeding")="No" Then Response.Write "CHECKED"%> ID="Radio46"></td>
							<td><input type=text name=txtFamilyBleedingDetail  size=40 value="<%=objRS("FamilyBleedingDetail")%>" ID="Text25"></td>
						</tr>
						<tr>
							<td  >Neurological disorders</td>
							<td ><input type=radio name=txtFamilyNeurological value="Yes" <% If objRS("FamilyNeurological")="Yes" Then Response.Write "CHECKED"%> ID="Radio9">
								<input type=radio name=txtFamilyNeurological value="No" <% If objRS("FamilyNeurological")="No" Then Response.Write "CHECKED"%> ID="Radio10"></td>
							<td><input type=text name=txtFamilyNeurologicalDetail  size=40 value="<%=objRS("FamilyNeurologicalDetail")%>" ID="Text32"></td>
						</tr>
						<tr>
							<td  >Anesthesia problems</td>
							<td ><input type=radio name=txtFamilyAnesthesiaPb value="Yes" <% If objRS("FamilyAnesthesiaPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio47">
								<input type=radio name=txtFamilyAnesthesiaPb value="No" <% If objRS("FamilyAnesthesiaPb")="No" Then Response.Write "CHECKED"%> ID="Radio48"></td>
							<td><input type=text name=txtFamilyAnesthesiaPbDetail  size=40 value="<%=objRS("FamilyAnesthesiaPbDetail")%>" ID="Text26"></td>
						</tr>
						<tr>
							<td  >Liver disease</td>
							<td ><input type=radio name=txtFamilyLiverDz value="Yes" <% If objRS("FamilyLiverDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio49">
								<input type=radio name=txtFamilyLiverDz value="No" <% If objRS("FamilyLiverDz")="No" Then Response.Write "CHECKED"%> ID="Radio50"></td>
							<td><input type=text name=txtFamilyLiverDzDetail  size=40 value="<%=objRS("FamilyLiverDzDetail")%>" ID="Text27"></td>
						</tr>
						<tr>
							<td  >Renal disease</td>
							<td ><input type=radio name=txtFamilyRenalDz value="Yes" <% If objRS("FamilyRenalDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio51">
								<input type=radio name=txtFamilyRenalDz value="No" <% If objRS("FamilyRenalDz")="No" Then Response.Write "CHECKED"%> ID="Radio52"></td>
							<td><input type=text name=txtFamilyRenalDzDetail  size=40 value="<%=objRS("FamilyRenalDzDetail")%>" ID="Text28"></td>
						</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<td  colspan="2"><p><b>PHYSICAL EXAM</b></p></td>
						</tr>

						<tr>	<td  ><p><font face="Arial Black">General</font></p></td>
							<td>Appearance:<Select name="txtAppearance" >
									<Option <% If objRS("Appearance")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Appearance")="Thin" Then Response.Write "Selected"%>>Thin
									<Option <% If objRS("Appearance")="Well nourished" Then Response.Write "Selected"%>>Well nourished
									<Option <% If objRS("Appearance")="Mildly obese" Then Response.Write "Selected"%>>Mildly obese
									<Option <% If objRS("Appearance")="Obese" Then Response.Write "Selected"%>>Obese
									<Option <% If objRS("Appearance")="Morbidly obese" Then Response.Write "Selected"%>>Morbidly obese
									</Select>
								 Mood:
								 <input type=checkbox name="txtMoodAlert"  value="Yes" <% If objRS("MoodAlert")="Yes" Then Response.Write "CHECKED"%> >alert
								 <input type=checkbox name="txtMoodAnxious"  value="Yes" <% If objRS("MoodAnxious")="Yes" Then Response.Write "CHECKED"%> >anxious
								 <input type=checkbox name="txtMoodOriented"  value="Yes" <% If objRS("MoodOriented")="Yes" Then Response.Write "CHECKED"%> >oriented
								 <input type=checkbox name="txtMoodConfused"  value="Yes" <% If objRS("MoodConfused")="Yes" Then Response.Write "CHECKED"%> >confused
								 	</td>
						</tr>
						<tr><td></td>
							<td align=right><input type=checkbox name="txtMoodAcuteDistress"  value="Yes" <% If objRS("MoodAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox10">in acute distress
								 <input type=checkbox name="txtMoodNoAcuteDistress"  value="Yes" <% If objRS("MoodNoAcuteDistress")="Yes" Then Response.Write "CHECKED"%> ID="Checkbox11">no acute distress
								</td>
						</tr>
						</table>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<%If Len(objRS("WeightLbs"))>0 then  %>
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs"  maxlength=50 size=5 value="<%=objRS("WeightLbs")%>">lbs,
								<input type=text name="txtWeightKg"  maxlength=50 size=5 value="<%=objRS("WeightKg")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightcm"  maxlength=50 size=3 value="<%=objRS("Heightcm")%>">cm
							 BMI: <%If Len(objRS("WeightKg"))>0 and Len(objRS("Heightcm"))>0 then response.Write Round(CDbl(objRS("Weightkg") / (objRS("Heightcm") * objRS("Heightcm") ) * 10000),2)%></td>
						</tr>
						<%else 
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select kgWeight, lbsWeight, cmHeight, BMI from PreTxClinical where ReferralID = '"&Request.QueryString("Referral")&"'", Oconn, 1, 3%>
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs"  maxlength=50 size=5 value="<%=objRS1("lbsWeight")%>">lbs,
								<input type=text name="txtWeightKg"  maxlength=50 size=5 value="<%=objRS1("kgWeight")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightcm"  maxlength=50 size=3 value="<%=objRS1("cmHeight")%>">cm
							 <%If objRS1("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS1("BMI"),1)
								End If%></td>
						</tr>
						<%end If %>

						<tr><td width="10%"><p><font face="Arial Black">Signs</font></p></td>
							<td width="45%" >Blood pressure:<br>L arm <input type=text name="txtBPLArm1"  maxlength=50 size=5 value="<%=objRS("BPLArm1")%>">
							<input type=text name="txtBPLArm2"  maxlength=50 size=5 value="<%=objRS("BPLArm2")%>" ID="Text89">
							<input type=text name="txtBPLArm3"  maxlength=50 size=5 value="<%=objRS("BPLArm3")%>" ID="Text90">
										</td>
							<td width="45%">R arm <input type=text name="txtBPRArm1"  maxlength=50 size=5 value="<%=objRS("BPRArm1")%>">
							<input type=text name="txtBPRArm2"  maxlength=50 size=5 value="<%=objRS("BPRArm2")%>" ID="Text91">
							<input type=text name="txtBPRArm3"  maxlength=50 size=5 value="<%=objRS("BPRArm3")%>" ID="Text92"></td>


						</tr>
						
						<tr><td width="10%"></td>
							<td >Respirations:<input type=text name="txtRespiration"  maxlength=50 size=20 value="<%=objRS("Respiration")%>"></td>
							<td >Pulse:L<input type=text name="txtPulseL"  maxlength=50 size=10 value="<%=objRS("PulseL")%>">
									/R<input type=text name="txtPulseR"  maxlength=50 size=10 value="<%=objRS("PulseR")%>"></td>

						</tr>
                        <tr><td></td>
						    <td colspan="2">Temperature
						    <input type=text name=txtTemperature maxlength=50 size=7 value="<%=objRS("Temperature")%>" ID="Text93"></td>
					    </tr>
						<tr><td ><p><font face="Arial Black">HEENT</font></p></td>
							<td  colspan="2">Fundi:
							<input type=checkbox name="txtFundiNotSeen"  value="Yes" <% If objRS("FundiNotSeen")="Yes" Then Response.Write "CHECKED"%> >not seen clearly
							<Select name="txtFundiPickList" >
									<Option <% If objRS("FundiPickList")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("FundiPickList")="eye movement" Then Response.Write "Selected"%>>eye movement
									<Option <% If objRS("FundiPickList")="pupils not dilated" Then Response.Write "Selected"%>>pupils not dilated
									<Option <% If objRS("FundiPickList")="significant refractive error" Then Response.Write "Selected"%>>significant refractive error
									</Select>		
							<input type=text name="txtFundi"  maxlength=50 size=60 value="<%=objRS("Fundi")%>">
								Grade:<Select name="txtGrade" >
									<Option <% If objRS("Grade")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Grade")="I" Then Response.Write "Selected"%>>I
									<Option <% If objRS("Grade")="II" Then Response.Write "Selected"%>>II
									<Option <% If objRS("Grade")="III" Then Response.Write "Selected"%>>III
									<Option <% If objRS("Grade")="IV" Then Response.Write "Selected"%>>IV
									</Select></td>
						</tr>
						<tr><td></td>
							<td >Sclera:<Select name="txtSclera" >
									<Option <% If objRS("Sclera")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Sclera")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Sclera")="abnormal" Then Response.Write "Selected"%>>abnormal
									<Option <% If objRS("Sclera")="anicteric" Then Response.Write "Selected"%>>anicteric
									</Select><input type=text name="txtScleraDetail"  maxlength=50 size=23 value="<%=objRS("ScleraDetail")%>"></td>
							<td>	Conjunctiva:<Select name="txtConjunctiva" >
									<Option <% If objRS("Conjunctiva")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Conjunctiva")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Conjunctiva")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtConjunctivaDetail"  maxlength=50 size=23 value="<%=objRS("ConjunctivaDetail")%>"></td>
						
						</tr>
						<tr><td ></td>
							<td colspan="2" >Oropharynx:<Select name="txtOropharynx" >
									<Option <% If objRS("Oropharynx")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Oropharynx")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Oropharynx")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select><input type=text name="txtOropharynxDetail"  maxlength=50 size=50 value="<%=objRS("OropharynxDetail")%>">
								</td>
						</tr>
						<tr><td></td>
							<td colspan="2">Neck:<Select name="txtNeck" >
									<Option <% If objRS("Neck")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neck")="supple" Then Response.Write "Selected"%>>supple
									<Option <% If objRS("Neck")="rigid" Then Response.Write "Selected"%>>rigid
									</Select>
								Lymphadenopathy:<input type=text name="txtLymphNodes"  maxlength=50 size=40 value="<%=objRS("LymphNodes")%>"></td>

						</tr>
						<tr><td></td>
							<td >Carotid bruit: L:<Select name="txtCarotidBruitL" >
									<Option <% If objRS("CarotidBruitL")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitL")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitL")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitLDetail"  maxlength=50 size=15 value="<%=objRS("CarotidBruitLDetail")%>" ></td>
							<td>	R:<Select name="txtCarotidBruitR" >
									<Option <% If objRS("CarotidBruitR")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CarotidBruitR")="absent" Then Response.Write "Selected"%>>absent
									<Option <% If objRS("CarotidBruitR")="present" Then Response.Write "Selected"%>>present
									</Select>
									<input type=text name="txtCarotidBruitRDetail"  maxlength=50 size=15 value="<%=objRS("CarotidBruitRDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">Thyroid:<Select name="txtThyroid" >
									<Option <% If objRS("Thyroid")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Thyroid")="enlarged" Then Response.Write "Selected"%>>enlarged
									<Option <% If objRS("Thyroid")="not palpable" Then Response.Write "Selected"%>>not palpable
									</Select>
							<input type=text name="txtThyroidDetail"  maxlength=50 size=57 value="<%=objRS("ThyroidDetail")%>"></td>
						</tr>
						<tr><td></td>
							<td colspan="2">JVP:<Select name="txtJVP" >
									<Option <% If objRS("JVP")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("JVP")="elevated" Then Response.Write "Selected"%>>elevated
									<Option <% If objRS("JVP")="normal" Then Response.Write "Selected"%>>normal
									</Select>
							<input type=text name="txtJVPDetail"  maxlength=50 size=65 value="<%=objRS("JVPDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Heart</font></p></td>
							<td  colspan="2">Cardiac: S1<Select name="txtCardiacS1" >
									<Option <% If objRS("CardiacS1")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS1")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS1")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									S2<Select name="txtCardiacS2" >
									<Option <% If objRS("CardiacS2")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("CardiacS2")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("CardiacS2")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
									<input type=checkbox name="txtCardiacRub"  value="Yes" <% If objRS("CardiacRub")="Yes" Then Response.Write "CHECKED"%> >rub
									<input type=checkbox name="txtCardiacGallop"  value="Yes" <% If objRS("CardiacGallop")="Yes" Then Response.Write "CHECKED"%> >gallop
									<input type=checkbox name="txtCardiacMurmur"  value="Yes" <% If objRS("CardiacMurmur")="Yes" Then Response.Write "CHECKED"%>>murmur
									</td>
								</tr>
							<tr><td></td>	
							<td  colspan="2"><input type=text name="txtCardiacDetail"  maxlength=50 size=57 value="<%=objRS("CardiacDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Lungs</font></p></td>
							<td  colspan="2"><Select name="txtLungsSound" >
									<Option <% If objRS("LungsSound")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("LungsSound")="clear P&A" Then Response.Write "Selected"%>>clear P&A
									<Option <% If objRS("LungsSound")="decreased sounds" Then Response.Write "Selected"%>>decreased sounds
									</Select>
							<input type=text name="txtLungsSoundDetail"  maxlength=50 size=60 value="<%=objRS("LungsSoundDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2"><Select name="txtLungs" >
									<Option <% If objRS("Lungs")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Lungs")="crackles" Then Response.Write "Selected"%>>crackles
									<Option <% If objRS("Lungs")="rales" Then Response.Write "Selected"%>>rales
									</Select>
							<input type=text name="txtLungsDetail"  maxlength=50 size=68 value="<%=objRS("LungsDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Abdomen</font></p></td>
							<td  colspan="2"><Select name="txtAbdomen" >
									<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abdomen")="non tender" Then Response.Write "Selected"%>>non tender
									<Option <% If objRS("Abdomen")="rigid" Then Response.Write "Selected"%>>rigid
									<Option <% If objRS("Abdomen")="soft" Then Response.Write "Selected"%>>soft
									<Option <% If objRS("Abdomen")="soft and non tender" Then Response.Write "Selected"%>>soft and non tender
									<Option <% If objRS("Abdomen")="tender" Then Response.Write "Selected"%>>tender
									<Option <% If objRS("Abdomen")="rigid and tender" Then Response.Write "Selected"%>>rigid and tender
									</Select>
							<input type=text name="txtAbdomenDetail"  maxlength=50 size=68 value="<%=objRS("AbdomenDetail")%>"></td>
						</tr>

						<tr><td ></td>
							<td  colspan="2">Liver<Select name="txtLiver" >
									<Option <% If objRS("Liver")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Liver")="not enlarged" Then Response.Write "Selected"%>>not enlarged
									<Option <% If objRS("Liver")="enlarged" Then Response.Write "Selected"%>>enlarged
									</Select>
							<input type=text name="txtLiverDetail"  maxlength=50 size=60 value="<%=objRS("LiverDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Bowel sounds<Select name="txtBowel" >
									<Option <% If objRS("Bowel")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Bowel")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Bowel")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtBowelDetail"  maxlength=50 size=58 value="<%=objRS("BowelDetail")%>"></td>
						</tr>
						<tr><td ></td>
							<td  colspan="2">Renal bruit<Select name="txtRenal" >
									<Option <% If objRS("Renal")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Renal")="present" Then Response.Write "Selected"%>>present
									<Option <% If objRS("Renal")="absent" Then Response.Write "Selected"%>>absent
									</Select>
							<input type=text name="txtRenalDetail"  maxlength=50 size=58 value="<%=objRS("RenalDetail")%>"></td>
						</tr>
						<tr><td ><p><font face="Arial Black">Neuro</font></p></td>
							<td  colspan="2">Cranial Nerves: <Select name="txtNeuro" >
									<Option <% If objRS("Neuro")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Neuro")="grossly normal" Then Response.Write "Selected"%>>grossly normal
									<Option <% If objRS("Neuro")="abnormal" Then Response.Write "Selected"%>>abnormal
									</Select>
							<input type=text name="txtNeuroDetail"  maxlength=50 size=50 value="<%=objRS("NeuroDetail")%>"></td>

						</tr>
						<tr><td></td>
							<td  colspan="2">Deep Tendon Reflexes:<Select name="txtReflex" >
									<Option <% If objRS("Reflex")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Reflex")="normal" Then Response.Write "Selected"%>>normal
									<Option <% If objRS("Reflex")="equal bilaterally" Then Response.Write "Selected"%>>equal bilaterally
									<Option <% If objRS("Reflex")="normal and equal bilaterally" Then Response.Write "Selected"%>>normal and equal bilaterally
									</Select>
							<input type=text name="txtReflexDetail"  maxlength=50 size=40 value="<%=objRS("ReflexDetail")%>"></td>
						</tr>
						<tr><td colspan="3"><p><font face="Arial Black">Rectal/Pelvic</font>
							<Select name="txtRectalDeferred" >
									<Option <% If objRS("RectalDeferred")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("RectalDeferred")="done" Then Response.Write "Selected"%>>done
									<Option <% If objRS("RectalDeferred")="deferred" Then Response.Write "Selected"%>>deferred
									</Select>
							<input type=text name="txtRectalDetail"  maxlength=50 size=77 value="<%=objRS("RectalDetail")%>"></td>

						</tr>
						
						<tr><td colspan="3"><p><font face="Arial Black">Extremities</font>
							<Select name="txtExtremity" >
									<Option <% If objRS("Extremity")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Extremity")="no edema" Then Response.Write "Selected"%>>no edema
									<Option <% If objRS("Extremity")="edema present" Then Response.Write "Selected"%>>edema present
									</Select>
							<input type=text name="txtExtremityDetail"  maxlength=50 size=60 value="<%=objRS("ExtremityDetail")%>"></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Pulses</font></p></td>
							<td>Popliteal:L<input type=text name="txtPulsePopL"  maxlength=50 size=8 value="<%=objRS("PulsePopL")%>">
										R<input type=text name="txtPulsePopR"  maxlength=50 size=8 value="<%=objRS("PulsePopR")%>"></td>
							<td>/Dorsalis Pedis:L<input type=text name="txtPulseDorsalL"  maxlength=50 size=7 value="<%=objRS("PulseDorsalL")%>">
									R<input type=text name="txtPulseDorsalR"  maxlength=50 size=7 value="<%=objRS("PulseDorsalR")%>"></td>

						</tr>
						<tr><td ><p><font face="Arial Black">Other</font></p></td>
							<td  colspan="2"><textarea rows=3 cols=65 name="txtExamOther" ><%=objRS("ExamOther")%></textarea></td>
						</tr>


						</table>
						<hr>	
					
					
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
					<tr>
						<td colspan="4" ><font face="Arial Black">Radiology Review</font></td>

					</tr>
					<tr>
						<td width="20%">Exam</td>
						<td width="10%">Normal</td>
						<td width="10%">Abnormal</td>
						<td width="60%">Description</td>
					</tr>

					<tr>
						<td bgcolor="#dbdbdb">CT Abdomen</td>
						<td ><input type=radio name=txtCTReview value="Normal" <% If objRS("CTReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio143"></td>
						<td ><input type=radio name=txtCTReview value="Abnormal" <% If objRS("CTReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio144"> </td>
						<td ><input type=text name=txtCTReviewDetail maxlength=500 size=60 value="<%=objRS("CTReviewDetail")%>" ID="Text81"></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">MRI Abdomen</td>
						<td ><input type=radio name=txtMRIReview value="Normal" <% If objRS("MRIReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio145"></td>
						<td ><input type=radio name=txtMRIReview value="Abnormal" <% If objRS("MRIReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio146"> </td>
						<td ><input type=text name=txtMRIReviewDetail maxlength=500 size=60 value="<%=objRS("MRIReviewDetail")%>" ID="Text82"></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">Arteriogram</td>
						<td ><input type=radio name=txtArterioReview value="Normal" <% If objRS("ArterioReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio147"></td>
						<td ><input type=radio name=txtArterioReview value="Abnormal" <% If objRS("ArterioReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio148"> </td>
						<td ><input type=text name=txtArterioReviewDetail maxlength=500 size=60 value="<%=objRS("ArterioReviewDetail")%>" ID="Text83"></td>
					</tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">Other</td>
						<td colspan="3"><textarea rows=2 cols=60 name=txtOtherRadiology ID="Textarea5"><%=objRS("OtherRadiology")%></textarea></td>
					</tr>
					</table>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td colspan="2"><font face="Arial Black">Present Condition</font></td></tr>
						<tr>	<td width="25%" bgcolor="#dbdbdb">Medical Condition</td>
								<td  width="75%"><Select name=txtMedCondition ID="Select4">
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
						</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="65%">Functional Status <font size="-2" bgcolor="#dbdbdb"><i>(How does the patient perform activities of daily living?)</i></font>
						</td>
						<td width="35%"></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
					<tr ></tr>
						<tr>	<td colspan="2"><Select name=txtFunctionStatus ID="Select5">
											<Option <% If objRS("FunctionStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "Selected"%>>100%-Normal, no complaints, no evidence of disease
											<Option <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "Selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
											<Option <% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "Selected"%>>80%-Normal activity with effort: some symptoms of disease
											<Option <% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "Selected"%>>70%-Cares for self: unable to carry on normal activity or active work
											<Option <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "Selected"%>>60%-Requires occasional assistance but is able to care for needs
											<Option <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "Selected"%>>50%-Requires considerable assistance and frequent medical care
											<Option <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "Selected"%>>40%-Disabled: requires special care and assistance
											<Option <% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "Selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option <% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "Selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
											<Option <% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "Selected"%>>10%-Moribund, fatal processes progressing rapidly
											<Option <% If objRS("FunctionStatus")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
					</tr>
					<tr ></tr>
					<tr><td bgcolor="#dbdbdb" width="30%">Physical Capacity</td>
						<td width="70%"><Select name=txtPhyCapacity ID="Select6">
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
						</tr>
				<tr ></tr>

					<tr>
						<td bgcolor="#dbdbdb">Patient on life support?</td>
						<td ><input type=radio name=txtLifeSupport value="Yes" <% If objRS("LifeSupport")="Yes" Then Response.Write "CHECKED"%> ID="Radio149"> Yes
								<input type=radio name=txtLifeSupport value="No" <% If objRS("LifeSupport")="No" Then Response.Write "CHECKED"%> ID="Radio150"> No
						</td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
					<tr>	<td width="10%"></td>
						<td >On Ventilator</td>
						<td ><input type=radio name=txtOnVentilator value="Yes" <% If objRS("OnVentilator")="Yes" Then Response.Write "CHECKED"%> ID="Radio151"> Yes
								<input type=radio name=txtOnVentilator value="No" <% If objRS("OnVentilator")="No" Then Response.Write "CHECKED"%> ID="Radio152"> No</td>
						<td align="right">Artificial Liver</td>
						<td ><input type=radio name=txtArtificialLiver value="Yes" <% If objRS("ArtificialLiver")="Yes" Then Response.Write "CHECKED"%> ID="Radio153"> Yes
								<input type=radio name=txtArtificialLiver value="No" <% If objRS("ArtificialLiver")="No" Then Response.Write "CHECKED"%> ID="Radio154"> No</td>
					</tr>
					<tr>
							<td></td>
							<td colspan="4" >Other Mechanism Specify:
							<input type=text name=txtOtherMechanism maxlength=50 size=50 value="<%=objRS("OtherMechanism")%>" ID="Text84"></td>
					</tr>
					</table>

					<hr>
					<font face="Arial Black">Surgical Impression</font>
					<br><input type=radio name=txtSurgImpression value="Candidate for transplantation" <% If objRS("SurgImpression")="Candidate for transplantation" Then Response.Write "CHECKED"%> >Candidate for transplantation
					<br><input type=radio name=txtSurgImpression value="Not a candidate for transplantation" <% If objRS("SurgImpression")="Not a candidate for transplantation" Then Response.Write "CHECKED"%> ID="Radio155">Not a candidate for transplantation
					<br><input type=radio name=txtSurgImpression value="Need to discuss at selection committee" <% If objRS("SurgImpression")="Need to discuss at selection committee" Then Response.Write "CHECKED"%> ID="Radio156">Need to discuss at selection committee
					<br><input type=radio name=txtSurgImpression value="Deferred candidate for transplantation" <% If objRS("SurgImpression")="Deferred candidate for transplantation" Then Response.Write "CHECKED"%> ID="Radio157">Deferred candidate for transplantation
					<br><input type=radio name=txtSurgImpression value="Other" <% If objRS("SurgImpression")="Other" Then Response.Write "CHECKED"%> ID="Radio158">Other
					<br>Comment:<br><textarea rows=4 cols=70 name=txtSurgImpressionComment ID="Textarea6"><%=objRS("SurgImpressionComment")%></textarea>
					<hr>
					<font face="Arial Black">Surgical Plan</font>
					<br><input type=radio name=txtSurgPlan value="Proceed with activation for transplantation" <% If objRS("SurgPlan")="Proceed with activation for transplantation" Then Response.Write "CHECKED"%> ID="Radio159">Proceed with activation for transplantation
					<br><input type=radio name=txtSurgPlan value="Proceed with work-up for transplantation" <% If objRS("SurgPlan")="Proceed with work-up for transplantation" Then Response.Write "CHECKED"%> ID="Radio160">Proceed with work-up for transplantation
					<br><input type=radio name=txtSurgPlan value="Consultation" <% If objRS("SurgPlan")="Consultation" Then Response.Write "CHECKED"%> ID="Radio161">Consultation
					<br><input type=radio name=txtSurgPlan value="Defer work-up for transplantation" <% If objRS("SurgPlan")="Defer work-up for transplantation" Then Response.Write "CHECKED"%> ID="Radio162">Defer work-up for transplantation
					<br><input type=radio name=txtSurgPlan value="Deny work-up for transplantation" <% If objRS("SurgPlan")="Deny work-up for transplantation" Then Response.Write "CHECKED"%> ID="Radio164">Deny work-up for transplantation
					<br><input type=radio name=txtSurgPlan value="Other" <% If objRS("SurgPlan")="Other" Then Response.Write "CHECKED"%> ID="Radio163">Other
					<br>Comment:<br><textarea rows=4 cols=70 name=txtSurgPlanComment ID="Textarea7"><%=objRS("SurgPlanComment")%></textarea>



					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								    <%if IsNull(objRS("EvalByWho")) or Len(objRS("EvalByWho"))=0 or UserRS("username")=objRS("EvalByWho") then %>
								        <input type=submit name=btnSubmit value="Save">
								        <Input Type="reset" Value="Reset">
								    <%End IF
								End If%>
								</form></td>

						</tr>
					</table>


			    <%If UserRS("username")=objRS("EvalByWho")  then%>

					<form target="report" action="EvalNote.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Preview and Authenticate Eval Note" ID="Submit4"></form>


					<br />Proceed to <a href="SurgeonTalk.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString ("ID")%>" > Surgeon's Talk</a>
			             screen to combine both clinic notes
				<%End IF%>


				<%


				'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



' *******************************************************************************************************
' * Step4: Display the outcome data of a selected outside tx patient from scroll bar
' *******************************************************************************************************
			Else%>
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
