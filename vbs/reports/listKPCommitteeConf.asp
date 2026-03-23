<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objCmd4
					Dim objRSMD
					Dim ofield
					Dim strSQL
					Dim objRSSW
					Dim objRSDiet
					dim objRSTx
					dim objRSOtherTx
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					'Verify user access rights
					
					Dim FullAccess
					If Session("user_id")="mpeccoud" or Session("user_id")="kburman" or Session("user_id") ="bcpan"  or Session("user_id")="morantes" or Session("user_id") ="aalm" or Session("user_id")="ranumkl" or Session("user_id")="dvillez"   or Session("user_id")="cjma"  then
                    FullAccess= 1
                    Else
					FullAccess= 0
                    End If
                    
					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Kidney/Pancreas Transplant Committee Conference List from  <%=Request.Form("txtStart")%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListKPCommitteeConf where Committee='"&Request.Form("txtStart")&"' "
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th>Conference Date</th>
<th>Organ</th>
<th>PatientName</th>
<th>U#</th>
<%
Do while not objRS1.EOF
Response.write "<tr>"
Response.write "<td>"&objRS1("Committee")& "&nbsp;</td>"
Response.write "<td>"&objRS1("Organ")& "&nbsp;</td>"%>
<td><%=objRS1("PatientName")%></td>
<%Response.write "<td>"&objRS1("HospitalNum")& "&nbsp;</td>"
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>

<%If Request.Form("Action") = "Update" Then

    'Set required variables
	adCmdText = 1  
	
	objRS1.Requery

    Do while not objRS1.EOF
    
                          
                     'Start building the SQL string to update insurance table
					strSQL = "UPDATE CommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtMD1"))=0 Then
						strSQL = strSQL & ", MD1ID = Null"
					Else
						strSQL = strSQL & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						strSQL = strSQL & ", MD2ID = Null"
					Else
						strSQL = strSQL & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						strSQL = strSQL & ", MD3ID = Null"
					Else
						strSQL = strSQL & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						strSQL = strSQL & ", MD4ID = Null"
					Else
						strSQL = strSQL & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					If Len(Request.Form("txtMD5"))=0 Then
						strSQL = strSQL & ", MD5ID = Null"
					Else
						strSQL = strSQL & ", MD5ID = " &Cstr(Request.Form("txtMD5")) & " "
					End If
					If Len(Request.Form("txtMD6"))=0 Then
						strSQL = strSQL & ", MD6ID = Null"
					Else
						strSQL = strSQL & ", MD6ID = " &Cstr(Request.Form("txtMD6")) & " "
					End If
					If Len(Request.Form("txtMD7"))=0 Then
						strSQL = strSQL & ", MD7ID = Null"
					Else
						strSQL = strSQL & ", MD7ID = " &Cstr(Request.Form("txtMD7")) & " "
					End If
					If Len(Request.Form("txtMD8"))=0 Then
						strSQL = strSQL & ", MD8ID = Null"
					Else
						strSQL = strSQL & ", MD8ID = " &Cstr(Request.Form("txtMD8")) & " "
					End If
					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
					If Len(Request.Form("txtSW1"))=0 Then
						strSQL = strSQL & ", SW1ID = Null"
					Else
						strSQL = strSQL & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						strSQL = strSQL & ", SW2ID = Null"
					Else
						strSQL = strSQL & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						strSQL = strSQL & ", SW3ID = Null"
					Else
						strSQL = strSQL & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						strSQL = strSQL & ", SW4ID = Null"
					Else
						strSQL = strSQL & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					If Len(Request.Form("txtDiet1"))=0 Then
						strSQL = strSQL & ", Diet1ID = Null"
					Else
						strSQL = strSQL & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						strSQL = strSQL & ", Diet2ID = Null"
					Else
						strSQL = strSQL & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						strSQL = strSQL & ", Diet3ID = Null"
					Else
						strSQL = strSQL & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						strSQL = strSQL & ", Diet4ID = Null"
					Else
						strSQL = strSQL & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					If Len(Request.Form("txtTxCoord1"))=0 Then
						strSQL = strSQL & ", TxCoord1ID = Null"
					Else
						strSQL = strSQL & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						strSQL = strSQL & ", TxCoord2ID = Null"
					Else
						strSQL = strSQL & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						strSQL = strSQL & ", TxCoord3ID = Null"
					Else
						strSQL = strSQL & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						strSQL = strSQL & ", TxCoord4ID = Null"
					Else
						strSQL = strSQL & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					
					If Len(Request.Form("txtTxTeam1"))=0 Then
						strSQL = strSQL & ", TxTeam1ID = Null"
					Else
						strSQL = strSQL & ", TxTeam1ID = " &Cstr(Request.Form("txtTxTeam1")) & " "
					End If
					If Len(Request.Form("txtTxTeam2"))=0 Then
						strSQL = strSQL & ", TxTeam2ID = Null"
					Else
						strSQL = strSQL & ", TxTeam2ID = " &Cstr(Request.Form("txtTxTeam2")) & " "
					End If
					If Len(Request.Form("txtTxTeam3"))=0 Then
						strSQL = strSQL & ", TxTeam3ID = Null"
					Else
						strSQL = strSQL & ", TxTeam3ID = " &Cstr(Request.Form("txtTxTeam3")) & " "
					End If
					If Len(Request.Form("txtTxTeam4"))=0 Then
						strSQL = strSQL & ", TxTeam4ID = Null"
					Else
						strSQL = strSQL & ", TxTeam4ID = " &Cstr(Request.Form("txtTxTeam4")) & " "
					End If
					If Len(Request.Form("txtTxTeam5"))=0 Then
						strSQL = strSQL & ", TxTeam5ID = Null"
					Else
						strSQL = strSQL & ", TxTeam5ID = " &Cstr(Request.Form("txtTxTeam5")) & " "
					End If
					If Len(Request.Form("txtTxTeam6"))=0 Then
						strSQL = strSQL & ", TxTeam6ID = Null"
					Else
						strSQL = strSQL & ", TxTeam6ID = " &Cstr(Request.Form("txtTxTeam6")) & " "
					End If
					If Len(Request.Form("txtTxTeam7"))=0 Then
						strSQL = strSQL & ", TxTeam7ID = Null"
					Else
						strSQL = strSQL & ", TxTeam7ID = " &Cstr(Request.Form("txtTxTeam7")) & " "
					End If
					If Len(Request.Form("txtTxTeam8"))=0 Then
						strSQL = strSQL & ", TxTeam8ID = Null"
					Else
						strSQL = strSQL & ", TxTeam8ID = " &Cstr(Request.Form("txtTxTeam8")) & " "
					End If
					
					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & objRS1("ConfID")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing
					
			objRS1.MoveNext
			Loop%>
			
