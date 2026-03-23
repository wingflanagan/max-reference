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
					Dim ColdMinutes
					Dim ColdRealMinutes
					Dim ColdHours
					Dim TotalMinutes
					Dim TotalRealMinutes
					Dim TotalHours
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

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
					FullAccess= False
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")
                    
                    If not UserRS.EOF then
                    FullAccess= True
                    End if
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Anesthesia = '"& Cstr(Request.Form("txtAnesthesia")) & "'"
					strSQL = strSQL & ", OtherAnesthesia = '"& Cstr(Request.Form("txtOtherAnesthesia")) & "'"
					If Len(Request.Form("txtAscitesFinding"))=0 Then
						strSQL = strSQL & ", AscitesFinding = Null"
					Else
						strSQL = strSQL & ", AscitesFinding = "& Cint(Request.Form("txtAscitesFinding"))
					End If
					strSQL = strSQL & ", NormalFindings = '"& Cstr(Request.Form("txtNormalFindings")) & "'"
					strSQL = strSQL & ", CentralLines = '"& Cstr(Request.Form("txtCentralLines")) & "'"
					strSQL = strSQL & ", LineLocation = '"& Cstr(Request.Form("txtLineLocation")) & "'"
					strSQL = strSQL & ", OtherLocation = '"& Cstr(Request.Form("txtOtherLocation")) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(Request.Form("txtFindings")) & "'"
					strSQL = strSQL & ", YesComplications = '"& Cstr(Request.Form("txtYesComplications")) & "'"
					strSQL = strSQL & ", Complications = '"& Cstr(Request.Form("txtComplications")) & "'"
					If Len(Request.Form("txtEBL"))=0 Then
						strSQL = strSQL & ", EBL = Null"
					Else
						strSQL = strSQL & ", EBL = "& Cint(Request.Form("txtEBL"))
					End If
					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					If Len(Request.Form("txtCryoprecipit"))=0 Then
						strSQL = strSQL & ", Cryoprecipit = Null"
					Else
						strSQL = strSQL & ", Cryoprecipit = "& Cint(Request.Form("txtCryoprecipit"))
					End If

					If Len(Request.Form("txtCrystalloid"))=0 Then
						strSQL = strSQL & ", Crystalloid = Null"
					Else
						strSQL = strSQL & ", Crystalloid = "& Cint(Request.Form("txtCrystalloid"))
					End If
					If Len(Request.Form("txtColloid"))=0 Then
						strSQL = strSQL & ", Colloid = Null"
					Else
						strSQL = strSQL & ", Colloid = "& Cint(Request.Form("txtColloid"))
					End If
					
					strSQL = strSQL & ", Mannitol = '"& Cstr(Request.Form("txtMannitol"))& "'"
					

					strSQL = strSQL & ", OtherDrain = '" &Cstr(Request.Form("txtOtherDrain")) & "'"

					strSQL = strSQL & ", Drains = '" &Cstr(Request.Form("txtDrains")) & "'"
					strSQL = strSQL & ", Abdomen = '" &Cstr(Request.Form("txtAbdomen")) & "'"
					If Len(Request.Form("txtNumberDrains"))=0 Then
						strSQL = strSQL & ", NumberDrains = Null"
					Else
						strSQL = strSQL & ", NumberDrains = "& Cint(Request.Form("txtNumberDrains"))
					End If
					strSQL = strSQL & ", TypeDrains = '" &Cstr(Request.Form("txtTypeDrains")) & "'"
					strSQL = strSQL & ", PacksInAbd = '"& Cstr(Request.Form("txtPacksInAbd")) & "'"
					If Len(Request.Form("txtNumberPacks"))=0 Then
						strSQL = strSQL & ", NumberPacks = Null"
					Else
						strSQL = strSQL & ", NumberPacks = "& Cint(Request.Form("txtNumberPacks"))
					End If
					strSQL = strSQL & ", SpongeNeedleCount = '"& Cstr(Request.Form("txtSpongeNeedleCount")) & "'"
					strSQL = strSQL & ", ConditionOR = '"& Cstr(Request.Form("txtConditionOR")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", OnResearchProtocol = '"& Cstr(Request.Form("txtOnResearchProtocol")) & "'"
					strSQL = strSQL & ", Specimen = '"& Cstr(Request.Form("txtSpecimen")) & "'"
					strSQL = strSQL & ", ToleranceIndUsed = '"& Cstr(Request.Form("txtToleranceIndUsed")) & "'"
					strSQL = strSQL & ", IncidentTumorFound = '"& Cstr(Request.Form("txtIncidentTumorFound")) & "'"
					strSQL = strSQL & ", TumorFoundType = '"& Cstr(Request.Form("txtTumorFoundType")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
					strSQL = "UPDATE OtherProc SET "

					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Complication = '"& Cstr(Request.Form("txtComplications")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("TxDate")&"'"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="surgManagt.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *all Liver possibilities
' *******************************************************************************************************
				%>
				<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%"><p><font face="Arial Black">Surgical Management</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Anesthesia</td>
							<td width="23%"><Select name="txtAnesthesia">
											<Option <% If objRS("Anesthesia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Anesthesia")="General" Then Response.Write "Selected"%>>General
											<Option <% If objRS("Anesthesia")="Epidural" Then Response.Write "Selected"%>>Epidural
											<Option <% If objRS("Anesthesia")="Regional block" Then Response.Write "Selected"%>>Regional block
											<Option <% If objRS("Anesthesia")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="9%" bgcolor="#dbdbdb">Specify:</td>
							<td width="29%"><textarea rows=3 cols=33 name="txtOtherAnesthesia" ><%=objRS("OtherAnesthesia")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Central lines?</td>
							<td colspan="2">
							<input type=radio name=txtCentralLines value="Yes" <% If objRS("CentralLines")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtCentralLines value="No" <% If objRS("CentralLines")="No" Then Response.Write "CHECKED"%>> No
							If Yes, location</td>
							<td ><Select name="txtLineLocation">
											<Option <% If objRS("LineLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LineLocation")="Left subclavian" Then Response.Write "Selected"%>>Left subclavian
											<Option <% If objRS("LineLocation")="Right subclavian" Then Response.Write "Selected"%>>Right subclavian
											<Option <% If objRS("LineLocation")="Left and right subclavian" Then Response.Write "Selected"%>>Left and right subclavian
											<Option <% If objRS("LineLocation")="Left internal jugular" Then Response.Write "Selected"%>>Left internal jugular
											<Option <% If objRS("LineLocation")="Right internal jugular" Then Response.Write "Selected"%>>Right internal jugular
											<Option <% If objRS("LineLocation")="Left and right internal jugular" Then Response.Write "Selected"%>>Left and right internal jugular
											<Option <% If objRS("LineLocation")="Left subclavian and right internal jugular" Then Response.Write "Selected"%>>Left subclav and right int jugular
											<Option <% If objRS("LineLocation")="Left internal jugular and right subclavian" Then Response.Write "Selected"%>>Left int jugular and right subclav
											<Option <% If objRS("LineLocation")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb">Other location</td>
							<td colspan="2"><textarea rows=3 cols=43 name="txtOtherLocation" ><%=objRS("OtherLocation")%></textarea></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Findings:</td>
							<td bgcolor="#dbdbdb" align="right">Amount of ascites</td>
							<td ><input type=text name="txtAscitesFinding" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("AscitesFinding")%>">l</td>
							<td></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td align="center" colspan="2">Other findings:Normal?
							<br><input type=radio name=txtNormalFindings value="Yes" <% If objRS("NormalFindings")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtNormalFindings value="No" <% If objRS("NormalFindings")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If No,</td>
							<td ><textarea rows=5 cols=33 name="txtFindings"><%=objRS("Findings")%></textarea></td>
						</tr>
						<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Complications?</td>
							<td >
							<input type=radio name=txtYesComplications value="Yes" <% If objRS("YesComplications")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtYesComplications value="No" <% If objRS("YesComplications")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If Yes,</td>
							<td ><textarea rows=3 cols=33 name="txtComplications"><%=objRS("Complications")%></textarea></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Tumor found at time of tx?</td>
							<td colspan="3">
							<input type=radio name=txtIncidentTumorFound value="Yes" <% If objRS("IncidentTumorFound")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtIncidentTumorFound value="No" <% If objRS("IncidentTumorFound")="No" Then Response.Write "CHECKED"%>>No
							<input type=radio name=txtIncidentTumorFound value="Unk" <% If objRS("IncidentTumorFound")="Unk" Then Response.Write "CHECKED"%>>Unk
							<font color="Purple">If Yes,</font>
							 <Select name=txtTumorFoundType>
											<Option <% If objRS("TumorFoundType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TumorFoundType")="Hepatocellular Adenoma" Then Response.Write "Selected"%>>Hepatocellular Adenoma
											<Option <% If objRS("TumorFoundType")="Hemangioma" Then Response.Write "Selected"%>>Hemangioma
											<Option <% If objRS("TumorFoundType")="Hemangioendothelioma" Then Response.Write "Selected"%>>Hemangioendothelioma
											<Option <% If objRS("TumorFoundType")="Angiomyolipoma" Then Response.Write "Selected"%>>Angiomyolipoma
											<Option <% If objRS("TumorFoundType")="Bile Duct Cystadenocarcinoma" Then Response.Write "Selected"%>>Bile Duct Cystadenocarcinoma
											<Option <% If objRS("TumorFoundType")="Cholangiocarcinoma" Then Response.Write "Selected"%>>Cholangiocarcinoma
											<Option <% If objRS("TumorFoundType")="Hepatocellular Carcinoma" Then Response.Write "Selected"%>>Hepatocellular Carcinoma
											<Option <% If objRS("TumorFoundType")="Hepatoblastoma" Then Response.Write "Selected"%>>Hepatoblastoma
											<Option <% If objRS("TumorFoundType")="Angiosarcoma" Then Response.Write "Selected"%>>Angiosarcoma
											<Option <% If objRS("TumorFoundType")="Other Primary Liver Tumor" Then Response.Write "Selected"%>>Other Primary Liver Tumor
											</Select></td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td colspan="1" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td colspan="3" ><input type=text name="txtEBL" size=5 maxlength=10 value="<%=objRS("EBL")%>"> ccs</td>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was blood transfused?</td>
							<td>
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							<br>If Yes</td>
							<td colspan="2" >
								<table>
									<tr><td>PRBC</td>
										<td><input type=text name="txtPRBC" size=5 maxlength=10 value="<%=objRS("PRBC")%>">ccs</td>
									</tr>
									<tr><td>whole blood</td>
										<td><input type=text name="txtWholeBlood" size=5 maxlength=10 value="<%=objRS("WholeBlood")%>">ccs</td>
									</tr>
									<tr><td>FFP</td>
										<td><input type=text name="txtFFP" size=5 maxlength=10  value="<%=objRS("FFP")%>">ccs</td>
									</tr>
									<tr><td>Plts</td>
										<td><input type=text name="txtPlts" size=5 maxlength=10 value="<%=objRS("Plts")%>">ccs</td>
									</tr>
									<tr><td>Cell-Saver Blood</td>
										<td><input type=text name="txtCellSaver" size=5 maxlength=10 value="<%=objRS("CellSaver")%>">ccs</td>
									</tr>
									<tr><td>Cryoprecipitate</td>
										<td><input type=text name="txtCryoprecipit" size=5 maxlength=10 value="<%=objRS("Cryoprecipit")%>">ccs</td>
									</tr>
								</table>
							</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Amount of other fluids:
							Crystalloid
							<input type=text name="txtCrystalloid" size=5 maxlength=10 value="<%=objRS("Crystalloid")%>">ccs</td>
							<td bgcolor="#dbdbdb">Colloid
							<input type=text name="txtColloid" size=5 maxlength=10 value="<%=objRS("Colloid")%>">ccs
							Mannitol<input type=text name="txtMannitol" size=5 maxlength=10 value="<%=objRS("Mannitol")%>">g</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Drains?</td>
							<td >
							<input type=radio name=txtDrains value="Yes" <% If objRS("Drains")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtDrains value="No" <% If objRS("Drains")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb">If Yes, number of drains
							<input type=text name="txtNumberDrains" size=2 onBlur="checkNumeric(this,0,100,'','','');" maxlength=5 value="<%=objRS("NumberDrains")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Type of drains</td>
							<td >
							<Select name="txtTypeDrains">
											<Option <% If objRS("TypeDrains")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeDrains")="Hemovac" Then Response.Write "Selected"%>>Hemovac
											<Option <% If objRS("TypeDrains")="J.P." Then Response.Write "Selected"%>>J.P.
											<Option <% If objRS("TypeDrains")="Penrose" Then Response.Write "Selected"%>>Penrose
											<Option <% If objRS("TypeDrains")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Other:</td>
							<td ><textarea rows=3 cols=33 name="txtOtherDrain" ><%=objRS("OtherDrain")%></textarea></td>

					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Abdomen</td>
							<td >
							<Select name="txtAbdomen" >
											<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Abdomen")="closed" Then Response.Write "Selected"%>>closed
											<Option <% If objRS("Abdomen")="left open" Then Response.Write "Selected"%>>left open
											</Select></td>
							
							<td bgcolor="#dbdbdb" colspan="2">Packs left in abd.?
							<input type=radio name=txtPacksInAbd value="Yes" <% If objRS("PacksInAbd")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtPacksInAbd value="No" <% If objRS("PacksInAbd")="No" Then Response.Write "CHECKED"%>>No
							If Yes, number of packs
							<input type=text name="txtNumberPacks" size=1 onBlur="checkNumeric(this,0,100,'','','');" maxlength=5 value="<%=objRS("NumberPacks")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was the sponge and needle count correct?</td>
							<td >
							<input type=radio name=txtSpongeNeedleCount value="Yes" <% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
							<input type=radio name=txtSpongeNeedleCount value="No" <% If objRS("SpongeNeedleCount")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Specimen/s collected for path review:</td>
							<td colspan="2" ><textarea rows=3 cols=43 name="txtSpecimen"><%=objRS("Specimen")%></textarea></td>
							
					</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Condition of patient leaving OR</td>
							<td ><Select name="txtConditionOR">
											<Option <% If objRS("ConditionOR")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ConditionOR")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("ConditionOR")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td bgcolor="#dbdbdb">Disposition</td>
							<td ><Select name="txtDisposition">
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											</Select></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="15%"><p><font face="Arial Black">Protocols</font></p></td>
							<td width="55%" bgcolor="#dbdbdb">Is patient on any clinical research protocols?</td>
							<td width="30%"><input type=radio name=txtOnResearchProtocol value="Yes" <% If objRS("OnResearchProtocol")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtOnResearchProtocol value="No" <% If objRS("OnResearchProtocol")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Any tolerance induction technique used?</td>
							<td><input type=radio name=txtToleranceIndUsed value="Yes" <% If objRS("ToleranceIndUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtToleranceIndUsed value="No" <% If objRS("ToleranceIndUsed")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtToleranceIndUsed value="Unk" <% If objRS("ToleranceIndUsed")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
					</tr>

					<tr><td></td>
						<td colspan="2"><p><Font color="red">Add to the Protocol session the UW clinical protocols as determined by the attending surgeon for immunosuppression, CMV, HepB, Antifungal, or other.</font></p></td>
					</tr>
					</table>

					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the Organ Matching data of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Anesthesia = '"& Cstr(Request.Form("txtAnesthesia")) & "'"
					strSQL = strSQL & ", OtherAnesthesia = '"& Cstr(Request.Form("txtOtherAnesthesia")) & "'"
					If Len(Request.Form("txtAscitesFinding"))=0 Then
						strSQL = strSQL & ", AscitesFinding = Null"
					Else
						strSQL = strSQL & ", AscitesFinding = "& Cint(Request.Form("txtAscitesFinding"))
					End If
					strSQL = strSQL & ", NormalFindings = '"& Cstr(Request.Form("txtNormalFindings")) & "'"
					strSQL = strSQL & ", CentralLines = '"& Cstr(Request.Form("txtCentralLines")) & "'"
					strSQL = strSQL & ", LineLocation = '"& Cstr(Request.Form("txtLineLocation")) & "'"
					strSQL = strSQL & ", OtherLocation = '"& Cstr(Request.Form("txtOtherLocation")) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(Request.Form("txtFindings")) & "'"
					strSQL = strSQL & ", YesComplications = '"& Cstr(Request.Form("txtYesComplications")) & "'"
					strSQL = strSQL & ", Complications = '"& Cstr(Request.Form("txtComplications")) & "'"
					If Len(Request.Form("txtEBL"))=0 Then
						strSQL = strSQL & ", EBL = Null"
					Else
						strSQL = strSQL & ", EBL = "& Cint(Request.Form("txtEBL"))
					End If
					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					If Len(Request.Form("txtCryoprecipit"))=0 Then
						strSQL = strSQL & ", Cryoprecipit = Null"
					Else
						strSQL = strSQL & ", Cryoprecipit = "& Cint(Request.Form("txtCryoprecipit"))
					End If

					If Len(Request.Form("txtCrystalloid"))=0 Then
						strSQL = strSQL & ", Crystalloid = Null"
					Else
						strSQL = strSQL & ", Crystalloid = "& Cint(Request.Form("txtCrystalloid"))
					End If
					If Len(Request.Form("txtColloid"))=0 Then
						strSQL = strSQL & ", Colloid = Null"
					Else
						strSQL = strSQL & ", Colloid = "& Cint(Request.Form("txtColloid"))
					End If
					
					strSQL = strSQL & ", Mannitol = '"& Cstr(Request.Form("txtMannitol"))& "'"
					

					strSQL = strSQL & ", OtherDrain = '" &Cstr(Request.Form("txtOtherDrain")) & "'"

					strSQL = strSQL & ", Drains = '" &Cstr(Request.Form("txtDrains")) & "'"
					strSQL = strSQL & ", Abdomen = '" &Cstr(Request.Form("txtAbdomen")) & "'"
					If Len(Request.Form("txtNumberDrains"))=0 Then
						strSQL = strSQL & ", NumberDrains = Null"
					Else
						strSQL = strSQL & ", NumberDrains = "& Cint(Request.Form("txtNumberDrains"))
					End If
					strSQL = strSQL & ", TypeDrains = '" &Cstr(Request.Form("txtTypeDrains")) & "'"
					strSQL = strSQL & ", PacksInAbd = '"& Cstr(Request.Form("txtPacksInAbd")) & "'"
					If Len(Request.Form("txtNumberPacks"))=0 Then
						strSQL = strSQL & ", NumberPacks = Null"
					Else
						strSQL = strSQL & ", NumberPacks = "& Cint(Request.Form("txtNumberPacks"))
					End If
					strSQL = strSQL & ", SpongeNeedleCount = '"& Cstr(Request.Form("txtSpongeNeedleCount")) & "'"
					strSQL = strSQL & ", ConditionOR = '"& Cstr(Request.Form("txtConditionOR")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", OnResearchProtocol = '"& Cstr(Request.Form("txtOnResearchProtocol")) & "'"
					strSQL = strSQL & ", Specimen = '"& Cstr(Request.Form("txtSpecimen")) & "'"
					strSQL = strSQL & ", ToleranceIndUsed = '"& Cstr(Request.Form("txtToleranceIndUsed")) & "'"
					strSQL = strSQL & ", IncidentTumorFound = '"& Cstr(Request.Form("txtIncidentTumorFound")) & "'"
					strSQL = strSQL & ", TumorFoundType = '"& Cstr(Request.Form("txtTumorFoundType")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
					strSQL = "UPDATE TxIClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					
					strSQL = strSQL & ", TPNDependent = '"& Cstr(Request.Form("txtTPNDependent")) & "'"
					strSQL = strSQL & ", IVDependent = '" &Cstr(Request.Form("txtIVDependent")) & "'"
					strSQL = strSQL & ", OralFeed = '"& Cstr(Request.Form("txtOralFeed")) & "'"
					strSQL = strSQL & ", TubeFeed = '" &Cstr(Request.Form("txtTubeFeed")) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
					strSQL = "UPDATE OtherProc SET "

					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Complication = '"& Cstr(Request.Form("txtComplications")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("TxDate")&"'"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qTxIClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="surgManagt.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Intestine "&objRS("IntestineType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>

				<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%"><p><font face="Arial Black">Surgical Management</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Anesthesia</td>
							<td width="23%"><Select name="txtAnesthesia">
											<Option <% If objRS("Anesthesia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Anesthesia")="General" Then Response.Write "Selected"%>>General
											<Option <% If objRS("Anesthesia")="Epidural" Then Response.Write "Selected"%>>Epidural
											<Option <% If objRS("Anesthesia")="Regional block" Then Response.Write "Selected"%>>Regional block
											<Option <% If objRS("Anesthesia")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="9%" bgcolor="#dbdbdb">Specify:</td>
							<td width="29%"><textarea rows=3 cols=33 name="txtOtherAnesthesia" ><%=objRS("OtherAnesthesia")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Central lines?</td>
							<td colspan="2">
							<input type=radio name=txtCentralLines value="Yes" <% If objRS("CentralLines")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtCentralLines value="No" <% If objRS("CentralLines")="No" Then Response.Write "CHECKED"%>> No
							If Yes, location</td>
							<td ><Select name="txtLineLocation">
											<Option <% If objRS("LineLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LineLocation")="Left subclavian" Then Response.Write "Selected"%>>Left subclavian
											<Option <% If objRS("LineLocation")="Right subclavian" Then Response.Write "Selected"%>>Right subclavian
											<Option <% If objRS("LineLocation")="Left and right subclavian" Then Response.Write "Selected"%>>Left and right subclavian
											<Option <% If objRS("LineLocation")="Left internal jugular" Then Response.Write "Selected"%>>Left internal jugular
											<Option <% If objRS("LineLocation")="Right internal jugular" Then Response.Write "Selected"%>>Right internal jugular
											<Option <% If objRS("LineLocation")="Left and right internal jugular" Then Response.Write "Selected"%>>Left and right internal jugular
											<Option <% If objRS("LineLocation")="Left subclavian and right internal jugular" Then Response.Write "Selected"%>>Left subclav and right int jugular
											<Option <% If objRS("LineLocation")="Left internal jugular and right subclavian" Then Response.Write "Selected"%>>Left int jugular and right subclav
											<Option <% If objRS("LineLocation")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb">Other location</td>
							<td colspan="2"><textarea rows=3 cols=43 name="txtOtherLocation" ><%=objRS("OtherLocation")%></textarea></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Findings:</td>
							<td bgcolor="#dbdbdb" align="right">Amount of ascites</td>
							<td ><input type=text name="txtAscitesFinding" size=5 onBlur="checkNumeric(this,0,100,'','.','');" maxlength=5 value="<%=objRS("AscitesFinding")%>">l</td>
							<td></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td align="center" colspan="2">Other findings:Normal?
							<br><input type=radio name=txtNormalFindings value="Yes" <% If objRS("NormalFindings")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtNormalFindings value="No" <% If objRS("NormalFindings")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If No,</td>
							<td ><textarea rows=5 cols=33 name="txtFindings"><%=objRS("Findings")%></textarea></td>
						</tr>
						<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Complications?</td>
							<td >
							<input type=radio name=txtYesComplications value="Yes" <% If objRS("YesComplications")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtYesComplications value="No" <% If objRS("YesComplications")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If Yes,</td>
							<td ><textarea rows=3 cols=33 name="txtComplications"><%=objRS("Complications")%></textarea></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Tumor found at time of tx?</td>
							<td colspan="3">
							<input type=radio name=txtIncidentTumorFound value="Yes" <% If objRS("IncidentTumorFound")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtIncidentTumorFound value="No" <% If objRS("IncidentTumorFound")="No" Then Response.Write "CHECKED"%>>No
							<input type=radio name=txtIncidentTumorFound value="Unk" <% If objRS("IncidentTumorFound")="Unk" Then Response.Write "CHECKED"%>>Unk
							<font color="Purple">If Yes,</font>
							 <Select name=txtTumorFoundType>
											<Option <% If objRS("TumorFoundType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TumorFoundType")="Hepatocellular Adenoma" Then Response.Write "Selected"%>>Hepatocellular Adenoma
											<Option <% If objRS("TumorFoundType")="Hemangioma" Then Response.Write "Selected"%>>Hemangioma
											<Option <% If objRS("TumorFoundType")="Hemangioendothelioma" Then Response.Write "Selected"%>>Hemangioendothelioma
											<Option <% If objRS("TumorFoundType")="Angiomyolipoma" Then Response.Write "Selected"%>>Angiomyolipoma
											<Option <% If objRS("TumorFoundType")="Bile Duct Cystadenocarcinoma" Then Response.Write "Selected"%>>Bile Duct Cystadenocarcinoma
											<Option <% If objRS("TumorFoundType")="Cholangiocarcinoma" Then Response.Write "Selected"%>>Cholangiocarcinoma
											<Option <% If objRS("TumorFoundType")="Hepatocellular Carcinoma" Then Response.Write "Selected"%>>Hepatocellular Carcinoma
											<Option <% If objRS("TumorFoundType")="Hepatoblastoma" Then Response.Write "Selected"%>>Hepatoblastoma
											<Option <% If objRS("TumorFoundType")="Angiosarcoma" Then Response.Write "Selected"%>>Angiosarcoma
											<Option <% If objRS("TumorFoundType")="Other Primary Liver Tumor" Then Response.Write "Selected"%>>Other Primary Liver Tumor
											</Select></td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td colspan="1" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td colspan="3" ><input type=text name="txtEBL" size=5 maxlength=10 value="<%=objRS("EBL")%>"> ccs</td>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was blood transfused?</td>
							<td>
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							<br>If Yes</td>
							<td colspan="2" >
								<table>
									<tr><td>PRBC</td>
										<td><input type=text name="txtPRBC" size=5 maxlength=10 value="<%=objRS("PRBC")%>">ccs</td>
									</tr>
									<tr><td>whole blood</td>
										<td><input type=text name="txtWholeBlood" size=5 maxlength=10 value="<%=objRS("WholeBlood")%>">ccs</td>
									</tr>
									<tr><td>FFP</td>
										<td><input type=text name="txtFFP" size=5 maxlength=10  value="<%=objRS("FFP")%>">ccs</td>
									</tr>
									<tr><td>Plts</td>
										<td><input type=text name="txtPlts" size=5 maxlength=10 value="<%=objRS("Plts")%>">ccs</td>
									</tr>
									<tr><td>Cell-Saver Blood</td>
										<td><input type=text name="txtCellSaver" size=5 maxlength=10 value="<%=objRS("CellSaver")%>">ccs</td>
									</tr>
									<tr><td>Cryoprecipitate</td>
										<td><input type=text name="txtCryoprecipit" size=5 maxlength=10 value="<%=objRS("Cryoprecipit")%>">ccs</td>
									</tr>
								</table>
							</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Amount of other fluids:
							Crystalloid
							<input type=text name="txtCrystalloid" size=5 maxlength=10 value="<%=objRS("Crystalloid")%>">ccs</td>
							<td bgcolor="#dbdbdb">Colloid
							<input type=text name="txtColloid" size=5 maxlength=10 value="<%=objRS("Colloid")%>">ccs
							Mannitol<input type=text name="txtMannitol" size=5 maxlength=10 value="<%=objRS("Mannitol")%>">g</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Drains?</td>
							<td >
							<input type=radio name=txtDrains value="Yes" <% If objRS("Drains")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtDrains value="No" <% If objRS("Drains")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb">If Yes, number of drains
							<input type=text name="txtNumberDrains" size=2 onBlur="checkNumeric(this,0,100,'','','');" maxlength=5 value="<%=objRS("NumberDrains")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Type of drains</td>
							<td >
							<Select name="txtTypeDrains">
											<Option <% If objRS("TypeDrains")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeDrains")="Hemovac" Then Response.Write "Selected"%>>Hemovac
											<Option <% If objRS("TypeDrains")="J.P." Then Response.Write "Selected"%>>J.P.
											<Option <% If objRS("TypeDrains")="Penrose" Then Response.Write "Selected"%>>Penrose
											<Option <% If objRS("TypeDrains")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Other:</td>
							<td ><textarea rows=3 cols=33 name="txtOtherDrain" ><%=objRS("OtherDrain")%></textarea></td>

					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Abdomen</td>
							<td >
							<Select name="txtAbdomen" >
											<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Abdomen")="closed" Then Response.Write "Selected"%>>closed
											<Option <% If objRS("Abdomen")="left open" Then Response.Write "Selected"%>>left open
											</Select></td>
							
							<td bgcolor="#dbdbdb" colspan="2">Packs left in abd.?
							<input type=radio name=txtPacksInAbd value="Yes" <% If objRS("PacksInAbd")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtPacksInAbd value="No" <% If objRS("PacksInAbd")="No" Then Response.Write "CHECKED"%>>No
							If Yes, number of packs
							<input type=text name="txtNumberPacks" size=1 onBlur="checkNumeric(this,0,100,'','','');" maxlength=5 value="<%=objRS("NumberPacks")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was the sponge and needle count correct?</td>
							<td >
							<input type=radio name=txtSpongeNeedleCount value="Yes" <% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
							<input type=radio name=txtSpongeNeedleCount value="No" <% If objRS("SpongeNeedleCount")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Specimen/s collected for path review:</td>
							<td colspan="2" ><textarea rows=3 cols=43 name="txtSpecimen"><%=objRS("Specimen")%></textarea></td>
							
					</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Condition of patient leaving OR</td>
							<td ><Select name="txtConditionOR">
											<Option <% If objRS("ConditionOR")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ConditionOR")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("ConditionOR")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td bgcolor="#dbdbdb">Disposition</td>
							<td ><Select name="txtDisposition">
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											</Select></td>
						</tr>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">TPNDependent</td>
							<td ><input type=radio name=txtTPNDependent value="Yes" <% If objRS("TPNDependent")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
							    <input type=radio name=txtTPNDependent value="No" <% If objRS("TPNDependent")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No</td>
							<td bgcolor="#dbdbdb">IV Dependent</td>
							<td ><input type=radio name=txtIVDependent value="Yes" <% If objRS("IVDependent")="Yes" Then Response.Write "CHECKED"%> ID="Radio9"> Yes
							    <input type=radio name=txtIVDependent value="No" <% If objRS("IVDependent")="No" Then Response.Write "CHECKED"%> ID="Radio10"> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Oral Feeding</td>
							<td ><input type=radio name=txtOralFeed value="Yes" <% If objRS("OralFeed")="Yes" Then Response.Write "CHECKED"%> ID="Radio11"> Yes
							    <input type=radio name=txtOralFeed value="No" <% If objRS("OralFeed")="No" Then Response.Write "CHECKED"%> ID="Radio12"> No</td>
							<td bgcolor="#dbdbdb">Tube Feed</td>
							<td ><input type=radio name=txtTubeFeed value="Yes" <% If objRS("TubeFeed")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
							    <input type=radio name=txtTubeFeed value="No" <% If objRS("TubeFeed")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No</td>
						</tr>	
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="15%"><p><font face="Arial Black">Protocols</font></p></td>
							<td width="55%" bgcolor="#dbdbdb">Is patient on any clinical research protocols?</td>
							<td width="30%"><input type=radio name=txtOnResearchProtocol value="Yes" <% If objRS("OnResearchProtocol")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtOnResearchProtocol value="No" <% If objRS("OnResearchProtocol")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Any tolerance induction technique used?</td>
							<td><input type=radio name=txtToleranceIndUsed value="Yes" <% If objRS("ToleranceIndUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtToleranceIndUsed value="No" <% If objRS("ToleranceIndUsed")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtToleranceIndUsed value="Unk" <% If objRS("ToleranceIndUsed")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
					</tr>

					<tr><td></td>
						<td colspan="2"><p><Font color="red">Add to the Protocol session the UW clinical protocols as determined by the attending surgeon for immunosuppression, CMV, HepB, Antifungal, or other.</font></p></td>
					</tr>
					</table>

					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the Organ Matching data of a selected KP Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Anesthesia = '"& Cstr(Request.Form("txtAnesthesia")) & "'"
					strSQL = strSQL & ", OtherAnesthesia = '"& Cstr(Request.Form("txtOtherAnesthesia")) & "'"
					strSQL = strSQL & ", CentralLines = '"& Cstr(Request.Form("txtCentralLines")) & "'"
					strSQL = strSQL & ", LineLocation = '"& Cstr(Request.Form("txtLineLocation")) & "'"
					strSQL = strSQL & ", OtherLocation = '"& Cstr(Request.Form("txtOtherLocation")) & "'"
					strSQL = strSQL & ", NormalFindings = '"& Cstr(Request.Form("txtNormalFindings")) & "'"
					strSQL = strSQL & ", Findings = '"& Cstr(Request.Form("txtFindings")) & "'"
					strSQL = strSQL & ", YesComplications = '"& Cstr(Request.Form("txtYesComplications")) & "'"
					strSQL = strSQL & ", Complications = '"& Cstr(Request.Form("txtComplications")) & "'"
					If Len(Request.Form("txtEBL"))=0 Then
						strSQL = strSQL & ", EBL = Null"
					Else
						strSQL = strSQL & ", EBL = "& Cint(Request.Form("txtEBL"))
					End If
					strSQL = strSQL & ", Transfused = '"& Cstr(Request.Form("txtTransfused")) & "'"
					If Len(Request.Form("txtPRBC"))=0 Then
						strSQL = strSQL & ", PRBC = Null"
					Else
						strSQL = strSQL & ", PRBC = "& Cint(Request.Form("txtPRBC"))
					End If
					If Len(Request.Form("txtWholeBlood"))=0 Then
						strSQL = strSQL & ", WholeBlood = Null"
					Else
						strSQL = strSQL & ", WholeBlood = "& Cint(Request.Form("txtWholeBlood"))
					End If
					If Len(Request.Form("txtFFP"))=0 Then
						strSQL = strSQL & ", FFP = Null"
					Else
						strSQL = strSQL & ", FFP = "& Cint(Request.Form("txtFFP"))
					End If
					If Len(Request.Form("txtPlts"))=0 Then
						strSQL = strSQL & ", Plts = Null"
					Else
						strSQL = strSQL & ", Plts = "& Cint(Request.Form("txtPlts"))
					End If
					If Len(Request.Form("txtCellSaver"))=0 Then
						strSQL = strSQL & ", CellSaver = Null"
					Else
						strSQL = strSQL & ", CellSaver = "& Cint(Request.Form("txtCellSaver"))
					End If
					If Len(Request.Form("txtCryoprecipit"))=0 Then
						strSQL = strSQL & ", Cryoprecipit = Null"
					Else
						strSQL = strSQL & ", Cryoprecipit = "& Cint(Request.Form("txtCryoprecipit"))
					End If

					If Len(Request.Form("txtCrystalloid"))=0 Then
						strSQL = strSQL & ", Crystalloid = Null"
					Else
						strSQL = strSQL & ", Crystalloid = "& Cint(Request.Form("txtCrystalloid"))
					End If
					If Len(Request.Form("txtColloid"))=0 Then
						strSQL = strSQL & ", Colloid = Null"
					Else
						strSQL = strSQL & ", Colloid = "& Cint(Request.Form("txtColloid"))
					End If
					strSQL = strSQL & ", Mannitol = '"& Cstr(Request.Form("txtMannitol"))& "'"
					
					strSQL = strSQL & ", Drains = '" &Cstr(Request.Form("txtDrains")) & "'"
					If Len(Request.Form("txtNumberDrains"))=0 Then
						strSQL = strSQL & ", NumberDrains = Null"
					Else
						strSQL = strSQL & ", NumberDrains = "& Cint(Request.Form("txtNumberDrains"))
					End If
					strSQL = strSQL & ", TypeDrains = '" &Cstr(Request.Form("txtTypeDrains")) & "'"
					strSQL = strSQL & ", Abdomen = '" &Cstr(Request.Form("txtAbdomen")) & "'"
					strSQL = strSQL & ", PacksInAbd = '"& Cstr(Request.Form("txtPacksInAbd")) & "'"
					If Len(Request.Form("txtNumberPacks"))=0 Then
						strSQL = strSQL & ", NumberPacks = Null"
					Else
						strSQL = strSQL & ", NumberPacks = "& Cint(Request.Form("txtNumberPacks"))
					End If
					strSQL = strSQL & ", SpongeNeedleCount = '"& Cstr(Request.Form("txtSpongeNeedleCount")) & "'"
					strSQL = strSQL & ", ConditionOR = '"& Cstr(Request.Form("txtConditionOR")) & "'"
					strSQL = strSQL & ", Disposition = '"& Cstr(Request.Form("txtDisposition")) & "'"
					strSQL = strSQL & ", OnResearchProtocol = '"& Cstr(Request.Form("txtOnResearchProtocol")) & "'"
					strSQL = strSQL & ", Specimen = '"& Cstr(Request.Form("txtSpecimen")) & "'"
					strSQL = strSQL & ", ToleranceIndUsed = '"& Cstr(Request.Form("txtToleranceIndUsed")) & "'"
					strSQL = strSQL & ", IncidentTumorFound = '"& Cstr(Request.Form("txtIncidentTumorFound")) & "'"
					strSQL = strSQL & ", TumorFoundType = '"& Cstr(Request.Form("txtTumorFoundType")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
					strSQL = "UPDATE OtherProc SET "

					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Complication = '"& Cstr(Request.Form("txtComplications")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&Request.Form("TxDate")&"'"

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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qKPTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="surgManagt.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="KType" value="<%=objRS("KidneyType")%>">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
									<input type="hidden" name="PType" value="<%=objRS("PancreasType")%>">
									<input type="hidden" name="DIsletNumber" value="<%=objRS("NumberIsletDonors")%>">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%></font></p></td>
							<%ElseIf Len(objRS("KidneyType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Kidney "&objRS("KidneyType")%></font></p></td>
							<%ElseIf Len(objRS("PancreasType"))>0 Then %>
							<td><p>Organ: <font color="Red"><%="Pancreas "& objRS("PancreasType")%></font></p></td>
							<%End If%>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *all KP possibilities
' *******************************************************************************************************
				%>
				<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="17%"><p><font face="Arial Black">Surgical Management</font></p></td>
							<td width="22%" bgcolor="#dbdbdb">Anesthesia</td>
							<td width="23%"><Select name="txtAnesthesia">
											<Option <% If objRS("Anesthesia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Anesthesia")="General" Then Response.Write "Selected"%>>General
											<Option <% If objRS("Anesthesia")="Epidural" Then Response.Write "Selected"%>>Epidural
											<Option <% If objRS("Anesthesia")="Regional block" Then Response.Write "Selected"%>>Regional block
											<Option <% If objRS("Anesthesia")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="9%" bgcolor="#dbdbdb">Specify:</td>
							<td width="29%"><textarea rows=3 cols=33 name="txtOtherAnesthesia"><%=objRS("OtherAnesthesia")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Central lines?</td>
							<td colspan="2">
							<input type=radio name=txtCentralLines value="Yes" <% If objRS("CentralLines")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtCentralLines value="No" <% If objRS("CentralLines")="No" Then Response.Write "CHECKED"%>> No
							If Yes, location</td>
							<td ><Select name="txtLineLocation">
											<Option <% If objRS("LineLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LineLocation")="Left subclavian" Then Response.Write "Selected"%>>Left subclavian
											<Option <% If objRS("LineLocation")="Right subclavian" Then Response.Write "Selected"%>>Right subclavian
											<Option <% If objRS("LineLocation")="Left internal jugular" Then Response.Write "Selected"%>>Left internal jugular
											<Option <% If objRS("LineLocation")="Right internal jugular" Then Response.Write "Selected"%>>Right internal jugular
											<Option <% If objRS("LineLocation")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td></td>
							<td bgcolor="#dbdbdb">Other location</td>
							<td colspan="2"><textarea rows=3 cols=43 name="txtOtherLocation" ID="Textarea1"><%=objRS("OtherLocation")%></textarea></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Findings: Normal?</td>
							<td >
							<input type=radio name=txtNormalFindings value="Yes" <% If objRS("NormalFindings")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtNormalFindings value="No" <% If objRS("NormalFindings")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If No,</td>
							<td ><textarea rows=5 cols=33 name="txtFindings"><%=objRS("Findings")%></textarea></td>
						</tr>
						<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Complications?</td>
							<td >
							<input type=radio name=txtYesComplications value="Yes" <% If objRS("YesComplications")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtYesComplications value="No" <% If objRS("YesComplications")="No" Then Response.Write "CHECKED"%>>No</td>
							<td bgcolor="#dbdbdb">If Yes,</td>
							<td ><textarea rows=3 cols=33 name="txtComplications"><%=objRS("Complications")%></textarea></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Tumor found at time of tx?</td>
							<td colspan="3">
							<input type=radio name=txtIncidentTumorFound value="Yes" <% If objRS("IncidentTumorFound")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtIncidentTumorFound value="No" <% If objRS("IncidentTumorFound")="No" Then Response.Write "CHECKED"%>>No
							<input type=radio name=txtIncidentTumorFound value="Unk" <% If objRS("IncidentTumorFound")="Unk" Then Response.Write "CHECKED"%>>Unk
							<font color="Purple">If Yes,</font>
							 <Select name=txtTumorFoundType>
											<Option <% If objRS("TumorFoundType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TumorFoundType")="Adenoma" Then Response.Write "Selected"%>>Adenoma
											<Option <% If objRS("TumorFoundType")="Carcinoid" Then Response.Write "Selected"%>>Carcinoid
											<Option <% If objRS("TumorFoundType")="Oncocytoma" Then Response.Write "Selected"%>>Oncocytoma
											<Option <% If objRS("TumorFoundType")="Renal Cell Carcinoma" Then Response.Write "Selected"%>>Renal Cell Carcinoma
											<Option <% If objRS("TumorFoundType")="Transitional Cell Carcinoma" Then Response.Write "Selected"%>>Transitional Cell Carcinoma
											<Option <% If objRS("TumorFoundType")="Other Primary Kidney Tumor" Then Response.Write "Selected"%>>Other Primary Kidney Tumor
											</Select></td>
					</tr>

					<tr></tr>
						<tr><td></td>
							<td colspan="1" bgcolor="#dbdbdb">Estimated Blood Loss</td>
							<td colspan="3" ><input type=text name="txtEBL" size=5 maxlength=10 value="<%=objRS("EBL")%>"> ccs</td>
					<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Was blood transfused?</td>
							<td >
							<input type=radio name=txtTransfused value="Yes" <% If objRS("Transfused")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtTransfused value="No" <% If objRS("Transfused")="No" Then Response.Write "CHECKED"%>>No
							<br> If Yes,</td>
							<td colspan="2" ><table>
									<tr><td>PRBC</td>
										<td><input type=text name="txtPRBC" size=5 maxlength=10 value="<%=objRS("PRBC")%>">ccs</td>
									</tr>
									<tr><td>whole blood</td>
										<td><input type=text name="txtWholeBlood" size=5 maxlength=10 value="<%=objRS("WholeBlood")%>">ccs</td>
									</tr>
									<tr><td>FFP</td>
										<td><input type=text name="txtFFP" size=5 maxlength=10  value="<%=objRS("FFP")%>">ccs</td>
									</tr>
									<tr><td>Plts</td>
										<td><input type=text name="txtPlts" size=5 maxlength=10 value="<%=objRS("Plts")%>">ccs</td>
									</tr>
									<tr><td>Cell-Saver Blood</td>
										<td><input type=text name="txtCellSaver" size=5 maxlength=10 value="<%=objRS("CellSaver")%>">ccs</td>
									</tr>
									<tr><td>Cryoprecipitate</td>
										<td><input type=text name="txtCryoprecipit" size=5 maxlength=10 value="<%=objRS("Cryoprecipit")%>">ccs</td>
									</tr>
								</table>
							</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Amount of other fluids:
							Crystalloid
							<input type=text name="txtCrystalloid" size=5 maxlength=10 value="<%=objRS("Crystalloid")%>">ccs</td>
							<td bgcolor="#dbdbdb">Colloid
							<input type=text name="txtColloid" size=5 maxlength=10 value="<%=objRS("Colloid")%>">ccs
						Mannitol<input type=text name="txtMannitol" size=5 maxlength=10 value="<%=objRS("Mannitol")%>">g</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Drains?</td>
							<td >
							<input type=radio name=txtDrains value="Yes" <% If objRS("Drains")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtDrains value="No" <% If objRS("Drains")="No" Then Response.Write "CHECKED"%>> No</td>
							<td colspan="2" bgcolor="#dbdbdb">If Yes, number of drains
							<input type=text name="txtNumberDrains" size=2 value="<%=objRS("NumberDrains")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Type of drains</td>
							<td colspan="3">
							<input type=text name="txtTypeDrains" size=80 value="<%=objRS("TypeDrains")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td bgcolor="#dbdbdb">Abdomen</td>
							<td >
							<Select name="txtAbdomen" ID="Select1">
											<Option <% If objRS("Abdomen")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Abdomen")="closed" Then Response.Write "Selected"%>>closed
											<Option <% If objRS("Abdomen")="left open" Then Response.Write "Selected"%>>left open
											</Select></td>
							
							<td bgcolor="#dbdbdb" colspan="2">Packs left in abd.?
							<input type=radio name=txtPacksInAbd value="Yes" <% If objRS("PacksInAbd")="Yes" Then Response.Write "CHECKED"%>>Yes
							<input type=radio name=txtPacksInAbd value="No" <% If objRS("PacksInAbd")="No" Then Response.Write "CHECKED"%>>No
							If Yes, number of packs
							<input type=text name="txtNumberPacks" size=1 onBlur="checkNumeric(this,0,100,'','','');" maxlength=5 value="<%=objRS("NumberPacks")%>"></td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="3" bgcolor="#dbdbdb">Was the sponge and needle count correct?</td>
							<td >
							<input type=radio name=txtSpongeNeedleCount value="Yes" <% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
							<input type=radio name=txtSpongeNeedleCountvalue="No" <% If objRS("SpongeNeedleCount")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No</td>
					</tr>
					<tr></tr>
					<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Specimen/s collected for path review:</td>
							<td colspan="2" ><textarea rows=3 cols=43 name="txtSpecimen" ID="Textarea2"><%=objRS("Specimen")%></textarea></td>
							
					</tr>
					<tr></tr>
					
						<tr><td></td>
							<td bgcolor="#dbdbdb">Condition of patient leaving OR</td>
							<td ><Select name="txtConditionOR">
											<Option <% If objRS("ConditionOR")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ConditionOR")="Stable" Then Response.Write "Selected"%>>Stable
											<Option <% If objRS("ConditionOR")="Unstable" Then Response.Write "Selected"%>>Unstable
											</Select></td>
							<td bgcolor="#dbdbdb">Disposition</td>
							<td ><Select name="txtDisposition">
											<Option <% If objRS("Disposition")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Disposition")="Recovery room" Then Response.Write "Selected"%>>Recovery room
											<Option <% If objRS("Disposition")="ICU" Then Response.Write "Selected"%>>ICU
											</Select></td>
						</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr><td width="15%"><p><font face="Arial Black">Protocols</font></p></td>
							<td width="55%" bgcolor="#dbdbdb">Is patient on any clinical research protocols?</td>
							<td width="30%"><input type=radio name=txtOnResearchProtocol value="Yes" <% If objRS("OnResearchProtocol")="Yes" Then Response.Write "CHECKED"%>> Yes
											<input type=radio name=txtOnResearchProtocol value="No" <% If objRS("OnResearchProtocol")="No" Then Response.Write "CHECKED"%>> No</td>

					</tr>
					<tr></tr>
					<tr><td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Any tolerance induction technique used?</td>
							<td><input type=radio name=txtToleranceIndUsed value="Yes" <% If objRS("ToleranceIndUsed")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtToleranceIndUsed value="No" <% If objRS("ToleranceIndUsed")="No" Then Response.Write "CHECKED"%>> No
							<input type=radio name=txtToleranceIndUsed value="Unk" <% If objRS("ToleranceIndUsed")="Unk" Then Response.Write "CHECKED"%>> Unk</td>
					</tr>

					<tr><td></td>
						<td colspan="2"><p><Font color="red">Add to the Protocol session the UW clinical protocols as determined by the attending surgeon for immunosuppression, CMV, HepB, Antifungal, or other.</font></p></td>
					</tr>
					</table>
					<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the Surgical management data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then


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

