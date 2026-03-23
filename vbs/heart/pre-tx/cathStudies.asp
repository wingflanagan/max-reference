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
					Dim objParm4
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
' * Step1: Display the Studies data of a selected recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" Then

			If Request.Form("Action") = "Update" Then
					strSQL = "UPDATE PreTxHeartClinical SET "
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtLCathDate"))=0 Then
							strSQL = strSQL & ", LCathDate = Null"
					Else
							strSQL = strSQL & ", LCathDate = '"& Cstr(Request.Form("txtLCathDate"))&"'"
					End If
					strSQL = strSQL & ", LVEF = '" &Cstr(newstr(Request.Form("txtLVEF"))) & "'"
					strSQL = strSQL & ", LMain = '" &Cstr(newstr(Request.Form("txtLMain"))) & "'"
					strSQL = strSQL & ", LMainPercent = '" &Cstr(newstr(Request.Form("txtLMainPercent"))) & "'"
					strSQL = strSQL & ", CircPercent = '" &Cstr(newstr(Request.Form("txtCircPercent"))) & "'"
					strSQL = strSQL & ", Circ = '" &Cstr(newstr(Request.Form("txtCirc"))) & "'"
					strSQL = strSQL & ", LAD = '" &Cstr(newstr(Request.Form("txtLAD"))) & "'"
					strSQL = strSQL & ", LADPercent = '" &Cstr(newstr(Request.Form("txtLADPercent"))) & "'"
					strSQL = strSQL & ", RCA = '" &Cstr(newstr(Request.Form("txtRCA"))) & "'"
					strSQL = strSQL & ", RCAPercent = '" &Cstr(newstr(Request.Form("txtRCAPercent"))) & "'"
					strSQL = strSQL & ", OM1 = '" &Cstr(newstr(Request.Form("txtOM1"))) & "'"
					strSQL = strSQL & ", OM1Percent = '" &Cstr(newstr(Request.Form("txtOM1Percent"))) & "'"
					strSQL = strSQL & ", OM2 = '" &Cstr(newstr(Request.Form("txtOM2"))) & "'"
					strSQL = strSQL & ", OM2Percent = '" &Cstr(newstr(Request.Form("txtOM2Percent"))) & "'"
					strSQL = strSQL & ", D1 = '" &Cstr(newstr(Request.Form("txtD1"))) & "'"
					strSQL = strSQL & ", D1Percent = '" &Cstr(newstr(Request.Form("txtD1Percent"))) & "'"
					strSQL = strSQL & ", D2 = '" &Cstr(newstr(Request.Form("txtD2"))) & "'"
					strSQL = strSQL & ", D2Percent = '" &Cstr(newstr(Request.Form("txtD2Percent"))) & "'"
					strSQL = strSQL & ", LCathFinding = '" &Cstr(newstr(Request.Form("txtLCathFinding"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = 1

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from HeartRCath where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE HeartRCath SET "

						'Add the value to the SQL string
						strSQL = strSQL & " RCathDate = '"& Cstr(Request.Form("txtRCathDate"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PASys = '"& Cstr(newstr(Request.Form("txtPASys"&objRS1("RCathID"))))&"'"
						strSQL = strSQL & ", InotropVasodilYN = '"& Cstr(Request.Form("txtInotropVasodilYN"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", InotropVasodil = '"& Cstr(Request.Form("txtInotropVasodil"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PADia = '"& Cstr(Request.Form("txtPADia"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PAMean = '"& Cstr(Request.Form("txtPAMean"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PCWMean = '"& Cstr(Request.Form("txtPCWMean"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CO = '"& Cstr(Request.Form("txtCO"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CI = '"& Cstr(Request.Form("txtCI"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", CVP = '"& Cstr(Request.Form("txtCVP"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", MAP = '"& Cstr(Request.Form("txtMAP"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", RA = '"& Cstr(Request.Form("txtRA"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", PVR = '"& Cstr(Request.Form("txtPVR"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", SVR = '"& Cstr(Request.Form("txtSVR"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", RCathComment = '"& Cstr(Request.Form("txtRCathComment"&objRS1("RCathID")))&"'"
						strSQL = strSQL & ", TPG = '"& Cstr(Request.Form("txtTPG"&objRS1("RCathID")))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (RCathID =" & objRS1("RCathID")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = 1

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing
					objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing


					If Len(Request.Form("txtNewRCathDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into HeartRCath (ReferralID, RCathDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewRCathDate"))&"' "

						strInsert = strInsert & ", PASys"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewPASys")))&"' "
						strInsert = strInsert & ", InotropVasodilYN"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewInotropVasodilYN"))&"' "
						strInsert = strInsert & ", InotropVasodil"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewInotropVasodil"))&"' "
						strInsert = strInsert & ", PADia"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPADia"))&"' "
						strInsert = strInsert & ", PAMean"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPAMean"))&"' "
						strInsert = strInsert & ", PCWMean"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPCWMean"))&"' "
						strInsert = strInsert & ", CO"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCO"))&"' "
						strInsert = strInsert & ", CI"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCI"))&"' "
						strInsert = strInsert & ", CVP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCVP"))&"' "
						strInsert = strInsert & ", MAP"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewMAP"))&"' "
						strInsert = strInsert & ", RA"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRA"))&"' "
						strInsert = strInsert & ", PVR"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPVR"))&"' "
						strInsert = strInsert & ", SVR"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSVR"))&"' "
						strInsert = strInsert & ", RCathComment"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewRCathComment"))&"' "
						strInsert = strInsert & ", TPG"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewTPG"))&"' "

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = 1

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
							<td><form action="cathStudies.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<%
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from HeartRCath Where ReferralID ="&Request.QueryString ("Referral")&" order by RCathDate desc", oConn,1,3
					%>
					<font face="Arial Black">Heart Catheterization</font>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="5" bgcolor="#dbdbdb">Left Heart Cath</td>
						</tr>
						<tr>
							<td width="17%" ></td>
							<td width="10%" align="right">Date<font color="Red">*</font>:</td>
							<td width="30%" align="left"><input type=text onBlur="validate_date(this,'Study Date')" name="txtLCathDate" size=10 value="<%=objRS("LCathDate")%>"></td>
							<td width="8%" align="right" >LVEF:</td>
							<td width="35%" align="left" ><input type=text name="txtLVEF" maxlength=10 size=5 value="<%=objRS("LVEF")%>">%</td>
						</tr>
						<tr>
							<td ></td>
							<td align="right">L Main:</td>
							<td ><Select name="txtLMain" >
									<Option <%if objRS("LMain")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("LMain")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("LMain")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("LMain")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtLMainPercent" maxlength=10 size=5 value="<%=objRS("LMainPercent")%>">%</td>
							<td align="right">Circ:</td>
							<td ><Select name="txtCirc" >
									<Option <%if objRS("Circ")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("Circ")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("Circ")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("Circ")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtCircPercent" maxlength=10 size=5 value="<%=objRS("CircPercent")%>">%</td>
						</tr>
						<tr>
							<td ></td>
							<td align="right">LAD:</td>
							<td ><Select name="txtLAD" >
									<Option <%if objRS("LAD")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("LAD")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("LAD")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("LAD")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtLADPercent" maxlength=10 size=5 value="<%=objRS("LADPercent")%>">%</td>
							<td align="right">RCA:</td>
							<td ><Select name="txtRCA" >
									<Option <%if objRS("RCA")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("RCA")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("RCA")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("RCA")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtRCAPercent" maxlength=10 size=5 value="<%=objRS("RCAPercent")%>">%</td>
						</tr>
						<tr>
							<td ></td>
							<td align="right">OM1:</td>
							<td ><Select name="txtOM1" >
									<Option <%if objRS("OM1")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("OM1")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("OM1")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("OM1")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtOM1Percent" maxlength=10 size=5 value="<%=objRS("OM1Percent")%>">%</td>
							<td align="right">OM2:</td>
							<td ><Select name="txtOM2" >
									<Option <%if objRS("OM2")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("OM2")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("OM2")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("OM2")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtOM2Percent" maxlength=10 size=5 value="<%=objRS("OM2Percent")%>">%</td>
						</tr>
						<tr>
							<td ></td>
							<td align="right">D1:</td>
							<td ><Select name="txtD1" >
									<Option <%if objRS("D1")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("D1")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("D1")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("D1")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtD1Percent" maxlength=10 size=5 value="<%=objRS("D1Percent")%>">%</td>
							<td align="right">D2:</td>
							<td ><Select name="txtD2" >
									<Option <%if objRS("D2")="" Then Response.Write "Selected"%>>
									<Option <%if objRS("D2")="Normal" Then Response.Write "Selected"%>>Normal
									<Option <%if objRS("D2")="Minor luminal irregularities" Then Response.Write "Selected"%>>Minor luminal irregularities
									<Option <%if objRS("D2")="Occlusion/narrowing" Then Response.Write "Selected"%>>Occlusion/narrowing
									</Select><input type=text name="txtD2Percent" maxlength=10 size=5 value="<%=objRS("D2Percent")%>">%</td>
						</tr>

						<tr>  <td></td>
							<td align="right">Findings:</td>
							<td colspan="3" ><textarea rows=2 cols=65 name=txtLCathFinding><%=objRS("LCathFinding")%></textarea></td>

						</tr>
						<tr>
							<td colspan="5" bgcolor="#dbdbdb">Right Heart Cath</td>

						</tr>
						</table>

						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><td bgcolor="#dbdbdb" align="center"><font size="-2">Cath Date </font><font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">RA</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">PA(sys)</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">PA(dia)</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">PA(mean)</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">PCW(mean)</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">CO</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">CI</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">Fick CO</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">Fick CI</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">SVR</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">PVR</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">TPG</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">Inotropes/Vasodilators</td>
								<td bgcolor="#dbdbdb" align="center"><font size="-2">Comments</td>

						</tr>
						<tr><td align="center"><input type=text style="font-size: 6.5pt"  name=txtNewRCathDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewRA" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewPASys" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewPADia" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewPAMean" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewPCWMean" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewCO" maxlength=10 size=3 >L/min</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewCI" maxlength=10 size=3 >L/min/m2</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewCVP" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewMAP" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewSVR" maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewPVR" maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtNewTPG" maxlength=10 size=3 ></td>
							<td align="center"><font size="-2"><input type=radio style="font-size: 6.5pt"  name=txtNewInotropVasodilYN value="Yes" > Yes
								<input type=radio style="font-size: 6.5pt"  name=txtNewInotropVasodilYN value="No" > No
								<input type=text style="font-size: 6.5pt" name=txtNewInotropVasodil maxlength=50 size=14></td>
							<td><font size="-2"><textarea style="font-size: 6.5pt" rows=2 cols=20 name="txtNewRCathComment"></textarea></td>

						</tr>
						<%Do While not objRS1.EOF%>
						<tr><td align="center"><input type=text style="font-size: 6.5pt" value="<%=objRS1("RCathDate")%>" name="txtRCathDate<%=objRS1("RCathID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("RA")%>" name="txtRA<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("PASys")%>" name="txtPASys<%=objRS1("RCathID")%>"  maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("PADia")%>" name="txtPADia<%=objRS1("RCathID")%>" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("PAMean")%>" name="txtPAMean<%=objRS1("RCathID")%>"  maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("PCWMean")%>" name="txtPCWMean<%=objRS1("RCathID")%>" maxlength=10 size=3 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("CO")%>" name="txtCO<%=objRS1("RCathID")%>" maxlength=10 size=3 >L/min</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("CI")%>" name="txtCI<%=objRS1("RCathID")%>" maxlength=10 size=3 >L/min/m2</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("CVP")%>" name="txtCVP<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("MAP")%>" name="txtMAP<%=objRS1("RCathID")%>" maxlength=10 size=3 >mm/Hg</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("SVR")%>" name="txtSVR<%=objRS1("RCathID")%>" maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("PVR")%>" name="txtPVR<%=objRS1("RCathID")%>" maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" value="<%=objRS1("TPG")%>" name="txtTPG<%=objRS1("RCathID")%>" maxlength=10 size=3 ></td>
							<td align="center" ><font size="-2"><input type=radio style="font-size: 6.5pt"  name="txtInotropVasodilYN<%=objRS1("RCathID")%>" value="Yes" <%If objRS1("InotropVasodilYN")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio style="font-size: 6.5pt"  name="txtInotropVasodilYN<%=objRS1("RCathID")%>" value="No" <%If objRS1("InotropVasodilYN")="No" Then Response.Write "CHECKED"%>> No
								<input type=text style="font-size: 6.5pt" value="<%=objRS1("InotropVasodil")%>"  name="txtInotropVasodil<%=objRS1("RCathID")%>" maxlength=50 size=14 ></td>
							<td><font size="-2"><textarea style="font-size: 6.5pt" rows=2 cols=20 name="txtRCathComment<%=objRS1("RCathID")%>" ><%=objRS1("RCathComment")%></textarea></td>
						</tr>

					<%objRS1.MoveNext
					Loop%>

					</table>
					<%objRS1.Close
					Set objRS1 = Nothing%>
					<br><%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
					<%end If%>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
		End If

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