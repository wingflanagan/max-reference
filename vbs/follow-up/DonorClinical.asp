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
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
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
					Dim TxSurgeon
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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%
				
If  objRS2("Program")="Donor" then				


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
					strSQL = strSQL & ", Center = '"& Cstr(Request.Form("txtCenter"))&"'"
					strSQL = strSQL & ", OtherCenter = '"& Cstr(Request.Form("txtOtherCenter"))&"'"
					strSQL = strSQL & ", Hospitalized = '" &Cstr(Request.Form("txtHospitalized")) & "' "
                    strSQL = strSQL & ", ReadmitReason = '" &Cstr(newstr(Request.Form("txtReadmitReason"))) & "' "
					If Len(Request.Form("cboProviderID"))=0 Then
						strSQL = strSQL & ", PhysicianID = Null"
					Else
						strSQL = strSQL & ", PhysicianID = "& CInt(Request.Form("cboProviderID"))
					End If
					strSQL = strSQL & ", UnosPatientStatus = '" &Cstr(Request.Form("txtUnosPatientStatus")) & "' "
					If Len(Request.Form("txtLastDate"))=0 Then
						strSQL = strSQL & ", LastDate = Null"
					Else
						strSQL = strSQL & ", LastDate = '"& Cstr(Request.Form("txtLastDate"))&"'"
					End If
					strSQL = strSQL & ", FunctionStatus = '" &Cstr(Request.Form("txtFunctionStatus")) & "' "
					strSQL = strSQL & ", PhyCapacity = '" &Cstr(Request.Form("txtPhyCapacity")) & "' "
					strSQL = strSQL & ", DonorCATScan = '" &Cstr(Request.Form("txtDonorCATScan")) & "' "
					strSQL = strSQL & ", DonorSpecifyCATScan = '" &Cstr(Request.Form("txtDonorSpecifyCATScan")) & "' "
					strSQL = strSQL & ", DonorMRI = '" &Cstr(Request.Form("txtDonorMRI")) & "' "
					strSQL = strSQL & ", DonorSpecifyMRI = '" &Cstr(Request.Form("txtDonorSpecifyMRI")) & "' "
					strSQL = strSQL & ", DonorUS = '" &Cstr(Request.Form("txtDonorUS")) & "' "
					strSQL = strSQL & ", DonorSpecifyUS = '" &Cstr(Request.Form("txtDonorSpecifyUS")) & "' "
					strSQL = strSQL & ", DonorReadmit = '" &Cstr(Request.Form("txtDonorReadmit")) & "' "
					strSQL = strSQL & ", DonorKComplication = '" &Cstr(Request.Form("txtDonorKComplication")) & "' "
					strSQL = strSQL & ", DonorSpecifyComplication = '" &Cstr(Request.Form("txtDonorSpecifyComplication")) & "' "
					strSQL = strSQL & ", Hypertension = '" &Cstr(Request.Form("txtHypertension")) & "' "
					strSQL = strSQL & ", Date1stDialyzed = '"& Cstr(Request.Form("txtDate1stDialyzed")) & "'"
					strSQL = strSQL & ", Dialysis = '" &Cstr(Request.Form("txtDialysis")) & "' "
					If Len(Request.Form("txtReadmitDate"))=0 Then
						strSQL = strSQL & ", ReadmitDate = Null"
					Else
						strSQL = strSQL & ", ReadmitDate = '"& Cstr(Request.Form("txtReadmitDate"))&"'"
					End If
					strSQL = strSQL & ", Diabetes = '" &Cstr(Request.Form("txtDiabetes")) & "' "
					strSQL = strSQL & ", MedSugar = '" &Cstr(Request.Form("txtMedSugar")) & "' "
					strSQL = strSQL & ", MethodInsulin = '" &Cstr(Request.Form("txtMethodInsulin")) & "' "
					strSQL = strSQL & ", MethodDiet = '" &Cstr(Request.Form("txtMethodDiet")) & "' "
					
					If Len(Request.Form("txtBilirubin"))>0 Then
						strSQL = strSQL & ", Bilirubin = "& CDbl(Request.Form("txtBilirubin"))
					End If
					If Len(Request.Form("txtAST"))>0 Then
						strSQL = strSQL & ", AST = "& CDbl(Request.Form("txtAST"))
					End If
					If Len(Request.Form("txtALT"))>0 Then
						strSQL = strSQL & ", ALT = "& CDbl(Request.Form("txtALT"))
					End If
					If Len(Request.Form("txtAlkPhos"))>0 Then
						strSQL = strSQL & ", AlkPhos = "& CDbl(Request.Form("txtAlkPhos"))
					End If
					If Len(Request.Form("txtSerumAlb"))>0 Then
						strSQL = strSQL & ", SerumAlb = "& CDbl(Request.Form("txtSerumAlb"))
					End If
					If Len(Request.Form("txtINR"))>0 Then
						strSQL = strSQL & ", INR = "& CDbl(Request.Form("txtINR"))
					End If
					If Len(Request.Form("txtPlateletCount"))>0 Then
						strSQL = strSQL & ", PlateletCount = "& CDbl(Request.Form("txtPlateletCount"))
					End If
					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", LabDate = Null"
					Else
						strSQL = strSQL & ", LabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					strSQL = strSQL & ", STSerumCr = '" &Cstr(Request.Form("txtSTSerumCr")) & "' "
					
					If Len(Request.Form("txtSerumCr"))>0 Then
						
						strSQL = strSQL & ", SerumCr = "& CDbl(Request.Form("txtSerumCr"))
					End If
					
					strSQL = strSQL & ", DonorLComplication = '" &Cstr(Request.Form("txtDonorLComplication")) & "' "
					strSQL = strSQL & ", BileLeak = '"& Cstr(Request.Form("txtBileLeak"))&"'"
					strSQL = strSQL & ", Abscess = '"& Cstr(Request.Form("txtAbscess"))&"'"
					strSQL = strSQL & ", HepResection = '"& Cstr(Request.Form("txtHepResection"))&"'"
					strSQL = strSQL & ", LLDFailure = '"& Cstr(Request.Form("txtLLDFailure"))&"'"
					strSQL = strSQL & ", IncHernia = '"& Cstr(Request.Form("txtIncHernia"))&"'"
					If Request.Form("txtDonorAddedtoUNOS")=1 Then
						strSQL = strSQL & ", DonorAddedtoUNOS = 1"
					Else
						strSQL = strSQL & ", DonorAddedtoUNOS = 0"
					End If
					
					strSQL = strSQL & ", UrineProtein = '" &Cstr(Request.Form("txtUrineProtein")) & "' "
					strSQL = strSQL & ", ProteinRatio = '" &Cstr(Request.Form("txtProteinRatio")) & "' "
					strSQL = strSQL & ", Pregnancy = '" &Cstr(Request.Form("txtPregnancy")) & "' "
					strSQL = strSQL & ", ProblemList = '" &Cstr(newstr(Request.Form("txtProblemList"))) & "' "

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
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "
					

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
					
					
					If Len(Request.Form("cboProviderID"))>0 then
					 Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select LName, FName, PhysicianID from max_adm.qPhysiciansAndAttendings where PhysicianID="&Request.Form("cboProviderID")&" ", Oconn, 1, 3
					TxSurgeon = objRS4("FName")&" "&objRS4("LName")
					objRS4.Close
					Set objRS4 = Nothing
					Elseif Request.Form("txtCenter")="Primary Care Physician" then
					TxSurgeon="Outside PCP"
					Else
					TxSurgeon=""
					End If			
					
					
					'Insert Regulatory visits
					If objRS2("VisitType")="6 months followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'6 Months Follow-up','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF
						 If objRS2("VisitType")="1 year followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'12 Months Follow-up','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF
						 If objRS2("VisitType")="2 years followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'2 Years Follow-up','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF     
					
					
					'Insert Regulatory item 
					If Len(Request.Form("txtSerumCr"))>0 Then
					    If objRS2("VisitType")="6 months followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'6 Months Creatinine Documentation','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF
						 If objRS2("VisitType")="1 year followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'12 Months Creatinine Documentation','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF
						 If objRS2("VisitType")="2 years followup" then
					        strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						    strValues = "Values (" &CStr(Request.QueryString("ID")) &",'2 Years Creatinine Documentation','" & Cstr(objRS2("VisitDate"))&"', '"&Cstr(TxSurgeon)&"'  "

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
						    End IF      
					
					End If
					

					Set objRS2 = objCmd2.Execute
					
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>
					
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select Organ from Workup where PatientID="&Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>


				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="donorClinical.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="19%"><p><font face="Arial Black">Vital Signs</font></p></td>
							<td width="19%" bgcolor="#dbdbdb">Temperature</td>
							<td width="62%"><input type=text name=txtTemperature size=5 onBlur="checkNumeric(this,0,200,'','.','');" maxlength=6 value=<%=objRS("Temperature")%>>C</td>
							</tr>
							<tr></tr>
							<tr><td></td>
							<td bgcolor="#dbdbdb">Blood Pressure</td>
							<td >Systolic<input type=text name=txtBPSystolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("BPSystolic")%>>mmHg/
							Diastolic<input type=text name=txtBPDiastolic size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("BPDiastolic")%>>mmHg
							</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Heart Rate</td>
							<td ><input type=text name=txtHeartRate size=5 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=6 value=<%=objRS("HeartRate")%>>BPM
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
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td colspan="3" ><p><font face="Arial Black">Follow-up Care Provider</font></p></td>
					</tr>
					<tr></tr>
					<tr>	<td width="25%" bgcolor="#dbdbdb">F/U care provided by:</td>
							<td width="45%"><Select name="txtCenter" >
											<Option value="" <% If objRS("Center")="" Then Response.Write "Selected"%>>
											<Option value="UW Transplant Center" <% If objRS("Center")="UW Transplant Center" Then Response.Write "Selected"%>>UW Transplant Center
											<Option value="Non Transplant Center Specialty Physician" <% If objRS("Center")="Non Transplant Center Specialty Physician" Then Response.Write "Selected"%>>Non Transplant Center Specialty Physician
											<Option value="Primary Care Physician" <% If objRS("Center")="Primary Care Physician" Then Response.Write "Selected"%>>Primary Care Physician
											<Option value="Other Transplant Center" <% If objRS("Center")="Other Transplant Center" Then Response.Write "Selected"%>>Other Transplant Center
											</Select></td>
							<td width="30%" >Specify:<input type=text name="txtOtherCenter" size=18 maxlength=50 value="<%=objRS("OtherCenter")%>"></td>

						</tr>
						<tr></tr>
						<tr>
						<td bgcolor="#dbdbdb" >Provider name:</td>
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select LName, FName, PhysicianID from max_adm.qPhysiciansAndAttendings where PatientID='' or PatientID="&Request.QueryString("ID")&" ORDER BY PatientID", Oconn, 1, 3
								%>
						<td colspan="2"><select name=cboProviderID>
							<option></option>
							<%
							'Loop through the recordset adding each physician to the combo box
							Do While Not objRS4.EOF%>
							<option  value="<%=objRS4("PhysicianID")%>" <% If objRS("PhysicianID")=objRS4("PhysicianID") Then Response.Write "Selected"%> >
							<%=objRS4("LName")%>, <%=objRS4("FName")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>
							</td>
						</tr>
				</table>
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">

					<tr><td colspan="3" ><p><font face="Arial Black">Patient Status</font></p></td>
					</tr>
					<tr>
							<td width="20%" bgcolor="#dbdbdb">Clinical Status</td>
							<td>
									<Select name="txtUnosPatientStatus">
											<Option <% If objRS("UnosPatientStatus")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UnosPatientStatus")="Living" or objRS("UnosPatientStatus")="Living: Donor seen at transplant center" Then Response.Write "Selected"%>>Living: Donor seen at transplant center
											<Option <% If objRS("UnosPatientStatus")="Living: Donor status update by verbal or written communication" Then Response.Write "Selected"%>>Living: Donor status update by verbal or written communication
											<Option <% If objRS("UnosPatientStatus")="Living: Donor status update by other health care facility" Then Response.Write "Selected"%>>Living: Donor status update by other health care facility
											<Option <% If objRS("UnosPatientStatus")="Living; Donor status update via other source (example; recipient)" Then Response.Write "Selected"%>>Living; Donor status update via other source (example; recipient)
											<Option <% If objRS("UnosPatientStatus")="Living: Donor contacted, declined follow-up with transplant center" Then Response.Write "Selected"%>>Living: Donor contacted, declined follow-up with transplant center
											<Option <% If objRS("UnosPatientStatus")="Lost: No attempt to contact donor" Then Response.Write "Selected"%>>Lost: No attempt to contact donor
										    <Option <% If objRS("UnosPatientStatus")="Lost to follow-up" or objRS("UnosPatientStatus")="Lost: Unable to contact donor" Then Response.Write "Selected"%>>Lost: Unable to contact donor
										    <Option <% If objRS("UnosPatientStatus")="Dead" Then Response.Write "Selected"%>>Dead
										
									</Select>
						<br>Last Contact Date:
						<input type=text name=txtLastDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("LastDate")%>></td>
							<td bgcolor="#dbdbdb">Death Date:<input type=text name=txtDeathDate size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS2("DeathDate")%>></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">Cause of Death</td>
							<td  bgcolor="#dbdbdb">Specify</td>
						</tr>
						<tr>


							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CauseOfDeath", oConn, 1, 3
								%>
							<td colspan="2" ><select name=txtCauseDeath>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Code")&" - "& objRS1("Description")%>" <% If objRS2("CauseDeath")=objRS1("Code")&" - "&objRS1("Description") Then Response.Write "Selected"%>>
							<%=objRS1("Code")&" - "& objRS1("Description")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td  ><input type=text name=txtDeathSpec size=22 maxlength=50
									value="<%=objRS2("DeathSpec")%>"></td>
						</tr>
				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
					<tr><td bgcolor="#dbdbdb">Functional Status <font size="-2" bgcolor="#dbdbdb"><i>(How does the patient perform activities of daily living?)</i></font>
						</td>

					</tr>
					<tr>	<td><Select name=txtFunctionStatus >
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
					<tr ><td><%=objRS("FunctionStatusOld") %></td></tr>
					
					<tr></tr>
					<tr><td bgcolor="#dbdbdb">Physical Capacity <font size="-2" bgcolor="#dbdbdb"></font>
						</td>
					</tr>
					<tr><td><Select name=txtPhyCapacity >
											<Option <% If objRS("PhyCapacity")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PhyCapacity")="No Limitations" Then Response.Write "Selected"%>>No Limitations
											<Option <% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "Selected"%>>Limited Mobility
											<Option <% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "Selected"%>>Wheelchair bound or more limited
											<Option <% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "Selected"%>>Not Applicable (< 1 year old or hospitalized)
											<Option <% If objRS("PhyCapacity")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
					</tr>
					<tr ></tr>

					</table>
					
						<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><td width="30%"><p><font face="Arial Black">Since Last Report</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">CAT Scan performed</td>
							<td width="15%"><Select name=txtDonorCATScan >
											<Option <% If objRS("DonorCATScan")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorCATScan")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorCATScan")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorCATScan")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorCATScan")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td width="15%">Specify:<input type=text name="txtDonorSpecifyCATScan" size=20 maxlength=50 value="<%=objRS("DonorSpecifyCATScan")%>"></td>
						</tr>
					<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">MRI performed</td>
							<td ><Select name=txtDonorMRI >
											<Option <% If objRS("DonorMRI")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorMRI")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorMRI")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorMRI")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorMRI")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td >Specify:<input type=text name="txtDonorSpecifyMRI" size=20 maxlength=50 value="<%=objRS("DonorSpecifyMRI")%>"></td>
						</tr>
					<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Ultrasound performed</td>
							<td ><Select name=txtDonorUS >
											<Option <% If objRS("DonorUS")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorUS")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("DonorUS")="Yes, Normal Results" Then Response.Write "Selected"%>>Yes, Normal Results
											<Option <% If objRS("DonorUS")="Yes, Specify Results" Then Response.Write "Selected"%>>Yes, Specify Results
											<Option <% If objRS("DonorUS")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
							<td >Specify:<input type=text name="txtDonorSpecifyUS" size=20 maxlength=50 value="<%=objRS("DonorSpecifyUS")%>"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">ER or urgent care visit related to donation?</td>
							<td ><input type=radio name=txtHospitalized value=Yes <% If objRS("Hospitalized")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtHospitalized value=No <% If objRS("Hospitalized")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtHospitalized value=Unk <% If objRS("Hospitalized")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td></td>
							</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Has the Donor been readmitted?</td>
							<td ><input type=radio name=txtDonorReadmit value=Yes <% If objRS("DonorReadmit")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtDonorReadmit value=No <% If objRS("DonorReadmit")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDonorReadmit value=Unk <% If objRS("DonorReadmit")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							<td></td>
							</tr>
					<tr><td></td>
					    <td></td>
					    <td colspan="2">If Yes, Date of Readmission:<input type=text name=txtReadmitDate size=8 onBlur="validate_date(this,'Readmit Date')" maxlength=10 value=<%=objRS("ReadmitDate")%>></td>
							</tr>	
					<tr><td></td>
					    <td></td>    
						<td colspan="2">Reason:<input type=text name="txtReadmitReason" size=30 maxlength=4000 value="<%=objRS("ReadmitReason")%>"></td>
							</tr>			
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Kidney Complications?</td>
							<td ><input type=radio name=txtDonorKComplication value=Yes <% If objRS("DonorKComplication")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtDonorKComplication value=No <% If objRS("DonorKComplication")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDonorKComplication value=Unk <% If objRS("DonorKComplication")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
						<td >Specify:<input type=text name="txtDonorSpecifyComplication" size=20 maxlength=50 value="<%=objRS("DonorSpecifyComplication")%>"></td>
							</tr>
					
						</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td width="30%"><p><font face="Arial Black">Hypertension</font></p></td>
							<td width="70%"><input type=radio name=txtHypertension value=Yes <% If objRS("Hypertension")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtHypertension value=No <% If objRS("Hypertension")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtHypertension value=Unk <% If objRS("Hypertension")="Unk" Then Response.Write "CHECKED"%>>Unk</td>

						</tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Maintenance Dialysis</font></p></td>
							<td width="80%"><input type=radio name=txtDialysis value=Yes <% If objRS("Dialysis")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtDialysis value=No <% If objRS("Dialysis")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDialysis value=Unk <% If objRS("Dialysis")="Unk" Then Response.Write "CHECKED"%>>Unk
							If Yes, date first dialyzed<input type=text name=txtDate1stDialyzed size=15 value=<%=objRS("Date1stDialyzed")%>>
								</td>

						</tr>

						<tr>
							<td width="20%"><p><font face="Arial Black">Diabetes</font></p></td>
							<td width="80%"><input type=radio name=txtDiabetes value=Yes <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%>>Yes
										<input type=radio name=txtDiabetes value=No <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDiabetes value=Unk <% If objRS("Diabetes")="Unk" Then Response.Write "CHECKED"%>>Unk</td>

						</tr>
						<tr>
						    <td ></td>
					      	<td>If Yes, Treatment:<input type=checkbox name=txtMethodInsulin value=Yes <% If objRS("MethodInsulin")="Yes" Then Response.Write "CHECKED"%>>Insulin
							    <input type=checkbox name=txtMedSugar value=Yes <% If objRS("MedSugar")="Yes" Then Response.Write "CHECKED"%>>Oral Hypoglycemic Agent
							    <input type=checkbox name=txtMethodDiet value=Yes <% If objRS("MethodDiet")="Yes" Then Response.Write "CHECKED"%> >Diet</td>
						</tr>
						
						<tr>
							<td ><p><font face="Arial Black">Serum Creatinine</font></p></td>
							<%if  len(objRS("SerumCr"))>0 then%>
							<td><%=objRS("SerumCr")%>  <br />Lab Date: <%=objRS("LabDate") %></td>
							<%else %>
							<td ><input type=text name=txtSerumCr size=4 value=<%=objRS("SerumCr")%>>mg/dl
							Lab Date:<input type=text name=txtLabDate size=8 onBlur="validate_date(this,'Lab Date')" maxlength=10 value=<%=objRS("LabDate")%>>
							ST=<Select name=txtSTSerumCr >
											<Option <% If objRS("STSerumCr")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("STSerumCr")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("STSerumCr")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("STSerumCr")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("STSerumCr")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
						    <%end if %>				
						</tr>
						<%if objRS3("Organ")="Liver" then  %>	
						
						<tr><td><font face="Arial Black">Total Bilirubin:</td>
					       <td><input type=text name=txtBilirubin size=3 maxlength=10 value=<%=objRS("Bilirubin")%>>mg/dl</td> </tr>
					<tr><td ><font face="Arial Black">SGOT/AST:</td>
					       <td><input type=text name=txtAST size=3 maxlength=10 value=<%=objRS("AST")%>>U/L</td> </tr>
					<tr><td ><font face="Arial Black">SGPT/ALT:</td>
					       <td><input type=text name=txtALT size=3 maxlength=10 value=<%=objRS("ALT")%>>U/L</td> </tr>
					<tr><td><font face="Arial Black">Alkaline Phosp:</td>
					       <td><input type=text name=txtAlkPhos size=3 maxlength=10 value=<%=objRS("AlkPhos")%>>units/L</td> </tr>
					<tr><td ><font face="Arial Black">Serum Albumin:</td>
					       <td><input type=text name=txtSerumAlb size=3 maxlength=10 value=<%=objRS("SerumAlb")%>>g/dl</td> </tr>
					
					<tr><td ><font face="Arial Black">INR:</td>
					       <td><input type=text name=txtINR size=3 maxlength=10 value=<%=objRS("INR")%>></td> </tr>
					<tr><td><font face="Arial Black">Platelet count:</td>
					       <td><input type=text name=txtPlateletCount size=3 maxlength=10 value=<%=objRS("PlateletCount")%>>mL</td> </tr>
						
						
						<%end if %>
						<tr>
							<td ><p><font face="Arial Black">Urinalysis</font></p></td>
							<td >Urine Protein:<Select name=txtUrineProtein >
											<Option <% If objRS("UrineProtein")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UrineProtein")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("UrineProtein")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("UrineProtein")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("UrineProtein")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select>

							or Protein-Creatinine Ratio:<input type=text name=txtProteinRatio size=4 value=<%=objRS("ProteinRatio")%>></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Pregnancy Post Donation</font></p></td>
							<td><textarea rows=2 cols=50 name=txtPregnancy><%=objRS("Pregnancy")%></textarea></td>

						</tr>
						
						<%if objRS3("Organ")="Liver" then  %>		
					    <tr>
							<td ><font face="Arial Black">Liver Complications:</td>
							<td ><input type=radio name=txtDonorLComplication value=Yes <% If objRS2("DonorLComplication")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtDonorLComplication value=No <% If objRS2("DonorLComplication")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtDonorLComplication value=Unk <% If objRS2("DonorLComplication")="Unk" Then Response.Write "CHECKED"%>>Unk
						       </td>
							</tr>	
						<tr><td></td>
						    <td >If Yes,<br />
							    <input type=checkbox name=txtBileLeak value=Yes <% If objRS2("BileLeak")="Yes" Then Response.Write "CHECKED"%> >Bile Leak
							    <br /><input type=checkbox name=txtHepResection value=Yes <% If objRS2("HepResection")="Yes" Then Response.Write "CHECKED"%> >Hepatic Resection
							    <br /><input type=checkbox name=txtAbscess value=Yes <% If objRS2("Abscess")="Yes" Then Response.Write "CHECKED"%> >Abscess
							    <br /><input type=checkbox name=txtLLDFailure value=Yes <% If objRS2("LLDFailure")="Yes" Then Response.Write "CHECKED"%> >Liver Failure
							    <br /><input type=checkbox name="txtDonorAddedtoUNOS" value=1 <% If objRS2("DonorAddedtoUNOS") Then Response.Write "CHECKED"%> >On UNOS Waitlist
							    <br /><input type=checkbox name=txtIncHernia value=Yes <% If objRS2("IncHernia")="Yes" Then Response.Write "CHECKED"%> >Incisional Hernia
							     <br />Other:<input type=text name="txtDonorSpecifyComplication" size=30 maxlength=50 value="<%=objRS2("DonorSpecifyComplication")%>"></td>
							</tr>
									
					<%end if %>	
						
						<tr>
							<td ><p><font face="Arial Black">Problem List</font></p></td>
							<td><textarea rows=2 cols=50 name=txtProblemList><%=objRS("ProblemList")%></textarea></td>

						</tr>
					</table>
					<hr color="#191995">
<%Else			


					
	End If			
				'Verify user access rights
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
		
		objRS3.Close
		Set objRS3 = Nothing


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

