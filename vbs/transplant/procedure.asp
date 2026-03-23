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
                    
                    If Session("user_id")="mpeccoud"  then
					FullAccess= True
					End If
					
					UserRS.Close
					Set UserRS=Nothing
' *******************************************************************************************************
' * Step1: Display the Procedure data of a selected patient liver recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and objRS2("Organ")="Liver" Then
			'Update requested from procedure.asp'
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", LIncision = '"& Cstr(Request.Form("txtLIncision")) & "'"
					strSQL = strSQL & ", LOtherIncision = '"& Cstr(Request.Form("txtLOtherIncision")) & "'"
					strSQL = strSQL & ", BileManagt = '"& Cstr(Request.Form("txtBileManagt")) & "'"
					strSQL = strSQL & ", StentBileManagt = '"& Cstr(Request.Form("txtStentBileManagt")) & "'"
					strSQL = strSQL & ", RemovalBileManagt = '"& Cstr(Request.Form("txtRemovalBileManagt")) & "'"
					strSQL = strSQL & ", LVenousManagt = '"& Cstr(Request.Form("txtLVenousManagt")) & "'"
					strSQL = strSQL & ", LVenousExtensionGraft = '"& Cstr(Request.Form("txtLVenousExtensionGraft")) & "'"
					strSQL = strSQL & ", LArterialManagt = '"& Cstr(Request.Form("txtLArterialManagt")) & "'"
					strSQL = strSQL & ", LArterialExtensionGraft = '"& Cstr(Request.Form("txtLArterialExtensionGraft")) & "'"
					strSQL = strSQL & ", LVeinManagt = '"& Cstr(Request.Form("txtLVeinManagt")) & "'"
					strSQL = strSQL & ", LOtherVeinManagt = '"& Cstr(Request.Form("txtLOtherVeinManagt")) & "'"
					strSQL = strSQL & ", IOpDialysis = '"& Cstr(Request.Form("txtIOpDialysis")) & "'"
					strSQL = strSQL & ", IOpDialysisDetail = '"& Cstr(newstr(Request.Form("txtIOpDialysisDetail"))) & "'"
					strSQL = strSQL & ", LLocationReperfusion = '"& Cstr(Request.Form("txtLLocationReperfusion")) & "'"
					strSQL = strSQL & ", LSpeedReperfusion = '"& Cstr(Request.Form("txtLSpeedReperfusion")) & "'"
					strSQL = strSQL & ", MakingBile = '"& Cstr(Request.Form("txtMakingBile")) & "'"
					If Len(Request.Form("txtBypassFlow"))=0 Then
						strSQL = strSQL & ", BypassFlow = Null"
					Else
						strSQL = strSQL & ", BypassFlow = "& CDbl(Request.Form("txtBypassFlow"))
					End If
					If Len(Request.Form("txtArteryFlow"))=0 Then
						strSQL = strSQL & ", ArteryFlow = Null"
					Else
						strSQL = strSQL & ", ArteryFlow = "& CDbl(Request.Form("txtArteryFlow"))
					End If
					If Len(Request.Form("txtVeinFlow"))=0 Then
						strSQL = strSQL & ", VeinFlow = Null"
					Else
						strSQL = strSQL & ", VeinFlow = "& CDbl(Request.Form("txtVeinFlow"))
					End If
					If Len(Request.Form("txtCVP"))=0 Then
						strSQL = strSQL & ", CVP = Null"
					Else
						strSQL = strSQL & ", CVP = "& CDbl(Request.Form("txtCVP"))
					End If
					If Len(Request.Form("txtSVR"))=0 Then
						strSQL = strSQL & ", SVR = Null"
					Else
						strSQL = strSQL & ", SVR = "& CDbl(Request.Form("txtSVR"))
					End If
					strSQL = strSQL & ", BPSytolic = '"& Cstr(Request.Form("txtBPSytolic")) & "'"
					If Len(Request.Form("txtArteryPressure"))=0 Then
						strSQL = strSQL & ", ArteryPressure = Null"
					Else
						strSQL = strSQL & ", ArteryPressure = "& CDbl(Request.Form("txtArteryPressure"))
					End If
					If Len(Request.Form("txtHeartRate"))=0 Then
						strSQL = strSQL & ", HeartRate = Null"
					Else
						strSQL = strSQL & ", HeartRate = "& CInt(Request.Form("txtHeartRate"))
					End If
					If Len(Request.Form("txtCardiacIndex"))=0 Then
						strSQL = strSQL & ", CardiacIndex = Null"
					Else
						strSQL = strSQL & ", CardiacIndex = "& CDbl(Request.Form("txtCardiacIndex"))
					End If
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

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					strSQL = strSQL & ", Proc2Description = '"& Cstr(newstr(Request.Form("txtProc2Description"))) & "'"
					If Len(Request.Form("txtProc3"))=0 Then
						strSQL = strSQL & ", Proc3 = Null "
					Else strSQL = strSQL & ", Proc3 = " &Cstr(Request.Form("txtProc3")) & " "
					End If
					strSQL = strSQL & ", Proc3Description = '"& Cstr(newstr(Request.Form("txtProc3Description"))) & "'"
					If Len(Request.Form("txtProc4"))=0 Then
						strSQL = strSQL & ", Proc4 = Null "
					Else strSQL = strSQL & ", Proc4 = " &Cstr(Request.Form("txtProc4")) & " "
					End If
					strSQL = strSQL & ", Proc4Description = '"& Cstr(newstr(Request.Form("txtProc4Description"))) & "'"
					strSQL = strSQL & ", ProcOtherDescription = '"& Cstr(newstr(Request.Form("txtProcOtherDescription"))) & "'"
					strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"))) & "'"
					
					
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
							<td><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
									</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