<font color="red">ATTENDEES SAVED FOR THESE PATIENT'S CONFERENCE</font>			


<%else%>



<%objRS1.Requery

If not objRS1.EOF then
    Set objRSMD =  Server.CreateObject("ADODB.Recordset")
			objRSMD.Open "Select * from Employees where Inactive='0' and  Job='MD'and  EmployeeID in ('58','110','128','433','150','170','211','304','362','445','446','447','455','456','474','610','689','619','718','912','922','685') Order by  EmployLName, EmployFName", Oconn, 1, 3
	Set objRSSW =  Server.CreateObject("ADODB.Recordset")
			objRSSW.Open "Select * from Employees where Inactive=0 and Job='SW' and  EmployeeID in ('89','683','668') Order by  EmployLName, EmployFName", Oconn, 1, 3
	Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
			objRSDiet.Open "Select * from Employees where Inactive=0 and Job='Dietician' and  EmployeeID in ('92','178','519','524') Order by  EmployLName, EmployFName", Oconn, 1, 3
	Set objRSTx =  Server.CreateObject("ADODB.Recordset")
			objRSTx.Open "Select * from Employees where Inactive=0 and Job='Nurse' and  EmployeeID in ('43','516','77','134','900','332','457','653','500','516','488','588','866')  Order by  EmployLName, EmployFName", Oconn, 1, 3
    Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
			objRSOtherTx.Open "Select * from Employees where Inactive='0' and  EmployeeID in ('97','357','194','801','165', '333','347','374','249','378','520','821','550','638','654','745','858','830','855','544','337','889')  Order by  EmployLName, EmployFName", Oconn, 1, 3
	%>
<br />
<br />	
Enter Attendees of the Meeting here (if previously entered it will overwrite): 

	
<Table border=0 cellpadding="0" cellspacing="0" width="80%" ID="Table14">
<form action="listKPCommitteeConf.asp" method=post name=frmDisplay>
<input type="hidden" name="Action" value="Update">
<input type="hidden" name="txtStart" value=<%=Request.Form("txtStart")%>>
						<tr></tr>
						<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dieticians</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="23%" bgcolor="#dbdbdb">Other</td>
						</tr>	
					<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD5>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" >
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" >
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" >
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam1>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam5>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
                            <td><input type=text name=txtOtherMD1 maxlength=50 size=20 ></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD6>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" >
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" >
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" >
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam6>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 ></td>
							
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtMD7>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" >
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" >
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" >
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam3>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam7>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 ></td>
						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop
                            objRSMD.MoveFirst
							

							%>
							</select>
							</td>
							<td >
							<select name=txtMD8>
							<option></option>
							<%
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" >
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing


							%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" >
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" >
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" >
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							%>
							</select>
							</td>

							
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop

							objRSOtherTx.MoveFirst


							%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam8>
							<option></option>
							<%
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" >
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 ></td>
						</tr>

						</table>
													


<%If FullAccess then%>
		<input type=submit name=btnSubmit value="Save">
		<Input Type="reset" Value="Reset">
<%end If%>
</form>
<%End If

End If

'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
