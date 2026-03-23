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
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
			<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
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
						<table border=0 cellpadding="0" cellspacing="0" width="100%">

			</table>
					<hr>

			<%
' *******************************************************************************************************
' * Step1: Display the list of TERS of a selected Patient from scroll bar
' *******************************************************************************************************
	If Len(Request.QueryString("Message")) = 0 Then
			If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into TERS (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtTERSDate"))>0 Then
					strInsert = strInsert & ", TERSDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtTERSDate")) & "' "
					End If

					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(Request.Form("cboEmployeeID")) & "' "
					End If

					If Len(Request.Form("txtPriorPsych1"))>0 Then
					strInsert = strInsert & ", PriorPsych1"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych1")) & "' "
					End If

					If Len(Request.Form("txtPriorPsych2"))>0 Then
					strInsert = strInsert & ", PriorPsych2"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych2"))& "' "
					End If

					If Len(Request.Form("txtSubsUse"))>0 Then
					strInsert = strInsert & ", SubsUse"
					strValues = strValues &", '"& Cstr(Request.Form("txtSubsUse")) & "' "
					End If

					If Len(Request.Form("txtCompliance"))>0 Then
					strInsert = strInsert & ", Compliance"
					strValues = strValues &", '"& Cstr(Request.Form("txtCompliance")) & "' "
					End If

					If Len(Request.Form("txtHealthBehav"))>0 Then
					strInsert = strInsert & ", HealthBehav"
					strValues = strValues &", '"& Cstr(Request.Form("txtHealthBehav")) & "' "
					End If

					If Len(Request.Form("txtFamQuality"))>0 Then
					strInsert = strInsert & ", FamQuality"
					strValues = strValues &", '"& Cstr(Request.Form("txtFamQuality")) & "' "
					End If

					If Len(Request.Form("txtHxCoping"))>0 Then
					strInsert = strInsert & ", HxCoping"
					strValues = strValues &", '"& Cstr(Request.Form("txtHxCoping")) & "' "
					End If

					If Len(Request.Form("txtCopingDisease"))>0 Then
					strInsert = strInsert & ", CopingDisease"
					strValues = strValues &", '"& Cstr(Request.Form("txtCopingDisease")) & "' "
					End If

					If Len(Request.Form("txtAffectQuality"))>0 Then
					strInsert = strInsert & ", AffectQuality"
					strValues = strValues &", '"& Cstr(Request.Form("txtAffectQuality")) & "' "
					End If

					If Len(Request.Form("txtMentalStatus"))>0 Then
					strInsert = strInsert & ", MentalStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtMentalStatus")) & "' "
					End If

					strInsert = strInsert & ", Score"
					strValues = strValues &", '"& Cstr(Request.Form("txtPriorPsych1")*4+Request.Form("txtPriorPsych2")*4+Request.Form("txtSubsUse")*3+Request.Form("txtCompliance")*3+Request.Form("txtHealthBehav")*2.5+Request.Form("txtFamQuality")*2.5+Request.Form("txtHxCoping")*2.5+Request.Form("txtCopingDisease")*2.5+Request.Form("txtAffectQuality")*1.5+Request.Form("txtMentalStatus")*1) & "' "

					strInsert = strInsert & ", ShortScore"
					strValues = strValues &", '"& Cstr(Request.Form("txtSubsUse")*3+Request.Form("txtCompliance")*3+Request.Form("txtHealthBehav")*2.5+Request.Form("txtFamQuality")*2.5+Request.Form("txtHxCoping")*2.5+Request.Form("txtCopingDisease")*2.5+Request.Form("txtAffectQuality")*1.5+Request.Form("txtMentalStatus")*1) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				End If

					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qTERS"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute	%>
					<font face="Arial Black">Transplant Evaluation Rating Scale TERS</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Prior psych hx Axis I</td>
						<td  bgcolor="#dbdbdb" align="center">Prior psych hx Axis II</td>
						<td  bgcolor="#dbdbdb" align="center">Subs Use/Abuse</td>
						<td  bgcolor="#dbdbdb" align="center">Compliance</td>
						<td  bgcolor="#dbdbdb" align="center">Health Behaviors</td>
						<td  bgcolor="#dbdbdb" align="center">Quality Fam/social support</td>
						<td  bgcolor="#dbdbdb" align="center">Prior hx of coping</td>
						<td  bgcolor="#dbdbdb" align="center">Coping w/disease/treatment</td>
						<td  bgcolor="#dbdbdb" align="center">Quality of affect</td>
						<td  bgcolor="#dbdbdb" align="center">Mental Status</td>
						<td  bgcolor="#dbdbdb" align="center">Short Score</td>
						<td  bgcolor="#dbdbdb" align="center">Score</td>
						</tr>

			<%'Verify user access rights
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("HeartFullAccess")
					UserRS.Close
					Set UserRS=Nothing

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM HeartEmployees WHERE Inactive=0 and EmployeeLogin = '" &Session("user_id")& "'")

					If FullAccess and not UserRS1.EOF then

					UserRS1.Close
					Set UserRS1=Nothing%>


					<form action=socialWork.asp?ID=<%=Request.QueryString("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Add>
					<tr>
						<td width="13%" ><input type=text name=txtTERSDate size=8 value="<%=Date%>" onBlur="validate_date(this,'Date')" maxlength=10></td>
						<%Set objRS2 =  Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * from HeartEmployees where Inactive=0 and EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

							%>
							<td width="15%" >
							<input type=hidden name=cboEmployeeID value="<%=objRS2("EmployeeID")%>" >
							<%=objRS2("EmployLName")&", "& objRS2("EmployFName")%>
							<%

							'Close and dereference database objects
							objRS2.Close
							Set objRS2 = Nothing

							%>
							</select></td>
						<td ><Select name="txtPriorPsych1" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtPriorPsych2" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtSubsUse" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtCompliance" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtHealthBehav" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtFamQuality" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtHxCoping" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtCopingDisease" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtAffectQuality" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtMentalStatus" >
										<Option value="0">
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>

						<td colspan="2"width="9%" ><input type=submit name=btnSubmit value="Save">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							</form></td>
					</tr>
				<%End If%>
						<%Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("TERSDate")%></td>

							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%if objRS1("PriorPsych1")=1 then response.write "Level 1"%>
									<%if objRS1("PriorPsych1")=2 then response.write "Level 2"%>
									<%if objRS1("PriorPsych1")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("PriorPsych2")=1 then response.write "Level 1"%>
									<%if objRS1("PriorPsych2")=2 then response.write "Level 2"%>
									<%if objRS1("PriorPsych2")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("SubsUse")=1 then response.write "Level 1"%>
									<%if objRS1("SubsUse")=2 then response.write "Level 2"%>
									<%if objRS1("SubsUse")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("Compliance")=1 then response.write "Level 1"%>
									<%if objRS1("Compliance")=2 then response.write "Level 2"%>
									<%if objRS1("Compliance")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("HealthBehav")=1 then response.write "Level 1"%>
									<%if objRS1("HealthBehav")=2 then response.write "Level 2"%>
									<%if objRS1("HealthBehav")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("FamQuality")=1 then response.write "Level 1"%>
									<%if objRS1("FamQuality")=2 then response.write "Level 2"%>
									<%if objRS1("FamQuality")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("HxCoping")=1 then response.write "Level 1"%>
									<%if objRS1("HxCoping")=2 then response.write "Level 2"%>
									<%if objRS1("HxCoping")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("CopingDisease")=1 then response.write "Level 1"%>
									<%if objRS1("CopingDisease")=2 then response.write "Level 2"%>
									<%if objRS1("CopingDisease")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("AffectQuality")=1 then response.write "Level 1"%>
									<%if objRS1("AffectQuality")=2 then response.write "Level 2"%>
									<%if objRS1("AffectQuality")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%if objRS1("MentalStatus")=1 then response.write "Level 1"%>
									<%if objRS1("MentalStatus")=2 then response.write "Level 2"%>
									<%if objRS1("MentalStatus")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center"><%=objRS1("ShortSCore")%>&nbsp;</td>
							<td align="center"><%=objRS1("SCore")%>&nbsp;</td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						Set objParm1 = Nothing
						Set objCmd1 = Nothing	%>


					</table>

			<form target="report" action="../reports/TERSForm.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
			<input type=submit name=btnSubmit value="Printable TERS Detail Form"></form>

			<%End If


					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

