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

					Set objRS2 = objCmd2.Execute
			%>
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


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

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
						strSQL = strSQL & ", lbsWeight = " &CInt(Request.Form("txtKgWeight")*2.2)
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
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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
					objRS.Open "Select * From FUVisits Where VisitID=21348 " , oConn, 1, 3%>


				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="vitalSigns.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="20%"><p><font face="Arial Black">Vital Signs</font></p></td>
							<td width="18%" >Temperature</td>
							<td width="62%"><input type=text name=txtTemperature size=5 onBlur="checkNumeric(this,0,200,'','.','');" maxlength=6 value=<%=objRS("Temperature")%>>C</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td >Blood Pressure</td>
							<td >Systolic<input type=text name=txtBPSystolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("BPSystolic")%>>mmHg/
							Diastolic<input type=text name=txtBPDiastolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("BPDiastolic")%>>mmHg
							</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td >Heart Rate</td>
							<td ><input type=text name=txtHeartRate size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("HeartRate")%>>BPM
							</td>
							

						</tr>
						<tr></tr>
						<tr><td></td>
							<td >O2 Sat.</td>
							<td ><input type=text name=txtHeartRate size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("HeartRate")%> >
							Respiratory Rate <input type=text name=txtHeartRate size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("HeartRate")%> ></td>
						</tr>
						<tr></tr>
						</table>

				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"></td>
							<td width="10%" >Height:</td>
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
							<td >Weight:</td>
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
					<tr><td width="20%" ><p><font face="Arial Black">Complaints</font></p></td>
										
								<td><input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox1">
								Fever
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox2">
								Chills
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox3">
								Nausea
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox4">
								Vomiting
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox5">
								Gastric Reflux
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox6">
								Diarrhea
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox7">
								Urinary concerns
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox8">
								HA tremors
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox9">
								Visual changes
								<input type=checkbox name=chkNonCompAffordImmuno value=1
								<% If objRS("NonCompAffordImmuno") then Response.Write "Checked"%> ID="Checkbox10">
								Sleep pattern</td>
					</tr>
					<tr><td align="right">Other Symptoms</td>
						<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea1"><%=objRS("Complaints")%></textarea></td>
					</tr>	
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr><td width="20%" ><p><font face="Arial Black">Pain</font></p></td>
								<td width="20%" >Scale</td>
								<td width="60%"><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ></td>
					</tr>
					<tr></tr>
					<tr><td><p><font face="Arial Black">Assessment</font></p></td>
						<td >Location</td>
						<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text1"></td>
					</tr>	
					<tr></tr>
					<tr><td></td>
						<td >Duration</td>
						<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text2"></td>
					</tr>	
					<tr></tr>	
					<tr><td></td>
						<td >Relief</td>
						<td><input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text3"></td>
					</tr>
					
					<tr></tr>	
					<tr><td><p><font face="Arial Black">Appetite</font></p></td>
						<td><Select name=txtSTWeight >
											<Option <% If objRS("STWeight")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STWeight")="Missing" Then Response.Write "Selected"%>>good
											<Option <% If objRS("STWeight")="Unknown" Then Response.Write "Selected"%>>adequate
											<Option <% If objRS("STWeight")="N/A" Then Response.Write "Selected"%>>poor
											</Select></td>
						<td></td>
					</tr>
					<tr><td></td>
						<td >Obese</td>
						<td>overweight Wt up<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" >
							Wt down<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ></td>
					</tr>	
					<tr></tr>
					<tr><td></td>
						<td >Dietician referral</td>
						<td><input type=text name=txtKgWeight  size=60 value="<%=objRS("kgWeight")%>" ID="Text4"></td>
					</tr>
					<tr></tr>	
					<tr><td><p><font face="Arial Black">Mood</font></p></td>
						<td><Select name=txtSTWeight ID="Select1">
											<Option <% If objRS("STWeight")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STWeight")="" Then Response.Write "Selected"%>>no concerns
											<Option <% If objRS("STWeight")="Unknown" Then Response.Write "Selected"%>>depression
											<Option <% If objRS("STWeight")="N/A" Then Response.Write "Selected"%>>altered mental status
											</Select></td>
						<td><input type=text name=txtKgWeight  size=60 value="<%=objRS("kgWeight")%>" ID="Text5"></td>
					</tr>	
					<tr></tr>	
					<tr><td colspan="2"><p><font face="Arial Black">Med list review with patient</font></p></td>
						<td><input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" >
						Any changes per physician<input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" ID="Text8">
							</td>
					</tr>	
					<tr><td align="right" colspan="2">Pharm Address/Phone</td>
						<td><textarea rows=2 cols=45 name=txtPharmacy ><%=objRS("kgWeight")%></textarea>
							</td>
					</tr>	
					<tr></tr>
					<tr><td colspan="2"><p><font face="Arial Black">Labs reviewed with patient</font></p></td>
						<td><input type=text name=txtKgWeight maxlength=5 size=25 value="<%=objRS("kgWeight")%>" ID="Text9">
						Concerns<input type=text name=txtKgWeight maxlength=5 size=25 value="<%=objRS("kgWeight")%>" ID="Text10">
							</td>
					</tr>	
					<tr></tr>
					<tr><td><p><font face="Arial Black">Diabetes</font></p></td>
						<td ><input type=radio name=txtOtherTx value="Yes" <% If objRS("kgWeight")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
							<input type=radio name=txtOtherTx value="No" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>
						<td>Insulin<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text6"></td>
					</tr>	
					
					<tr><td></td>
						<td colspan="2">High:<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text11">
							Low:<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text12">
							Avg:<input type=text name=txtKgWeight maxlength=5 size=5 value="<%=objRS("kgWeight")%>" ID="Text13"></td>
					</tr>	
					<tr><td></td>
						<td>Diabetic complications</td>
						<td><input type=text name=txtKgWeight  size=60 value="<%=objRS("kgWeight")%>" ID="Text14"></td>
					</tr>
					<tr></tr>	
					<tr><td><p><font face="Arial Black">Incision</font></p></td>
						<td colspan="2">Staples In/Out:<input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" >
							Clean and Dry:<input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" >
							Red:<input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" >
							</td>
					</tr>	
					<tr><td></td>
						<td colspan="2">Any areas of concern:<input type=text name=txtKgWeight maxlength=5 size=23 value="<%=objRS("kgWeight")%>" ID="Text7">
							Pressing changes:<input type=text name=txtKgWeight maxlength=5 size=23 value="<%=objRS("kgWeight")%>" ID="Text15">
						</td>
					</tr>	
					<tr><td></td>
						<td colspan="2">Removed:<input type=text name=txtKgWeight maxlength=5 size=23 value="<%=objRS("kgWeight")%>" ID="Text16">
							</td>
					</tr>
					<tr><td><p><font face="Arial Black">Edema</font></p></td>
						<td colspan="2">Lower Extremity Edema:<input type=text name=txtKgWeight maxlength=5 size=15 value="<%=objRS("kgWeight")%>" ID="Text17">
							JP:<input type=text name=txtKgWeight maxlength=5 size=10 value="<%=objRS("kgWeight")%>" ID="Text18">
							Wound VAC:<input type=text name=txtKgWeight maxlength=5 size=10 value="<%=objRS("kgWeight")%>" ID="Text19">
							</td>
					</tr>
					<tr></tr>
					<tr><td colspan="2"><p><font face="Arial Black">New Medical Dx since last seen</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea5"><%=objRS("Complaints")%></textarea></td>
					</tr>
					<tr></tr>
					<tr><td colspan="2"><p><font face="Arial Black">Diagnostic tests required per physician</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea6"><%=objRS("Complaints")%></textarea></td>
					</tr>
					<tr></tr>	
					<tr><td colspan="2" ><p><font face="Arial Black">Recent procedures/Outcomes</font></p></td>
						<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea2"><%=objRS("Complaints")%></textarea></td>
					</tr>	
					<tr><td colspan="2"><p><font face="Arial Black">Consults needed</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea4"><%=objRS("Complaints")%></textarea></td>
					</tr>
					<tr><td><p><font face="Arial Black">Sunscreen</font></p></td>
						<td colspan="2"><input type=radio name=txtOtherTx value="Yes" <% If objRS("kgWeight")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
							<input type=radio name=txtOtherTx value="No" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
							<input type=radio name=txtOtherTx value="Sometimes" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio5"> Sometimes
						Comments<input type=text name=txtKgWeight maxlength=5 size=45 value="<%=objRS("kgWeight")%>" ID="Text20"></td>
					</tr>
					<tr><td><p><font face="Arial Black">ETOH</font></p></td>
						<td ><input type=radio name=txtOtherTx value="Yes" <% If objRS("kgWeight")="Yes" Then Response.Write "CHECKED"%> ID="Radio6"> Yes
							<input type=radio name=txtOtherTx value="No" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio7"> No</td>
						<td>Comments<input type=text name=txtKgWeight maxlength=5 size=55 value="<%=objRS("kgWeight")%>" ID="Text21"></td>
					</tr>
					<tr><td><p><font face="Arial Black">Smoking</font></p></td>
						<td ><input type=radio name=txtOtherTx value="Yes" <% If objRS("kgWeight")="Yes" Then Response.Write "CHECKED"%> ID="Radio8"> Yes
							<input type=radio name=txtOtherTx value="No" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio9"> No</td>
						<td>Quantity<input type=text name=txtKgWeight maxlength=5 size=50 value="<%=objRS("kgWeight")%>" ID="Text22"></td>
					</tr>
					<tr><td><p><font face="Arial Black">Drug use</font></p></td>
						<td ><input type=radio name=txtOtherTx value="Yes" <% If objRS("kgWeight")="Yes" Then Response.Write "CHECKED"%> ID="Radio10"> Yes
							<input type=radio name=txtOtherTx value="No" <% If objRS("kgWeight")="No" Then Response.Write "CHECKED"%> ID="Radio11"> No</td>
						<td>Comments<input type=text name=txtKgWeight maxlength=5 size=50 value="<%=objRS("kgWeight")%>" ID="Text23"></td>
					</tr>
					<tr><td colspan="2"><p><font face="Arial Black">Issues to discuss with hepatologist</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea8"><%=objRS("Complaints")%></textarea></td>
					</tr>
					<tr><td colspan="2"><p><font face="Arial Black">Plan</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea7"><%=objRS("Complaints")%></textarea></td>
					</tr>
					<tr><td colspan="2"><p><font face="Arial Black">Comments</font></p></td>
							<td><textarea rows=3 cols=50 name=txtComplaints ID="Textarea3"><%=objRS("Complaints")%></textarea></td>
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

							<td ><input type=submit name=btnSubmit value="Save"></form></td>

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

