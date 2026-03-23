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
<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->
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
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim Result1
					Dim Result2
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
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Hypertension Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%

' *******************************************************************************************************
' * Step1: Display the Studies data
' *******************************************************************************************************
		
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from HTNAdditionalStudies where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF
					If IsNull(objRS1("AuthenticatedOn")) then
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE HTNAdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("HTNStudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("HTNStudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("HTNStudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(Request.Form("txtOther"&objRS1("HTNStudyID")))&"'"
						strSQL = strSQL & ", NormalAbNormal = '"& Cstr(Request.Form("txtNormalAbNormal"&objRS1("HTNStudyID")))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("HTNStudyID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (HTNStudyID =" & objRS1("HTNStudyID")&") "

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
					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewStudy"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into HTNAdditionalStudies (PatientID, Study"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						If Len(Request.Form("txtNewDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther"))&"' "

						strInsert = strInsert & ", NormalAbNormal"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewNormalAbNormal"))&"' "


						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "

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

					objRS1.Close
					Set objRS1 = Nothing


				End If
				
				
				If Request.Form("Action") = "AddImmo" Then

					'Set required variables
					adCmdText = 1

					
					If Len(Request.Form("txtImmoDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into HTNImmodynamics (PatientID, ImmoDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtImmoDate"))&"' "

						If Len(Request.Form("txtCardiacIndex"))>0 then
						strInsert = strInsert & ", CardiacIndex"
						strValues = strValues &", "& CDbl(Request.Form("txtCardiacIndex"))
						Else
						strInsert = strInsert & ", CardiacIndex"
						strValues = strValues &", Null"
						End If

						If Len(Request.Form("txtTPRI"))>0 then
						strInsert = strInsert & ", TPRI"
						strValues = strValues &", "& CDbl(Request.Form("txtTPRI"))
						Else
						strInsert = strInsert & ", TPRI"
						strValues = strValues &", Null"
						End If
						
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
				
				If Request.Form("btnSubmit") = "Calcul" Then
					
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into HTNAdVeinSampling (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					If Len(Request.Form("txtAVSDate"))>0 Then
					strInsert = strInsert & ", AVSDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtAVSDate")) & "' "
					End If
					
					strInsert = strInsert & ", Place"
					strValues = strValues &", '"& Cstr(Request.Form("txtPlace")) & "' "
					
					strInsert = strInsert & ", IVCCort"
					strValues = strValues &", "& CDbl(Request.Form("txtIVCCort"))

					strInsert = strInsert & ", RADCort"
					strValues = strValues &", "& CDbl(Request.Form("txtRADCort"))

					strInsert = strInsert & ", LADCort"
					strValues = strValues &", "& CDbl(Request.Form("txtLADCort"))

					strInsert = strInsert & ", IVCAldo"
					strValues = strValues &", "& CDbl(Request.Form("txtIVCAldo"))

					strInsert = strInsert & ", RAdAldo"
					strValues = strValues &", "& CDbl(Request.Form("txtRAdAldo"))

					strInsert = strInsert & ", LAdAldo"
					strValues = strValues &", "& CDbl(Request.Form("txtLAdAldo"))

					strInsert = strInsert & ", RCortRatio"
					result1=CDbl(Request.Form("txtRADCort")/Request.Form("txtIVCCort"))
					strValues = strValues &", " &result1
					
					strInsert = strInsert & ", QualityR"
					If result1 > 1.2 then
					strValues = strValues &",  'GOOD'"
					Else
					strValues = strValues &", 'BAD'"
					End IF
					
					strInsert = strInsert & ", LCortRatio"
					result2 = CDbl(Request.Form("txtLADCort")/Request.Form("txtIVCCort"))
					strValues = strValues &", " &result2
					
					strInsert = strInsert & ", QualityL"
					If result2 > 1.2 then
					strValues = strValues &",  'GOOD'"
					Else
					strValues = strValues &", 'BAD'"
					End IF
	
					strInsert = strInsert & ", RAdRatio"
					strValues = strValues &", " &CDbl((Request.Form("txtRAdAldo")/Request.Form("txtRADCort"))/(Request.Form("txtLAdAldo")/Request.Form("txtLAdCort")))
								
					strInsert = strInsert & ", LAdRatio"
					strValues = strValues &", " &CDbl((Request.Form("txtLAdAldo")/Request.Form("txtLAdCort"))/(Request.Form("txtRAdAldo")/Request.Form("txtRADCort")))
					
	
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

					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select* from HTNAdditionalStudies where (PatientID =" & Request.QueryString("ID")&") order by StudyDate desc", oConn, 1, 3


					%>
					<font face="Arial Black">Tests</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<form action="tests.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="Update">

							<tr><td bgcolor="#dbdbdb" width="20%" align="center">Test <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Test Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="62%" align="center">Findings</td>
							</tr>
							<tr>
								<td align="center"><Select name=txtNewStudy>
											<Option>
											<Option>Abdominal CT
											<Option>MRI
											<Option>Renal Artery Duplex
											<Option>Ultrasound
											<Option>Norcholesterol Scan
											<Option>Adrenal Vein Sampling
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ></td>
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td >
								<Select name=txtNewNormalAbNormal >
											<Option>
											<Option>Normal
											<Option>Abnormal
										
											</Select>
								<textarea rows=4 cols=60 name=txtNewFindings></textarea></td>

							</tr>
							<%Do While not objRS4.EOF
							If Len(objRS4("AuthenticatedOn"))>0 then%>
							<tr>
								<td align="center"><%=objRS4("Study")&" "&objRS4("Other")%></td>
								<td align="center"><%=objRS4("StudyDate")%></td>
								<td align="center"><%=objRS4("Findings")%></td>

							</tr>
							<%Else%>
							<tr>
								<td align="center"><Select name="txtStudy<%=objRS4("HTNStudyID")%>" >
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Renal Artery Duplex" Then Response.Write "Selected"%>>Renal Artery Duplex
											<Option <% If objRS4("Study")="Ultrasound" Then Response.Write "Selected"%>>Ultrasound
											<Option <% If objRS4("Study")="Norcholesterol Scan" Then Response.Write "Selected"%>>Norcholesterol Scan
											<Option <% If objRS4("Study")="Adrenal Vein Sampling" Then Response.Write "Selected"%>>Adrenal Vein Sampling
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("HTNStudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("HTNStudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td >
								<Select name="txtNormalAbNormal<%=objRS4("HTNStudyID")%>">
											<Option <% If objRS4("NormalAbNormal")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("NormalAbNormal")="Normal" Then Response.Write "Selected"%>>Normal
											<Option <% If objRS4("NormalAbNormal")="Abnormal" Then Response.Write "Selected"%>>Abnormal
										
											</Select>
								<textarea rows=4 cols=60 name="txtFindings<%=objRS4("HTNStudyID")%>"><%=objRS4("Findings")%></textarea></td>

							</tr>

							<%End If%>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						
						%>
						
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
								</form></td>
						
						</tr>
					</table>
					<hr>
				
					
					<font face="Arial Black">Immodynamics</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
									<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Date</font><font color="Red">*</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">Cardiac Index</font></td>
									<td bgcolor="#dbdbdb" align="Center"><font face="Arial Black">TPRI</font></td>
									<td></td>
									
						</tr>
						<tr>
									<td align="Center"><form action="tests.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="AddImmo" ID="Hidden1">
									<input type=text name=txtImmoDate onBlur="validate_date(this,'Immodynamics Date')" maxlength=10 size=9 ID="Text1"></td>
									<td align="Center"><input type=text name=txtCardiacIndex onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=7 ID="Text3"></td>
									<td align="Center"><input type=text name=txtTPRI onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=7 ID="Text4"></td>
									<td align="Center">
										
										<input type=submit name=btnSubmit value="Add" ID="Submit1">
										
									</td></form>
									
						</tr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from HTNImmodynamics Where PatientID =" & Request.QueryString("ID")&" Order by ImmoDate DESC", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>
									<td align="center"><%=objRS1("ImmoDate")%></td>
									<td align="center"><%=objRS1("CardiacIndex")%></td>
									<td align="center"><%=objRS1("TPRI")%></td>
									<td ></td>
									
									
						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
							
						</table>
					
					<hr>
					
					<font face="Arial Black">Calculations of Adrenal Vein Sampling</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
									<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Date</font></td>
									<td bgcolor="#dbdbdb" align="Center" ><font face="Arial Black">Place</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">IVC Cort</font></td>
									<td bgcolor="#dbdbdb" align="Center"><font face="Arial Black">R AD Cort</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">L Ad Cort</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">IVC Aldo</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">R Ad Aldo</font></td>
									<td  bgcolor="#dbdbdb" align="Center"><font face="Arial Black">L Ad Aldo</font></td>
									<td bgcolor="#dbdbdb" align="Center">R Cort Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">Quality R</td>
									<td bgcolor="#dbdbdb" align="Center">L Cort Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">Quality L</td>
									<td bgcolor="#dbdbdb" align="Center">R Ad Ratio</td>
									<td bgcolor="#dbdbdb" align="Center">L Ad Ratio</td>

						</tr>
						<tr>
									<td align="right"><form action="tests.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay >
									<input type="hidden" name="Action" value="EvalAVS" >
									<input type=text name=txtAVSDate onBlur="validate_date(this,'Ad Vein Sampling Date')" maxlength=10 size=9 ></td>
									<td ><input type=text name=txtPlace maxlength=50 size=15 ></td>
									<td ><input type=text name=txtIVCCort onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td ><input type=text name=txtRADCort onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td ><input type=text name=txtLADCort onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td ><input type=text name=txtIVCAldo onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td ><input type=text name=txtRAdAldo onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td><input type=text name=txtLAdAldo onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=8 size=5 ></td>
									<td align="Center">
										
										<input type=submit name=btnSubmit value="Calcul" >
										
									</td></form>
									<td>&nbsp</td>
									<td>&nbsp</td>
									<td>&nbsp</td>
									<td>&nbsp</td>
									<td>&nbsp</td>
						</tr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from HTNAdVeinSampling Where PatientID =" & Request.QueryString("ID")&" Order by AVSDate DESC", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>
									<td align="center"><%=objRS1("AVSDate")%></td>
									<td align="center"><%=objRS1("Place")%></td>
									<td align="center"><%=objRS1("IVCCort")%></td>
									<td align="center"><%=objRS1("RADCort")%></td>
									<td align="center"><%=objRS1("LADCort")%></td>
									<td align="center"><%=objRS1("IVCAldo")%></td>
									<td align="center"><%=objRS1("RAdAldo")%></td>
									<td align="center"><%=objRS1("LAdAldo")%></td>
									<td align="center"><%=Round(objRS1("RCortRatio"),4)%></td>
									<td align="center"><%=objRS1("QualityR")%></td>
									<td align="center"><%=Round(objRS1("LCortRatio"),4)%></td>
									<td align="center"><%=objRS1("QualityL")%></td>
									<td align="center"><%=Round(objRS1("RAdRatio"),4)%></td>
									<td align="center"><%=Round(objRS1("LAdRatio"),4)%></td>
									
						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
							
						</table>
						
							
					<form target="report" action="AVSList.asp" method=post name=frmDisplay >
					<input type=submit name=btnSubmit value="List of all Adrenal Vein Sampling" ></form>
						
					
				<%	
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

