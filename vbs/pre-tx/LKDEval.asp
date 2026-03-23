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
					Dim LabFirstDate
					Dim MindRS
					Dim LabLastDate
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim result
					Dim adCmdStoredProc
					Dim adInteger
					Dim adDate
					Dim adParamInput
					Dim MRN
					Dim objFSO
					Dim strFilePath
					Dim strData
					Dim sql
					Dim strData1
					Dim adVarChar
					Dim objFile
					Dim patno
					Dim NewFile
					Dim PeopleAtTalk
					Dim iFileCounter
					Dim TextComp
					Dim note
					Dim conn_mind
					Dim iDate
					Dim jDate
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")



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
			If  objRS2("PatientType")="Donor"   Then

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

					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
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
					strSQL = strSQL & ", MetabolicDz = '"& Cstr(Request.Form("txtMetabolicDz")) & "'"
					strSQL = strSQL & ", MetabolicDzDetails = '"& Cstr(newstr(Request.Form("txtMetabolicDzDetails"))) & "'"
					strSQL = strSQL & ", ProstateDz = '"& Cstr(Request.Form("txtProstateDz")) & "'"
					strSQL = strSQL & ", ProstateDzDetails = '"& Cstr(newstr(Request.Form("txtProstateDzDetails"))) & "'"
					strSQL = strSQL & ", Nephrolithiasis = '"& Cstr(Request.Form("txtNephrolithiasis")) & "'"
					strSQL = strSQL & ", NephrolithiasisDetails = '"& Cstr(newstr(Request.Form("txtNephrolithiasisDetails"))) & "'"
					strSQL = strSQL & ", BladderDz = '"& Cstr(Request.Form("txtBladderDz")) & "'"
					strSQL = strSQL & ", BladderDzDetails = '"& Cstr(newstr(Request.Form("txtBladderDzDetails"))) & "'"
					strSQL = strSQL & ", NeuroDz = '"& Cstr(Request.Form("txtNeuroDz")) & "'"
					strSQL = strSQL & ", NeuroDzDetails = '"& Cstr(newstr(Request.Form("txtNeuroDzDetails"))) & "'"
					strSQL = strSQL & ", RecurrentUTI = '"& Cstr(Request.Form("txtRecurrentUTI")) & "'"
					strSQL = strSQL & ", RecurrentUTIDetails = '"& Cstr(newstr(Request.Form("txtRecurrentUTIDetails"))) & "'"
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

					If Len(Request.Form("txtHeightIn"))=0 Then
						strSQL = strSQL & ", HeightIn = Null"
					Else
						strSQL = strSQL & ", HeightIn = "& CDbl(Request.Form("txtHeightIn"))
					End If
					strSQL = strSQL & ", ArterioReview = '"& Cstr(Request.Form("txtArterioReview")) & "'"
					If Len(Request.Form("txtArterioReviewDate"))=0 Then
						strSQL = strSQL & ", ArterioReviewDate = Null"
					Else
						strSQL = strSQL & ", ArterioReviewDate = '"&Cstr(Request.Form("txtArterioReviewDate")) & "'"
					End If
					strSQL = strSQL & ", ArterioReviewDetail = '"& Cstr(newstr(Request.Form("txtArterioReviewDetail"))) & "'"
					strSQL = strSQL & ", ArterioReviewNephComment = '"& Cstr(Request.Form("txtArterioReviewNephComment")) & "'"

					strSQL = strSQL & ", ECGReview = '"& Cstr(Request.Form("txtECGReview")) & "'"
					If Len(Request.Form("txtECGReviewDate"))=0 Then
						strSQL = strSQL & ", ECGReviewDate = Null"
					Else
						strSQL = strSQL & ", ECGReviewDate = '"&Cstr(Request.Form("txtECGReviewDate")) & "'"
					End If
					strSQL = strSQL & ", ECGReviewDetail = '"& Cstr(newstr(Request.Form("txtECGReviewDetail"))) & "'"
					strSQL = strSQL & ", ECGReviewNephComment = '"& Cstr(Request.Form("txtECGReviewNephComment")) & "'"
					strSQL = strSQL & ", CXRReview = '"& Cstr(Request.Form("txtCXRReview")) & "'"
					If Len(Request.Form("txtCXRReviewDate"))=0 Then
						strSQL = strSQL & ", CXRReviewDate = Null"
					Else
						strSQL = strSQL & ", CXRReviewDate = '"&Cstr(Request.Form("txtCXRReviewDate")) & "'"
					End If
					strSQL = strSQL & ", CXRReviewDetail = '"& Cstr(newstr(Request.Form("txtCXRReviewDetail"))) & "'"
					strSQL = strSQL & ", CXRReviewNephComment = '"& Cstr(Request.Form("txtCXRReviewNephComment")) & "'"

					strSQL = strSQL & ", CTReview = '"& Cstr(Request.Form("txtCTReview")) & "'"
					If Len(Request.Form("txtCTReviewDate"))=0 Then
						strSQL = strSQL & ", CTReviewDate = Null"
					Else
						strSQL = strSQL & ", CTReviewDate = '"&Cstr(Request.Form("txtCTReviewDate")) & "'"
					End If
					strSQL = strSQL & ", CTReviewDetail = '"& Cstr(newstr(Request.Form("txtCTReviewDetail"))) & "'"
					strSQL = strSQL & ", CTReviewNephComment = '"& Cstr(Request.Form("txtCTReviewNephComment")) & "'"
					strSQL = strSQL & ", MRIReview = '"& Cstr(Request.Form("txtMRIReview")) & "'"
					strSQL = strSQL & ", MRIReviewDetail = '"& Cstr(newstr(Request.Form("txtMRIReviewDetail"))) & "'"
					strSQL = strSQL & ", MRIReviewNephComment = '"& Cstr(newstr(Request.Form("txtMRIReviewNephComment"))) & "'"
					If Len(Request.Form("txtMRIReviewDate"))=0 Then
						strSQL = strSQL & ", MRIReviewDate = Null"
					Else
						strSQL = strSQL & ", MRIReviewDate = '"&Cstr(Request.Form("txtMRIReviewDate")) & "'"
					End If

					strSQL = strSQL & ", MammoReview = '"& Cstr(Request.Form("txtMammoReview")) & "'"
					strSQL = strSQL & ", MammoReviewDetail = '"& Cstr(newstr(Request.Form("txtMammoReviewDetail"))) & "'"
					strSQL = strSQL & ", MammoReviewNephComment = '"& Cstr(newstr(Request.Form("txtMammoReviewNephComment"))) & "'"
					If Len(Request.Form("txtMammoReviewDate"))=0 Then
						strSQL = strSQL & ", MammoReviewDate = Null"
					Else
						strSQL = strSQL & ", MammoReviewDate = '"&Cstr(Request.Form("txtMammoReviewDate")) & "'"
					End If

					strSQL = strSQL & ", PapReview = '"& Cstr(Request.Form("txtPapReview")) & "'"
					strSQL = strSQL & ", PapReviewDetail = '"& Cstr(newstr(Request.Form("txtPapReviewDetail"))) & "'"
					strSQL = strSQL & ", PapReviewNephComment = '"& Cstr(newstr(Request.Form("txtPapReviewNephComment"))) & "'"
					If Len(Request.Form("txtPapReviewDate"))=0 Then
						strSQL = strSQL & ", PapReviewDate = Null"
					Else
						strSQL = strSQL & ", PapReviewDate = '"&Cstr(Request.Form("txtPapReviewDate")) & "'"
					End If

					strSQL = strSQL & ", ColonReview = '"& Cstr(Request.Form("txtColonReview")) & "'"
					strSQL = strSQL & ", ColonReviewDetail = '"& Cstr(newstr(Request.Form("txtColonReviewDetail"))) & "'"
					strSQL = strSQL & ", ColonReviewNephComment = '"& Cstr(newstr(Request.Form("txtColonReviewNephComment"))) & "'"
					If Len(Request.Form("txtColonReviewDate"))=0 Then
						strSQL = strSQL & ", ColonReviewDate = Null"
					Else
						strSQL = strSQL & ", ColonReviewDate = '"&Cstr(Request.Form("txtColonReviewDate")) & "'"
					End If

					strSQL = strSQL & ", OtherRadiology = '"& Cstr(newstr(Request.Form("txtOtherRadiology"))) & "'"
					strSQL = strSQL & ", SurgImpression = '"& Cstr(Request.Form("txtSurgImpression")) & "'"
					strSQL = strSQL & ", SurgImpressionComment = '"& Cstr(newstr(Request.Form("txtSurgImpressionComment"))) & "'"
					strSQL = strSQL & ", SurgPlan = '"& Cstr(Request.Form("txtSurgPlan")) & "'"
					strSQL = strSQL & ", SurgPlanComment = '"& Cstr(newstr(Request.Form("txtSurgPlanComment"))) & "'"
                    strSQL = strSQL & ", ViralDetail = '"& Cstr(newstr(Request.Form("txtViralDetail"))) & "'"
					strSQL = strSQL & ", LabDetail = '"& Cstr(newstr(Request.Form("txtLabDetail"))) & "'"
					strSQL = strSQL & ", ABODetail = '"& Cstr(newstr(Request.Form("txtABODetail"))) & "'"
					strSQL = strSQL & ", DrugHx = '" &Cstr(newstr(Request.Form("txtDrugHx"))) & "'"
					strSQL = strSQL & ", CDCQuestionNeg = '"& Cstr(Request.Form("txtCDCQuestionNeg")) & "'"
					strSQL = strSQL & ", CDCQuestionPos = '"& Cstr(Request.Form("txtCDCQuestionPos")) & "'"
					strSQL = strSQL & ", CDCQuestionDetail = '" &Cstr(newstr(Request.Form("txtCDCQuestionDetail"))) & "'"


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
					strSQL = "UPDATE DonorClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", PastHypertension = '"& Cstr(Request.Form("txtPastHypertension")) & "'"
					If Request.Form("txtPulmDisease") = 1 Then
					strSQL = strSQL & ", PulmDisease = 1 "
					Else
					strSQL = strSQL & ", PulmDisease = 0 "
					End If

					If Request.Form("txtRenalDisease") = 1 Then
					strSQL = strSQL & ", RenalDisease = 1 "
					Else
					strSQL = strSQL & ", RenalDisease = 0 "
					End If
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", Surgeries = '" &Cstr(newstr(Request.Form("txtSurgeries"))) & "'"
					If Request.Form("txtProteinuria") = 1 Then
					strSQL = strSQL & ", Proteinuria = 1 "
					Else
					strSQL = strSQL & ", Proteinuria = 0 "
					End If

					If Request.Form("txtHematuria") = 1 Then
					strSQL = strSQL & ", Hematuria = 1 "
					Else
					strSQL = strSQL & ", Hematuria = 0 "
					End If

					If Request.Form("txtTreatOralHypogly") = 1 Then
					strSQL = strSQL & ", TreatOralHypogly = 1 "
					Else
					strSQL = strSQL & ", TreatOralHypogly = 0 "
					End If

					If Request.Form("txtTreatInsulin") = 1 Then
					strSQL = strSQL & ", TreatInsulin = 1 "
					Else
					strSQL = strSQL & ", TreatInsulin = 0 "
					End If
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"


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
					objRS.Open "Select * from max_adm.qLKDEval where getReferralID=" & Request.QueryString("Referral")&" ", Oconn, 1, 3

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qCandidatesRecipient"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute

					%>

					<form  onsubmit="return formvalidation(this)" action="LKDEval.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
								<input type="hidden" name="Action" value="Save">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
								<td  bgcolor="#dbdbdb">Date of evaluation:<font color="Red">*</font></td>
								<td  ><input type=text name=txtEvalDate onBlur="validate_date(this,'EvalDate')" maxlength=10 size=10 value=<%=objRS("EvalDate")%>></td>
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
						</table>
						<hr>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="3"><font face="Arial Black">History of Present Illness</font></td></tr>

						<tr>

								<td colspan="3"><%=objRS2("PatientAge")%>-year-old <%If objRS2("Gender")="F" then response.write "female" else response.write "male"%> evaluated as a potential kidney donor.
								<br />Donor type: <%If InStr(objRS2("DonorAgree"),"Non-directed") Then Response.Write "Non-directed "%><%If InStr(objRS2("DonorAgree"),"SCH") Then Response.Write "Children's recipient "%><%If InStr(objRS2("DonorAgree"),"NKR") Then Response.Write "NKR donor pool "%>
								        <%If InStr(objRS2("DonorAgree"),"Directed") Then Response.Write "Directed to "%><%if not objRS1.EOF then response.write objRS1("ReUnrelated")&" "&objRS1("FirstName")&" "&objRS1("LastName")%>
								<br />Motivations: <input type=text name=txtOtherTalk maxlength=50 size=75 value="<%=objRS("OtherTalk")%>">
								<br />Compatibility: <%if Len(objRS("XMatch"))>0 then response.write "Cross match "&objRS("XMatch")&" on "&objRS("XMatchDate") %> <input type=text name=txtCompatibility maxlength=500 size=40 value="<%=objRS("Compatibility")%>"></td>
						</tr>


						</table>

					<hr>

					<%objRS1.Close
		            Set objRS1 = Nothing
		            Set objParm1 = Nothing
		            Set objCmd1 = Nothing %>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr><td colspan="3"><font face="Arial Black">Past Medical History</font></td>
						<td>Description</td>
					</tr>

					<tr><td bgcolor="#dbdbdb">General:</td>
								<td bgcolor="#dbdbdb">Hypertension</td>
								<td bgcolor="#dbdbdb" colspan="2"> <Select name=txtPastHypertension ID="Select2">
									<Option <% If objRS("PastHypertension")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PastHypertension")="No" Then Response.Write "Selected"%>>No
									<Option <% If objRS("PastHypertension")="Yes, 0-5 Years" Then Response.Write "Selected"%>>Yes, 0-5 Years
									<Option <% If objRS("PastHypertension")="Yes, 6-10 Years" Then Response.Write "Selected"%>>Yes, 6-10 Years
									<Option <% If objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "Selected"%>>Yes, >10 Years
									<Option <% If objRS("PastHypertension")="Yes, Unknown Duration" Then Response.Write "Selected"%>>Yes, Unknown Duration
									<Option <% If objRS("PastHypertension")="Unknown" Then Response.Write "Selected"%>>Unknown
									</Select></td>

					</tr>
					<tr><td ></td>
						<td>Pulmonary Disease</td>
						<td><input type=radio name=txtPulmDisease value=1 <% If objRS("PulmDisease") Then Response.Write "CHECKED"%> ID="Radio57"> Yes
								<input type=radio name=txtPulmDisease value=0 <% If not objRS("PulmDisease") Then Response.Write "CHECKED"%> ID="Radio58"> No</td>
						<td><input type=text name=txtPulmonaryDzDetails maxlength=500 size=40 value="<%=objRS("PulmonaryDzDetails")%>" ID="Text4"></td>
					</tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb">Heart Disease</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtCVDDisease value=1 <% If objRS("CVDDisease") Then Response.Write "CHECKED"%> ID="Radio23"> Yes
								<input type=radio name=txtCVDDisease value=0  <% If not objRS("CVDDisease") Then Response.Write "CHECKED"%> ID="Radio24"> No</td>
						<td bgcolor="#dbdbdb"><input type=text name=txtCVDzDetails maxlength=500 size=40 value="<%=objRS("CVDzDetails")%>" ID="Text13"></td>
					</tr>

					<tr><td ></td>
						<td>GI Disease</td>
						<td><input type=radio name=txtGIDz value="Yes" <% If objRS("GIDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio17"> Yes
								<input type=radio name=txtGIDz value="No" <% If objRS("GIDz")="No" Then Response.Write "CHECKED"%> ID="Radio18"> No</td>
						<td><input type=text name=txtGIDzDetails maxlength=500 size=40 value="<%=objRS("GIDzDetails")%>" ID="Text2"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb">Autoimmune Disease</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtImmunoDz value="Yes" <% If objRS("ImmunoDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtImmunoDz value="No" <% If objRS("ImmunoDz")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>
						<td bgcolor="#dbdbdb"><input type=text name=txtImmunoDzDetails maxlength=500 size=40 value="<%=objRS("ImmunoDzDetails")%>" ID="Text5"></td>
					</tr>
                    <tr><td ></td>
						<td>Neurologic Disease</td>
						<td><input type=radio name=txtNeuroDz value="Yes" <% If objRS("NeuroDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio53"> Yes
								<input type=radio name=txtNeuroDz value="No" <% If objRS("NeuroDz")="No" Then Response.Write "CHECKED"%> ID="Radio54"> No</td>
						<td><input type=text name=txtNeuroDzDetails maxlength=500 size=40 value="<%=objRS("NeuroDzDetails")%>" ID="Text1"></td>
					</tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb">Genitourinary Disease</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtGeniUrineDz value="Yes" <% If objRS("GeniUrineDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio15"> Yes
								<input type=radio name=txtGeniUrineDz value="No" <% If objRS("GeniUrineDz")="No" Then Response.Write "CHECKED"%> ID="Radio16"> No</td>
						<td bgcolor="#dbdbdb"><input type=text name=txtGeniUrineDzDetails maxlength=500 size=40 value="<%=objRS("GeniUrineDzDetails")%>" ID="Text3"></td>
					</tr>
					<tr><td ></td>
						<td>Hematologic Disease</td>
						<td><input type=radio name=txtHematoDz value="Yes" <% If objRS("HematoDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtHematoDz value="No" <% If objRS("HematoDz")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No</td>
						<td ><input type=text name=txtHematoDzDetails maxlength=500 size=40 value="<%=objRS("HematoDzDetails")%>" ID="Text9"></td>
					</tr>
					<tr><td ></td>
						<td bgcolor="#dbdbdb">Bleeding Disorder</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtBleedingDz value="Yes" <% If objRS("BleedingDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio31"> Yes
								<input type=radio name=txtBleedingDz value="No" <% If objRS("BleedingDz")="No" Then Response.Write "CHECKED"%> ID="Radio32"> No</td>
						<td bgcolor="#dbdbdb"><input type=text name=txtBleedingDzDetails maxlength=500 size=40 value="<%=objRS("BleedingDzDetails")%>" ID="Text16"></td>
					</tr>
					<tr><td></td>
						<td >Clotting Disorder</td>
						<td ><input type=radio name=txtClottingDz value="Yes" <% If objRS("ClottingDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio33"> Yes
								<input type=radio name=txtClottingDz value="No" <% If objRS("ClottingDz")="No" Then Response.Write "CHECKED"%> ID="Radio34"> No</td>
						<td ><input type=text name=txtClottingDzDetails maxlength=500 size=40 value="<%=objRS("ClottingDzDetails")%>" ID="Text17"></td>
					</tr>
					<tr><td></td>
						<td bgcolor="#dbdbdb">Prior malignancy</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio11"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio12"> No</td>
						<td bgcolor="#dbdbdb"><Select name=txtTypeMalignancy ID="Select1">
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
					<tr></tr>
					<tr><td></td>
					    <td >Infections</td>
						<td ><input type=radio name=txtInfectiousDz value="Yes" <% If objRS("InfectiousDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio21"> Yes
								<input type=radio name=txtInfectiousDz value="No" <% If objRS("InfectiousDz")="No" Then Response.Write "CHECKED"%> ID="Radio22"> No</td>
						<td ><input type=text name=txtInfectiousDzDetails maxlength=500 size=40 value="<%=objRS("InfectiousDzDetails")%>" ID="Text8"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
					    <td bgcolor="#dbdbdb">Metabolic</td>
						<td bgcolor="#dbdbdb"><input type=radio name=txtMetabolicDz value="Yes" <% If objRS("MetabolicDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtMetabolicDz value="No" <% If objRS("MetabolicDz")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No</td>
						<td bgcolor="#dbdbdb"><input type=text name=txtMetabolicDzDetails maxlength=500 size=40 value="<%=objRS("MetabolicDzDetails")%>" ID="Text7"></td>
					</tr>


					<tr><td bgcolor="#dbdbdb">Kidney Hx:</td>
						<td >Kidney Disease</td>
						<td ><input type=radio name=txtRenalDisease value=1 <% If objRS("RenalDisease") Then Response.Write "CHECKED"%> ID="Radio29"> Yes
								<input type=radio name=txtRenalDisease value=0 <% If not objRS("RenalDisease") Then Response.Write "CHECKED"%> ID="Radio30"> No</td>
						<td ><input type=text name=txtRenalDzDetails maxlength=500 size=40 value="<%=objRS("RenalDzDetails")%>" ID="Text15"></td>
					</tr>
    				<tr></tr>
					<tr><td></td>
					    <td bgcolor="#dbdbdb" >Proteinuria:
						<input type=radio name=txtProteinuria value=1 <% If objRS("Proteinuria") Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtProteinuria value=0 <% If not objRS("Proteinuria") Then Response.Write "CHECKED"%> > No</td>
						<td colspan="2" bgcolor="#dbdbdb" >Hematuria:<input type=radio name=txtHematuria value=1 <% If objRS("Hematuria") Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtHematuria value=0 <% If not objRS("Hematuria") Then Response.Write "CHECKED"%> > No
						Injury:<input type=radio name=txtKidneyInjury value=1 <% If objRS("KidneyInjury") Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtKidneyInjury value=0 <% If not objRS("KidneyInjury") Then Response.Write "CHECKED"%> > No</td>
					</tr>
					<tr><td></td>
						<td >Diabetes:</td>
							<td ><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%>> No
								</td>
                            <td ></td>
						</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Treatment: </td>
							<td colspan="2" bgcolor="#dbdbdb">Insulin<input type=checkbox name="txtTreatInsulin" value=1 <%if objRS("TreatInsulin") then Response.Write "CHECKED"%>>
									Oral Hypoglycemic Agent<input type=checkbox name="txtTreatOralHypogly" value=1 <%if objRS("TreatOralHypogly") then Response.Write "CHECKED"%>>
							           Diet<input type=checkbox name="txtTreatDiet" value=1 <%if objRS("TreatDiet") then Response.Write "CHECKED"%>></td>
				        </tr>
						<tr><td></td>
							<td >Gestional Diabetes:</td>
							<td colspan="2"><input type=text name="txtGestDiabetes" maxlength=250 size=50 value="<%=objRS("GestDiabetes")%>">
							</td>
						</tr>
					    <tr><td bgcolor="#dbdbdb">Urology:</td>
						<td bgcolor="#dbdbdb">Nephrolithiasis:</td>
							<td bgcolor="#dbdbdb"><input type=radio name=txtNephrolithiasis value="Yes" <% If objRS("Nephrolithiasis")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtNephrolithiasis value="No" <% If objRS("Nephrolithiasis")="No" Then Response.Write "CHECKED"%>> No
								</td>
                             <td bgcolor="#dbdbdb"><input type=text name=txtNephrolithiasisDetails maxlength=500 size=40 value="<%=objRS("NephrolithiasisDetails")%>" ID="Text25"></td>
						</tr>
						<tr><td></td>
						    <td >Recurrent UTI:</td>
							<td ><input type=radio name=txtRecurrentUTI value="Yes" <% If objRS("RecurrentUTI")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtRecurrentUTI value="No" <% If objRS("RecurrentUTI")="No" Then Response.Write "CHECKED"%>> No
								</td>
                            <td bgcolor="#dbdbdb"><input type=text name=txtRecurrentUTIDetails maxlength=500 size=40 value="<%=objRS("RecurrentUTIDetails")%>" ID="Text23"></td>
						</tr>
						<tr><td></td>
					         <td bgcolor="#dbdbdb">Prostate</td>
						     <td bgcolor="#dbdbdb"><input type=radio name=txtProstateDz value="Yes" <% If objRS("ProstateDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio25"> Yes
								<input type=radio name=txtProstateDz value="No" <% If objRS("ProstateDz")="No" Then Response.Write "CHECKED"%> ID="Radio26"> No</td>
						     <td bgcolor="#dbdbdb"><input type=text name=txtProstateDzDetails maxlength=500 size=40 value="<%=objRS("ProstateDzDetails")%>" ID="Text22"></td>
					    </tr>
					    <tr><td></td>
					         <td >Bladder disfunction</td>
						     <td ><input type=radio name=txtBladderDz value="Yes" <% If objRS("BladderDz")="Yes" Then Response.Write "CHECKED"%> ID="Radio27"> Yes
								<input type=radio name=txtBladderDz value="No" <% If objRS("BladderDz")="No" Then Response.Write "CHECKED"%> ID="Radio28"> No</td>
						     <td ><input type=text name=txtBladderDzDetails maxlength=500 size=40 value="<%=objRS("BladderDzDetails")%>" ID="Text24"></td>
					    </tr>
						</table>
						<hr>


					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr><td ><font face="Arial Black">Past Surgical History</font></td>

					</tr>
						<td ><textarea rows=4 cols=70 name=txtSurgeries ID="Textarea2"><%=objRS("Surgeries")%></textarea></td>
					</tr>
					</table>
					<hr>


					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
					<tr><td ><font face="Arial Black">Other Review of Systems</font></td>

					</tr>
					<tr>
						<td ><textarea rows=4 cols=70 name=txtOtherReviewSystem ID="Textarea1"><%=objRS("OtherReviewSystem")%></textarea></td>
					</tr>
					</table>

                    <hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr><td colspan="2"><font face="Arial Black">Social History</font></td>
						</tr>
						<tr><td  bgcolor="#dbdbdb">Highest Education Level</td>
							<td><Select name=txtEducation ID="Select10">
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
						<tr><td  bgcolor="#dbdbdb">Working for Income?</font></td>
							<td><input type=radio name=txtWorking value=Yes <% If objRS2("Working")="Yes" Then Response.Write "CHECKED"%> ID="Radio6">Yes
						    	<input type=radio name=txtWorking value=No <% If objRS2("Working")="No" Then Response.Write "CHECKED"%> ID="Radio7">No
							    <input type=radio name=txtWorking value=Unk <% If objRS2("Working")="Unk" Then Response.Write "CHECKED"%> ID="Radio8">Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Employment status</td>
							<td><Select name=txtEmplStatus ID="Select11">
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
						<tr></tr>
						<tr>	<td  bgcolor="#dbdbdb" >Has the Donor Health Insurance?</td>
								<td><input type=radio name=txtHasInsurance value="Yes" <% If objRS("HasInsurance")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHasInsurance value="No" <% If objRS("HasInsurance")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtHasInsurance value="Unk" <% If objRS("HasInsurance")="Unk" Then Response.Write "CHECKED"%>> Unk
								</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Living/Social Support:</td>
							<td ><input type=text name=txtSocialSupport maxlength=200 size=64 value="<%=objRS("SocialSupport")%>" ID="Text11"></td>
						</tr>
						<tr></tr>
                        <tr>
							<td width="25%" bgcolor="#dbdbdb">Alcohol History:</td>
							<td width="75%" ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text29"></td>
						</tr>


						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
						<tr></tr>
						<tr>
							<td width="20%" bgcolor="#dbdbdb">Smoking History:</td>
							<td width="30%"></td>
							<td width="50%"></td>
						</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td  bgcolor="#dbdbdb" >Has Patient ever Smoked?</td>
								<td ><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio35"> No
								</td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">If Yes, Check # pack years:</td>
							<td ><Select name=txtPackSmoked ID="Select7">
									<Option <% If objRS("PackSmoked")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("PackSmoked")="0-10" Then Response.Write "Selected"%>>0-10
									<Option <% If objRS("PackSmoked")="11-20" Then Response.Write "Selected"%>>11-20
									<Option <% If objRS("PackSmoked")="21-30" Then Response.Write "Selected"%>>21-30
									<Option <% If objRS("PackSmoked")="31-40" Then Response.Write "Selected"%>>31-40
									<Option <% If objRS("PackSmoked")="41-50" Then Response.Write "Selected"%>>41-50
									<Option <% If objRS("PackSmoked")=">50" Then Response.Write "Selected"%>>>50
									<Option <% If objRS("PackSmoked")="Unknown pack years" Then Response.Write "Selected"%>>Unknown pack years
								</Select></td>
						</tr>
						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Duration of Abstinence:</td>
							<td ><Select name=txtAbstinence ID="Select8">
									<Option <% If objRS("Abstinence")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Abstinence")="0-2 months" Then Response.Write "Selected"%>>0-2 months
									<Option <% If objRS("Abstinence")="3-12 months" Then Response.Write "Selected"%>>3-12 months
									<Option <% If objRS("Abstinence")="13-24 months" Then Response.Write "Selected"%>>13-24 months
									<Option <% If objRS("Abstinence")="25-36 months" Then Response.Write "Selected"%>>25-36 months
									<Option <% If objRS("Abstinence")="37-48 months" Then Response.Write "Selected"%>>37-48 months
									<Option <% If objRS("Abstinence")="49-60 months" Then Response.Write "Selected"%>>49-60 months
									<Option <% If objRS("Abstinence")=">60 months" Then Response.Write "Selected"%>>>60 months
									<Option <% If objRS("Abstinence")="Continues To Smoke" Then Response.Write "Selected"%>>Continues To Smoke
									<Option <% If objRS("Abstinence")="Unknown duration" Then Response.Write "Selected"%>>Unknown duration
								</Select></td>
						</tr>

						<tr></tr>
						<tr><tD></td>
							<td bgcolor="#dbdbdb">Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=40 value="<%=objRS("SmokingHx")%>" ID="Text12"></td>
						</tr>
						<tr></tr>
						<tr>	<td></td>
								<td  bgcolor="#dbdbdb" >Other Tobacco Used:</td>
								<td ><input type=radio name=txtTobacco value="Yes" <% If objRS("Tobacco")="Yes" Then Response.Write "CHECKED"%> ID="Radio36">Yes
								<input type=radio name=txtTobacco value="No" <% If objRS("Tobacco")="No" Then Response.Write "CHECKED"%> ID="Radio40">No
								<input type=radio name=txtTobacco value="Unk" <% If objRS("Tobacco")="Unk" Then Response.Write "CHECKED"%> ID="Radio41">Unk
								</td>
						</tr>
						<tr></tr>
                        <tr>
							<td  bgcolor="#dbdbdb">Drug Use History:</td>
							<td colspan="2"><input type=text name="txtDrugHx" maxlength=1000 size=70 value="<%=objRS("DrugHx")%>" ID="Text26">
							</td>
						</tr>
						<tr></tr>
                        <tr>
							<td  bgcolor="#dbdbdb">Psychosocial History:</td>
							<td colspan="2"><input type=text name="txtPsySocial" maxlength=250 size=70 value="<%=objRS("PsySocial")%>" ID="Text14">
							</td>
						</tr>
						</table>
						<hr />


					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
						<tr><td colspan="5"><font face="Arial Black">Family History</font></td>
						</tr>

						<tr>	<td width="6%"></td>
								<td width="34%"></td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Father's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Mother's Family</td>
								<td width="20%" align="center" bgcolor="#dbdbdb">Other</td>
						</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Diabetes</td>
								<td align="center"><input type=checkbox name="txtFDiabetes" value=1 <%if objRS("FDiabetes") then Response.Write "CHECKED"%> ID="Checkbox1"></td>
								<td align="center"><input type=checkbox name="txtMDiabetes" value=1 <%if objRS("MDiabetes") then Response.Write "CHECKED"%> ID="Checkbox2"></td>
								<td align="center"><input type=checkbox name="txtODiabetes" value=1 <%if objRS("ODiabetes") then Response.Write "CHECKED"%> ID="Checkbox3"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cancer</td>
								<td align="center"><input type=checkbox name="txtFCancer" value=1 <%if objRS("FCancer") then Response.Write "CHECKED"%> ID="Checkbox4"></td>
								<td align="center"><input type=checkbox name="txtMCancer" value=1 <%if objRS("MCancer") then Response.Write "CHECKED"%> ID="Checkbox5"></td>
								<td align="center"><input type=checkbox name="txtOCancer" value=1 <%if objRS("OCancer") then Response.Write "CHECKED"%> ID="Checkbox6"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Hypertension</td>
								<td align="center"><input type=checkbox name="txtFHypertension" value=1 <%if objRS("FHypertension") then Response.Write "CHECKED"%> ID="Checkbox7"></td>
								<td align="center"><input type=checkbox name="txtMHypertension" value=1 <%if objRS("MHypertension") then Response.Write "CHECKED"%> ID="Checkbox8"></td>
								<td align="center"><input type=checkbox name="txtOHypertension" value=1 <%if objRS("OHypertension") then Response.Write "CHECKED"%> ID="Checkbox9"></td>
									</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Renal Disease</td>
								<td align="center"><input type=checkbox name="txtFRenal" value=1 <%if objRS("FRenal") then Response.Write "CHECKED"%> ID="Checkbox1"></td>
								<td align="center"><input type=checkbox name="txtMRenal" value=1 <%if objRS("MRenal") then Response.Write "CHECKED"%> ID="Checkbox2"></td>
								<td align="center"><input type=checkbox name="txtORenal" value=1 <%if objRS("ORenal") then Response.Write "CHECKED"%> ID="Checkbox12"></td>
									</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Rheumatoid Arthritis</td>
								<td align="center"><input type=checkbox name="txtFArthritis" value=1 <%if objRS("FArthritis") then Response.Write "CHECKED"%> ID="Checkbox13"></td>
								<td align="center"><input type=checkbox name="txtMArthritis" value=1 <%if objRS("MArthritis") then Response.Write "CHECKED"%> ID="Checkbox14"></td>
								<td align="center"><input type=checkbox name="txtOArthritis" value=1 <%if objRS("OArthritis") then Response.Write "CHECKED"%> ID="Checkbox15"></td>
								</tr>
						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Cardiac Disease</td>
								<td align="center"><input type=checkbox name="txtFCardiac" value=1 <%if objRS("FCardiac") then Response.Write "CHECKED"%> ID="Checkbox16"></td>
								<td align="center"><input type=checkbox name="txtMCardiac" value=1 <%if objRS("MCardiac") then Response.Write "CHECKED"%> ID="Checkbox17"></td>
								<td align="center"><input type=checkbox name="txtOCardiac" value=1 <%if objRS("OCardiac") then Response.Write "CHECKED"%> ID="Checkbox18"></td>
								</tr>

						<tr></tr>
						<tr>	<td ></td>
								<td bgcolor="#dbdbdb" >Autoimmune Disease</td>
								<td align="center"><input type=checkbox name="txtFAutoimmune" value=1 <%if objRS("FAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox19"></td>
								<td align="center"><input type=checkbox name="txtMAutoimmune" value=1 <%if objRS("MAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox20"></td>
								<td align="center"><input type=checkbox name="txtOAutoimmune" value=1 <%if objRS("OAutoimmune") then Response.Write "CHECKED"%> ID="Checkbox21"></td>
								</tr>
                        <tr><td colspan="5" >Other:
							<br /><textarea rows=4 cols=70 name=txtFamilyHx ID="Textarea8"><%=objRS("FamilyHx")%></textarea>
							</td>
						</tr>
						</table>

							<hr>
							<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr><td ><font face="Arial Black">Allergies</font></td>
						</tr>
						<tr>
							<td ><textarea rows=4 cols=70 name=txtAllergies ID="Textarea3"><%=objRS("Allergies")%></textarea>
							</td>
						</tr>
						</table>
						<hr />
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
						<tr><td ><font face="Arial Black">Current Medications</font></td>
						</tr>
						<tr>
							<td ><textarea rows=4 cols=70 name=txtMedications ID="Textarea4"><%=objRS("Medications")%></textarea>
							</td>
						</tr>

					</table>
					<hr />
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font face="Arial Black">CDC Viral Transmission Risk Questionnaire</font></td>
						</tr>
						<tr><td>
						<input type=checkbox name="txtCDCQuestionNeg"  value="Yes" <% If objRS("CDCQuestionNeg")="Yes" Then Response.Write "CHECKED"%> >negative
						<input type=checkbox name="txtCDCQuestionPos"  value="Yes" <% If objRS("CDCQuestionPos")="Yes" Then Response.Write "CHECKED"%> >positive</td></tr>
						<tr>
							<td ><textarea rows=3 cols=70 name=txtCDCQuestionDetail><%=objRS("CDCQuestionDetail")%></textarea>
							</td>
						</tr>

					</table>
					<hr />
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td colspan="2"><font face="Arial Black">Physical Examination</font></td>
						</tr>
						<tr><td colspan="2">Functional Status <font size="-2" bgcolor="#dbdbdb"><i>(How does the patient perform activities of daily living?)</i></font></td>
						</tr>
						<tr>	<td colspan="2"><Select name=txtFunctionStatus >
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
					<tr><td width="10%">Physical Capacity</td>
						<td width="90%"><Select name=txtPhyCapacity >
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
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
						<tr><td ><p><font face="Arial Black">Vital</font></p></td>
							<td  >Weight:<input type=text name="txtWeightLbs"  maxlength=50 size=5 value="<%=objRS("WeightLbs")%>">lbs,
								<input type=text name="txtWeightKg"  maxlength=50 size=5 value="<%=objRS("WeightKg")%>">kgs</td>
							<td >Height:<input type=text name="txtHeightIn"  maxlength=50 size=3 value="<%=objRS("HeightIn")%>">inches
							 BMI: <%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl(objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%>
							 BSA: <%If Len(objRS("WeightKg"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(0.007184*(CDbl(objRS("WeightKg"))^0.425)*(CDbl(objRS("HeightIn")*2.54)^0.725),2)%></td>


						</tr>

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
						<td colspan="4" ><font face="Arial Black">Diagnostic Studies</font></td>

					</tr>

					<tr>
						<td colspan="4" bgcolor="#dbdbdb" ><b>Viral serologies:</b></td>

					</tr>
					<tr>
					    <td colspan="4" >
					<%
					LabFirstDate = DateAdd("d",-30,objRS("EvalDate"))
					LabLastDate = DateAdd("d",1,objRS("EvalDate"))

					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

						sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('H12ER','HAGAB')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "HIV1&2 EIA: "&MindRS("result_txt")&";<br> " else if Len(objRS("HIVScreening"))>0 then response.write "HIV1&2 EIA: "&objRS("HIVScreening")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('CMVRES')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "CMV antibody: "&MindRS("result_txt")&";<br> " else if Len(objRS("CMVAb"))>0 then response.Write "CMV antibody: "&objRS("CMVAb")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('HA')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Hepatitis A antibody: "&MindRS("result_txt")&";<br> " else if Len(objRS("HAV"))>0 then response.Write "Hepatitis A antibody: "&objRS("HAV")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('BCAB')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Hepatitis B core antibody: "&MindRS("result_txt")&";<br> " else if Len(objRS("HBcAb"))>0 then response.Write "Hepatitis B core antibody: "&objRS("HBcAb")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('HBAG')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Hepatitis B surface antigen: "&MindRS("result_txt")&";<br> " else if Len(objRS("HBsAg"))>0 then response.Write "Hepatitis B surface antigen: "&objRS("HBsAg")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('HCABR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Hepatitis C antibody: "&MindRS("result_txt")&";<br> " else if Len(objRS("HCAb"))>0 then response.Write "Hepatitis C antibody: "&objRS("HCAb")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('EBVIGG')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "EBV IgG: "&MindRS("result_txt")&";<br> " else if Len(objRS("EBVIgG"))>0 then response.Write "EBV IgG: "&objRS("EBVIgG")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('HSWBR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "HSV 1 and 2: "&MindRS("result_txt")&";<br> " else if Len(objRS("HSV1"))>0 then response.Write "HSV 1: "&objRS("HSV1")&" HSV 2: "&objRS("HSV2")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('RPR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "RPR: "&MindRS("result_txt")&";<br> " else if Len(objRS("RPR"))>0 then response.Write "RPR: "&objRS("RPR")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('VZS','IN15')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Varicella zoster antibody: "&MindRS("result_txt")&";<br> " else if Len(objRS("VZV"))>0 then response.Write "Varicella zoster antibody: "&objRS("VZV")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('RHTLVC')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "HTLV: "&MindRS("result_txt")&";<br> " else if Len(objRS("HTLV"))>0 then response.Write "HTLV: "&objRS("HTLV")&";<br> "
						MindRS.Close
					Set MindRS = Nothing

					sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND b.collect_dttm <= '" & LabLastDate& "'" & _
            		" AND m.mcode IN ('QFINT')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
								If not MindRS.EOF then response.Write "Quantiferon: "&MindRS("result_txt")&";<br> "
						MindRS.Close
					Set MindRS = Nothing
					%>
					    </td>
					    </tr>
						<tr><td >Comment:</td>
							<td  colspan="3"><input type=text name=txtViralDetail maxlength=500 size=80 value="<%=objRS("ViralDetail")%>" ID="Text10"></td>
						</tr>

					<tr>
						<td colspan="4" bgcolor="#dbdbdb"><b>Blood type:</b></td>

					</tr>
					<tr>
						<td colspan="4"  >The patient is <%= objRS("ABO")&" "&objRS("Rh")%></td>

					</tr>

						<tr><td >Comment:</td>
							<td  colspan="3"><input type=text name=txtABODetail maxlength=500 size=80 value="<%=objRS("ABODetail")%>" ID="Text20"></td>
						</tr>

					<tr>
						<td colspan="4" bgcolor="#dbdbdb"><b>Laboratory studies:</b></td>

					</tr>
					<tr>
						<td colspan="4" >
					<%

					    ' get mind labs
					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.abn_flag,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND m.mcode in ('NA','K','CL','CO2','CA','P','MG','CRE','BUN','GLU','WBC','HB','HCT','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','BILD','VITDT','RVITDO','FER','TRSF','FE','TIBCD','TRSATD','TRIG','LDL','CHOL','URIC')" & _
		       		" AND b.collect_dttm between '" & LabFirstDate & "' and '" & LabLastDate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" ORDER BY b.collect_dttm"

                	    Set MindRS = conn_mind.Execute(sql)

					    ' loop through MindRS adding each record to objRS1
					  Do While Not MindRS.EOF


							response.write"UW laboratory results on "&MindRS("collect_dttm")&" "
							iDate = MindRS("collect_dttm")
							jDate = MindRS("collect_dttm")
							Do While (not MindRS.EOF) and (jDate = iDate)
							            result = ""
							            If MindRS("result") > -1 Then
					                    result = Cstr(Round(MindRS("result"),2)) & " <font color=red>"&MindRS("abn_flag")&"</font>"
					                    If Len(MindRS("result_txt")) > 0 Then
					                    result = result & "<br>" & MindRS("result_txt")
					                    End If
					                    ElseIf Len(MindRS("result_txt")) > 0 Then
					                    result = MindRS("result_txt")
					                    If IsNumeric(result) Then
					                    result = Round(result,2)
					                    End If
					                    End If
							            response.write MindRS("code")&":"
							            response.write result&"; "

							MindRS.MoveNext
							If not MindRS.EOF Then
							jDate = MindRS("collect_dttm")
							Else
							jDate = 0
							End If
							Loop
						response.write "<br><br> "

					  Loop
					  MindRS.Close
					  Set MindRS = Nothing


					%>
					</td>
					</tr>


					<tr>
					    <td colspan="4">
					    <%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS("EvalDate")&"' order by LabDate" , oConn, 1, 3%>
						<%If not objRS3.EOF then

							Do While Not objRS3.EOF
								iDate=objRS3("LabDate")
								jDate=objRS3("LabDate") %>
								<br>Outside laboratory results on <%=iDate%>
								<%DO while iDate=jDate%>
								, <%=objRS3("LabType")&" "&objRS3("LabValue")%>
								<%objRS3.MoveNext
								If not objRS3.EOF Then
								jDate = objRS3("LabDate")
								Else
								jDate = 0
								End If
								Loop

							Loop
						End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
					    </td>
					</tr>
					<tr><td >Comment:</td>
							<td  colspan="3"><input type=text name=txtLabDetail maxlength=500 size=80 value="<%=objRS("LabDetail")%>" ID="Text21"></td>
						</tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
					<tr>
						<td colspan="6" bgcolor="#dbdbdb"><b>Imaging:</b></td>

					</tr>
					<tr>
						<td width="20%">Exam</td>
						<td width="10%">Norm.</td>
						<td width="10%">Abn.</td>
						<td width="10%">Date</td>
						<td width="60%">Result</td>
						<td width="60%">Nephrologist Comment</td>
					</tr>
                    <tr>
						<td bgcolor="#dbdbdb">Chest X-ray</td>
						<td ><input type=radio name=txtCXRReview value="Normal" <% If objRS("CXRReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio4"></td>
						<td ><input type=radio name=txtCXRReview value="Abnormal" <% If objRS("CXRReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio5"> </td>
						<td ><input type=text name=txtCXRReviewDate onBlur="validate_date(this,'Review Date')" maxlength=100 size=10 value="<%=objRS("CXRReviewDate")%>" ID="Text28"></td>
						<td ><textarea rows=3 cols=30 name=txtCTReviewDetail ID="Textarea17"><%=objRS("CTReviewDetail")%></textarea></td>
					    <td ><textarea rows=3 cols=30 name=txtCTReviewNephComment ID="Textarea18"><%=objRS("CTReviewNephComment")%></textarea></td>
					    </tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">ECG</td>
						<td ><input type=radio name=txtECGReview value="Normal" <% If objRS("ECGReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio9"></td>
						<td ><input type=radio name=txtECGReview value="Abnormal" <% If objRS("ECGReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio10"> </td>
						<td ><input type=text name=txtECGReviewDate  onBlur="validate_date(this,'Review Date')"  maxlength=100 size=10 value="<%=objRS("ECGReviewDate")%>" ID="Text30"></td>
						<td ><textarea rows=3 cols=30 name=txtCTReviewDetail ID="Textarea15"><%=objRS("CTReviewDetail")%></textarea></td>
					    <td ><textarea rows=3 cols=30 name=txtCTReviewNephComment ID="Textarea16"><%=objRS("CTReviewNephComment")%></textarea></td>
					    </tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">CT Angiogram</td>
						<td ><input type=radio name=txtCTReview value="Normal" <% If objRS("CTReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio143"></td>
						<td ><input type=radio name=txtCTReview value="Abnormal" <% If objRS("CTReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio144"> </td>
						<td ><input type=text name=txtCTReviewDate onBlur="validate_date(this,'Review Date')" maxlength=100 size=10 value="<%=objRS("CTReviewDate")%>" ID="Text31"></td>
						<td ><textarea rows=3 cols=30 name=txtCTReviewDetail ID="Textarea9"><%=objRS("CTReviewDetail")%></textarea></td>
					    <td ><textarea rows=3 cols=30 name=txtCTReviewNephComment ID="Textarea10"><%=objRS("CTReviewNephComment")%></textarea></td>

					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">MRI Angiogram</td>
						<td ><input type=radio name=txtMRIReview value="Normal" <% If objRS("MRIReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio145"></td>
						<td ><input type=radio name=txtMRIReview value="Abnormal" <% If objRS("MRIReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio146"> </td>
						<td ><input type=text name=txtMRIReviewDate onBlur="validate_date(this,'Review Date')"  maxlength=100 size=10 value="<%=objRS("MRIReviewDate")%>" ID="Text32"></td>
						<td ><textarea rows=3 cols=30 name=txtCTReviewDetail ID="Textarea11"><%=objRS("CTReviewDetail")%></textarea></td>
					    <td ><textarea rows=3 cols=30 name=txtCTReviewNephComment ID="Textarea12"><%=objRS("CTReviewNephComment")%></textarea></td>
					    </tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">Arteriogram</td>
						<td ><input type=radio name=txtArterioReview value="Normal" <% If objRS("ArterioReview")="Normal" Then Response.Write "CHECKED"%> ID="Radio147"></td>
						<td ><input type=radio name=txtArterioReview value="Abnormal" <% If objRS("ArterioReview")="Abnormal" Then Response.Write "CHECKED"%> ID="Radio148"> </td>
						<td ><input type=text name=txtArterioReviewDate onBlur="validate_date(this,'Review Date')"  maxlength=100 size=10 value="<%=objRS("ArterioReviewDate")%>" ID="Text33"></td>
						<td ><textarea rows=3 cols=30 name=txtCTReviewDetail ID="Textarea13"><%=objRS("CTReviewDetail")%></textarea></td>
					    <td ><textarea rows=3 cols=30 name=txtCTReviewNephComment ID="Textarea14"><%=objRS("CTReviewNephComment")%></textarea></td>
					    </tr>
					<tr></tr>
					<tr>
						<td bgcolor="#dbdbdb">Comment:</td>
						<td colspan="5"><textarea rows=2 cols=80 name=txtOtherRadiology ID="Textarea5"><%=objRS("OtherRadiology")%></textarea></td>
					</tr>
					</table>

					<hr>
					<font face="Arial Black">Impression</font>
					<br><textarea rows=4 cols=70 name=txtSurgImpressionComment ID="Textarea6"><%=objRS("SurgImpressionComment")%></textarea>
					<hr>
					<font face="Arial Black">Plan</font>
					<br><textarea rows=4 cols=70 name=txtSurgPlanComment ID="Textarea7"><%=objRS("SurgPlanComment")%></textarea>



					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If not FullAccess then%>
								    <%if IsNull(objRS("EvalByWho")) or Len(objRS("EvalByWho"))=0 or UserRS("username")=objRS("EvalByWho") then %>
								        <input type=submit name=btnSubmit value="Save">
								        <Input Type="reset" Value="Reset">
								    <%End IF
								End If%>
								</form></td>

						</tr>
					</table>

					<font face="Arial Black">Clinic Note</font>
		            	<%if Len(objRS("EvalAuthenticatedBy"))>0 then%>
			            <br>Authenticated by <%=objRS("EvalAuthenticatedBy")%> on <%=objRS("EvalAuthenticatedDate")%>
			            <a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			            <br>
			            <%End If%>

			    <%If UserRS("username")=objRS("EvalByWho")  then%>

					<form target="report" action="EvalNote.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Preview and Authenticate Eval Note" ID="Submit4"></form>


				<%End IF%>


				<%


				'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing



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
		conn_mind.Close
		Set conn_mind = Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
