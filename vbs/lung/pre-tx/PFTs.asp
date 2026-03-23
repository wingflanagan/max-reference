<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
	<title>MAX</title>
	</head>
	<body bgcolor=white style="font:10pt Arial">
	<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
					<%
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
					objCmd2.CommandText = "qLungpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing

			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx"  Then

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLungClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", MedCondition = '"& Cstr(Request.Form("txtMedCondition")) & "'"
					strSQL = strSQL & ", FunctionStatus = '"& Cstr(Request.Form("txtFunctionStatus")) & "'"
					strSQL = strSQL & ", PhyCapacity = '"& Cstr(Request.Form("txtPhyCapacity")) & "'"
					strSQL = strSQL & ", LifeSupport = '"& Cstr(Request.Form("txtLifeSupport")) & "'"
					strSQL = strSQL & ", OtherMechanism = '"& Cstr(newstr(Request.Form("txtOtherMechanism"))) & "'"
					strSQL = strSQL & ", O2Use = '"& Cstr(newstr(Request.Form("txtO2Use"))) & "'"
					strSQL = strSQL & ", O2UseDate = '"& Cstr(newstr(Request.Form("txtO2UseDate"))) & "'"
					If Request.Form("txtECMO") = 1 Then
					strSQL = strSQL & ", ECMO = 1 "
					Else
					strSQL = strSQL & ", ECMO = 0 "
					End If
					If Request.Form("txtIABP") = 1 Then
					strSQL = strSQL & ", IABP = 1 "
					Else
					strSQL = strSQL & ", IABP = 0 "
					End If
					If Request.Form("txtProstaInf") = 1 Then
					strSQL = strSQL & ", ProstaInf = 1 "
					Else
					strSQL = strSQL & ", ProstaInf = 0 "
					End If
					If Request.Form("txtProstaInh") = 1 Then
					strSQL = strSQL & ", ProstaInh = 1 "
					Else
					strSQL = strSQL & ", ProstaInh = 0 "
					End If
					If Request.Form("txtInhNO") = 1 Then
					strSQL = strSQL & ", InhNO = 1 "
					Else
					strSQL = strSQL & ", InhNO = 0 "
					End If
					If Request.Form("txtVentilator") = 1 Then
					strSQL = strSQL & ", Ventilator = 1 "
					Else
					strSQL = strSQL & ", Ventilator = 0 "
					End If
					strSQL = strSQL & ", ADL = '" & Request.Form("txtADL") & "'"
					strSQL = strSQL & ", ADLComment = '" & newstr(Request.Form("txtADLComment")) & "'"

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

					'Close and dereference database object
					Set objCmd3 = Nothing

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungNYHAQ where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
					Do While not objRS1.EOF
					  If Len(Trim(Request.Form("txtEvalDate"&objRS1("ClassID")))) = 0 Then
						oConn.Execute("DELETE FROM LungNYHAQ WHERE ClassID = " & objRS1("ClassID"))
					  Else
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LungNYHAQ SET "

						'Add the value to the SQL string
						strSQL = strSQL & " EvalDate = '"& Cstr(Request.Form("txtEvalDate"&objRS1("ClassID")))&"'"

						strSQL = strSQL & ", NYHAQClass = '"& Cstr(Request.Form("txtNYHAQClass"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", ADLAssistance = '"& Cstr(Request.Form("txtADLAssistance"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", O2Used = '"& Cstr(Request.Form("txtO2Used"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", Time4m = '"& Cstr(Request.Form("txtTime4m"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", Distance = '"& Cstr(Request.Form("txtDistance"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", StartSaturation = '"& Cstr(Request.Form("txtStartSaturation"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", EndSaturation = '"& Cstr(Request.Form("txtEndSaturation"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", MaxO2 = '"& Cstr(Request.Form("txtMaxO2"&objRS1("ClassID")))&"'"
						strSQL = strSQL & ", LiterFlow = '"& Cstr(Request.Form("txtLiterFlow"&objRS1("ClassID")))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ClassID =" & objRS1("ClassID")&") "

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
					objRS1.Close
					Set objRS1 = Nothing

					If Len(Request.Form("txtNewEvalDate"))>0 Then
						'Start building the SQL string
						strInsert = "Insert into LungNYHAQ (ReferralID, EvalDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewEvalDate"))&"' "

						strInsert = strInsert & ", NYHAQClass"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewNYHAQClass"))&"' "

						strInsert = strInsert & ", ADLAssistance"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewADLAssistance"))&"' "

						strInsert = strInsert & ", O2Used"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewO2Used")))&"' "

						strInsert = strInsert & ", Time4m"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTime4m")))&"' "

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

					Set objRS1 = oConn.Execute("SELECT * FROM LungAssistVent WHERE ReferralID = " & Request.QueryString("Referral"))
					Do While Not objRS1.EOF
					  If Len(Trim(Request.Form("txtVentDate"&objRS1("VentID")))) = 0 Then
						oConn.Execute("DELETE FROM LungAssistVent WHERE VentID = " & objRS1("VentID"))
					  Else
						strSQL = "UPDATE LungAssistVent SET"
						strSQL = strSQL & " VentDate = '" & Request.Form("txtVentDate"&objRS1("VentID")) & "'"
						strSQL = strSQL & ",Ventilation = '" & Request.Form("txtVentilation"&objRS1("VentID")) & "'"
						strSQL = strSQL & ",Comment = '" & newstr(Request.Form("txtComment"&objRS1("VentID"))) & "'"
						strSQL = strSQL & " WHERE VentID = " & objRS1("VentID")
						oConn.Execute(strSQL)
					  End If
					  objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing
					If Len(Request.Form("txtNewVentDate"))>0 Then
						strInsert = "Insert into LungAssistVent (ReferralID,VentDate"
						strValues = "Values (" & Request.QueryString("Referral") & ",'" & Request.Form("txtNewVentDate") & "'"
						strInsert = strInsert & ",Ventilation"
						strValues = strValues &",'" & Request.Form("txtNewVentilation") & "'"
						strInsert = strInsert & ",Comment"
						strValues = strValues &",'" & newstr(Request.Form("txtNewComment")) & "'"
						oConn.Execute(strInsert & ") " & strValues & ")")
					End If

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LungPFTs where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
					Do While not objRS1.EOF
					  If Len(Trim(Request.Form("txtTestDate"&objRS1("TestID")))) = 0 Then
						oConn.Execute("DELETE FROM LungPFTs WHERE TestID = " & objRS1("TestID"))
					  Else
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LungPFTs SET "

						'Add the value to the SQL string
						strSQL = strSQL & " TestDate = '"& Cstr(Request.Form("txtTestDate"&objRS1("TestID")))&"'"

						strSQL = strSQL & ", FVCPre = '"& Cstr(Request.Form("txtFVCPre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FVCPrePercent = '"& Cstr(Request.Form("txtFVCPrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FVCPost = '"& Cstr(Request.Form("txtFVCPost"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FVCPostPercent = '"& Cstr(Request.Form("txtFVCPostPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1Pre = '"& Cstr(Request.Form("txtFEV1Pre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1PrePercent = '"& Cstr(Request.Form("txtFEV1PrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1Post = '"& Cstr(Request.Form("txtFEV1Post"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1PostPercent = '"& Cstr(Request.Form("txtFEV1PostPercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPre = '"& Cstr(Request.Form("txtFEV1FVCPre"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPrePercent = '"& Cstr(Request.Form("txtFEV1FVCPrePercent"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPost = '"& Cstr(Request.Form("txtFEV1FVCPost"&objRS1("TestID")))&"'"
						strSQL = strSQL & ", FEV1FVCPostPercent = '"& Cstr(Request.Form("txtFEV1FVCPostPercent"&objRS1("TestID")))&"'"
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
					  End If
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

						strInsert = strInsert & ", FVCPost"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFVCPost"))&"' "

						strInsert = strInsert & ", FVCPostPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFVCPostPercent"))&"' "

						strInsert = strInsert & ", FEV1Pre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1Pre"))&"' "

						strInsert = strInsert & ", FEV1PrePercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1PrePercent"))&"' "

						strInsert = strInsert & ", FEV1Post"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1Post"))&"' "

						strInsert = strInsert & ", FEV1PostPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1PostPercent"))&"' "

						strInsert = strInsert & ", FEV1FVCPre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPre"))&"' "

						strInsert = strInsert & ", FEV1FVCPrePercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPrePercent"))&"' "

						strInsert = strInsert & ", FEV1FVCPost"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPost"))&"' "

						strInsert = strInsert & ", FEV1FVCPostPercent"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFEV1FVCPostPercent"))&"' "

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
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>
					<form action="PFTs.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post>
					<input type="hidden" name="Action" value="Update">
					<table width=800 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
					<tr><td><b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%>&nbsp;<%=objRS2("MiddleName")%>&nbsp;&nbsp;U<%=Replace(objRS2("HospitalNum"),"-","")%></td>
					<td align=center><b>Referred <%=objRS("ReferralDate")%></td>
					<td align=center><b>DOB <%=objRS2("DOB")%></td>
					<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>
					<tr><td colspan=4><hr></td></tr>
					</table>
					<p><b>Activities of Daily Living</b></p>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial">
					<tr><td align=right>Type:</td><td><select name=txtADL>
					<option value=""></option>
					<option value="No" <%If objRS("ADL") = "No" Then Response.Write "selected"%>>No Assistance Needed - is or would be able to live independently</option>
					<option value="Some" <%If objRS("ADL") = "Some" Then Response.Write "selected"%>>Some Assistance Needed - unable to perform iADLs, but able to perform basic ADLs</option>
					<option value="Total" <%If objRS("ADL") = "Total" Then Response.Write "selected"%>>Total Assistance Needed - needs assistance with both iADLs and basic ADLs</option>
					</select></td></tr>
					<tr valign=top><td align=right>Comments:</td><td><textarea rows=3 cols=70 style="font:10pt Arial" name=txtADLComment><%=objRS("ADLComment")%></textarea></td></tr>
					</table>
					<p><b>FFP Scores</b></p>
					<Table width=600 border=1 cellpadding="1" cellspacing="0" style="font:10pt Arial">
					<tr bgcolor="#dbdbdb"><td align="center">Date</td><td align="center">Score</td></tr>
					<%Set objRS1 = oConn.Execute("Select * from physActivity Where ReferralID = " & Request.QueryString("Referral") & " order by ffpDate desc")
					Do While not objRS1.EOF%>
						<tr><td><%=objRS1("ffpDate")%></td><td><%=getFfpScore(Request.QueryString("ID"),Request.QueryString("Referral"),objRS1("ffpDate"),oConn)%></td></tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table>
					<p><b>Oxygen & Ventilation Support</b></p>
					<Table width=600 border=1 cellpadding="1" cellspacing="0" style="font:10pt Arial">
						<tr valign=bottom><td bgcolor="#dbdbdb"  align="center">Date</td>
								<td bgcolor="#dbdbdb" align="center">O2 used<br>at rest</td>
								<td bgcolor="#dbdbdb" align="center">4m Walk Time</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/Distance</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/Start Saturation</td>
								<td bgcolor="#dbdbdb" align="center">6 Minute Walk/End Saturation</td>
								<td bgcolor="#dbdbdb" align="center">Max O2 needed during Walk</td>
								<td bgcolor="#dbdbdb" align="center">Liter Flow</td>
							</tr>
							<tr><td align="center"><input type=text name=txtNewEvalDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td nowrap><input type=text name=txtNewO2Used maxlength=50 size=4 >L/min</td>
								<td nowrap><input type=text name=txtNewTime4m maxlength=50 size=4 onkeyup="this.value=this.value.replace(/\D/g,'')">sec</td>
								<td nowrap align=center><input type=text name=txtNewDistance maxlength=50 size=4 >feet</td>
								<td><input type=text name=txtNewStartSaturation maxlength=50 size=10 ></td>
								<td><input type=text name=txtNewEndSaturation maxlength=50 size=10 ></td>
								<td nowrap><input type=text name=txtNewMaxO2 maxlength=50 size=4 >L/min</td>
								<td nowrap><input type=text name=txtNewLiterFlow maxlength=50 size=4 >L</td>
						</tr>
					<%Set objRS1 = oConn.Execute("Select * from LungNYHAQ Where ReferralID ="&Request.QueryString ("Referral")&" order by EvalDate desc")
					Do While not objRS1.EOF%>
						<tr><td align="center"><input type=text name="txtEvalDate<%=objRS1("ClassID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("EvalDate")%>"></td>
								<td nowrap><input type=text name="txtO2Used<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("O2Used")%>">L/min</td>
								<td nowrap><input type=text name="txtTime4m<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("Time4m")%>" onkeyup="this.value=this.value.replace(/\D/g,'')">sec</td>
								<td nowrap align=center><input type=text name="txtDistance<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("Distance")%>">feet</td>
								<td><input type=text name="txtStartSaturation<%=objRS1("ClassID")%>" maxlength=50 size=10 value="<%=objRS1("StartSaturation")%>"></td>
								<td><input type=text name="txtEndSaturation<%=objRS1("ClassID")%>" maxlength=50 size=10 value="<%=objRS1("EndSaturation")%>"></td>
								<td nowrap><input type=text name="txtMaxO2<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("MaxO2")%>">L/min</td>
								<td nowrap><input type=text name="txtLiterFlow<%=objRS1("ClassID")%>" maxlength=50 size=4 value="<%=objRS1("LiterFlow")%>" >L</td>
						</tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table><br>
					<table border=1 cellpadding="1" cellspacing="0" style="font:10pt Arial">
					<tr>
					<td bgcolor="#dbdbdb" align="center">Assisted Ventilation</td>
					<td bgcolor="#dbdbdb" align="center">Date</td>
					<td bgcolor="#dbdbdb" align="center">Comments</td>
					</tr>
					<tr valign=top>
					<td><Select name=txtNewVentilation>
					<Option>
					<Option>BiPAP
					<Option>CPAP
					<Option>Continuous mechanical
					<Option>Intermittent mechanical
					<Option value="No assisted ventilation needed">Not needed
					</Select></td>
					<td><input type=text name=txtNewVentDate onBlur="validate_date(this,'Vent Date')" maxlength=10 size=10></td>
					<td><textarea rows=2 cols=50 style="font:10pt Arial" name=txtNewComment></textarea></td>
					</tr>
					<%Set objRS1 = oConn.Execute("Select * from LungAssistVent Where ReferralID ="&Request.QueryString ("Referral")&" order by VentDate desc")
					Do While not objRS1.EOF%>
						<tr valign=top>
						<td><Select name="txtVentilation<%=objRS1("VentID")%>">
						<Option <% If objRS1("Ventilation")="" Then Response.Write "Selected"%>>
						<Option <% If objRS1("Ventilation")="BiPAP" Then Response.Write "Selected"%>>BiPAP
						<Option <% If objRS1("Ventilation")="CPAP" Then Response.Write "Selected"%>>CPAP
						<Option <% If objRS1("Ventilation")="Continuous mechanical" Then Response.Write "Selected"%>>Continuous mechanical
						<Option <% If objRS1("Ventilation")="Intermittent mechanical" Then Response.Write "Selected"%>>Intermittent mechanical
						<Option value="No assisted ventilation needed" <% If objRS1("Ventilation")="No assisted ventilation needed" Then Response.Write "Selected"%>>Not needed
						</Select></td>
						<td><input type=text name="txtVentDate<%=objRS1("VentID")%>" onBlur="validate_date(this,'Vent Date')" maxlength=10 size=10 value="<%=objRS1("VentDate")%>"></td>
						<td><textarea rows=2 cols=50 style="font:10pt Arial" name=txtComment<%=objRS1("VentID")%>><%=objRS1("Comment")%></textarea></td>
						</tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table>
					<p><b>Pulmonary Function Tests</b></p>
					<Table border=1 cellpadding="0" cellspacing="0" style="font:10pt Arial">
						<tr><td bgcolor="#dbdbdb" align="center"><font size="-2">Date</td>
								<td bgcolor="#dbdbdb" colspan="4" align="center"><font size="-2">FVC</td>
								<td bgcolor="#dbdbdb" colspan="4" align="center"><font size="-2">FeV 1</td>
								<td bgcolor="#dbdbdb" colspan="4" align="center"><font size="-2">FeV 1/FVC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">VC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">TLC</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">RV</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">DLCO</td>
								<td bgcolor="#dbdbdb" colspan="2" align="center"><font size="-2">DLCO/VA</td>
						</tr>
						<tr><td></td>
								<td  colspan="2" align="center"><font size="-2">Pre-BD</td>
								<td  colspan="2" align="center"><font size="-2">Post-BD</td>
								<td  colspan="2" align="center"><font size="-2">Pre-BD</td>
								<td  colspan="2" align="center"><font size="-2">Post-BD</td>
								<td  colspan="2" align="center"><font size="-2">Pre-BD</td>
								<td  colspan="2" align="center"><font size="-2">Post-BD</td>
								<td  colspan="2" align="center"><font size="-2"></td>
								<td  colspan="2" align="center"><font size="-2"></td>
								<td  colspan="2" align="center"><font size="-2"></td>
								<td  colspan="2" align="center"><font size="-2"></td>
								<td  colspan="2" align="center"><font size="-2"></td>
						</tr>
						<tr><td align="center"><input type=text style="font-size: 6.5pt"  name=txtNewTestDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPost maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFVCPostPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1Pre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1PrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1Post maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1PostPercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPre maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPrePercent maxlength=10 size=1 >%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPost maxlength=10 size=3 ></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name=txtNewFEV1FVCPostPercent maxlength=10 size=1 >%</td>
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
						<%Set objRS1 = oConn.Execute("Select * from LungPFTs Where PatientID ="&Request.QueryString ("ID")&" order by TestDate desc")
						Do While not objRS1.EOF%>
							<tr><td align="center"><input type=text style="font-size: 6.5pt" name="txtTestDate<%=objRS1("TestID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS1("TestDate")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FVCPre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FVCPrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPost<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FVCPost")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFVCPostPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FVCPostPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1Pre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1Pre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1PrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1PrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1Post<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1Post")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1PostPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1PostPercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPre<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1FVCPre")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPrePercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1FVCPrePercent")%>">%</td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPost<%=objRS1("TestID")%>" maxlength=10 size=3 value="<%=objRS1("FEV1FVCPost")%>"></td>
							<td><font size="-2"><input type=text style="font-size: 6.5pt" name="txtFEV1FVCPostPercent<%=objRS1("TestID")%>" maxlength=10 size=1 value="<%=objRS1("FEV1FVCPostPercent")%>">%</td>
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
						Loop
					    objRS1.Close
					    Set objRS1 = Nothing%>
					</table>
					<br>
					<table border=0 cellpadding="0" cellspacing="0">
						<tr>
							<td>
								<%If FullAccess Then%>
									<input type=submit name=btnSubmit value="Save">
									<Input Type="reset" Value="Reset">
									<%If Request("btnSubmit") = "Save" Then Response.Write "<font size=2 color=purple><b>Save Successful!</b></font>"
								End If%>
							</td>
						</tr>
					</table>
					</form>
				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



' *******************************************************************************************************
' * Step2: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" or objRS2("PatientType")="Outside Tx" Then%>
			<p>Not available </p>

		<%End If

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
	</body>
</html>