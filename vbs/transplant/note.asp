<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtPostBillingDx,"The Billing Diagnosis is empty")==false) {txtPostBillingDx.focus(); return false;};

		}
		}
</SCRIPT>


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
					Dim objParm4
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
					Dim Attending
					Dim BackAttending
					Dim Authenticator
					Dim BackAuthenticator
					Dim AuthenticatorDate
					Dim BackAuthenticatorDate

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
					Dim UserRS1
					Dim FullAccess
					FullAccess= False
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Attendings WHERE UserLogin = '" &Session("user_id")& "' and Surgeon = 1 and Inactive = 0")
                    
                    If not UserRS1.EOF then
                    FullAccess= True
                    End if
					UserRS1.Close
					Set UserRS1=Nothing
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					


		If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"
					If Request.Form("txtDxChanged")="Yes" then
					strSQL = strSQL & ", PostPrimDx = '" &Cstr(Request.Form("txtPostPrimDx")) & "'"
					strSQL = strSQL & ", PostPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPostPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PostSecDx = '" &Cstr(Request.Form("txtPostSecDx")) & "'"
					strSQL = strSQL & ", PostSecDxSpecify = '" &Cstr(newstr(Request.Form("txtPostSecDxSpecify"))) & "'"
					strSQL = strSQL & ", PostOtherDx = '" &Cstr(newstr(Request.Form("txtPostOtherDx"))) & "'"
					Else
					strSQL = strSQL & ", PostPrimDx = '" &Cstr(Request.Form("txtPrimDx")) & "'"
					strSQL = strSQL & ", PostPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PostSecDx = '" &Cstr(Request.Form("txtSecDx")) & "'"
					strSQL = strSQL & ", PostSecDxSpecify = '" &Cstr(newstr(Request.Form("txtSecDxSpecify"))) & "'"
					strSQL = strSQL & ", PostOtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
					End IF
					strSQL = strSQL & ", PostBillingDx = '" &Cstr(newstr(Request.Form("txtPostBillingDx"))) & "'"
					strSQL = strSQL & ", DxChanged = '" &Cstr(Request.Form("txtDxChanged")) & "'"
					strSQL = strSQL & ", SurgeonNote = '" &Cstr(newstr(Request.Form("txtSurgeonNote"))) & "'"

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


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from TxCarePlan where (TxID =" & Request.QueryString("Tx")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE TxCarePlan SET "

						'Add the value to the SQL string
						strSQL = strSQL & " RequestType = '"& Cstr(Request.Form("txtRequestType"&objRS1("PlanID")))&"'"
						strSQL = strSQL & ", Service = '"& Cstr(Request.Form("txtService"&objRS1("PlanID")))&"'"
						strSQL = strSQL & ", ServiceOther = '"& Cstr(Request.Form("txtServiceOther"&objRS1("PlanID")))&"'"
						strSQL = strSQL & ", Concern1 = '"& Cstr(newstr(Request.Form("txtConcern1"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", Concern2 = '"& Cstr(newstr(Request.Form("txtConcern2"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", Concern3 = '"& Cstr(newstr(Request.Form("txtConcern3"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", Concern4 = '"& Cstr(newstr(Request.Form("txtConcern4"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", Concern5 = '"& Cstr(newstr(Request.Form("txtConcern5"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", Concern6 = '"& Cstr(newstr(Request.Form("txtConcern6"&objRS1("PlanID"))))&"'"
						strSQL = strSQL & ", ConcernOther = '"& Cstr(newstr(Request.Form("txtConcernOther"&objRS1("PlanID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (PlanID =" & objRS1("PlanID")&") "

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


					If Len(Request.Form("txtNewRequestType"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into TxCarePlan (TxID, RequestType"
						strValues = "Values (" &CStr(Request.QueryString("Tx")) & ", '" & Cstr(Request.Form("txtNewRequestType"))&"' "

						strInsert = strInsert & ", ServiceOther"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewServiceOther"))&"' "

						strInsert = strInsert & ", Service"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewService"))&"' "

						strInsert = strInsert & ", Concern1"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern1")))&"' "

						strInsert = strInsert & ", Concern2"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern2")))&"' "

						strInsert = strInsert & ", Concern3"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern3")))&"' "

						strInsert = strInsert & ", Concern4"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern4")))&"' "

						strInsert = strInsert & ", Concern5"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern5")))&"' "

						strInsert = strInsert & ", Concern6"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcern6")))&"' "

						strInsert = strInsert & ", ConcernOther"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewConcernOther")))&"' "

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

			End IF

        If  objRS2("Organ")="Liver" Then

				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					
					Attending = objRS("Surgeon1")
					BackAttending = objRS("BackSurgeon1")
					Authenticator=objRS("TxAuthenticatedBy")
					BackAuthenticator=objRS("BacktableAuthenticatedBy")
					AuthenticatorDate=objRS("TxAuthenticatedDate")
					BackAuthenticatorDate=objRS("BacktableAuthenticatedDate")
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="note.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay ID="Form5">
									<input type="hidden" name="Action" value="Update" >
									<input type="hidden" name="LType" value="<%=objRS("LiverType")%>" ID="Hidden11">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>" ID="Hidden12">
									</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Liver "&objRS("LiverType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
					<tr>	<td width="25%"><font face="Arial Black">Pre-Op Diagnosis</font></td>
						<td></td>
					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Primary Liver Dx</td>
						<td><%=objRS("PrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS("PrimDx")%>">

						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS("PrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS("PrimDxSpecify")%>" >

						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Liver Dx</td>
									<td><%=objRS("SecDx")%></td>
								<input type="hidden" name="txtSecDx" value="<%=objRS("SecDx")%>">

						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS("SecDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS("SecDxSpecify")%>" >
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS("OtherDx")%>" >
						</tr>
						<tr></tr>
						<tr><td ><font face="Arial Black">Billing Diagnosis</td>
							<td><select name=txtPostBillingDx >
									<Option value="" <% If objRS("PostBillingDx")="" Then Response.Write "Selected"%>>
									<Option value="HEPATIC FAILURE" <% If objRS("PostBillingDx")="HEPATIC FAILURE" Then Response.Write "Selected"%>>HEPATIC FAILURE
									<Option value="ESLD: END STAGE LIVER DISEASE" <% If objRS("PostBillingDx")="ESLD: END STAGE LIVER DISEASE" Then Response.Write "Selected"%>>ESLD: END STAGE LIVER DISEASE
                                    <Option value="METABOLIC LIVER DISEASE" <% If objRS("PostBillingDx")="METABOLIC LIVER DISEASE" Then Response.Write "Selected"%>>METABOLIC LIVER DISEASE
									
							</select></td>
						</tr>

						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS("DxChanged")="Yes" Then Response.Write "CHECKED"%>> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS("DxChanged")="No" or IsNull(objRS("DxChanged")) Then Response.Write "CHECKED"%> > No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>

					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Primary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PostPrimDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=100 size=64 value="<%=objRS("PostPrimDxSpecify")%>" ID="Text11"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select19">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PostSecDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS("PostSecDxSpecify")%>" ID="Text12"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS("PostOtherDx")%>" ID="Text13"></td>

						</tr>
						</Table>

		<%

		elseIf  objRS2("Organ")="Intestine" Then

				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportIOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					
					Attending = objRS("Surgeon1")
					BackAttending = objRS("BackSurgeon1")
					Authenticator=objRS("TxAuthenticatedBy")
					BackAuthenticator=objRS("BacktableAuthenticatedBy")
					AuthenticatorDate=objRS("TxAuthenticatedDate")
					BackAuthenticatorDate=objRS("BacktableAuthenticatedDate")
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form onsubmit="return formvalidation(this)" action="note.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay ID="Form2">
									<input type="hidden" name="Action" value="Update" >
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>" ID="Hidden4">
									</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%="Intestine "&objRS("IntestineType")%></font></p></td>
							<td><p>Tx on: <font color="Red"><%=objRS("TxDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr>	<td width="25%"><font face="Arial Black">Pre-Op Diagnosis</font></td>
						<td></td>
					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Primary Intestine Dx</td>
						<td><%=objRS("PrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS("PrimDx")%>">

						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS("PrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS("PrimDxSpecify")%>" >

						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Intestine Dx</td>
									<td><%=objRS("SecDx")%></td>
								<input type="hidden" name="txtSecDx" value="<%=objRS("SecDx")%>">

						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS("SecDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS("SecDxSpecify")%>" >
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS("OtherDx")%>" >
						</tr>
						<tr></tr>
						<tr><td ><font face="Arial Black">Billing Diagnosis</td>
							<td><select name=txtPostBillingDx >
									<Option value="" <% If objRS("PostBillingDx")="" Then Response.Write "Selected"%>>
									<Option value="Small Bowel Disease" <% If objRS("PostBillingDx")="Small Bowel Disease" Then Response.Write "Selected"%>>Small Bowel Disease

							</select></td>
						</tr>

						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS("DxChanged")="Yes" Then Response.Write "CHECKED"%>> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS("DxChanged")="No" or IsNull(objRS("DxChanged")) Then Response.Write "CHECKED"%> > No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>

					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Primary Intestine Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("IDxCode")&" - "& objRS1("IDx")%>" <% If objRS("PostPrimDx")=objRS1("IDxCode")&" - "& objRS1("IDx") Then Response.Write "Selected"%>>
							<%=objRS1("IDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=100 size=64 value="<%=objRS("PostPrimDxSpecify")%>" ID="Text3"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Secondary Intestine Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from IDiagnosis order by IDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select4">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("IDxCode")&" - "& objRS1("IDx")%>" <% If objRS("PostSecDx")=objRS1("IDxCode")&" - "& objRS1("IDx") Then Response.Write "Selected"%>>
							<%=objRS1("IDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS("PostSecDxSpecify")%>" ID="Text4"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS("PostOtherDx")%>" ID="Text1"></td>

						</tr>
						</Table>

		<%
		Else

				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Attending = objRS("Surgeon1")
					BackAttending = objRS("BackSurgeon1")
					Authenticator=objRS("TxAuthenticatedBy")
					BackAuthenticator=objRS("BacktableAuthenticatedBy")
					AuthenticatorDate=objRS("TxAuthenticatedDate")
					BackAuthenticatorDate=objRS("BacktableAuthenticatedDate")
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td><form action="note.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=objRS("TxID")%>" method=post name=frmDisplay ID="Form3">
									<input type="hidden" name="Action" value="Update" ID="Hidden5">
									<input type="hidden" name="KType" value="<%=objRS("KidneyType")%>" ID="Hidden6">
									<input type="hidden" name="PType" value="<%=objRS("PancreasType")%>" ID="Hidden7">
									<input type="hidden" name="DIsletNumber" value="<%=objRS("NumberIsletDonors")%>" ID="Hidden8">
									<input type="hidden" name="TxDate" value="<%=objRS("TxDate")%>" ID="Hidden9">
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
					<hr color="#191995">
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr>	<td colspan="2"><font face="Arial Black">Pre-Op Diagnosis</font></td>

					</tr>
					<tr>
						<td bgcolor="#dbdbdb">Kidney Dx</td>
						<td><%=objRS("KPrimDx")%></td>
						<input type="hidden" name="txtPrimDx" value="<%=objRS("KPrimDx")%>" >

						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><%=objRS("KPrimDxSpecify")%></td>
									<input type="hidden" name="txtPrimDxSpecify" value="<%=objRS("KPrimDxSpecify")%>" ID="Hidden1">
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Pancreas Dx</td>
									<td><%=objRS("PPrimDx")%></td>
						<input type="hidden" name="txtSecDx" value="<%=objRS("PPrimDx")%>" ID="Hidden10">
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td><%=objRS("PPrimDxSpecify")%></td>
									<input type="hidden" name="txtSecDxSpecify" value="<%=objRS("PPrimDxSpecify")%>" >
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><%=objRS("OtherDx")%></td>
									<input type="hidden" name="txtOtherDx" value="<%=objRS("OtherDx")%>" >
						</tr>

						<tr></tr>
						<tr><td width="20%" ><font face="Arial Black">Billing Diagnosis</td>
							<td width="80%"><select name=txtPostBillingDx >
									<Option value="" <% If objRS("PostBillingDx")="" Then Response.Write "Selected"%>>
									<Option value="KIDNEY FAILURE" <% If objRS("PostBillingDx")="KIDNEY FAILURE" Then Response.Write "Selected"%>>KIDNEY FAILURE
									<Option value="ESRD: END STAGE RENAL DISEASE" <% If objRS("PostBillingDx")="ESRD: END STAGE RENAL DISEASE" Then Response.Write "Selected"%>>ESRD: END STAGE RENAL DISEASE

							</select></td>
						</tr>

						<tr><td colspan="2"><font face="Arial Black">Did the Diagnosis Change?
						<input type=radio name=txtDxChanged value="Yes" <% If objRS("DxChanged")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
						<input type=radio name=txtDxChanged value="No" <% If objRS("DxChanged")="No" or IsNull(objRS("DxChanged")) Then Response.Write "CHECKED"%> ID="Radio2"> No
								</td></tr>
						<tr>	<td colspan="2"><font face="Arial Black">If Yes, Enter Post-Op Diagnosis</font></td>

					</tr>
					<tr>
						<td bgcolor="#dbdbdb"><font color="Purple">Kidney Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from KDiagnosis order by KDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostPrimDx >
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("KDxCode")&" - "& objRS1("KDx")%>" <% If objRS("PostPrimDx")=objRS1("KDxCode")&" - "& objRS1("KDx") Then Response.Write "Selected"%>>
							<%=objRS1("KDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td ><input type=text name=txtPostPrimDxSpecify maxlength=100 size=64 value="<%=objRS("PostPrimDxSpecify")%>" ID="Text2"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Pancreas Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from PDiagnosis order by PDx", Oconn, 1, 3
								%>
							<td ><select name=txtPostSecDx ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("PDxCode")&" - "& objRS1("PDx")%>" <% If objRS("PostSecDx")=objRS1("PDxCode")&" - "& objRS1("PDx") Then Response.Write "Selected"%>>
							<%=objRS1("PDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td><input type=text name=txtPostSecDxSpecify maxlength=50 size=64 value="<%=objRS("PostSecDxSpecify")%>" ID="Text5"></td>
						</tr>
						<tr></tr>
						<tr>
									<td bgcolor="#dbdbdb">Other Diagnosis:</td>
									<td><input type=text name="txtPostOtherDx" maxlength=50 size=64 value="<%=objRS("PostOtherDx")%>" ID="Text6"></td>

						</tr>
						</Table>

		<%
		End IF%>
		<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qTxCarePlan"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDTx"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Tx")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">Plan of Care</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
							<tr><td bgcolor="#dbdbdb" width="20%" align="center">Type of Request <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Consult or Transfer of Care Service</td>
								<td bgcolor="#dbdbdb" width="62%" align="center">...........................Medical........Concerns..............................</td>
							</tr>
							<tr>
								<td align="center"><Select name=txtNewRequestType ID="Select1">
											<Option>
											<Option>Consultation
											<Option>Transfer of Care
											<Option>Concurrent Care for Critical Care Physician Services
											</Select></td>
								<td align="center"><Select name=txtNewService ID="Select3">
											<Option>
											<Option>Hepatology
											<Option>Nephrology
											<Option>Critical Care
											<Option>Hematology
											<Option>Infectious Disease
											<Option>Cardiology
											<Option>Neurology
											<Option>Acute Pain Service
											<Option>Thoracic Surgery
											</Select><br><input type=text name=txtNewServiceOther maxlength=50 size=20 ID="Text7"></td>
								<td align="center"><Select name=txtNewConcern1 ID="Select5">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
											<Select name=txtNewConcern2 ID="Select6">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
											<Select name=txtNewConcern3 ID="Select7">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
											<Select name=txtNewConcern4 ID="Select8">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
											<Select name=txtNewConcern5 ID="Select9">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
											<Select name=txtNewConcern6 ID="Select10">
											<option></option>
											<Option value="">- - -Hepatology- - -
											<Option >Liver failure
											<Option >Abnormal liver function
											<Option >Encephalopathy
											<Option >Hyperbilirubinemia
											<Option >Hepatitis C
											<Option >Hepatitis B
											<Option >HCC
											<Option value="">- - -Nephrology- - -
											<Option >Renal failure
											<Option >Hypotension
											<Option >Hypertension
											<Option >Hyperacute rejection
											<Option >Electrolyte imbalance
											<Option value="">- - -Critical Care- - -
											<Option >Hypoxemia
											<Option >Hypotension
											<Option >Encephalopathy
											<Option value="">- - -Hematology- - -
											<Option >Hypocoagulable
											<Option >Hypercoagulable
											<Option value="">- - -Infectious Disease- - -
											<Option >Poor immune function
											<Option >Bacterial infection
											<Option >Fungal infection
											<Option >Sepsis
											<Option >High-risk for infection
											<Option value="">- - -Cardiology- - -
											<Option >Dysrhythmia
											<Option >Heart failure
											<Option value="">- - -Neurology- - -
											<Option >Seizures
											<Option >Encephalopathy
											<Option value="">- - -Acute Pain Service- - -
											<Option >Severe surgical pain
											<Option value="">- - -Thoracic Surgery- - -
											<Option >Pneumothoracic
											<Option >Hydrothoracic
											<Option >Pericardial effusion
											<Option >Empyema
											</Select>
								<input type=text name=txtNewConcernOther maxlength=500 size=55 ID="Text8"></td>

							</tr>
							<%Do While not objRS4.EOF%>
							<tr>
								<td align="center"><Select name="txtRequestType<%=objRS4("PlanID")%>" ID="Select11">
											<Option <% If objRS4("RequestType")="Consultation" Then Response.Write "Selected"%>>Consultation
											<Option <% If objRS4("RequestType")="Transfer of Care" Then Response.Write "Selected"%>>Transfer of Care
											<Option <% If objRS4("RequestType")="Concurrent Care for Critical Care Physician Services" Then Response.Write "Selected"%>>Concurrent Care for Critical Care Physician Services
											</Select></td>
								<td align="center"><Select name="txtService<%=objRS4("PlanID")%>" ID="Select12">
											<Option <% If objRS4("Service")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Service")="Hepatology" Then Response.Write "Selected"%>>Hepatology
											<Option <% If objRS4("Service")="Nephrology" Then Response.Write "Selected"%>>Nephrology
											<Option <% If objRS4("Service")="Critical Care" Then Response.Write "Selected"%>>Critical Care
											<Option <% If objRS4("Service")="Hematology" Then Response.Write "Selected"%>>Hematology
											<Option <% If objRS4("Service")="Infectious Disease" Then Response.Write "Selected"%>>Infectious Disease
											<Option <% If objRS4("Service")="Cardiology" Then Response.Write "Selected"%>>Cardiology
											<Option <% If objRS4("Service")="Neurology" Then Response.Write "Selected"%>>Neurology
											<Option <% If objRS4("Service")="Acute Pain Service" Then Response.Write "Selected"%>>Acute Pain Service
											<Option <% If objRS4("Service")="Thoracic Surgery" Then Response.Write "Selected"%>>Thoracic Surgery
											<Option <% If objRS4("Service")="Other" Then Response.Write "Selected"%>>Other
											</Select><br><input type=text name="txtServiceOther<%=objRS4("PlanID")%>" maxlength=50 size=20 value="<%=objRS4("ServiceOther")%>" ID="Text9"></td>
								<td align="center"><Select name="txtConcern1<%=objRS4("PlanID")%>" ID="Select13">
											<Option <% If objRS4("Concern1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern1")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern1")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern1")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern1")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern1")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern1")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern1")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern1")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern1")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern1")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern1")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern1")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern1")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern1")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern1")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern1")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern1")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern1")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern1")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern1")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern1")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern1")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern1")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern1")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern1")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern1")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern1")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern1")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern1")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
											<Select name="txtConcern2<%=objRS4("PlanID")%>" ID="Select14">
											<Option <% If objRS4("Concern2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern2")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern2")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern2")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern2")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern2")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern2")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern2")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern2")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern2")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern2")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern2")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern2")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern2")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern2")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern2")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern2")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern2")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern2")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern2")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern2")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern2")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern2")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern2")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern2")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern2")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern2")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern2")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern2")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern2")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
											<Select name="txtConcern3<%=objRS4("PlanID")%>" ID="Select15">
											<Option <% If objRS4("Concern3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern3")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern3")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern3")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern3")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern3")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern3")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern3")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern3")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern3")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern3")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern3")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern3")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern3")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern3")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern3")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern3")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern3")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern3")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern3")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern3")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern3")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern3")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern3")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern3")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern3")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern3")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern3")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern3")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern3")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
											<Select name="txtConcern4<%=objRS4("PlanID")%>" ID="Select16">
											<Option <% If objRS4("Concern4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern4")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern4")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern4")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern4")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern4")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern4")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern4")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern4")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern4")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern4")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern4")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern4")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern4")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern4")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern4")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern4")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern4")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern4")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern4")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern4")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern4")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern4")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern4")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern4")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern4")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern4")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern4")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern4")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern4")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
											<Select name="txtConcern5<%=objRS4("PlanID")%>" ID="Select17">
											<Option <% If objRS4("Concern5")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern5")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern5")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern5")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern5")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern5")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern5")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern5")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern5")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern5")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern5")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern5")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern5")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern5")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern5")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern5")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern5")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern5")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern5")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern5")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern5")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern5")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern5")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern5")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern5")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern5")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern5")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern5")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern5")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern5")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
											<Select name="txtConcern6<%=objRS4("PlanID")%>" ID="Select18">
											<Option <% If objRS4("Concern6")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Concern6")="Abnormal liver function" Then Response.Write "Selected"%>>Abnormal liver function
											<Option <% If objRS4("Concern6")="Dysrhythmia" Then Response.Write "Selected"%>>Dysrhythmia
											<Option <% If objRS4("Concern6")="Electrolyte imbalance" Then Response.Write "Selected"%>>Electrolyte imbalance
											<Option <% If objRS4("Concern6")="Empyema" Then Response.Write "Selected"%>>Empyema
											<Option <% If objRS4("Concern6")="Encephalopathy" Then Response.Write "Selected"%>>Encephalopathy
											<Option <% If objRS4("Concern6")="Heart failure" Then Response.Write "Selected"%>>Heart failure
											<Option <% If objRS4("Concern6")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
											<Option <% If objRS4("Concern6")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
											<Option <% If objRS4("Concern6")="HCC" Then Response.Write "Selected"%>>HCC
											<Option <% If objRS4("Concern6")="High-risk for infection" Then Response.Write "Selected"%>>High-risk for infection
											<Option <% If objRS4("Concern6")="Hydrothoracic" Then Response.Write "Selected"%>>Hydrothoracic
											<Option <% If objRS4("Concern6")="Hypotension" Then Response.Write "Selected"%>>Hypotension
											<Option <% If objRS4("Concern6")="Hypertension" Then Response.Write "Selected"%>>Hypertension
											<Option <% If objRS4("Concern6")="Hyperacute rejection" Then Response.Write "Selected"%>>Hyperacute rejection
											<Option <% If objRS4("Concern6")="Hyperbilirubinemia" Then Response.Write "Selected"%>>Hyperbilirubinemia
											<Option <% If objRS4("Concern6")="Hypocoagulable" Then Response.Write "Selected"%>>Hypocoagulable
											<Option <% If objRS4("Concern6")="Hypercoagulable" Then Response.Write "Selected"%>>Hypercoagulable
											<Option <% If objRS4("Concern6")="Hypoxemia" Then Response.Write "Selected"%>>Hypoxemia
											<Option <% If objRS4("Concern6")="Bacterial infection" Then Response.Write "Selected"%>>Bacterial infection
											<Option <% If objRS4("Concern6")="Fungal infection" Then Response.Write "Selected"%>>Fungal infection
											<Option <% If objRS4("Concern6")="Liver failure" Then Response.Write "Selected"%>>Liver failure
											<Option <% If objRS4("Concern6")="Pneumothoracic" Then Response.Write "Selected"%>>Pneumothoracic
											<Option <% If objRS4("Concern6")="Pericardial effusion" Then Response.Write "Selected"%>>Pericardial effusion
											<Option <% If objRS4("Concern6")="Poor immune function" Then Response.Write "Selected"%>>Poor immune function
											<Option <% If objRS4("Concern6")="Renal failure" Then Response.Write "Selected"%>>Renal failure
											<Option <% If objRS4("Concern6")="Respiratory failure" Then Response.Write "Selected"%>>Respiratory failure
											<Option <% If objRS4("Concern6")="Sepsis" Then Response.Write "Selected"%>>Sepsis
											<Option <% If objRS4("Concern6")="Seizures" Then Response.Write "Selected"%>>Seizures
											<Option <% If objRS4("Concern6")="Severe surgical pain" Then Response.Write "Selected"%>>Severe surgical pain
											</Select>
								<input type=text name="txtConcernOther<%=objRS4("PlanID")%>" maxlength=500 size=55  value="<%=objRS4("ConcernOther")%>" ID="Text10"></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
						<table>
						<tr><td  bgcolor="#dbdbdb"><p><font face="Arial Black">Surgeon Note</font></p></td>
							<td><p><font color="Red">Please indicate any surgical extra effort with time required and why</font>
								<br><textarea rows=8 cols=80 name=txtSurgeonNote><%=objRS("SurgeonNote")%></textarea></td>
						</tr>
						</table>

					<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing%>
		<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%'If FullAccess and (Len(Authenticator)=0 or ISNULL(Authenticator) ) then%>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>

						</tr>
					</table>




		
		<font face="Arial Black">Transplant Operative Report</font>
			<%if Len(Authenticator)>0 then%>
			<br>Authenticated by <%=Authenticator%> on <%=AuthenticatorDate%>
			<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>
			<br>
			<%End If%>
			<table><tr>
					<td><form target="report" action="../reports/OpNote.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay ID="Form4">

				<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> ID="Hidden3">
				<input type=submit name=btnSubmit value="Printable" ID="Submit1"></form></td>

				<%If UserRS("username")=Attending  then%>
				<%'If Session("user_id")="mpeccoud"  then%>
					<td><form target="report" action="../reports/OpNoteMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay ID="Form1">
					<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
					<input type=submit name=btnSubmit value="Preview and Authenticate" ></form></td>
				<%End IF%>
				</tr>
				</table>

			<font face="Arial Black">Backtable Prep of Organ Report</font>
			<%if Len(BackAuthenticator)>0 then%>
			<br>Authenticated by <%=BackAuthenticator%> on <%=BackAuthenticatorDate%>
			<a target=_blank href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes</a>

			<%End IF%>
			<table><tr>
					
				<%If UserRS("username")=BackAttending  then%>
				<%'If Session("user_id")="mpeccoud"  then%>
					<td><form target="report" action="../reports/OpNoteBackMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay ID="Form8">
					<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> ID="Hidden14">
					<input type=submit name=btnSubmit value="Preview and Authenticate" ID="Submit4"></form>	</td>
				<%end IF%>
			</tr>
			</table>


		



		<%objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
				UserRS.Close
				Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

