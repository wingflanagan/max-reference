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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim classId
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
					objCmd2.CommandText = "qHeartPagePatientInfoReferral"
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
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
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

					FullAccess= UserRS("HeartFullAccess")
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxHeartClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", LifeSupport = '"& Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", OtherMechanism = '"& Cstr(newstr(Request.Form("txtOtherMechanism"))) & "'"
					strSQL = strSQL & ", O2Use = '"& Cstr(newstr(Request.Form("txtO2Use"))) & "'"
					strSQL = strSQL & ", O2UseDate = '"& Cstr(newstr(Request.Form("txtO2UseDate"))) & "'"
					If Request.Form("txtIABP") = 1 Then
					strSQL = strSQL & ", IABP = 1 "
					Else
					strSQL = strSQL & ", IABP = 0 "
					End If
					If Request.Form("txtCentrimag") = 1 Then
					strSQL = strSQL & ", Centrimag = 1 "
					Else
					strSQL = strSQL & ", Centrimag = 0 "
					End If
					If Request.Form("txtVAD") = 1 Then
					strSQL = strSQL & ", VAD = 1 "
					Else
					strSQL = strSQL & ", VAD = 0 "
					End If
					If Request.Form("txtTAH") = 1 Then
					strSQL = strSQL & ", TAH = 1 "
					Else
					strSQL = strSQL & ", TAH = 0 "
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

					Set objRS1 = oConn.Execute("Select * from HeartNYHAQ where ReferralID = " & Request.QueryString("Referral"))
					Do While not objRS1.EOF
					  classId = objRS1("ClassID")
					  If Len(Trim(Request.Form("txtEvalDate"&classId))) = 0 Then
						oConn.Execute("DELETE FROM HeartNYHAQ WHERE ClassID = " & classId)
					  ElseIf CDate(Request.Form("txtEvalDate"&classId)) <> CDate(objRS1("EvalDate")) Or _
					     Request.Form("txtNYHAQClass"&classId) <> objRS1("NYHAQClass") Or _
					     Request.Form("txtADLAssistance"&classId) <> objRS1("ADLAssistance") Or _
					     Request.Form("txtVentilation"&classId) <> objRS1("Ventilation") Or _
					     Request.Form("txtO2Used"&classId) <> objRS1("O2Used") Or _
					     Request.Form("txtDistance"&classId) <> objRS1("Distance") Or _
					     Request.Form("txtStartSaturation"&classId) <> objRS1("StartSaturation") Or _
					     Request.Form("txtEndSaturation"&classId) <> objRS1("EndSaturation") Or _
					     Request.Form("txtMaxO2"&classId) <> objRS1("MaxO2") Or _
					     Request.Form("txtLiterFlow"&classId) <> objRS1("LiterFlow") Then

						strSQL = "UPDATE HeartNYHAQ SET"
						strSQL = strSQL & " EvalDate = '" & Request.Form("txtEvalDate"&classId) & "'"
						strSQL = strSQL & ",NYHAQClass = '"& Cstr(Request.Form("txtNYHAQClass"&classId))&"'"
						strSQL = strSQL & ",ADLAssistance = '"& Cstr(Request.Form("txtADLAssistance"&classId))&"'"
						strSQL = strSQL & ",Ventilation = '"& Cstr(Request.Form("txtVentilation"&classId))&"'"
						strSQL = strSQL & ",O2Used = '"& Cstr(Request.Form("txtO2Used"&classId))&"'"
						strSQL = strSQL & ",Distance = '"& Cstr(Request.Form("txtDistance"&classId))&"'"
						strSQL = strSQL & ",StartSaturation = '"& Cstr(Request.Form("txtStartSaturation"&classId))&"'"
						strSQL = strSQL & ",EndSaturation = '"& Cstr(Request.Form("txtEndSaturation"&classId))&"'"
						strSQL = strSQL & ",MaxO2 = '"& Cstr(Request.Form("txtMaxO2"&classId))&"'"
						strSQL = strSQL & ",LiterFlow = '"& Cstr(Request.Form("txtLiterFlow"&classId))&"'"
						strSQL = strSQL & ",UpdBy = '" & Session("user_id") & "'"
						strSQL = strSQL & ",UpdDate = '" & Now() & "'"
						strSQL = strSQL & " WHERE ClassID = " & classId
						oConn.Execute(strSQL)
					  End If
					  objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing

					If Len(Request.Form("txtNewEvalDate"))>0 Then
						strInsert = "Insert into HeartNYHAQ (ReferralID, EvalDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewEvalDate"))&"' "

						strInsert = strInsert & ", NYHAQClass"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewNYHAQClass"))&"' "

						strInsert = strInsert & ", ADLAssistance"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewADLAssistance"))&"' "

						strInsert = strInsert & ", Ventilation"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewVentilation")))&"' "


						strInsert = strInsert & ", O2Used"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewO2Used")))&"' "

						strInsert = strInsert & ", Distance"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDistance")))&"' "


						strInsert = strInsert & ", StartSaturation"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewStartSaturation")))&"' "

						strInsert = strInsert & ", EndSaturation"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewEndSaturation")))&"' "

						strInsert = strInsert & ", MaxO2"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewMaxO2")))&"' "

						strInsert = strInsert & ", LiterFlow"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewLiterFlow")))&"' "

						strInsert = strInsert & ", UpdBy"
						strValues = strValues &", '" & Session("user_id") & "' "

						strInsert = strInsert & ", UpdDate"
						strValues = strValues &", '" & Now() & "'"

						oConn.Execute(strInsert &") "& strValues &")")
					End If

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungPFTs where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LungPFTs SET "

						'Add the value to the SQL string
						strSQL = strSQL & " TestDate = '"& Cstr(Request.Form("txtTestDate"&objRS1("TestID")))&"'"

						strSQL = strSQL & ", FVCPre = '"& Cstr(Request.Form("txtFVCPre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FVCPrePercent = '"& Cstr(Request.Form("txtFVCPrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1Pre = '"& Cstr(Request.Form("txtFEV1Pre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1PrePercent = '"& Cstr(Request.Form("txtFEV1PrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPre = '"& Cstr(Request.Form("txtFEV1FVCPre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPrePercent = '"& Cstr(Request.Form("txtFEV1FVCPrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", VC = '"& Cstr(Request.Form("txtVC"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", VCPercent = '"& Cstr(Request.Form("txtVCPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", TLC = '"& Cstr(Request.Form("txtTLC"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", TLCPercent = '"& Cstr(Request.Form("txtTLCPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", RV = '"& Cstr(Request.Form("txtRV"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", RVPercent = '"& Cstr(Request.Form("txtRVPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", DLCO = '"& Cstr(Request.Form("txtDLCO"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", DLCOPercent = '"& Cstr(Request.Form("txtDLCOPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", DLCOVA = '"& Cstr(Request.Form("txtDLCOVA"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", DLCOVAPercent = '"& Cstr(Request.Form("txtDLCOVAPercent"&objRS1("TestID")))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (TestID =" & objRS1("TestID")&") "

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
					objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing


					If Len(Request.Form("txtNewTestDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into LungPFTs (PatientID, TestDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewTestDate"))&"' "

						strInsert = strInsert & ", FVCPre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFVCPre"))&"' "

						strInsert = strInsert & ", FVCPrePercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFVCPrePercent"))&"' "

						strInsert = strInsert & ", FEV1Pre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1Pre"))&"' "

						strInsert = strInsert & ", FEV1PrePercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1PrePercent"))&"' "

						strInsert = strInsert & ", FEV1FVCPre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPre"))&"' "

						strInsert = strInsert & ", FEV1FVCPrePercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPrePercent"))&"' "

						strInsert = strInsert & ", VC"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewVC"))&"' "

						strInsert = strInsert & ", VCPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewVCPercent"))&"' "

						strInsert = strInsert & ", TLC"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTLC"))&"' "

						strInsert = strInsert & ", TLCPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTLCPercent"))&"' "

						strInsert = strInsert & ", RV"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRV"))&"' "

						strInsert = strInsert & ", RVPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRVPercent"))&"' "


						strInsert = strInsert & ", DLCO"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDLCO"))&"' "

						strInsert = strInsert & ", DLCOPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDLCOPercent"))&"' "

						strInsert = strInsert & ", DLCOVA"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDLCOVA"))&"' "

						strInsert = strInsert & ", DLCOVAPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDLCOVAPercent"))&"' "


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


				End If


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qHeartPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="PFTs.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referral Date: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>	<td ><font face="Arial Black">Functional Status</font></td>
								<td ></td>
					</tr>
					<tr ></tr>

						<tr>	<td width="25%" bgcolor="#dbdbdb">Medical Condition</td>
								<td  width="75%"><Select name=txtMedCondition >
											<Option <% If objRS("MedCondition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCondition")="Not Hospitalized" Then Response.Write "Selected"%>>Not Hospitalized
											<Option <% If objRS("MedCondition")="In Intensive Care Unit" Then Response.Write "Selected"%>>In Intensive Care Unit
											<Option <% If objRS("MedCondition")="Hospitalized Not in ICU" Then Response.Write "Selected"%>>Hospitalized Not in ICU
											</Select></td>
						</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb" width="65%">Functional Status <font size="-2" bgcolor="#dbdbdb"><i>(How does the patient perform activities of daily living?)</i></font>
						</td>
						<td width="35%"></td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr ></tr>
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
					<tr><td bgcolor="#dbdbdb" width="25%">Physical Capacity</td>
						<td width="75%"><Select name=txtPhyCapacity >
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
						<td ><input type=radio name=txtLifeSupport value="Yes" <% If objRS("LifeSupport")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLifeSupport value="No" <% If objRS("LifeSupport")="No" Then Response.Write "CHECKED"%>> No
						</td>
					</tr>
					</table>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>	<td width="7%"></td>
						<td>
									<input type=checkbox name="txtIABP" value=1 <%if objRS("IABP") then Response.Write "CHECKED"%>>IABP
									<input type=checkbox name="txtCentrimag" value=1 <%if objRS("Centrimag") then Response.Write "CHECKED"%>>Centrimag
									<input type=checkbox name="txtVAD" value=1 <%if objRS("VAD") then Response.Write "CHECKED"%>>VAD
									<input type=checkbox name="txtTAH" value=1 <%if objRS("TAH") then Response.Write "CHECKED"%>>TAH
									</td>
					</tr>
					<tr>
							<td></td>
							<td >Other Mechanism Specify:
							<input type=text name=txtOtherMechanism maxlength=50 size=60 value="<%=objRS("OtherMechanism")%>"></td>
					</tr>
					</table>
					<!--table>
					<tr>
							<td width="25%" bgcolor="#dbdbdb">Patient's use of O2: </td>
							<td width="75%"><Select name=txtO2Use ID="Select1">
											<Option <% If objRS("O2Use")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("O2Use")="Continuously" Then Response.Write "Selected"%>>Continuously
											<Option <% If objRS("O2Use")="At night" Then Response.Write "Selected"%>>At night
											<Option <% If objRS("O2Use")="With activity" Then Response.Write "Selected"%>>With activity
											</Select>
											<input type=text name=txtO2UseDate maxlength=50 size=50 value="<%=objRS("O2UseDate")%>" ID="Text1"></td>
					</tr>
					</table-->

				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from HeartNYHAQ Where ReferralID ="&Request.QueryString ("Referral")&" order by EvalDate desc", oConn,1,3
				%>
					Oxygen & Ventilation Support
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><td bgcolor="#dbdbdb"  align="center">Eval Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center">NYHAQ Class</td>
								<td bgcolor="#dbdbdb" align="center">ADL Assistance</td>
								<td bgcolor="#dbdbdb" align="center">Assisted Ventilation</td>
								<td bgcolor="#dbdbdb" align="center">O2 used at rest</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/Distance</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/Start Saturation</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/End Saturation</td>
								<td bgcolor="#dbdbdb" align="center">Max O2 needed during Walk</td>
								<td bgcolor="#dbdbdb" align="center">Liter FLow</td>
							</tr>
							<tr><td align="center"><input type=text name=txtNewEvalDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><Select name=txtNewNYHAQClass>
											<Option>
											<Option>I
											<Option>II
											<Option>III
											<Option>IV
											</Select></td>
									<td align="center"><Select name=txtNewADLAssistance>
											<Option>
											<Option>No assistance
											<Option>Some assistance
											<Option>Complete assistance
											</Select></td>
									<td align="center"><Select name=txtNewVentilation>
											<Option>
											<Option>BiPAP
											<Option>CPAP
											<Option>Continuous mechanical
											<Option>Intermittent mechanical
											<Option value="No assisted ventilation needed">Not needed
											</Select></td>
								<td><input type=text name=txtNewO2Used maxlength=50 size=8 >L/min</td>
								<td><input type=text name=txtNewDistance maxlength=50 size=8 >feet</td>
								<td><input type=text name=txtNewStartSaturation maxlength=50 size=10 ></td>
								<td><input type=text name=txtNewEndSaturation maxlength=50 size=10 ></td>
								<td><input type=text name=txtNewMaxO2 maxlength=50 size=8 >L/min</td>
								<td><input type=text name=txtNewLiterFlow maxlength=50 size=4 >L</td>
							</tr>

					<%Do While not objRS1.EOF%>
					<tr><td align="center"><input type=text name="txtEvalDate<%=objRS1("ClassID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("EvalDate")%>"></td>
								<td align="center"><Select name="txtNYHAQClass<%=objRS1("ClassID")%>">
											<Option <% If objRS1("NYHAQClass")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("NYHAQClass")="I" Then Response.Write "Selected"%>>I
											<Option <% If objRS1("NYHAQClass")="II" Then Response.Write "Selected"%>>II
											<Option <% If objRS1("NYHAQClass")="III" Then Response.Write "Selected"%>>III
											<Option <% If objRS1("NYHAQClass")="IV" Then Response.Write "Selected"%>>IV
											</Select></td>
									<td align="center"><Select name="txtADLAssistance<%=objRS1("ClassID")%>" >
											<Option <% If objRS1("ADLAssistance")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("ADLAssistance")="No assistance" Then Response.Write "Selected"%>>No assistance
											<Option <% If objRS1("ADLAssistance")="Some assistance" Then Response.Write "Selected"%>>Some assistance
											<Option <% If objRS1("ADLAssistance")="Complete assistance" Then Response.Write "Selected"%>>Complete assistance
											</Select></td>
									<td align="center"><Select name="txtVentilation<%=objRS1("ClassID")%>">
											<Option <% If objRS1("Ventilation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Ventilation")="BiPAP" Then Response.Write "Selected"%>>BiPAP
											<Option <% If objRS1("Ventilation")="CPAP" Then Response.Write "Selected"%>>CPAP
											<Option <% If objRS1("Ventilation")="Continuous mechanical" Then Response.Write "Selected"%>>Continuous mechanical
											<Option <% If objRS1("Ventilation")="Intermittent mechanical" Then Response.Write "Selected"%>>Intermittent mechanical
											<Option value="No assisted ventilation needed" <% If objRS1("Ventilation")="No assisted ventilation needed" Then Response.Write "Selected"%>>Not needed
											</Select></td>
								<td><input type=text name="txtO2Used<%=objRS1("ClassID")%>" maxlength=50 size=8 value="<%=objRS1("O2Used")%>">L/min</td>
								<td><input type=text name="txtDistance<%=objRS1("ClassID")%>" maxlength=50 size=8 value="<%=objRS1("Distance")%>">feet</td>
								<td><input type=text name="txtStartSaturation<%=objRS1("ClassID")%>" maxlength=50 size=10 value="<%=objRS1("StartSaturation")%>"></td>
								<td><input type=text name="txtEndSaturation<%=objRS1("ClassID")%>" maxlength=50 size=10 value="<%=objRS1("EndSaturation")%>"></td>
								<td><input type=text name="txtMaxO2<%=objRS1("ClassID")%>" maxlength=50 size=8 value="<%=objRS1("MaxO2")%>">L/min</td>
								<td><input type=text name="txtLiterFlow<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("LiterFlow")%>" >L</td>
								<td align=center nowrap><%=objRS1("UpdBy")%><br><%=objRS1("UpdDate")%></td>
						</tr>

					<%objRS1.MoveNext
					Loop%>

					</table>
					<%objRS1.Close
					Set objRS1 = Nothing
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from LungPFTs Where PatientID ="&Request.QueryString ("ID")&" order by TestDate desc", oConn,1,3
					%>
					<font face="Arial Black">Pulmonary Function Tests</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><td bgcolor="#dbdbdb" align="center"><font size="-2">Test Date </font><font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">FVC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">FeV 1</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">FeV 1/FVC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">VC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">TLC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">RV</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">DLCO</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">DLCO/VA</td>

						</tr>
						<tr><td align="center"><input type=text style="font-size: 6.5pt"  name=txtNewTestDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1Pre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1PrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewVC maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewVCPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewTLC maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewTLCPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewRV maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewRVPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewDLCO maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewDLCOPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewDLCOVA maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewDLCOVAPercent maxlength=10 size=1 >%</td>
						</tr>
						<%Do While not objRS1.EOF%>
						<tr><td align="center"><input type=text style="font-size: 6.5pt" name="txtTestDate<%=objRS1("TestID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("TestDate")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FVCPre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FVCPrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1Pre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1Pre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1PrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1PrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1FVCPre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1FVCPrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtVC<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("VC")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtVCPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("VCPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtTLC<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("TLC")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtTLCPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("TLCPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtRV<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("RV")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtRVPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("RVPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtDLCO<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("DLCO")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtDLCOPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("DLCOPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtDLCOVA<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("DLCOVA")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtDLCOVAPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("DLCOVAPercent")%>">%</td>
						</tr>

					<%objRS1.MoveNext
					Loop%>

					</table>
					<%objRS1.Close
					Set objRS1 = Nothing%>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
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
' * Step2: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then%>
			<p>Not available </p>

		<%End If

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

