<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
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


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE InPatients SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					If Len(Request.Form("txtTemperature"))=0 Then
						strSQL = strSQL & ", Temperature = Null"
					Else
						strSQL = strSQL & ", Temperature = "& CDbl(Request.Form("txtTemperature"))
					End If
					If Len(Request.Form("txtBPSystolic"))=0 Then
						strSQL = strSQL & ", BPSystolic = Null"
					Else
						strSQL = strSQL & ", BPSystolic = "& CInt(Request.Form("txtBPSystolic"))
					End If
					If Len(Request.Form("txtBPDiastolic"))=0 Then
						strSQL = strSQL & ", BPDiastolic = Null"
					Else
						strSQL = strSQL & ", BPDiastolic = "& CInt(Request.Form("txtBPDiastolic"))
					End If
					If Len(Request.Form("txtHeartRate"))=0 Then
						strSQL = strSQL & ", HeartRate = Null"
					Else
						strSQL = strSQL & ", HeartRate = "& CInt(Request.Form("txtHeartRate"))
					End If

					If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", inHeight = Null"
						strSQL = strSQL & ", ftHeight = Null"
						strSQL = strSQL & ", cmHeight = Null"
					Else
						strSQL = strSQL & ", cmHeight = "& CLng(Request.Form("txtCmHeight"))
						strSQL = strSQL & ", ftHeight = " &CInt(Fix(Request.Form("txtCmHeight") / 30.48))
						strSQL = strSQL & ", inHeight = " &CInt(((Request.Form("txtCmHeight") /30.48)-Fix(Request.Form("txtCmHeight") / 30.48))*12)

					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.20462262185)
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", BMI = Null"
						Else
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
					strSQL = strSQL & ", STHeight = '" &Cstr(Request.Form("txtSTHeight")) & "' "
					strSQL = strSQL & ", STWeight = '" &Cstr(Request.Form("txtSTWeight")) & "' "
					strSQL = strSQL & ", Complaints = '" &Cstr(newstr(Request.Form("txtComplaints"))) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (InPatientID =" & Request.QueryString("IPID")&") "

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
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From InPatients Where InPatientID="&Request.QueryString("IPID")&" " , oConn, 1, 3%>


				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="vitalSigns.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="19%"><p><font face="Arial Black">Vital Signs</font></p></td>
							<td width="19%" bgcolor="#dbdbdb">Temperature</td>
							<td width="62%"><input type=text name=txtTemperature onBlur="checkNumeric(this,0,200,'','.','');" maxlength=6 size=5 value=<%=objRS("Temperature")%>>C</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb">Blood Pressure</td>
							<td >Systolic<input type=text name=txtBPSystolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6  value=<%=objRS("BPSystolic")%>>mmHg/
							Diastolic<input type=text name=txtBPDiastolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6  value=<%=objRS("BPDiastolic")%>>mmHg
							</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Heart Rate</td>
							<td ><input type=text name=txtHeartRate size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6  value=<%=objRS("HeartRate")%>>BPM
							</td>

						</tr>
						<tr></tr>
						</table>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"></td>
							<td width="10%" bgcolor="#dbdbdb">Height:</td>
							<td width="15%"><input type=text name=txtCmHeight maxlength=3 size=5 value=<%=objRS("cmHeight")%>>cm.</td>
							<td width="10%" align="right"><%If objRS("ftHeight")>0 Then
										Response.Write objRS("ftHeight")
										Response.Write " ft."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%"><%If objRS("inHeight")>0 Then
										Response.Write objRS("inHeight")
										Response.Write " in."
										Else
										Response.Write "&nbsp;"
									End If %></td>
							<td width="15%" ></td>
							<td width="15%">ST=<Select name=txtSTHeight>
											<Option <% If objRS("STHeight")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STHeight")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STHeight")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STHeight")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STHeight")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Weight:</td>
							<td><input type=text name=txtKgWeight maxlength=5 size=5 value=<%=objRS("kgWeight")%>>kg.</td>
							<td ></td>
							<td><%If objRS("lbsWeight")>0 Then
										Response.Write objRS("lbsWeight")
										Response.Write " lbs."
										Else
										Response.Write "&nbsp;"
									End If %>
									</td>
							<td><%If objRS("BMI")>0 Then
								Response.Write "BMI:"
								Response.Write Round(objRS("BMI"),1)
								End If%></td>

							<td >ST=<Select name=txtSTWeight>
											<Option <% If objRS("STWeight")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STWeight")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STWeight")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STWeight")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STWeight")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
						</tr>
						<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td ><p><font face="Arial Black">Complaints/Problems</font></p></td>
								<td><textarea rows=3 cols=50 name=txtComplaints><%=objRS("Complaints")%></textarea></td>

						</tr>
					</table>
					<hr color="#191995">

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>

							<td ><input type=submit name=btnSubmit value="Save">
							<Input Type="reset" Value="Reset"></form></td>

						</tr>
					</table>
					<%End If%>
					<br>


			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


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

