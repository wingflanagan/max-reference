<%Option Explicit%>
<html>
<head><title>Tx Committee</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
				Dim conn_max
				Dim rs
				Dim rsMD
				Dim rsPH
				Dim rsSW
				Dim rsDiet
				Dim rsTx
				Dim rsFin
				Dim rsPss
				Dim rsJob
				Dim sql

				Set conn_max = Server.CreateObject("ADODB.connection")
				conn_max.open Session("conn_max")

				If Request("btnSubmit") = "Save" Then
					sql = sql & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtMD1"))=0 Then
						sql = sql & ", MD1ID = Null"
					Else
						sql = sql & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						sql = sql & ", MD2ID = Null"
					Else
						sql = sql & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						sql = sql & ", MD3ID = Null"
					Else
						sql = sql & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						sql = sql & ", MD4ID = Null"
					Else
						sql = sql & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					If Len(Request.Form("txtMD5"))=0 Then
						sql = sql & ", MD5ID = Null"
					Else
						sql = sql & ", MD5ID = " &Cstr(Request.Form("txtMD5")) & " "
					End If
					If Len(Request.Form("txtMD6"))=0 Then
						sql = sql & ", MD6ID = Null"
					Else
						sql = sql & ", MD6ID = " &Cstr(Request.Form("txtMD6")) & " "
					End If
					If Len(Request.Form("txtMD7"))=0 Then
						sql = sql & ", MD7ID = Null"
					Else
						sql = sql & ", MD7ID = " &Cstr(Request.Form("txtMD7")) & " "
					End If
					If Len(Request.Form("txtMD8"))=0 Then
						sql = sql & ", MD8ID = Null"
					Else
						sql = sql & ", MD8ID = " &Cstr(Request.Form("txtMD8")) & " "
					End If
					If Len(Request.Form("txtMD9"))=0 Then
						sql = sql & ", MD9ID = Null"
					Else
						sql = sql & ", MD9ID = " &Cstr(Request.Form("txtMD9")) & " "
					End If
					If Len(Request.Form("txtMD10"))=0 Then
						sql = sql & ", MD10ID = Null"
					Else
						sql = sql & ", MD10ID = " &Cstr(Request.Form("txtMD10")) & " "
					End If
					If Len(Request.Form("txtMD11"))=0 Then
						sql = sql & ", MD11ID = Null"
					Else
						sql = sql & ", MD11ID = " &Cstr(Request.Form("txtMD11")) & " "
					End If
					If Len(Request.Form("txtMD12"))=0 Then
						sql = sql & ", MD12ID = Null"
					Else
						sql = sql & ", MD12ID = " &Cstr(Request.Form("txtMD12")) & " "
					End If
					sql = sql & ", OtherMD = '"& Cstr(Request.Form("txtOtherMD")) & "'"
					If Len(Request.Form("txtPH1"))=0 Then
						sql = sql & ", PH1ID = Null"
					Else
						sql = sql & ", PH1ID = " &Cstr(Request.Form("txtPH1")) & " "
					End If
					If Len(Request.Form("txtPH2"))=0 Then
						sql = sql & ", PH2ID = Null"
					Else
						sql = sql & ", PH2ID = " &Cstr(Request.Form("txtPH2")) & " "
					End If
					If Len(Request.Form("txtPH3"))=0 Then
						sql = sql & ", PH3ID = Null"
					Else
						sql = sql & ", PH3ID = " &Cstr(Request.Form("txtPH3")) & " "
					End If
					If Len(Request.Form("txtPH4"))=0 Then
						sql = sql & ", PH4ID = Null"
					Else
						sql = sql & ", PH4ID = " &Cstr(Request.Form("txtPH4")) & " "
					End If
					sql = sql & ", OtherPH = '"& Cstr(Request.Form("txtOtherPH")) & "'"
					If Len(Request.Form("txtSW1"))=0 Then
						sql = sql & ", SW1ID = Null"
					Else
						sql = sql & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						sql = sql & ", SW2ID = Null"
					Else
						sql = sql & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						sql = sql & ", SW3ID = Null"
					Else
						sql = sql & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						sql = sql & ", SW4ID = Null"
					Else
						sql = sql & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					sql = sql & ", OtherSW = '"& Cstr(Request.Form("txtOtherSW")) & "'"
					If Len(Request.Form("txtDiet1"))=0 Then
						sql = sql & ", Diet1ID = Null"
					Else
						sql = sql & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						sql = sql & ", Diet2ID = Null"
					Else
						sql = sql & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						sql = sql & ", Diet3ID = Null"
					Else
						sql = sql & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						sql = sql & ", Diet4ID = Null"
					Else
						sql = sql & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					sql = sql & ", OtherDiet = '"& Cstr(Request.Form("txtOtherDiet")) & "'"
					If Len(Request.Form("txtTxCoord1"))=0 Then
						sql = sql & ", TxCoord1ID = Null"
					Else
						sql = sql & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						sql = sql & ", TxCoord2ID = Null"
					Else
						sql = sql & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						sql = sql & ", TxCoord3ID = Null"
					Else
						sql = sql & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						sql = sql & ", TxCoord4ID = Null"
					Else
						sql = sql & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					If Len(Request.Form("txtTxCoord5"))=0 Then
						sql = sql & ", TxCoord5ID = Null"
					Else
						sql = sql & ", TxCoord5ID = " &Cstr(Request.Form("txtTxCoord5")) & " "
					End If
					If Len(Request.Form("txtTxCoord6"))=0 Then
						sql = sql & ", TxCoord6ID = Null"
					Else
						sql = sql & ", TxCoord6ID = " &Cstr(Request.Form("txtTxCoord6")) & " "
					End If
					sql = sql & ", OtherTx = '"& Cstr(Request.Form("txtOtherTx")) & "'"
					If Len(Request.Form("txtFin1"))=0 Then
						sql = sql & ", Fin1ID = Null"
					Else
						sql = sql & ", Fin1ID = " &Cstr(Request.Form("txtFin1")) & " "
					End If
					If Len(Request.Form("txtFin2"))=0 Then
						sql = sql & ", Fin2ID = Null"
					Else
						sql = sql & ", Fin2ID = " &Cstr(Request.Form("txtFin2")) & " "
					End If
					If Len(Request.Form("txtFin3"))=0 Then
						sql = sql & ", Fin3ID = Null"
					Else
						sql = sql & ", Fin3ID = " &Cstr(Request.Form("txtFin3")) & " "
					End If
					If Len(Request.Form("txtFin4"))=0 Then
						sql = sql & ", Fin4ID = Null"
					Else
						sql = sql & ", Fin4ID = " &Cstr(Request.Form("txtFin4")) & " "
					End If
					sql = sql & ", OtherFin = '"& Cstr(Request.Form("txtOtherFin")) & "'"
					If Len(Request.Form("txtPss1"))=0 Then
						sql = sql & ", Pss1ID = Null"
					Else
						sql = sql & ", Pss1ID = " &Cstr(Request.Form("txtPss1")) & " "
					End If
					If Len(Request.Form("txtPss2"))=0 Then
						sql = sql & ", Pss2ID = Null"
					Else
						sql = sql & ", Pss2ID = " &Cstr(Request.Form("txtPss2")) & " "
					End If
					If Len(Request.Form("txtPss3"))=0 Then
						sql = sql & ", Pss3ID = Null"
					Else
						sql = sql & ", Pss3ID = " &Cstr(Request.Form("txtPss3")) & " "
					End If
					If Len(Request.Form("txtPss4"))=0 Then
						sql = sql & ", Pss4ID = Null"
					Else
						sql = sql & ", Pss4ID = " &Cstr(Request.Form("txtPss4")) & " "
					End If
					sql = sql & ", OtherPSS = '"& Cstr(Request.Form("txtOtherPSS")) & "'"
					sql = sql & " WHERE Committee = '" & Request("Committee") & "'"
					conn_max.Execute("UPDATE LungCommittee SET " & sql)
					conn_max.Execute("UPDATE LungCommitteeConf SET " & sql)
				End If
				Response.Write "<p><b>" & Request("Committee") & " Tx Committee Attendees"

				Set rs = conn_max.Execute("SELECT distinct MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,d.PatientID,w.ReferralID" & _
				" FROM LungCommitteeConf c,WorkupLung w,PatientDemographic d" & _
				" WHERE c.Committee = '" & Request("Committee") & "'" & _
				" AND c.ReferralID = w.ReferralID" & _
				" AND w.PatientID = d.PatientID" & _
				" ORDER BY d.LastName,d.FirstName,MRN")
				If Not rs.EOF Then Response.Write " for:</b>"
				Do While Not rs.EOF
    				Response.Write "<br><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=pretx&MRN=" & rs("MRN") & "&page=vbs/lung/pre-tx/preTxOutcome.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & ">" & rs("LastName") & ", " & rs("FirstName") & " (" & rs("MRN") & ")</a>"
    				rs.MoveNext
				Loop
				rs.Close
				Set rs = Nothing
				Set rs = conn_max.Execute("Select * from LungCommittee WHERE Committee = '" & Request("Committee") & "'")
				Set rsMD = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and (Job='MD' or (Job='Nurse' and Prefixe='MD')) Order by  EmployLName, EmployFName")
				Set rsPH = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Prefixe='Pharm.D' Order by EmployLName, EmployFName")
				Set rsSW = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Job='SW' Order by  EmployLName, EmployFName")
				Set rsDiet = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Job='Dietitian' Order by  EmployLName, EmployFName")
				Set rsTx = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Title='Transplant Coordinator' Order by EmployLName, EmployFName")
				Set rsFin = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Job='Financial Counselor' Order by EmployLName, EmployFName")
				Set rsPss = conn_max.Execute("Select * from LungEmployees where Inactive=0 and ReferralVia <> 1 and Prefixe in ('PSS','PCC') Order by EmployLName, EmployFName")
				Set rsJob = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
				%>
					</p><form action="committee.asp?Committee=<%=Request("Committee")%>" method=post>
					<table border=0 cellpadding=1 cellspacing=1 style='font:8pt Arial'>
						<tr bgcolor="#dbdbdb">
								<td align=center colspan=2>Attendings</td>
								<td align=center>Pharmacists</td>
								<td align=center>Social Workers</td>
								<td align=center>Dietitians</td>
								<td align=center>Tx Coordinators</td>
								<td align=center>Financial Counselors</td>
								<td align=center>PSS</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD1>
							<option></option>
							<%Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD1ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD5>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD5ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH1>
							<option></option>
							<%Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If rs("PH1ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW1>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If rs("SW1ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet1>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If rs("Diet1ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord1>
							<option></option>
							<%
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If rs("TxCoord1ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin1>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If rs("Fin1ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss1>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If rs("Pss1ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD2>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD2ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD6>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD6ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH2>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If rs("PH2ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW2>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If rs("SW2ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtDiet2>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If rs("Diet2ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord2>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If rs("TxCoord2ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin2>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If rs("Fin2ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss2>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If rs("Pss2ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD3>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD3ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD7>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD7ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH3>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If rs("PH3ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW3>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If rs("SW3ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop


							rsSW.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet3>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If rs("Diet3ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop


							rsDiet.MoveFirst


							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord3>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If rs("TxCoord3ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop


							rsTx.MoveFirst


							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin3>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If rs("Fin3ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss3>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If rs("Pss3ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>

						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD4>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD4ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD8>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD8ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPH4>
							<option></option>
							<%rsPH.MoveFirst
							Do While Not rsPH.EOF%>
							  <option value="<%=rsPH("EmployeeID")%>" <%If rs("PH4ID")=rsPH("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsPH("EmployLName")%></option>
							  <%rsPH.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtSW4>
							<option></option>
							<%
							'Loop through the recordset adding each SW to the combo box
							Do While Not rsSW.EOF%>
							<option value="<%=rsSW("EmployeeID")%>" <% If rs("SW4ID")=rsSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsSW("EmployLName")%></option>

							<%
							rsSW.MoveNext
							Loop

							'Close and dereference database objects
							rsSW.Close
							Set rsSW = Nothing

							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtDiet4>
							<option></option>
							<%
							'Loop through the recordset adding each Diet to the combo box
							Do While Not rsDiet.EOF%>
							<option value="<%=rsDiet("EmployeeID")%>" <% If rs("Diet4ID")=rsDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsDiet("EmployLName")%></option>

							<%
							rsDiet.MoveNext
							Loop

							'Close and dereference database objects
							rsDiet.Close
							Set rsDiet = Nothing

							%>
							</select>
							</td>

							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord4>
							<option></option>
							<%
							'Loop through the recordset adding each Tx to the combo box
							Do While Not rsTx.EOF%>
							<option value="<%=rsTx("EmployeeID")%>" <% If rs("TxCoord4ID")=rsTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=rsTx("EmployLName")%></option>

							<%
							rsTx.MoveNext
							Loop
							rsTx.MoveFirst
							%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtFin4>
							<option></option>
							<%Do While Not rsFin.EOF%>
								<option value=<%=rsFin("EmployeeID")%><%If rs("Fin4ID")=rsFin("EmployeeID") Then Response.Write " selected"%>><%=rsFin("EmployLName")%></option>
								<%rsFin.MoveNext
							Loop
							rsFin.MoveFirst%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtPss4>
							<option></option>
							<%Do While Not rsPss.EOF%>
								<option value=<%=rsPss("EmployeeID")%><%If rs("Pss4ID")=rsPss("EmployeeID") Then Response.Write " selected"%>><%=rsPss("EmployLName")%></option>
								<%rsPss.MoveNext
							Loop
							rsPss.MoveFirst%>
							</select>
							</td>
						</tr>
						<tr valign=top>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD9>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD9ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD11>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD11ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherPH style="font:8pt Arial"><%=rs("OtherPH")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherSW style="font:8pt Arial"><%=rs("OtherSW")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherDiet style="font:8pt Arial"><%=rs("OtherDiet")%></textarea></td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord5>
							<option></option>
							<%Do While Not rsTx.EOF%>
								<option value=<%=rsTx("EmployeeID")%><%If rs("TxCoord5ID")=rsTx("EmployeeID") Then Response.Write " selected"%>><%=rsTx("EmployLName")%></option>
								<%rsTx.MoveNext
							Loop
							rsTx.MoveFirst%>
							</select>
							</td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherFin style="font:8pt Arial"><%=rs("OtherFin")%></textarea></td>
							<td align=center rowspan=3><textarea rows=3 cols=22 name=txtOtherPSS style="font:8pt Arial"><%=rs("OtherPSS")%></textarea></td>
						</tr>
						<tr>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD10>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD10ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtMD12>
							<option></option>
							<%rsMD.MoveFirst
							Do While Not rsMD.EOF%>
							  <option value="<%=rsMD("EmployeeID")%>" <%If rs("MD12ID")=rsMD("EmployeeID") Then Response.Write "Selected"%>>
							  <%=rsMD("EmployLName")%></option>
							  <%rsMD.MoveNext
							Loop%>
							</select>
							</td>
							<td align=center>
							<select style='font:8pt Arial' name=txtTxCoord6>
							<option></option>
							<%Do While Not rsTx.EOF%>
								<option value=<%=rsTx("EmployeeID")%><%If rs("TxCoord6ID")=rsTx("EmployeeID") Then Response.Write " selected"%>><%=rsTx("EmployLName")%></option>
								<%rsTx.MoveNext
							Loop
							rsTx.Close
							Set rsTx = Nothing%>
							</select>
							</td>
						</tr>
						<tr valign=top>
							<td colspan=2 align=center><textarea rows=5 cols=25 name=txtOtherMD style="font:8pt Arial"><%=rs("OtherMD")%></textarea></td>
							<td align=center><textarea rows=3 cols=22 name=txtOtherTx style="font:8pt Arial"><%=rs("OtherTx")%></textarea></td>
						</tr>
						</table><br>
						<%
				If rsJob("Job") = "Nurse" Then
					Response.Write "<input type=submit name=btnSubmit value=Save> "
					If Request("btnSubmit") = "Save" Then Response.Write "<font color=purple><b>Save Successful!</b></font> "
					Response.Write "<input type=button value='Tx Committee Notification' OnClick="&Chr(34)&"location.href='reports/emailCommitteeNotif.asp?Committee="&Request("Committee")&"'"&Chr(34)&">"
				End If
				rs.Close
				Set rs = Nothing
				rsJob.Close
				Set rsJob = Nothing
				conn_max.Close
				Set conn_max = Nothing%>
</body>
</html>