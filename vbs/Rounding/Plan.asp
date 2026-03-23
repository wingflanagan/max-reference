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


</SCRIPT>


	</head>
	<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">



					<p>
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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function



					%>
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
					
				<%
				
	If Request.Form("btnSubmit") = "Save" Then
	
					'Set required variables
					adCmdText = 1
					
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RoundVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					If Request.Form("chkMemberARNP")=1 Then
						strSQL = strSQL & ", MemberARNP = 1"
					Else
					strSQL = strSQL & ", MemberARNP = 0"
					End If
					If Request.Form("chkMemberRN")=1 Then
						strSQL = strSQL & ", MemberRN = 1"
					Else
					strSQL = strSQL & ", MemberRN = 0"
					End If
					If Request.Form("chkMemberTxCoord")=1 Then
						strSQL = strSQL & ", MemberTxCoord = 1"
					Else
					strSQL = strSQL & ", MemberTxCoord = 0"
					End If
					If Request.Form("chkMemberNeph")=1 Then
						strSQL = strSQL & ", MemberNeph = 1"
					Else
					strSQL = strSQL & ", MemberNeph = 0"
					End If
					If Request.Form("chkMemberDietician")=1 Then
						strSQL = strSQL & ", MemberDietician = 1"
					Else
					strSQL = strSQL & ", MemberDietician = 0"
					End If
					If Request.Form("chkMemberPT")=1 Then
						strSQL = strSQL & ", MemberPT = 1"
					Else
					strSQL = strSQL & ", MemberPT = 0"
					End If
					If Request.Form("chkMemberOT")=1 Then
						strSQL = strSQL & ", MemberOT = 1"
					Else
					strSQL = strSQL & ", MemberOT = 0"
					End If
					If Request.Form("chkMemberST")=1 Then
						strSQL = strSQL & ", MemberST = 1"
					Else
					strSQL = strSQL & ", MemberST = 0"
					End If
					If Request.Form("chkMemberSW")=1 Then
						strSQL = strSQL & ", MemberSW = 1"
					Else
					strSQL = strSQL & ", MemberSW = 0"
					End If
					If Request.Form("chkMemberPA")=1 Then
						strSQL = strSQL & ", MemberPA = 1"
					Else
					strSQL = strSQL & ", MemberPA = 0"
					End If
					If Request.Form("chkMemberSurgeon")=1 Then
						strSQL = strSQL & ", MemberSurgeon = 1"
					Else
					strSQL = strSQL & ", MemberSurgeon = 0"
					End If
					If Request.Form("chkMemberFellow")=1 Then
						strSQL = strSQL & ", MemberFellow = 1"
					Else
					strSQL = strSQL & ", MemberFellow = 0"
					End If
					If Request.Form("chkMemberHep")=1 Then
						strSQL = strSQL & ", MemberHep = 1"
					Else
					strSQL = strSQL & ", MemberHep = 0"
					End If
					If Request.Form("chkMemberResident")=1 Then
						strSQL = strSQL & ", MemberResident = 1"
					Else
					strSQL = strSQL & ", MemberResident = 0"
					End If
					If Request.Form("chkMemberPharmacist")=1 Then
						strSQL = strSQL & ", MemberPharmacist = 1"
					Else
					strSQL = strSQL & ", MemberPharmacist = 0"
					End If
					If Request.Form("chkMemberStudent")=1 Then
						strSQL = strSQL & ", MemberStudent = 1"
					Else
					strSQL = strSQL & ", MemberStudent = 0"
					End If
					strSQL = strSQL & ", MemberOther = '"& Cstr(newstr(Request.Form("txtMemberOther")))&"'"
					
					If Request.Form("chkORCANotes")=1 Then
						strSQL = strSQL & ",ORCANotes  = 1"
					Else
					strSQL = strSQL & ", ORCANotes = 0"
					End If
					strSQL = strSQL & ", Indication = '"& Cstr(newstr(Request.Form("txtIndication")))&"'"
					strSQL = strSQL & ", VolumeMngt = '"& Cstr(newstr(Request.Form("txtVolumeMngt")))&"'"
					strSQL = strSQL & ", Rehab = '"& Cstr(newstr(Request.Form("txtRehab")))&"'"
					strSQL = strSQL & ", NeuroStatus = '"& Cstr(newstr(Request.Form("txtNeuroStatus")))&"'"
					strSQL = strSQL & ", WoundCare = '"& Cstr(newstr(Request.Form("txtWoundCare")))&"'"
					strSQL = strSQL & ", PainManagmt = '"& Cstr(newstr(Request.Form("txtPainManagmt")))&"'"
					strSQL = strSQL & ", MedIssues = '"& Cstr(newstr(Request.Form("txtMedIssues")))&"'"
					
					If Request.Form("chkNoSafetyIssue")=1 Then
						strSQL = strSQL & ", NoSafetyIssue = 1"
					Else
					strSQL = strSQL & ", NoSafetyIssue = 0"
					End If
					If Request.Form("chkNeuroSafety")=1 Then
						strSQL = strSQL & ", NeuroSafety = 1"
					Else
					strSQL = strSQL & ", NeuroSafety = 0"
					End If
					strSQL = strSQL & ", Safety = '"& Cstr(newstr(Request.Form("txtSafety")))&"'"
					
					If Request.Form("chkPTProgressing")=1 Then
						strSQL = strSQL & ", PTProgressing = 1"
					Else
					strSQL = strSQL & ", PTProgressing = 0"
					End If
					If Request.Form("chkPTBalanceIssue")=1 Then
						strSQL = strSQL & ", PTBalanceIssue = 1"
					Else
					strSQL = strSQL & ", PTBalanceIssue = 0"
					End If
					If Request.Form("chkPTNavigateHome")=1 Then
						strSQL = strSQL & ", PTNavigateHome = 1"
					Else
					strSQL = strSQL & ", PTNavigateHome = 0"
					End If
					strSQL = strSQL & ", PTOTIssues = '"& Cstr(newstr(Request.Form("txtPTOTIssues")))&"'"
					
					If Request.Form("chkHomePT")=1 Then
						strSQL = strSQL & ",HomePT  = 1"
					Else
					strSQL = strSQL & ", HomePT = 0"
					End If
					If Request.Form("chkHomeOT")=1 Then
						strSQL = strSQL & ", HomeOT = 1"
					Else
					strSQL = strSQL & ",HomeOT= 0"
					End If
					If Request.Form("chkPTOTEquipmt")=1 Then
						strSQL = strSQL & ", PTOTEquipmt = 1"
					Else
					strSQL = strSQL & ", PTOTEquipmt = 0"
					End If
					If Request.Form("chkSafetyEquipmt")=1 Then
						strSQL = strSQL & ", SafetyEquipmt = 1"
					Else
					strSQL = strSQL & ", SafetyEquipmt = 0"
					End If
					strSQL = strSQL & ", PTOTNeeds = '"& Cstr(newstr(Request.Form("txtPTOTNeeds")))&"'"
					strSQL = strSQL & ", NutritionIssues = '"& Cstr(newstr(Request.Form("txtNutritionIssues")))&"'"
					
					If Request.Form("chkNutritionGoalMet")=1 Then
						strSQL = strSQL & ", NutritionGoalMet = 1"
					Else
					strSQL = strSQL & ", NutritionGoalMet = 0"
					End If
					If Request.Form("chkNutritionParent")=1 Then
						strSQL = strSQL & ", NutritionParent = 1"
					Else
					strSQL = strSQL & ", NutritionParent = 0"
					End If
					If Request.Form("chkOralSupplement")=1 Then
						strSQL = strSQL & ", OralSupplement = 1"
					Else
					strSQL = strSQL & ", OralSupplement = 0"
					End If
					If Request.Form("chkTubeFeed")=1 Then
						strSQL = strSQL & ", TubeFeed = 1"
					Else
					strSQL = strSQL & ", TubeFeed = 0"
					End If
					If Request.Form("chkDMInstruction")=1 Then
						strSQL = strSQL & ", DMInstruction = 1"
					Else
					strSQL = strSQL & ", DMInstruction = 0"
					End If
					If Request.Form("chkNoDMIssue")=1 Then
						strSQL = strSQL & ", NoDMIssue = 1"
					Else
					strSQL = strSQL & ", NoDMIssue = 0"
					End If
					If Request.Form("chkGlucometerNeed")=1 Then
						strSQL = strSQL & ", GlucometerNeed = 1"
					Else
					strSQL = strSQL & ", GlucometerNeed = 0"
					End If
					If Request.Form("chkInsulinPlan")=1 Then
						strSQL = strSQL & ", InsulinPlan = 1"
					Else
					strSQL = strSQL & ",InsulinPlan= 0"
					End If
					If Request.Form("chkInsulinSupplies")=1 Then
						strSQL = strSQL & ", InsulinSupplies = 1"
					Else
					strSQL = strSQL & ", InsulinSupplies = 0"
					End If
					If Request.Form("chkDMFollowup")=1 Then
						strSQL = strSQL & ", DMFollowup = 1"
					Else
					strSQL = strSQL & ", DMFollowup = 0"
					End If
					strSQL = strSQL & ", DMIssues = '"& Cstr(newstr(Request.Form("txtDMIssues")))&"'"
					
					If Request.Form("chkMedsTeaching")=1 Then
						strSQL = strSQL & ", MedsTeaching = 1"
					Else
					strSQL = strSQL & ", MedsTeaching = 0"
					End If
					If Request.Form("chkWoundCareTeaching")=1 Then
						strSQL = strSQL & ", WoundCareTeaching = 1"
					Else
					strSQL = strSQL & ", WoundCareTeaching = 0"
					End If
					If Request.Form("chkDMTeaching")=1 Then
						strSQL = strSQL & ", DMTeaching = 1"
					Else
					strSQL = strSQL & ", DMTeaching = 0"
					End If
					If Request.Form("chkDrainTeaching")=1 Then
						strSQL = strSQL & ", DrainTeaching = 1"
					Else
					strSQL = strSQL & ", DrainTeaching = 0"
					End If
					If Request.Form("chkFoleyBagTeaching")=1 Then
						strSQL = strSQL & ", FoleyBagTeaching = 1"
					Else
					strSQL = strSQL & ", FoleyBagTeaching = 0"
					End If
					If Request.Form("chkOutPtTeaching")=1 Then
						strSQL = strSQL & ", OutPtTeaching = 1"
					Else
					strSQL = strSQL & ", OutPtTeaching = 0"
					End If
					strSQL = strSQL & ", TeachingIssues = '"& Cstr(newstr(Request.Form("txtTeachingIssues")))&"'"
					
					If Request.Form("chkPharmaTeachingDone")=1 Then
						strSQL = strSQL & ", PharmaTeachingDone = 1"
					Else
					strSQL = strSQL & ", PharmaTeachingDone = 0"
					End If
					If Request.Form("chkPharmaTeachingNeed")=1 Then
						strSQL = strSQL & ",PharmaTeachingNeed  = 1"
					Else
					strSQL = strSQL & ", PharmaTeachingNeed = 0"
					End If
					If Request.Form("chkNoMedsFinPb")=1 Then
						strSQL = strSQL & ", NoMedsFinPb = 1"
					Else
					strSQL = strSQL & ", NoMedsFinPb = 0"
					End If
					strSQL = strSQL & ", PharmaIssues = '"& Cstr(newstr(Request.Form("txtPharmaIssues")))&"'"
					
					If Request.Form("chkNoSWBarriers")=1 Then
						strSQL = strSQL & ", NoSWBarriers = 1"
					Else
					strSQL = strSQL & ", NoSWBarriers = 0"
					End If
					If Request.Form("chkHousingNeed")=1 Then
						strSQL = strSQL & ", HousingNeed = 1"
					Else
					strSQL = strSQL & ", HousingNeed = 0"
					End If
					If Request.Form("chkFinIssues")=1 Then
						strSQL = strSQL & ", FinIssues = 1"
					Else
					strSQL = strSQL & ", FinIssues = 0"
					End If
					If Request.Form("chkTransportIssues")=1 Then
						strSQL = strSQL & ", TransportIssues = 1"
					Else
					strSQL = strSQL & ", TransportIssues = 0"
					End If
					If Request.Form("chkNoHomePlan")=1 Then
						strSQL = strSQL & ", NoHomePlan = 1"
					Else
					strSQL = strSQL & ", NoHomePlan = 0"
					End If
					strSQL = strSQL & ", SWIssues = '"& Cstr(newstr(Request.Form("txtSWIssues")))&"'"
					
					If Request.Form("chkProgressingtoDC")=1 Then
						strSQL = strSQL & ", ProgressingtoDC = 1"
					Else
					strSQL = strSQL & ", ProgressingtoDC = 0"
					End If
					strSQL = strSQL & ", DCGoal = '"& Cstr(newstr(Request.Form("txtDCGoal")))&"'"
					strSQL = strSQL & ", ProgressIssues = '"& Cstr(newstr(Request.Form("txtProgressIssues")))&"'"
					
					If Request.Form("chkHomeTherapyNeed")=1 Then
						strSQL = strSQL & ", HomeTherapyNeed = 1"
					Else
					strSQL = strSQL & ", HomeTherapyNeed = 0"
					End If
					If Request.Form("chkSkilledRNNeed")=1 Then
						strSQL = strSQL & ", SkilledRNNeed = 1"
					Else
					strSQL = strSQL & ", SkilledRNNeed = 0"
					End If
					If Request.Form("chkRehabNeed")=1 Then
						strSQL = strSQL & ", RehabNeed = 1"
					Else
					strSQL = strSQL & ", RehabNeed = 0"
					End If
					If Request.Form("chkMedicalAcuity")=1 Then
						strSQL = strSQL & ", MedicalAcuity = 1"
					Else
					strSQL = strSQL & ", MedicalAcuity = 0"
					End If
					If Request.Form("chkIntensiveRNNeed")=1 Then
						strSQL = strSQL & ", IntensiveRNNeed = 1"
					Else
					strSQL = strSQL & ",IntensiveRNNeed= 0"
					End If
					strSQL = strSQL & ", DCIssues = '"& Cstr(newstr(Request.Form("txtDCIssues")))&"'"
					
					If Request.Form("chkNoDCBarriers")=1 Then
						strSQL = strSQL & ", NoDCBarriers = 1"
					Else
					strSQL = strSQL & ", NoDCBarriers = 0"
					End If
					If Request.Form("chkDCWhenGoalMet")=1 Then
						strSQL = strSQL & ", DCWhenGoalMet = 1"
					Else
					strSQL = strSQL & ", DCWhenGoalMet = 0"
					End If
					If Request.Form("chkNotDC")=1 Then
						strSQL = strSQL & ", NotDC = 1"
					Else
					strSQL = strSQL & ", NotDC = 0"
					End If
					strSQL = strSQL & ", DCPlanIssues = '"& Cstr(newstr(Request.Form("txtDCPlanIssues")))&"'"
					
					
					'Set the Where clause
					strSQL = strSQL & " Where RoundID ='" & Request.Form("txtRoundID")&"' "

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
End IF			


	
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From RoundVisits Where RoundID='"&Request.QueryString("RID")&"' " , oConn, 1, 3
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From InPatients Where inPatientID="&objRS("InPatientID")&" " , oConn, 1, 3%>

				<%

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected recipient from scroll bar
' *******************************************************************************************************