<%' *******************************************************************************************************
' *all possibilities: Cadaveric or living Liver
' *******************************************************************************************************
%>			<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="14%"><p><font face="Arial Black">Liver Recipient Procedure</font></p></td>
							<td width="17%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3

							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where LTxProcedure=1 ORDER BY CPTText", Oconn, 1, 3%>

							<td width="69%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3	%>
							<td colspan="2"><select name=txtProc4 >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>
						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr>
							<td  width="14%"></td>
							<td width="24%" bgcolor="#dbdbdb">Surgical Incision</td>
							<td width="30%"><Select name="txtLIncision">
											<Option <% If objRS("LIncision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LIncision")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("LIncision")="Bilateral upper abdominal" Then Response.Write "Selected"%>>Bilateral upper abdominal
											<Option <% If objRS("LIncision")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="12%" bgcolor="#dbdbdb">Specify:</td>
							<td width="20%"><input type=text name="txtLOtherIncision" size=20 maxlength=50 value="<%=objRS("LOtherIncision")%>"></td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Bile duct management</td>
							<td><Select name=txtBileManagt>
											<Option <% If objRS("BileManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BileManagt")="Duct to duct" Then Response.Write "Selected"%>>Duct to duct
											<Option <% If objRS("BileManagt")="Duct to bowel" Then Response.Write "Selected"%>>Duct to bowel
											</Select></td>
							<td ></td>
							<td ></td>

						</tr>
						<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Tube used</td>
							<td><Select name=txtStentBileManagt>
											<Option <% If objRS("StentBileManagt")="None" Then Response.Write "Selected"%>>None
											<Option <% If objRS("StentBileManagt")="Stent" Then Response.Write "Selected"%>>Stent
											<Option <% If objRS("StentBileManagt")="T-tube" Then Response.Write "Selected"%>>T-tube
											<Option <% If objRS("StentBileManagt")="Both Stent and T-tube" Then Response.Write "Selected"%>>Both Stent and T-tube
											</Select></td>
							<td bgcolor="#dbdbdb">Tube removal</td>
							<td><Select name=txtRemovalBileManagt>
											<Option <% If objRS("RemovalBileManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RemovalBileManagt")="Stent removal" Then Response.Write "Selected"%>>Stent removal
											<Option <% If objRS("RemovalBileManagt")="ERCP" Then Response.Write "Selected"%>>ERCP
											<Option <% If objRS("RemovalBileManagt")="T-tube pull" Then Response.Write "Selected"%>>T-tube pull
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td rowspan="2" bgcolor="#dbdbdb">Portal vein management</td>
							<td colspan="3" ><Select name=txtLVenousManagt>
											<Option <% If objRS("LVenousManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LVenousManagt")="Portal vein" Then Response.Write "Selected"%>>Portal vein
											<Option <% If objRS("LVenousManagt")="SMV" Then Response.Write "Selected"%>>SMV
											<Option <% If objRS("LVenousManagt")="Splenic" Then Response.Write "Selected"%>>Splenic
											<Option <% If objRS("LVenousManagt")="Confluence of SMV and splenic" Then Response.Write "Selected"%>>Confluence of SMV and splenic
											<Option <% If objRS("LVenousManagt")="Renal vein" Then Response.Write "Selected"%>>Renal vein
											<Option <% If objRS("LVenousManagt")="IVC" Then Response.Write "Selected"%>>IVC
											<Option <% If objRS("LVenousManagt")="Collateral" Then Response.Write "Selected"%>>Collateral
											<Option <% If objRS("LVenousManagt")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>
						<tr><td></td>
							<td colspan="3" >
							Extension graft required?
							<input type=radio name=txtLVenousExtensionGraft value="Yes" <% If objRS("LVenousExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtLVenousExtensionGraft value="No" <% If objRS("LVenousExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td rowspan="2" bgcolor="#dbdbdb">Hepatic artery management</td>
							<td colspan="3" ><Select name=txtLArterialManagt>
											<Option <% If objRS("LArterialManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LArterialManagt")="Left hepatic" Then Response.Write "Selected"%>>Left hepatic
											<Option <% If objRS("LArterialManagt")="Right hepatic" Then Response.Write "Selected"%>>Right hepatic
											<Option <% If objRS("LArterialManagt")="Bifurcation right and left hepatic" Then Response.Write "Selected"%>>Bifurcation right and left hepatic
											<Option <% If objRS("LArterialManagt")="Proper hepatic" Then Response.Write "Selected"%>>Proper hepatic
											<Option <% If objRS("LArterialManagt")="Confluence of g.d.a. and proper hepatic" Then Response.Write "Selected"%>>Confluence of g.d.a. and proper hepatic
											<Option <% If objRS("LArterialManagt")="Common hepatic" Then Response.Write "Selected"%>>Common hepatic
											<Option <% If objRS("LArterialManagt")="Confluence of common hepatic and splenic" Then Response.Write "Selected"%>>Confluence of common hepatic and splenic
											<Option <% If objRS("LArterialManagt")="Celiac trunk" Then Response.Write "Selected"%>>Celiac trunk
											<Option <% If objRS("LArterialManagt")="Supraceliac aorta" Then Response.Write "Selected"%>>Supraceliac aorta
											<Option <% If objRS("LArterialManagt")="Infrarenal aorta" Then Response.Write "Selected"%>>Infrarenal aorta
											<Option <% If objRS("LArterialManagt")="Common iliacs" Then Response.Write "Selected"%>>Common iliacs
											<Option <% If objRS("LArterialManagt")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>
						<tr><td></td>
							<td colspan="3" >
							Extension graft required?
							<input type=radio name=txtLArterialExtensionGraft value="Yes" <% If objRS("LArterialExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtLArterialExtensionGraft value="No" <% If objRS("LArterialExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td ></td>
							<td bgcolor="#dbdbdb">Hepatic vein managmt</td>
							<td><Select name=txtLVeinManagt>
											<Option <% If objRS("LVeinManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LVeinManagt")="End to Side(Pittsburgh)" Then Response.Write "Selected"%>>End to Side(Pittsburgh)
											<Option <% If objRS("LVeinManagt")="End to Side(Triangulated)" Then Response.Write "Selected"%>>End to Side(Triangulated)
											<Option <% If objRS("LVeinManagt")="Piggy back(side to side)" or objRS("LVeinManagt")="Side to Side(Belghiti)" Then Response.Write "Selected"%>>Side to Side(Belghiti)
											<Option <% If objRS("LVeinManagt")="End to end" or objRS("LVeinManagt")="End to End(Bi-caval)" Then Response.Write "Selected"%>>End to End(Bi-caval)
											<Option <% If objRS("LVeinManagt")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td>Other:</td>
							<td ><input type=text name="txtLOtherVeinManagt" size=20 maxlength=50 value="<%=objRS("LOtherVeinManagt")%>" ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
						    <td bgcolor="#dbdbdb">Intra-operative dialysis</td>
							<td colspan="3" >		<input type=radio name=txtIOpDialysis value="Yes" <% If objRS("IOpDialysis")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtIOpDialysis value="No" <% If objRS("IOpDialysis")="No" Then Response.Write "CHECKED"%>> No
							<input type=text name="txtIOpDialysisDetail" size=43 maxlength=500 value="<%=objRS("IOpDialysisDetail")%>" ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Liver reperfusion</td>
							<td ><Select name=txtLLocationReperfusion>
											<Option <% If objRS("LLocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LLocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("LLocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("LLocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txtLSpeedReperfusion>
											<Option <% If objRS("LSpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LSpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("LSpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("LSpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Liver function at closing </td>
							<td colspan="2"> Making bile?
							<input type=radio name=txtMakingBile value="Yes" <% If objRS("MakingBile")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMakingBile value="No" <% If objRS("MakingBile")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
				</table>
				<hr>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="10%"><p><font face="Arial Black">Flows</font></p></td>
							<td width="27%" bgcolor="#dbdbdb">Average veno-veno bypass</td>
							<td width="13%"><input type=text name="txtBypassFlow" size=4 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("BypassFlow")%>">l/min</td>
							<td width="14%" bgcolor="#dbdbdb">Hepatic artery</td>
							<td width="13%"><input type=text name="txtArteryFlow" size=4 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("ArteryFlow")%>">ml/min</td>
							<td width="10%" bgcolor="#dbdbdb">Portal vein</td>
							<td width="13%"><input type=text name="txtVeinFlow" size=4 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("VeinFlow")%>">l/min</td>
						</tr>
						<tr></tr>
				</table>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td></td>
							<td colspan="8" bgcolor="#dbdbdb">Parameters time of flow measurements:</td>
						</tr>
						<tr></tr>
						<tr>
							<td width="10%"></td>
							<td width="10%" bgcolor="#dbdbdb">CVP</td>
							<td width="6%"><input type=text name="txtCVP" size=3 maxlength=7 value="<%=objRS("CVP")%>"></td>
							<td width="10%" bgcolor="#dbdbdb">SVR</td>
							<td width="6%"><input type=text name="txtSVR" size=3 maxlength=7 value="<%=objRS("SVR")%>"></td>
							<td width="20%" bgcolor="#dbdbdb">Blood pressure sytolic/diastolic</td>
							<td width="11%"><input type=text name="txtBPSytolic" size=7 maxlength=7 value="<%=objRS("BPSytolic")%>"></td>
							<td width="20%" bgcolor="#dbdbdb">Mean arterial pressure</td>
							<td width="7%"><input type=text name="txtArteryPressure" size=4 maxlength=7 value="<%=objRS("ArteryPressure")%>"></td>
							</tr>
						<tr></tr>
						<tr>
							<td width="10%"></td>
							<td  bgcolor="#dbdbdb">Cardiac index</td>
							<td><input type=text name="txtCardiacIndex" size=3 maxlength=7 value="<%=objRS("CardiacIndex")%>"></td>
							<td  bgcolor="#dbdbdb">Heart rate</td>
							<td ><input type=text name="txtHeartRate" size=3 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("HeartRate")%>">BPM</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr></tr>
				</table>
			<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the Procedure data of a selected patient intestine recipient from scroll bar
' *******************************************************************************************************
			elseIf not objRS2("PatientType")="Donor" and objRS2("Organ")="Intestine" Then
			'Update requested from procedure.asp'
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxIClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", IIncision = '"& Cstr(Request.Form("txtIIncision")) & "'"
					strSQL = strSQL & ", IOtherIncision = '"& Cstr(Request.Form("txtIOtherIncision")) & "'"
					strSQL = strSQL & ", IVenousDrainage = '"& Cstr(Request.Form("txtIVenousDrainage")) & "'"
					strSQL = strSQL & ", VisceraVenousDrainage = '"& Cstr(Request.Form("txtVisceraVenousDrainage")) & "'"
					strSQL = strSQL & ", ILocationReperfusion = '"& Cstr(Request.Form("txtILocationReperfusion")) & "'"
					strSQL = strSQL & ", ISpeedReperfusion = '"& Cstr(Request.Form("txtISpeedReperfusion")) & "'"
					
					
					If Len(Request.Form("txtCVP"))=0 Then
						strSQL = strSQL & ", CVP = Null"
					Else
						strSQL = strSQL & ", CVP = "& CDbl(Request.Form("txtCVP"))
					End If
					If Len(Request.Form("txtSVR"))=0 Then
						strSQL = strSQL & ", SVR = Null"
					Else
						strSQL = strSQL & ", SVR = "& CDbl(Request.Form("txtSVR"))
					End If
					strSQL = strSQL & ", BPSytolic = '"& Cstr(Request.Form("txtBPSytolic")) & "'"
					If Len(Request.Form("txtArteryPressure"))=0 Then
						strSQL = strSQL & ", ArteryPressure = Null"
					Else
						strSQL = strSQL & ", ArteryPressure = "& CDbl(Request.Form("txtArteryPressure"))
					End If
					If Len(Request.Form("txtHeartRate"))=0 Then
						strSQL = strSQL & ", HeartRate = Null"
					Else
						strSQL = strSQL & ", HeartRate = "& CInt(Request.Form("txtHeartRate"))
					End If
					If Len(Request.Form("txtCardiacIndex"))=0 Then
						strSQL = strSQL & ", CardiacIndex = Null"
					Else
						strSQL = strSQL & ", CardiacIndex = "& CDbl(Request.Form("txtCardiacIndex"))
					End If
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

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					If Len(Request.Form("txtProc3"))=0 Then
						strSQL = strSQL & ", Proc3 = Null "
					Else strSQL = strSQL & ", Proc3 = " &Cstr(Request.Form("txtProc3")) & " "
					End If
					If Len(Request.Form("txtProc4"))=0 Then
						strSQL = strSQL & ", Proc4 = Null "
					Else strSQL = strSQL & ", Proc4 = " &Cstr(Request.Form("txtProc4")) & " "
					End If
					strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"))) & "'"
					strSQL = strSQL & ", Proc2Description = '"& Cstr(newstr(Request.Form("txtProc2Description"))) & "'"
					strSQL = strSQL & ", Proc3Description = '"& Cstr(newstr(Request.Form("txtProc3Description"))) & "'"
					strSQL = strSQL & ", Proc4Description = '"& Cstr(newstr(Request.Form("txtProc4Description"))) & "'"
					strSQL = strSQL & ", ProcOtherDescription = '"& Cstr(newstr(Request.Form("txtProcOtherDescription"))) & "'"
					
					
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
							<td><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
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
							<td width="14%"><p><font face="Arial Black">Intestine Recipient Procedure</font></p></td>
							<td width="17%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3

							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where ITxProcedure=1 ORDER BY CPTText", Oconn, 1, 3%>

							<td width="69%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3	%>
							<td colspan="2"><select name=txtProc4 >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<tr></tr>
							<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>
						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr></tr>
							<tr>
							<td  width="14%"></td>
							<td width="24%" bgcolor="#dbdbdb">Surgical Incision</td>
							<td width="30%"><Select name="txtIIncision">
											<Option <% If objRS("IIncision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IIncision")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("IIncision")="Bilateral upper abdominal" Then Response.Write "Selected"%>>Bilateral upper abdominal
											<Option <% If objRS("IIncision")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="12%" bgcolor="#dbdbdb">Specify:</td>
							<td width="20%"><input type=text name="txtIOtherIncision" size=20 maxlength=50 value="<%=objRS("IOtherIncision")%>"></td>
						</tr>
						<tr></tr>
						
						<tr><td></td>
							<td rowspan="2" bgcolor="#dbdbdb">Intestine Venous Drainage</td>
							<td colspan="3" ><Select name=txtIVenousDrainage>
											<Option <% If objRS("IVenousDrainage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("IVenousDrainage")="Portal" Then Response.Write "Selected"%>>Portal
											<Option <% If objRS("IVenousDrainage")="Systemic" Then Response.Write "Selected"%>>Systemic
											</Select></td>
						</tr>
						
						<tr></tr>
						<tr><td></td>
							<td rowspan="2" bgcolor="#dbdbdb">Native Viscera Venous Drainage</td>
							<td colspan="3" ><Select name=txtVisceraVenousDrainage>
											<Option <% If objRS("VisceraVenousDrainage")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("VisceraVenousDrainage")="Portal" Then Response.Write "Selected"%>>Portal
											<Option <% If objRS("VisceraVenousDrainage")="Systemic" Then Response.Write "Selected"%>>Systemic
											</Select></td>
						</tr>
						
						
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Intestine reperfusion</td>
							<td ><Select name=txtILocationReperfusion>
											<Option <% If objRS("ILocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ILocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("ILocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("ILocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txtISpeedReperfusion>
											<Option <% If objRS("ISpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ISpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("ISpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("ISpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						
				</table>
				<hr>
				
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td></td>
							<td colspan="8" bgcolor="#dbdbdb">Parameters time of flow:</td>
						</tr>
						<tr></tr>
						<tr>
							<td width="10%"></td>
							<td width="10%" bgcolor="#dbdbdb">CVP</td>
							<td width="6%"><input type=text name="txtCVP" size=3 maxlength=7 value="<%=objRS("CVP")%>"></td>
							<td width="10%" bgcolor="#dbdbdb">SVR</td>
							<td width="6%"><input type=text name="txtSVR" size=3 maxlength=7 value="<%=objRS("SVR")%>"></td>
							<td width="20%" bgcolor="#dbdbdb">Blood pressure sytolic/diastolic</td>
							<td width="11%"><input type=text name="txtBPSytolic" size=7 maxlength=7 value="<%=objRS("BPSytolic")%>"></td>
							<td width="20%" bgcolor="#dbdbdb">Mean arterial pressure</td>
							<td width="7%"><input type=text name="txtArteryPressure" size=4 maxlength=7 value="<%=objRS("ArteryPressure")%>"></td>
							</tr>
						<tr></tr>
						<tr>
							<td width="10%"></td>
							<td  bgcolor="#dbdbdb">Cardiac index</td>
							<td><input type=text name="txtCardiacIndex" size=3 maxlength=7 value="<%=objRS("CardiacIndex")%>"></td>
							<td  bgcolor="#dbdbdb">Heart rate</td>
							<td ><input type=text name="txtHeartRate" size=3 onBlur="checkNumeric(this,0,1000,'','.','');" maxlength=7 value="<%=objRS("HeartRate")%>">BPM</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
						</tr>
						<tr></tr>
				</table>
			<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess  then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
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
				'Update requested from procedure.asp'
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE OtherProc SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtProc1"))=0 Then
						strSQL = strSQL & ", Proc1 = Null "
					Else strSQL = strSQL & ", Proc1 = " &Cstr(Request.Form("txtProc1")) & " "
					End If
					If Len(Request.Form("txtProc2"))=0 Then
						strSQL = strSQL & ", Proc2 = Null "
					Else strSQL = strSQL & ", Proc2 = " &Cstr(Request.Form("txtProc2")) & " "
					End If
					If Len(Request.Form("txtProc3"))=0 Then
						strSQL = strSQL & ", Proc3 = Null "
					Else strSQL = strSQL & ", Proc3 = " &Cstr(Request.Form("txtProc3")) & " "
					End If
					If Len(Request.Form("txtProc4"))=0 Then
						strSQL = strSQL & ", Proc4 = Null "
					Else strSQL = strSQL & ", Proc4 = " &Cstr(Request.Form("txtProc4")) & " "
					End If
					strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"))) & "'"
					strSQL = strSQL & ", Proc2Description = '"& Cstr(newstr(Request.Form("txtProc2Description"))) & "'"
					strSQL = strSQL & ", Proc3Description = '"& Cstr(newstr(Request.Form("txtProc3Description"))) & "'"
					strSQL = strSQL & ", Proc4Description = '"& Cstr(newstr(Request.Form("txtProc4Description"))) & "'"
					strSQL = strSQL & ", ProcOtherDescription = '"& Cstr(newstr(Request.Form("txtProcOtherDescription"))) & "'"
					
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

				If Request.Form("KType")="Cadaveric" or Request.Form("KType")="Left Cadaveric" or Request.Form("KType")="Right Cadaveric" or Request.Form("KType")="Right&Left Cadaveric" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", KIncision = '"& Cstr(Request.Form("txtKIncision")) & "'"
					strSQL = strSQL & ", KOtherIncision = '"& Cstr(Request.Form("txtKOtherIncision")) & "'"
					strSQL = strSQL & ", KGraftPlacement = '"& Cstr(Request.Form("txtKGraftPlacement")) & "'"
					strSQL = strSQL & ", KGraftLocation = '"& Cstr(Request.Form("txtKGraftLocation")) & "'"
					strSQL = strSQL & ", KOpTechnique = '"& Cstr(Request.Form("txtKOpTechnique")) & "'"
					strSQL = strSQL & ", UreterManagt = '"& Cstr(Request.Form("txtUreterManagt")) & "'"
					strSQL = strSQL & ", OtherUreterManagt = '"& Cstr(Request.Form("txtOtherUreterManagt")) & "'"
					strSQL = strSQL & ", KVenousManagt = '"& Cstr(Request.Form("txtKVenousManagt")) & "'"
					strSQL = strSQL & ", KVenousExtensionGraft = '"& Cstr(Request.Form("txtKVenousExtensionGraft")) & "'"
					strSQL = strSQL & ", KVenousClosure = '"& Cstr(Request.Form("txtKVenousClosure")) & "'"
					strSQL = strSQL & ", KArterialManagt = '"& Cstr(Request.Form("txtKArterialManagt")) & "'"
					strSQL = strSQL & ", KArterialExtensionGraft = '"& Cstr(Request.Form("txtKArterialExtensionGraft")) & "'"
					strSQL = strSQL & ", KArterialClosure = '"& Cstr(Request.Form("txtKArterialClosure")) & "'"
					strSQL = strSQL & ", KLocationReperfusion = '"& Cstr(Request.Form("txtKLocationReperfusion")) & "'"
					strSQL = strSQL & ", KSpeedReperfusion = '"& Cstr(Request.Form("txtKSpeedReperfusion")) & "'"
					strSQL = strSQL & ", MakingUrine = '"& Cstr(Request.Form("txtMakingUrine")) & "'"
					strSQL = strSQL & ", StentToFoley = '"& Cstr(Request.Form("txtStentToFoley")) & "'"
					If Len(Request.Form("txtJStent"))=0 Then
						strSQL = strSQL & ", JStent = Null"
					Else
						strSQL = strSQL & ", JStent = "& Cint(Request.Form("txtJStent"))
					End If
					strSQL = strSQL & ", FoleyRemovalDays = '"& Cstr(Request.Form("txtFoleyRemovalDays")) & "'"

				If Request.Form("KType")="Right&Left Cadaveric" Then
					strSQL = strSQL & ", [2ndLUreterManagt] = '"& Cstr(Request.Form("txt2ndLUreterManagt")) & "'"
					strSQL = strSQL & ", [2ndLOtherUreterManagt] = '"& Cstr(Request.Form("txt2ndLOtherUreterManagt")) & "'"
					strSQL = strSQL & ", [2ndLKVenousManagt] = '"& Cstr(Request.Form("txt2ndLKVenousManagt")) & "'"
					strSQL = strSQL & ", [2ndLKVenousExtensionGraft] = '"& Cstr(Request.Form("txt2ndLKVenousExtensionGraft")) & "'"
					strSQL = strSQL & ", [2ndLKVenousClosure] = '"& Cstr(Request.Form("txt2ndLKVenousClosure")) & "'"
					strSQL = strSQL & ", [2ndLKArterialManagt] = '"& Cstr(Request.Form("txt2ndLKArterialManagt")) & "'"
					strSQL = strSQL & ", [2ndLKArterialExtensionGraft] = '"& Cstr(Request.Form("txt2ndLKArterialExtensionGraft")) & "'"
					strSQL = strSQL & ", [2ndLKArterialClosure] = '"& Cstr(Request.Form("txt2ndLKArterialClosure")) & "'"
					strSQL = strSQL & ", [2ndLKLocationReperfusion] = '"& Cstr(Request.Form("txt2ndLKLocationReperfusion")) & "'"
					strSQL = strSQL & ", [2ndLKSpeedReperfusion] = '"& Cstr(Request.Form("txt2ndLKSpeedReperfusion")) & "'"
					strSQL = strSQL & ", [2ndLMakingUrine] = '"& Cstr(Request.Form("txt2ndLMakingUrine")) & "'"
					If Len(Request.Form("txt2ndJStent"))=0 Then
						strSQL = strSQL & ", [2ndJStent] = Null"
					Else
						strSQL = strSQL & ", [2ndJStent] = "& Cint(Request.Form("txt2ndJStent"))
					End If
					strSQL = strSQL & ", [2ndStentToFoley] = '"& Cstr(Request.Form("txt2ndStentToFoley")) & "'"
					
				End If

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


				End If

				If Request.Form("KType")="Living Related" or Request.Form("KType")="Left Living Related" or Request.Form("KType")="Right Living Related" or Request.Form("KType")="Living Unrelated" or Request.Form("KType")="Right Living Unrelated" or Request.Form("KType")="Left Living Unrelated" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", KIncision = '"& Cstr(Request.Form("txtKIncision")) & "'"
					strSQL = strSQL & ", KOtherIncision = '"& Cstr(Request.Form("txtKOtherIncision")) & "'"
					strSQL = strSQL & ", KGraftPlacement = '"& Cstr(Request.Form("txtKGraftPlacement")) & "'"
					strSQL = strSQL & ", KGraftLocation = '"& Cstr(Request.Form("txtKGraftLocation")) & "'"
					strSQL = strSQL & ", KOpTechnique = '"& Cstr(Request.Form("txtKOpTechnique")) & "'"
					strSQL = strSQL & ", UreterManagt = '"& Cstr(Request.Form("txtUreterManagt")) & "'"
					strSQL = strSQL & ", OtherUreterManagt = '"& Cstr(Request.Form("txtOtherUreterManagt")) & "'"
					strSQL = strSQL & ", KVenousManagt = '"& Cstr(Request.Form("txtKVenousManagt")) & "'"
					strSQL = strSQL & ", KVenousExtensionGraft = '"& Cstr(Request.Form("txtKVenousExtensionGraft")) & "'"
					strSQL = strSQL & ", KVenousClosure = '"& Cstr(Request.Form("txtKVenousClosure")) & "'"
					strSQL = strSQL & ", KArterialManagt = '"& Cstr(Request.Form("txtKArterialManagt")) & "'"
					strSQL = strSQL & ", KArterialExtensionGraft = '"& Cstr(Request.Form("txtKArterialExtensionGraft")) & "'"
					strSQL = strSQL & ", KArterialClosure = '"& Cstr(Request.Form("txtKArterialClosure")) & "'"
					strSQL = strSQL & ", KLocationReperfusion = '"& Cstr(Request.Form("txtKLocationReperfusion")) & "'"
					strSQL = strSQL & ", KSpeedReperfusion = '"& Cstr(Request.Form("txtKSpeedReperfusion")) & "'"
					strSQL = strSQL & ", MakingUrine = '"& Cstr(Request.Form("txtMakingUrine")) & "'"
					strSQL = strSQL & ", StentToFoley = '"& Cstr(Request.Form("txtStentToFoley")) & "'"
					If Len(Request.Form("txtJStent"))=0 Then
						strSQL = strSQL & ", JStent = Null"
					Else
						strSQL = strSQL & ", JStent = "& CInt(Request.Form("txtJStent"))
					End If
					strSQL = strSQL & ", FoleyRemovalDays = '"& Cstr(Request.Form("txtFoleyRemovalDays")) & "'"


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

				End If

				If Request.Form("PType")="Cadaveric" or Request.Form("PType")="Living Related" or Request.Form("PType")="Living Unrelated" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", RevascularType = '"& Cstr(Request.Form("txtRevascularType")) & "'"
					strSQL = strSQL & ", PGraftPlacement = '"& Cstr(Request.Form("txtPGraftPlacement")) & "'"
					strSQL = strSQL & ", PGraftLocation = '"& Cstr(Request.Form("txtPGraftLocation")) & "'"
					strSQL = strSQL & ", POpTechnique = '"& Cstr(Request.Form("txtPOpTechnique")) & "'"
					strSQL = strSQL & ", DuctManagt = '"& Cstr(Request.Form("txtDuctManagt")) & "'"
					strSQL = strSQL & ", OtherDuctManagt = '"& Cstr(Request.Form("txtOtherDuctManagt")) & "'"
					strSQL = strSQL & ", PVenousManagt = '"& Cstr(Request.Form("txtPVenousManagt")) & "'"
					strSQL = strSQL & ", PVenousExtensionGraft = '"& Cstr(Request.Form("txtPVenousExtensionGraft")) & "'"
					strSQL = strSQL & ", Reconstruction = '"& Cstr(Request.Form("txtReconstruction")) & "'"
					strSQL = strSQL & ", ReconstructionSpecify = '"& Cstr(Request.Form("txtReconstructionSpecify")) & "'"
					strSQL = strSQL & ", PArterialManagt = '"& Cstr(Request.Form("txtPArterialManagt")) & "'"
					strSQL = strSQL & ", PArterialExtensionGraft = '"& Cstr(Request.Form("txtPArterialExtensionGraft")) & "'"
					strSQL = strSQL & ", PLocationReperfusion = '"& Cstr(Request.Form("txtPLocationReperfusion")) & "'"
					strSQL = strSQL & ", PSpeedReperfusion = '"& Cstr(Request.Form("txtPSpeedReperfusion")) & "'"
					strSQL = strSQL & ", LessInsulinReq = '"& Cstr(Request.Form("txtLessInsulinReq")) & "'"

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

				End If

				If Request.Form("PType")="Islet Cells"  Then


				End If
				
				
				'If J-stent placed add J-stent record in JStentProc Table 
				        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select ProcID from JStentProc where (PatientID = " & Request.QueryString("ID")&") and PlacementDate='"&Request.Form("TxDate")&"'  " , Oconn, 1, 3
					            If objRS1.EOF then      
    					            If Len(Request.Form("txtJStent"))>0 then
					                     oConn.Execute("INSERT INTO JStentProc (PatientID,PlacementDate,NumStent,StentToFoley)" & _
			    	                    " VALUES ("&Request.QueryString("ID")&",'"&Request.Form("TxDate")&"','"&Request.Form("txtJStent")&"','"&Request.Form("txtStentToFoley")&"')")
					                End If
					            End If
					        
					        'Close and dereference database objects
				            objRS1.Close
				            Set objRS1 = Nothing
				
				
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
							<td><form action="procedure.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<input type="hidden" name="KType" value="<%=objRS("KidneyType")%>">
									<input type="hidden" name="PType" value="<%=objRS("PancreasType")%>">
									<input type="hidden" name="DIsletNumber" value="<%=objRS("NumberIsletDonors")%>">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>">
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
' *1st possibility: Cadaveric Kidney
' *******************************************************************************************************

			If objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Left Cadaveric" or objRS("KidneyType")="Right Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric" Then%>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="14%"><p><font face="Arial Black">Kidney Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3

							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where KTxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>

							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End IF
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<%If Len(objRS("PancreasType"))=0 Then%>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3	%>
							<td colspan="2"><select name=txtProc4 ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<%end If%>
						<tr></tr>
							<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>
						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="14%"></td>
							<td width="21%"></td>
							<td width="30%"></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>

						<% If Len(objRS("PancreasType"))>0 then%>
						<%Else%>
						<tr>
							<td width="14%"></td>
							<td width="21%" bgcolor="#dbdbdb">Surgical Incision</td>
							<td width="30%" ><Select name="txtKIncision">
											<Option <% If objRS("KIncision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KIncision")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("KIncision")="Bilateral lower abdominal" Then Response.Write "Selected"%>>Bilateral lower abdominal
											<Option <% If objRS("KIncision")="Right lower abdominal" Then Response.Write "Selected"%>>Right lower abdominal
											<Option <% If objRS("KIncision")="Left lower abdominal" Then Response.Write "Selected"%>>Left lower abdominal
											<Option <% If objRS("KIncision")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">Specify:</td>
							<td width="25%"><input type=text name="txtKOtherIncision" size=15 maxlength=50 value="<%=objRS("KOtherIncision")%>"></td>
						</tr>
						<tr></tr>
						<%End If%>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Placement</td>
							<td colspan="3"><Select name=txtKGraftPlacement>
											<Option <% If objRS("KGraftPlacement")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftPlacement")="Intra-peritoneal" Then Response.Write "Selected"%>>Intra-peritoneal
											<Option <% If objRS("KGraftPlacement")="Retro-peritoneal" Then Response.Write "Selected"%>>Retro-peritoneal
											<Option <% If objRS("KGraftPlacement")="Partial intra/retro-peritoneal" Then Response.Write "Selected"%>>Partial intra/retro-peritoneal
											</Select></td>
						</tr>
						<tr></tr>
						<% If Len(objRS("PancreasType"))>0 then%>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Location</td>
							<td colspan="3"><Select name=txtKGraftLocation>
											<Option <% If objRS("KGraftLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftLocation")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("KGraftLocation")="Iliac fossa PA right/KI left" Then Response.Write "Selected"%>>Iliac fossa PA right/KI left
											<Option <% If objRS("KGraftLocation")="Iliac fossa PA left/KI right" Then Response.Write "Selected"%>>Iliac fossa PA left/KI right
											<Option <% If objRS("KGraftLocation")="Right" Then Response.Write "Selected"%>>Right
											<Option <% If objRS("KGraftLocation")="Left" Then Response.Write "Selected"%>>Left
											</Select></td>
						</tr>

						<%Else%>


						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Location</td>
							<td colspan="3"><Select name=txtKGraftLocation>
											<Option <% If objRS("KGraftLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftLocation")="Right iliac fossa" Then Response.Write "Selected"%>>Right iliac fossa
											<Option <% If objRS("KGraftLocation")="Left iliac fossa" Then Response.Write "Selected"%>>Left iliac fossa
											<Option <% If objRS("KGraftLocation")="Intra-abdominal" Then Response.Write "Selected"%>>Intra-abdominal
											<Option <% If objRS("KGraftLocation")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>

						<tr></tr>
						<tr><td width="14%"></td>
							<td bgcolor="#dbdbdb" width="21%">Operative technique</td>
							<td width="30%"><Select name=txtKOpTechnique>
											<Option <% If objRS("KOpTechnique")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KOpTechnique")="Single kidney" Then Response.Write "Selected"%>>Single kidney
											<Option <% If objRS("KOpTechnique")="Dual kidney" Then Response.Write "Selected"%>>Dual kidney
											<Option <% If objRS("KOpTechnique")="Enbloc" Then Response.Write "Selected"%>>Enbloc
											</Select></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>

						<tr></tr>

						<tr>	<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
								<td align="center">Right Kidney</td>
								<%Else%>
								<td ></td>
								<%End If%>
							<td bgcolor="#dbdbdb">Ureter management</td>
							<td><Select name=txtUreterManagt>
											<Option <% If objRS("UreterManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UreterManagt")="Leadbetter - Politano" Then Response.Write "Selected"%>>Leadbetter - Politano
											<Option <% If objRS("UreterManagt")="LIch" Then Response.Write "Selected"%>>LIch
											<Option <% If objRS("UreterManagt")="One stitch" Then Response.Write "Selected"%>>One stitch
											<Option <% If objRS("UreterManagt")="Extravesical ureteroneocystostomy" Then Response.Write "Selected"%>>Extravesical ureteroneocystostomy
											<Option <% If objRS("UreterManagt")="Pyeloureterostomy" Then Response.Write "Selected"%>>Pyeloureterostomy
											<Option <% If objRS("UreterManagt")="Ureteroureterostomy" Then Response.Write "Selected"%>>Ureteroureterostomy
											<Option <% If objRS("UreterManagt")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Specify:</td>
							<td ><input type=text name="txtOtherUreterManagt" size=15 maxlength=50 value="<%=objRS("OtherUreterManagt")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Venous management</td>
							<td colspan="3" ><Select name=txtKVenousManagt>
											<Option <% If objRS("KVenousManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KVenousManagt")="Right external iliacs" Then Response.Write "Selected"%>>Right external iliacs
											<Option <% If objRS("KVenousManagt")="Left external iliacs" Then Response.Write "Selected"%>>Left external iliacs
											<Option <% If objRS("KVenousManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("KVenousManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("KVenousManagt")="IVC" Then Response.Write "Selected"%>>IVC
											</Select>
							Extension graft required?
							<input type=radio name=txtKVenousExtensionGraft value="Yes" <% If objRS("KVenousExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtKVenousExtensionGraft value="No" <% If objRS("KVenousExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
							<td colspan="2"  align="right">If Yes, closure</td>
							<td ><Select name=txtKVenousClosure>
											<Option <% If objRS("KVenousClosure")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KVenousClosure")="Single sided" Then Response.Write "Selected"%>>Single sided
											<Option <% If objRS("KVenousClosure")="Double sided" Then Response.Write "Selected"%>>Double sided
											<Option <% If objRS("KVenousClosure")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Arterial management</td>
							<td colspan="3" ><Select name=txtKArterialManagt>
											<Option <% If objRS("KArterialManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KArterialManagt")="Right iliac vessels" Then Response.Write "Selected"%>>Right iliac vessels
											<Option <% If objRS("KArterialManagt")="Left iliac vessels" Then Response.Write "Selected"%>>Left iliac vessels
											<Option <% If objRS("KArterialManagt")="Right internal iliac" Then Response.Write "Selected"%>>Right internal iliac
											<Option <% If objRS("KArterialManagt")="Left internal iliac" Then Response.Write "Selected"%>>Left internal iliac
											<Option <% If objRS("KArterialManagt")="Right external iliac" Then Response.Write "Selected"%>>Right external iliac
											<Option <% If objRS("KArterialManagt")="Left external iliac" Then Response.Write "Selected"%>>Left external iliac
											<Option <% If objRS("KArterialManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("KArterialManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("KArterialManagt")="Aorta" Then Response.Write "Selected"%>>Aorta
											</Select>
							Extension graft required?
							<input type=radio name=txtKArterialExtensionGraft value="Yes" <% If objRS("KArterialExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtKArterialExtensionGraft value="No" <% If objRS("KArterialExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">How many J-stents?</td>
							<td colspan="3" ><input type=text name="txtJStent" size=5 maxlength=4 value="<%=objRS("JStent")%>">
							Stent sutured to Foley?
							<input type=radio name=txtStentToFoley value="Yes" <% If objRS("StentToFoley")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
										<input type=radio name=txtStentToFoley value="No" <% If objRS("StentToFoley")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No</td>

						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Foley removal plan, in how many post-op days?</td>
							<td colspan="2" ><input type=text name="txtFoleyRemovalDays" size=4 maxlength=4 value="<%=objRS("FoleyRemovalDays")%>"> days
							
							</td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Kidney reperfusion</td>
							<td ><Select name=txtKLocationReperfusion>
											<Option <% If objRS("KLocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KLocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("KLocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("KLocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txtKSpeedReperfusion>
											<Option <% If objRS("KSpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KSpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("KSpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("KSpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Kidney function at closing </td>
							<td colspan="2"> Making urine?
							<input type=radio name=txtMakingUrine value="Yes" <% If objRS("MakingUrine")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMakingUrine value="No" <% If objRS("MakingUrine")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
				<tr></tr>
				<tr>	<%If objRS("KidneyType")="Right&Left Cadaveric" Then %>
						<td align="center">Left Kidney</td>
						<td bgcolor="#dbdbdb">Ureter management</td>
							<td><Select name=txt2ndLUreterManagt>
											<Option <% If objRS("2ndLUreterManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLUreterManagt")="Leadbetter - Politano" Then Response.Write "Selected"%>>Leadbetter - Politano
											<Option <% If objRS("2ndLUreterManagt")="LIch" Then Response.Write "Selected"%>>LIch
											<Option <% If objRS("2ndLUreterManagt")="One stitch" Then Response.Write "Selected"%>>One stitch
											<Option <% If objRS("2ndLUreterManagt")="Extravesical ureteroneocystostomy" Then Response.Write "Selected"%>>Extravesical ureteroneocystostomy
											<Option <% If objRS("2ndLUreterManagt")="Pyeloureterostomy" Then Response.Write "Selected"%>>Pyeloureterostomy
											<Option <% If objRS("2ndLUreterManagt")="Ureteroureterostomy" Then Response.Write "Selected"%>>Ureteroureterostomy
											<Option <% If objRS("2ndLUreterManagt")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Specify:</td>
							<td ><input type=text name="txt2ndLOtherUreterManagt" size=15 maxlength=50 value="<%=objRS("2ndLOtherUreterManagt")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">venous management</td>
							<td colspan="3" ><Select name=txt2ndLKVenousManagt>
											<Option <% If objRS("2ndLKVenousManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLKVenousManagt")="Right external iliacs" Then Response.Write "Selected"%>>Right external iliacs
											<Option <% If objRS("2ndLKVenousManagt")="Left external iliacs" Then Response.Write "Selected"%>>Left external iliacs
											<Option <% If objRS("2ndLKVenousManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("2ndLKVenousManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("2ndLKVenousManagt")="IVC" Then Response.Write "Selected"%>>IVC
											</Select>
							Extension graft required?
							<input type=radio name=txt2ndLKVenousExtensionGraft value="Yes" <% If objRS("2ndLKVenousExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txt2ndLKVenousExtensionGraft value="No" <% If objRS("2ndLKVenousExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
							<td colspan="2"  align="right">If Yes, closure</td>
							<td ><Select name=txt2ndLKVenousClosure>
											<Option <% If objRS("2ndLKVenousClosure")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLKVenousClosure")="Single sided" Then Response.Write "Selected"%>>Single sided
											<Option <% If objRS("2ndLKVenousClosure")="Double sided" Then Response.Write "Selected"%>>Double sided
											<Option <% If objRS("2ndLKVenousClosure")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Arterial management</td>
							<td colspan="3" ><Select name=txt2ndLKArterialManagt>
											<Option <% If objRS("2ndLKArterialManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLKArterialManagt")="Right iliac vessels" Then Response.Write "Selected"%>>Right iliac vessels
											<Option <% If objRS("2ndLKArterialManagt")="Left iliac vessels" Then Response.Write "Selected"%>>Left iliac vessels
											<Option <% If objRS("2ndLKArterialManagt")="Right internal iliac" Then Response.Write "Selected"%>>Right internal iliac
											<Option <% If objRS("2ndLKArterialManagt")="Left internal iliac" Then Response.Write "Selected"%>>Left internal iliac
											<Option <% If objRS("2ndLKArterialManagt")="Right external iliac" Then Response.Write "Selected"%>>Right external iliac
											<Option <% If objRS("2ndLKArterialManagt")="Left external iliac" Then Response.Write "Selected"%>>Left external iliac
											<Option <% If objRS("2ndLKArterialManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("2ndLKArterialManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("2ndLKArterialManagt")="Aorta" Then Response.Write "Selected"%>>Aorta
											</Select>
							Extension graft required?
							<input type=radio name=txt2ndLKArterialExtensionGraft value="Yes" <% If objRS("2ndLKArterialExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txt2ndLKArterialExtensionGraft value="No" <% If objRS("2ndLKArterialExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">How many J-stents?</td>
							<td colspan="3" ><input type=text name="txt2ndJStent" size=5 maxlength=4 value="<%=objRS("2ndJStent")%>">
							Stent sutured to Foley?
							<input type=radio name=txt2ndStentToFoley value="Yes" <% If objRS("2ndStentToFoley")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
										<input type=radio name=txt2ndStentToFoley value="No" <% If objRS("2ndStentToFoley")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No</td>

						
						</tr>
					
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Kidney reperfusion</td>
							<td ><Select name=txt2ndLKLocationReperfusion>
											<Option <% If objRS("2ndLKLocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLKLocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("2ndLKLocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("2ndLKLocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txt2ndLKSpeedReperfusion>
											<Option <% If objRS("2ndLKSpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("2ndLKSpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("2ndLKSpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("2ndLKSpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Kidney function at closing </td>
							<td colspan="2"> Making urine?
							<input type=radio name=txt2ndLMakingUrine value="Yes" <% If objRS("2ndLMakingUrine")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txt2ndLMakingUrine value="No" <% If objRS("2ndLMakingUrine")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
				</table>

				<%End IF
		End IF

' *******************************************************************************************************
' *2nd possibility: Living Kidney
' *******************************************************************************************************

					If objRS("KidneyType")="Living Related" or objRS("KidneyType")="Left Living Related" or objRS("KidneyType")="Right Living Related" or objRS("KidneyType")="Living Unrelated" or objRS("KidneyType")="Right Living Unrelated" or objRS("KidneyType")="Left Living Unrelated" Then%>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="14%"><p><font face="Arial Black">Kidney Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3

							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where KTxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF THen%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF THen%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF THen%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<%If Len(objRS("PancreasType"))=0 Then%>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3	%>
							<td colspan="2"><select name=txtProc4 ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<%end If%>
						<tr></tr>
							<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>
						</table>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="14%"></td>
							<td width="21%"></td>
							<td width="30%"></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>


						<% If Len(objRS("PancreasType"))>0 then%>
						<%Else%>

						<tr>
							<td width="14%"></td>
							<td width="21%" bgcolor="#dbdbdb">Surgical Incision</td>
							<td width="30%"><Select name="txtKIncision">
											<Option <% If objRS("KIncision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KIncision")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("KIncision")="Bilateral lower abdominal" Then Response.Write "Selected"%>>Bilateral lower abdominal
											<Option <% If objRS("KIncision")="Right lower abdominal" Then Response.Write "Selected"%>>Right lower abdominal
											<Option <% If objRS("KIncision")="Left lower abdominal" Then Response.Write "Selected"%>>Left lower abdominal
											<Option <% If objRS("KIncision")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td width="10%" bgcolor="#dbdbdb">Specify:</td>
							<td width="25%"><input type=text name="txtKOtherIncision" size=15 maxlength=50 value="<%=objRS("KOtherIncision")%>"></td>
						</tr>
						<tr></tr>
						<%End If%>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Placement</td>
							<td colspan="3"><Select name=txtKGraftPlacement>
											<Option <% If objRS("KGraftPlacement")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftPlacement")="Intra-peritoneal" Then Response.Write "Selected"%>>Intra-peritoneal
											<Option <% If objRS("KGraftPlacement")="Retro-peritoneal" Then Response.Write "Selected"%>>Retro-peritoneal
											<Option <% If objRS("KGraftPlacement")="Partial intra/retro-peritoneal" Then Response.Write "Selected"%>>Partial intra/retro-peritoneal
											</Select></td>
						</tr>
						<tr></tr>
						<% If Len(objRS("PancreasType"))>0 then%>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Location</td>
							<td colspan="3"><Select name=txtKGraftLocation>
											<Option <% If objRS("KGraftLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftLocation")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("KGraftLocation")="Iliac fossa PA right/KI left" Then Response.Write "Selected"%>>Iliac fossa PA right/KI left
											<Option <% If objRS("KGraftLocation")="Iliac fossa PA left/KI right" Then Response.Write "Selected"%>>Iliac fossa PA left/KI right
											<Option <% If objRS("KGraftLocation")="Right" Then Response.Write "Selected"%>>Right
											<Option <% If objRS("KGraftLocation")="Left" Then Response.Write "Selected"%>>Left
											</Select></td>
						</tr>

						<%Else%>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Location</td>
							<td colspan="3"><Select name=txtKGraftLocation>
											<Option <% If objRS("KGraftLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KGraftLocation")="Right iliac fossa" Then Response.Write "Selected"%>>Right iliac fossa
											<Option <% If objRS("KGraftLocation")="Left iliac fossa" Then Response.Write "Selected"%>>Left iliac fossa
											<Option <% If objRS("KGraftLocation")="Intra-abdominal" Then Response.Write "Selected"%>>Intra-abdominal
											<Option <% If objRS("KGraftLocation")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>

						<tr></tr>
						<tr><td width="14%"></td>
							<td bgcolor="#dbdbdb" width="21%">Operative technique</td>
							<td width="30%"><Select name=txtKOpTechnique>
											<Option <% If objRS("KOpTechnique")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KOpTechnique")="Single kidney" Then Response.Write "Selected"%>>Single kidney
											<Option <% If objRS("KOpTechnique")="Dual kidney" Then Response.Write "Selected"%>>Dual kidney
											<Option <% If objRS("KOpTechnique")="Enbloc" Then Response.Write "Selected"%>>Enbloc
											</Select></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>

						<tr></tr>

						<tr><td ></td>
							<td bgcolor="#dbdbdb">Ureter management</td>
							<td><Select name=txtUreterManagt>
											<Option <% If objRS("UreterManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("UreterManagt")="Leadbetter - Politano" Then Response.Write "Selected"%>>Leadbetter - Politano
											<Option <% If objRS("UreterManagt")="LIch" Then Response.Write "Selected"%>>LIch
											<Option <% If objRS("UreterManagt")="One stitch" Then Response.Write "Selected"%>>One stitch
											<Option <% If objRS("UreterManagt")="Extravesical ureteroneocystostomy" Then Response.Write "Selected"%>>Extravesical ureteroneocystostomy
											<Option <% If objRS("UreterManagt")="Pyeloureterostomy" Then Response.Write "Selected"%>>Pyeloureterostomy
											<Option <% If objRS("UreterManagt")="Ureteroureterostomy" Then Response.Write "Selected"%>>Ureteroureterostomy
											<Option <% If objRS("UreterManagt")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb">Specify:</td>
							<td ><input type=text name="txtOtherUreterManagt" size=15 maxlength=50 value="<%=objRS("OtherUreterManagt")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Venous management</td>
							<td colspan="3" ><Select name=txtKVenousManagt>
											<Option <% If objRS("KVenousManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KVenousManagt")="Right external iliacs" Then Response.Write "Selected"%>>Right external iliacs
											<Option <% If objRS("KVenousManagt")="Left external iliacs" Then Response.Write "Selected"%>>Left external iliacs
											<Option <% If objRS("KVenousManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("KVenousManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("KVenousManagt")="IVC" Then Response.Write "Selected"%>>IVC
											</Select>
							Extension graft required?
							<input type=radio name=txtKVenousExtensionGraft value="Yes" <% If objRS("KVenousExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtKVenousExtensionGraft value="No" <% If objRS("KVenousExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2"></td>
							<td colspan="2"  align="right">If Yes, closure</td>
							<td ><Select name=txtKVenousClosure>
											<Option <% If objRS("KVenousClosure")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KVenousClosure")="Single sided" Then Response.Write "Selected"%>>Single sided
											<Option <% If objRS("KVenousClosure")="Double sided" Then Response.Write "Selected"%>>Double sided
											<Option <% If objRS("KVenousClosure")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Arterial management</td>
							<td colspan="3" ><Select name=txtKArterialManagt>
											<Option <% If objRS("KArterialManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KArterialManagt")="Right iliac vessels" Then Response.Write "Selected"%>>Right iliac vessels
											<Option <% If objRS("KArterialManagt")="Left iliac vessels" Then Response.Write "Selected"%>>Left iliac vessels
											<Option <% If objRS("KArterialManagt")="Right internal iliac" Then Response.Write "Selected"%>>Right internal iliac
											<Option <% If objRS("KArterialManagt")="Left internal iliac" Then Response.Write "Selected"%>>Left internal iliac
											<Option <% If objRS("KArterialManagt")="Right external iliac" Then Response.Write "Selected"%>>Right external iliac
											<Option <% If objRS("KArterialManagt")="Left external iliac" Then Response.Write "Selected"%>>Left external iliac
											<Option <% If objRS("KArterialManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("KArterialManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("KArterialManagt")="Aorta" Then Response.Write "Selected"%>>Aorta
											</Select>
							Extension graft required?
							<input type=radio name=txtKArterialExtensionGraft value="Yes" <% If objRS("KArterialExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtKArterialExtensionGraft value="No" <% If objRS("KArterialExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">How many J-stents?</td>
							<td colspan="3" ><input type=text name="txtJStent" size=5 maxlength=4 value="<%=objRS("JStent")%>">
							Stent sutured to Foley?
							<input type=radio name=txtStentToFoley value="Yes" <% If objRS("StentToFoley")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
										<input type=radio name=txtStentToFoley value="No" <% If objRS("StentToFoley")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No</td>

						
						</tr>
                        <tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Foley removal plan, in how many post-op days?</td>
							<td colspan="2" ><input type=text name="txtFoleyRemovalDays" size=4 maxlength=4 value="<%=objRS("FoleyRemovalDays")%>"> days
							
							</td>

						</tr>
						<tr></tr>

						<tr><td></td>
							<td bgcolor="#dbdbdb">Kidney reperfusion</td>
							<td ><Select name=txtKLocationReperfusion>
											<Option <% If objRS("KLocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KLocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("KLocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("KLocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txtKSpeedReperfusion>
											<Option <% If objRS("KSpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("KSpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("KSpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("KSpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Kidney function at closing </td>
							<td colspan="2"> Making urine?
							<input type=radio name=txtMakingUrine value="Yes" <% If objRS("MakingUrine")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMakingUrine value="No" <% If objRS("MakingUrine")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
				</table>
					<%End IF

' *******************************************************************************************************
' *3rd thru 7th possibilities: Cadaveric or living Pancreas
' *******************************************************************************************************

					If objRS("PancreasType")="Cadaveric" or objRS("PancreasType")="Living Related" or objRS("PancreasType")="Living Unrelated" Then	%>


							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<hr color="#191995">
						<%If Len(objRS("KidneyType"))=0 Then%>
						<tr>
							<td width="14%"><p><font face="Arial Black">Pancreas Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3


							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where PTxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then%>
							<option value="<%=objRS3("Code")%>">
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Procedure #4:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes ORDER BY CPTText", Oconn, 1, 3	%>
							<td colspan="2"><select name=txtProc4 ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF then%>

							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<tr></tr>
							<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						<%Else%>
						<tr>
							<td width="14%"><p><font face="Arial Black">Pancreas Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #4:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc4 from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3


							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where PTxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc4>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then %>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						
						
						<%End If%>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>

						</table>

							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td></td>
							<td colspan="3" bgcolor="#dbdbdb"><font color="Purple">If Pancreas was simultaneous Tx with another organ, was the Pancreas revascularized before or after other organs?</td>
							<td ><Select name=txtRevascularType>
											<Option <% If objRS("RevascularType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RevascularType")="After" Then Response.Write "Selected"%>>After
											<Option <% If objRS("RevascularType")="Before" Then Response.Write "Selected"%>>Before
											<Option <% If objRS("RevascularType")="Simultaneous" Then Response.Write "Selected"%>>Simultaneous
											<Option <% If objRS("RevascularType")="N/A" Then Response.Write "Selected"%>>N/A
											</Select></td>
						</tr>
						<% If Len(objRS("KidneyType"))>0 then%>
						<tr></tr>
						<tr><td width="14%"></td>
							<td width="21%" bgcolor="#dbdbdb"><font color="Purple">Operative technique</td>
							<td width="30%"><Select name=txtPOpTechnique>
											<Option <% If objRS("POpTechnique")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("POpTechnique")="Simultaneous kidney-pancreas" Then Response.Write "Selected"%>>Simultaneous kidney-pancreas
											<Option <% If objRS("POpTechnique")="Cluster" Then Response.Write "Selected"%>>Cluster
											<Option <% If objRS("POpTechnique")="Multi-organ non-cluster" Then Response.Write "Selected"%>>Multi-organ non-cluster
											</Select></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>

						<%Else%>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Placement</td>
							<td colspan="3"><Select name=txtPGraftPlacement>
											<Option <% If objRS("PGraftPlacement")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PGraftPlacement")="Intra-peritoneal" Then Response.Write "Selected"%>>Intra-peritoneal
											<Option <% If objRS("PGraftPlacement")="Retro-peritoneal" Then Response.Write "Selected"%>>Retro-peritoneal
											<Option <% If objRS("PGraftPlacement")="Partial intra/retro-peritoneal" Then Response.Write "Selected"%>>Partial intra/retro-peritoneal
											</Select></td>
						</tr>

						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Graft Location</td>
							<td colspan="3"><Select name=txtPGraftLocation>
											<Option <% If objRS("PGraftLocation")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PGraftLocation")="Midline" Then Response.Write "Selected"%>>Midline
											<Option <% If objRS("PGraftLocation")="Right" Then Response.Write "Selected"%>>Right
											<Option <% If objRS("PGraftLocation")="Left" Then Response.Write "Selected"%>>Left
											<Option <% If objRS("PGraftLocation")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						</tr>

						<tr></tr>
						<tr><td width="14%"></td>
							<td width="21%" bgcolor="#dbdbdb"><font color="Purple">Operative technique</td>
							<td width="30%"><Select name=txtPOpTechnique>
											<Option <% If objRS("POpTechnique")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("POpTechnique")="Pancreas alone" Then Response.Write "Selected"%>>Pancreas alone
											<Option <% If objRS("POpTechnique")="Simultaneous kidney-pancreas" Then Response.Write "Selected"%>>Simultaneous kidney-pancreas
											<Option <% If objRS("POpTechnique")="Cluster" Then Response.Write "Selected"%>>Cluster
											<Option <% If objRS("POpTechnique")="Multi-organ non-cluster" Then Response.Write "Selected"%>>Multi-organ non-cluster
											<Option <% If objRS("POpTechnique")="Pancreas after kidney" Then Response.Write "Selected"%>>Pancreas after kidney
											<Option <% If objRS("POpTechnique")="Pancreas with kidney different donor" Then Response.Write "Selected"%>>Pancreas with kidney different donor
											</Select></td>
							<td width="10%"></td>
							<td width="25%"></td>
						</tr>
						<%end if%>
						<tr></tr>

						<tr><td ></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Duct management</td>
							<td><Select name=txtDuctManagt>
											<Option <% If objRS("DuctManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DuctManagt")="Enteric w/roux-en-Y" Then Response.Write "Selected"%>>Enteric w/roux-en-Y
											<Option <% If objRS("DuctManagt")="Enteric w/o roux-en-Y" Then Response.Write "Selected"%>>Enteric w/o roux-en-Y
											<Option <% If objRS("DuctManagt")="Cystostomy" Then Response.Write "Selected"%>>Cystostomy
											<Option <% If objRS("DuctManagt")="Duct injection immediate" Then Response.Write "Selected"%>>Duct injection immediate
											<Option <% If objRS("DuctManagt")="Duct injection delayed" Then Response.Write "Selected"%>>Duct injection delayed
											<Option <% If objRS("DuctManagt")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
							<td ><input type=text name="txtOtherDuctManagt" size=15 maxlength=50 value="<%=objRS("OtherDuctManagt")%>"></td>

						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Venous management</td>
							<td colspan="3" ><Select name=txtPVenousManagt>
											<Option <% If objRS("PVenousManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PVenousManagt")="Right external iliacs" Then Response.Write "Selected"%>>Right external iliacs
											<Option <% If objRS("PVenousManagt")="Left external iliacs" Then Response.Write "Selected"%>>Left external iliacs
											<Option <% If objRS("PVenousManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("PVenousManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("PVenousManagt")="IVC" or objRS("PVenousManagt")="Systemic System (Iliac:Cava)" Then Response.Write "Selected"%>>Systemic System (Iliac:Cava)
											<Option <% If objRS("PVenousManagt")="Portal system" Then Response.Write "Selected"%>>Portal system
											<Option <% If objRS("PVenousManagt")="NA/Multi-organ cluster" Then Response.Write "Selected"%>>NA/Multi-organ cluster
											</Select>
							<font color="Purple">Extension graft required?</font>
							<input type=radio name=txtPVenousExtensionGraft value="Yes" <% If objRS("PVenousExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtPVenousExtensionGraft value="No" <% If objRS("PVenousExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Arterial reconstruction</td>
							<td ><Select name=txtReconstruction>
											<Option <% If objRS("Reconstruction")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Reconstruction")="Celiac with pancreas" Then Response.Write "Selected"%>>Celiac with pancreas
											<Option <% If objRS("Reconstruction")="Y-graft to SPA & SMA" Then Response.Write "Selected"%>>Y-graft to SPA & SMA
											<Option <% If objRS("Reconstruction")="SPA to SMA direct" Then Response.Write "Selected"%>>SPA to SMA direct
											<Option <% If objRS("Reconstruction")="SPA to SMA with interposition" Then Response.Write "Selected"%>>SPA to SMA with interposition
											<Option <% If objRS("Reconstruction")="SPA alone" Then Response.Write "Selected"%>>SPA alone
											<Option <% If objRS("Reconstruction")="Other specify" or objRS("Reconstruction")="Other" Then Response.Write "Selected"%>>Other specify
											</Select></td>
							<td bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
							<td ><input type=text name="txtReconstructionSpecify" size=15 maxlength=50 value="<%=objRS("ReconstructionSpecify")%>"></td>

							</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Arterial management</td>
							<td colspan="3" ><Select name=txtPArterialManagt>
											<Option <% If objRS("PArterialManagt")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PArterialManagt")="Right iliac vessels" Then Response.Write "Selected"%>>Right iliac vessels
											<Option <% If objRS("PArterialManagt")="Left iliac vessels" Then Response.Write "Selected"%>>Left iliac vessels
											<Option <% If objRS("PArterialManagt")="Right internal iliac" Then Response.Write "Selected"%>>Right internal iliac
											<Option <% If objRS("PArterialManagt")="Left internal iliac" Then Response.Write "Selected"%>>Left internal iliac
											<Option <% If objRS("PArterialManagt")="Right external iliac" Then Response.Write "Selected"%>>Right external iliac
											<Option <% If objRS("PArterialManagt")="Left external iliac" Then Response.Write "Selected"%>>Left external iliac
											<Option <% If objRS("PArterialManagt")="Right common iliac" Then Response.Write "Selected"%>>Right common iliac
											<Option <% If objRS("PArterialManagt")="Left common iliac" Then Response.Write "Selected"%>>Left common iliac
											<Option <% If objRS("PArterialManagt")="Aorta" Then Response.Write "Selected"%>>Aorta
											</Select>
							Extension graft required?
							<input type=radio name=txtPArterialExtensionGraft value="Yes" <% If objRS("PArterialExtensionGraft")="Yes" Then Response.Write "CHECKED"%>> Yes
										<input type=radio name=txtPArterialExtensionGraft value="No" <% If objRS("PArterialExtensionGraft")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Graft reperfusion</td>
							<td ><Select name=txtPLocationReperfusion>
											<Option <% If objRS("PLocationReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PLocationReperfusion")="Complete" Then Response.Write "Selected"%>>Complete
											<Option <% If objRS("PLocationReperfusion")="Patchy" Then Response.Write "Selected"%>>Patchy
											<Option <% If objRS("PLocationReperfusion")="Segmental" Then Response.Write "Selected"%>>Segmental
											</Select></td>
							<td bgcolor="#dbdbdb">Speed</td>
							<td ><Select name=txtPSpeedReperfusion>
											<Option <% If objRS("PSpeedReperfusion")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("PSpeedReperfusion")="Fast" Then Response.Write "Selected"%>>Fast
											<Option <% If objRS("PSpeedReperfusion")="Slow" Then Response.Write "Selected"%>>Slow
											<Option <% If objRS("PSpeedReperfusion")="None" Then Response.Write "Selected"%>>None
											</Select></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td colspan="2" bgcolor="#dbdbdb">Pancreas function at closing: Less insulin requirements?</td>
							<td colspan="2"><input type=radio name=txtLessInsulinReq value="Yes" <% If objRS("LessInsulinReq")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLessInsulinReq value="No" <% If objRS("LessInsulinReq")="No" Then Response.Write "CHECKED"%>> No</td>

						</tr>
				</table>
					<%End If


' *****************************************************************************************************************************************
' *8th and 9th and 10th possibilities:  No Kidney and Islet Pancreas.  Cadaveric Kidney and Islet Pancreas.  Living Kidney and Islet Pancreas
' *****************************************************************************************************************************************
					If objRS("PancreasType")="Islet Cells"  Then	%>
						<hr color="#191995">

						<%If Len(objRS("KidneyType"))=0 Then%>
						<tr>
							<td width="14%"><p><font face="Arial Black">Pancreas Islet Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #1:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3


							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where TxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc1>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then %>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc1")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #2:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where TxProcedure=1 ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc2>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then %>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc2")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #2 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc2Description><%=objRS4("Proc2Description")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Procedure #3:</td>
							<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where TxProcedure=1 ORDER BY CPTText", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtProc3>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%Else%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc3")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End If
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #3 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc3Description><%=objRS4("Proc3Description")%></textarea></td>
						</tr>
						<%Else%>
						<tr>
							<td width="14%"><p><font face="Arial Black">Pancreas Islet Recipient Procedure</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Procedure #4:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select Proc4, other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3


							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where TxProcedure=1 ORDER BY CPTText", Oconn, 1, 3

								%>
							<td width="71%"><select name=txtProc4>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS3.EOF
							If objRS4.EOF Then%>
							<option value="<%=objRS3("Code")%>" >
							<%=objRS3("CPT")%></option>
							<%ELse%>
							<option value="<%=objRS3("Code")%>" <% If objRS4("Proc4")=objRS3("Code") Then Response.Write "Selected"%>>
							<%=objRS3("CPT")%></option>
							<%End IF
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Proc #4 Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProc4Description><%=objRS4("Proc4Description")%></textarea></td>
						</tr>
						<%End If%>
						<tr></tr>
							<tr>
							<td bgcolor="#dbdbdb" >Other procedures:</td>
							<td colspan="2"><input type=text name="txtOther" size=60 maxlength=50 value="<%=objRS4("Other")%>"></td>

						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" >Other Proc Details:</td>
							<td colspan="2"><textarea rows=3 cols=70 name=txtProcOtherDescription><%=objRS4("ProcOtherDescription")%></textarea></td>
						</tr>
						
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing%>

						</table>

					<%End IF%>



						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<hr>
						<tr></tr>
						<tr>
								<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							<td align="right"><form action="organPreserv.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Back"></form></td>

						</tr>
					</table>


				<%'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the Organ Matching data of a selected Donor from scroll bar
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