%>

				<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS1("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS1("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS1("Reason")%></font></p></td>

					</tr>
					<tr><td><p>Round Date: <font color="Red"><%=objRS("RoundDate")%></font></p></td>
							<td></td>
							<td ></td>

					</tr>
					</table>
					<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="Plan.asp?ID=<%=Request.QueryString("ID")%>&RID=<%=objRS("RoundID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="20%"><p><font face="Arial Black">Members</font></p></td>
							<td ><input type=checkbox name=chkMemberARNP value=1 <% If objRS("MemberARNP") Then Response.Write "CHECKED"%>>ARNP</td>
							<td ><input type=checkbox name=chkMemberRN value=1 <% If objRS("MemberRN") Then Response.Write "CHECKED"%>>Charge RN</td>
						</tr>
						<tr><td ><p><font face="Arial Black">present</font></p></td>
							<td ><input type=checkbox name=chkMemberTxCoord value=1	<% If objRS("MemberTxCoord") Then Response.Write "CHECKED"%>>Tx Coordinator</td>
							<td ><input type=checkbox name=chkMemberPT value=1	<% If objRS("MemberPT") Then Response.Write "CHECKED"%>>Physical Therapist</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberDietician value=1 <% If objRS("MemberDietician") Then Response.Write "CHECKED"%>	>Dietician</td>
							<td ><input type=checkbox name=chkMemberST value=1 <% If objRS("MemberST") Then Response.Write "CHECKED"%>>Speech Therapist</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberSW value=1 <% If objRS("MemberSW") Then Response.Write "CHECKED"%>>Social Worker</td>
							<td ><input type=checkbox name=chkMemberPA value=1 <% If objRS("MemberPA") Then Response.Write "CHECKED"%>>Physician Assistant</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberOT value=1 <% If objRS("MemberOT") Then Response.Write "CHECKED"%>>Occupational Therapist</td>
							<td ><input type=checkbox name=chkMemberPharmacist value=1 <% If objRS("MemberPharmacist") Then Response.Write "CHECKED"%>>Pharmacist</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberSurgeon value=1 <% If objRS("MemberSurgeon") Then Response.Write "CHECKED"%>>Surgeon</td>
							<td ><input type=checkbox name=chkMemberFellow value=1 <% If objRS("MemberFellow") Then Response.Write "CHECKED"%>>Fellow</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberHep value=1 <% If objRS("MemberHep") Then Response.Write "CHECKED"%>>Hepatologist</td>
							<td ><input type=checkbox name=chkMemberResident value=1 <% If objRS("MemberResident") Then Response.Write "CHECKED"%>>Resident</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMemberStudent value=1 <% If objRS("MemberStudent") Then Response.Write "CHECKED"%>>Student</td>
							<td ><input type=checkbox name=chkMemberNeph value=1 <% If objRS("MemberNeph") Then Response.Write "CHECKED"%>>Nephrologist</td>
						</tr>
						<tr><td ></td>
							<td colspan="2">Other	<input type=text name=txtMemberOther value="<%=objRS("MemberOther")%>"  maxlength=50  size=60></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Medical Issues</font></p></td>
							<td ><input type=checkbox name=chkORCANotes value=1	<% If objRS("ORCANotes") Then Response.Write "CHECKED"%>>See ORCA notes</td>
							<td ></td>
						</tr>
						<tr><td ></td>
							<td >Indications for IP Stay:</td>
							<td ><input type=text name=txtIndication value="<%=objRS("Indication")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td >Volume Management:</td>
							<td ><input type=text name=txtVolumeMngt value="<%=objRS("VolumeMngt")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td >Physical Rehab:</td>
							<td ><input type=text name=txtRehab value="<%=objRS("Rehab")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td >Neurological/Mental Status:</td>
							<td ><input type=text name=txtNeuroStatus value="<%=objRS("NeuroStatus")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td >Wound Care:</td>
							<td ><input type=text name=txtWoundCare value="<%=objRS("WoundCare")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td >Pain Management:</td>
							<td ><input type=text name=txtPainManagmt value="<%=objRS("PainManagmt")%>"  maxlength=100  size=50></td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtMedIssues><%=objRS("MedIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						
						<tr><td ><p><font face="Arial Black">Safety</font></p></td>
							<td ><input type=checkbox name=chkNoSafetyIssue value=1	<%If objRS("NoSafetyIssue") Then Response.Write "CHECKED"%>>No issues</td>
							<td ><input type=checkbox name=chkNeuroSafety value=1	<%If objRS("NeuroSafety") Then Response.Write "CHECKED"%>>Neurological issues</td>
						</tr>
						
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtSafety><%=objRS("Safety")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">PT/OT Recs</font></p></td>
							<td colspan="2"><input type=checkbox name=chkPTProgressing value=1 <%If objRS("PTProgressing") Then Response.Write "CHECKED"%>>Progressing toward d/c</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkPTBalanceIssue value=1	<%If objRS("PTBalanceIssue") Then Response.Write "CHECKED"%>>Balance and strength/endurance issues</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkPTNavigateHome value=1	<%If objRS("PTNavigateHome") Then Response.Write "CHECKED"%>>Able to navigate home environement</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtPTOTIssues><%=objRS("PTOTIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">PT/OT needs</font></p></td>
							<td ><input type=checkbox name=chkHomePT value=1	<%If objRS("HomePT") Then Response.Write "CHECKED"%>>Home PT</td>
							<td ><input type=checkbox name=chkHomeOT value=1	<%If objRS("HomeOT") Then Response.Write "CHECKED"%>>Home OT</td>
						</tr>
						<tr><td ><p><font face="Arial Black">for d/c</font></p></td>
							<td ><input type=checkbox name=chkPTOTEquipmt value=1	<%If objRS("PTOTEquipmt") Then Response.Write "CHECKED"%>>Outpatient equipment</td>
							<td ><input type=checkbox name=chkSafetyEquipmt value=1	<%If objRS("SafetyEquipmt") Then Response.Write "CHECKED"%>>Safety equipment</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtPTOTNeeds><%=objRS("PTOTNeeds")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Nutrition goals</font></p></td>
							<td colspan="2"><input type=checkbox name=chkNutritionGoalMet value=1	<%If objRS("NutritionGoalMet") Then Response.Write "CHECKED"%>>Meets nutrition goals and instruction needs</td>
							
						</tr>
						<tr><td ></td>
						    <td colspan="2"><input type=checkbox name=chkNutritionParent value=1	<%If objRS("NutritionParent") Then Response.Write "CHECKED"%>>Needs paranteral nutrition</td>
							
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkOralSupplement value=1	<%If objRS("OralSupplement") Then Response.Write "CHECKED"%>>Needs oral supplementation</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkTubeFeed value=1	<%If objRS("TubeFeed") Then Response.Write "CHECKED"%>>Needs supplementation with tube feeds</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkDMInstruction value=1	<%If objRS("DMInstruction") Then Response.Write "CHECKED"%>>Needs diabetic instruction</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtNutritionIssues><%=objRS("NutritionIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Diabetic care</font></p></td>
							<td ><input type=checkbox name=chkNoDMIssue value=1	<%If objRS("NoDMIssue") Then Response.Write "CHECKED"%>>No diabetic issues</td>
							<td ><input type=checkbox name=chkGlucometerNeed value=1	<%If objRS("GlucometerNeed") Then Response.Write "CHECKED"%>>Glucometer teaching/supplies</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkInsulinPlan value=1	<%If objRS("InsulinPlan") Then Response.Write "CHECKED"%>>Insulin plan in place</td>
							<td ><input type=checkbox name=chkInsulinSupplies value=1	<%If objRS("InsulinSupplies") Then Response.Write "CHECKED"%>>Insulin pens and supplies</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkDMFollowup value=1	<%If objRS("DMFollowup") Then Response.Write "CHECKED"%>>Outpatient follow up plan</td>
							
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtDMIssues><%=objRS("DMIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Patient Education</font></p></td>
							<td ><input type=checkbox name=chkMedsTeaching value=1	<%If objRS("MedsTeaching") Then Response.Write "CHECKED"%>>Understands medications</td>
							<td ><input type=checkbox name=chkWoundCareTeaching value=1	<%If objRS("WoundCareTeaching") Then Response.Write "CHECKED"%>>Wound care teaching</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkDMTeaching value=1	<%If objRS("DMTeaching") Then Response.Write "CHECKED"%>>Diabetic teaching</td>
							<td ><input type=checkbox name=chkDrainTeaching value=1	<%If objRS("DrainTeaching") Then Response.Write "CHECKED"%>>Drain instruction</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkFoleyBagTeaching value=1	<%If objRS("FoleyBagTeaching") Then Response.Write "CHECKED"%>>Foley bag instruction</td>
							<td ><input type=checkbox name=chkOutPtTeaching value=1	<%If objRS("OutPtTeaching") Then Response.Write "CHECKED"%>>Outpatient follow up</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtTeachingIssues><%=objRS("TeachingIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Pharmacy</font></p></td>
							<td colspan="2"><input type=checkbox name=chkPharmaTeachingDone value=1	<%If objRS("PharmaTeachingDone") Then Response.Write "CHECKED"%>>Has received appropriate teaching</td>
				    	</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkPharmaTeachingNeed value=1	<%If objRS("PharmaTeachingNeed") Then Response.Write "CHECKED"%>>Needs teaching of medications before d/c</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkNoMedsFinPb value=1	<%If objRS("NoMedsFinPb") Then Response.Write "CHECKED"%>>No financial concerns for medications</td>
							
						</tr>
						
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtPharmaIssues><%=objRS("PharmaIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Social Work</font></p></td>
							<td ><input type=checkbox name=chkNoSWBarriers value=1	<%If objRS("NoSWBarriers") Then Response.Write "CHECKED"%>>No barriers to d/c</td>
							<td ><input type=checkbox name=chkHousingNeed value=1	<%If objRS("HousingNeed") Then Response.Write "CHECKED"%>>Needs housing</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkFinIssues value=1	<%If objRS("FinIssues") Then Response.Write "CHECKED"%>>Financial concerns</td>
							<td ><input type=checkbox name=chkTransportIssues value=1	<%If objRS("TransportIssues") Then Response.Write "CHECKED"%>>Transportation issues</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkNoHomePlan value=1	<%If objRS("NoHomePlan") Then Response.Write "CHECKED"%>>Home care plan not in place</td>
							<td ><input type=checkbox name=chkHomeTherapyNeed value=1	<%If objRS("HomeTherapyNeed") Then Response.Write "CHECKED"%>>Home therapy needs</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtSWIssues><%=objRS("SWIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Progress</font></p></td>
							<td ><input type=checkbox name=chkProgressingtoDC value=1	<%If objRS("ProgressingtoDC") Then Response.Write "CHECKED"%>>Progressing to d/c</td>
							<td ></td>
						</tr>
						<tr><td ></td>
							<td colspan="2">Goal/estimated date of d/c <input type=text name=txtDCGoal value="<%=objRS("DCGoal")%>"  maxlength=50  size=30></td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtProgressIssues><%=objRS("ProgressIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Barriers to d/c</font></p></td>
							<td ><input type=checkbox name=chkSkilledRNNeed value=1	<%If objRS("SkilledRNNeed") Then Response.Write "CHECKED"%>>Requires skilled nursing</td>
							<td ><input type=checkbox name=chkRehabNeed value=1	<%If objRS("RehabNeed") Then Response.Write "CHECKED"%>>Requires aggressive rehab</td>
						</tr>
						<tr><td ></td>
							<td ><input type=checkbox name=chkMedicalAcuity value=1	<%If objRS("MedicalAcuity") Then Response.Write "CHECKED"%>>Medical acuity</td>
							<td ><input type=checkbox name=chkIntensiveRNNeed value=1	<%If objRS("IntensiveRNNeed") Then Response.Write "CHECKED"%>>Intensive nursing care</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtDCIssues><%=objRS("DCIssues")%></textarea></td>
						</tr>
						<tr><td colspan="3"><hr /></td></tr>
						<tr><td ><p><font face="Arial Black">Discharge Plan</font></p></td>
							<td colspan="2"><input type=checkbox name=chkNoDCBarriers value=1	<%If objRS("NoDCBarriers") Then Response.Write "CHECKED"%>>Patient without barriers to discharge</td>
				    	</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkDCWhenGoalMet value=1	<%If objRS("DCWhenGoalMet") Then Response.Write "CHECKED"%>>Discharge when goals met/barriers solved</td>
						</tr>
						<tr><td ></td>
							<td colspan="2"><input type=checkbox name=chkNotDC value=1	<%If objRS("NotDC") Then Response.Write "CHECKED"%>>No discharge - will discuss at next meeting</td>
							
						</tr>
						
						<tr><td ></td>
							<td colspan="2"><textarea rows=3 cols=55 name=txtDCPlanIssues><%=objRS("DCPlanIssues")%></textarea></td>
						</tr>
						</table>

				
				
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
						<td>
						
						<%if Len(objRS("AuthenticatedDate"))>0 then%>
			                Authenticated by <%=objRS("AuthenticatedBy")%> on <%=objRS("AuthenticatedDate")%>
			                  <a  href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a></form>
			            <%else %>
			                    <%If FullAccess then%>
        			            
					            <input type=hidden name="txtRoundID" value="<%=objRS("RoundID")%>" >
        					    
					             <input type=submit name=btnSubmit value="Save" > </form>
					              <br /><br />
                        
			                        <form action="RoundNote.asp?ID=<%=Request.QueryString("ID")%>&RID=<%=objRS("RoundID")%>" method=post name=frmDisplay>
			                      
					                <input type=hidden name="txtRoundID" value="<%=objRS("RoundID")%>" >
					                   <input type=submit name=btnSubmit value="Authenticate and Send Note" > 
			                     
			                        </form> 
			                    <%end If%>
			           
			            <%End If%>
			            </td></tr>
			            
					</table>
                        
                      
					<br>

			<%



		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		objRS1.Close
		Set objRS1 = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

