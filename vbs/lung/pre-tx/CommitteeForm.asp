<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<body bgcolor=white style="font:10pt Arial">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					Dim objRS2
					Dim oRSA
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim conn_max,conn_mind,conn_mindh
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput,rs,rs1,rs2,MRN,im,uag,pType,pTier,newTier,pCatg,cnt

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Exec qLungPreTxClinical @IDReferral = " & Request.QueryString("Referral"), conn_max, 1, 3
					MRN = "U"&Replace(objRS("HospitalNum"),"-","")
					%>
					<table border=0 cellpadding="1" cellspacing="0" style="font:11pt Arial;color:purple;font-weight:bold" width=670>
						<tr><td align=center><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;<%=objRS("MiddleName")%>&nbsp;&nbsp;<%=MRN%>
						<br>Lung Pre-Tx Medical Workup<br><%=Now()%></td></tr>
						<tr><td><hr></td></tr>
					</table>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=670>
						<tr>
						<td width=200><b>SSN:</b> <%=objRS("SSN")%></td>
						<td><b>Age:</b> <%=objRS("RecipientAge")%>&nbsp;&nbsp;<b>DOB:</b> <%=objRS("DOB")%></td>
						</tr>
						<tr>
						<td><b>Gender:</b> <%If objRS("Gender")="M" then response.Write "Male"%><%If objRS("Gender")="F" then response.Write "Female"%></td>
						<td><b>Race:</b> <%=objRS("Race")%></td>
						</tr>
						<tr>
						<td><b>Travel Time:</b> <%=objRS("TravelTime")%></td>
						<td><b>Address:</b> <%=objRS("Address")%><%If Len(objRS("Address2")) > 0 Then Response.Write ", "&objRS("Address2")%>, <%=objRS("City")%>, <%=objRS("State")%>&nbsp;<%=objRS("Zip")%></td>
						</tr>
						<tr>
						<td><b>Home Phone:</b> <%=objRS("HomePhone")%> </td>
						<td><b>Work Phone:</b> <%=objRS("WorkPhone")%> </td>
						</tr>
						<tr>
						<td><b>Cell Phone:</b> <%=objRS("CellPhone")%></td>
						<td><b>Alt. Phone:</b> <%=objRS("AltPhone")%></td>
						</tr>
						<tr valign=top>
						<td><b>Emergency Contacts:</td><td>
						<%
						cnt = 0
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber", conn_max, 1, 3
						Do While Not objRS1.EOF
							If cnt > 0 Then Response.Write "<br>"%>
							<b><%=objRS1("FirstName")%>&nbsp;<%=objRS1("LastName")%> (<%=objRS1("Relationship")%>)</b>&nbsp;&nbsp;Home: <%=objRS1("HomePhone")%>&nbsp;&nbsp;Work: <%=objRS1("WorkPhone")%>&nbsp;&nbsp;Cell: <%=objRS1("OtherPhone")%>&nbsp;&nbsp;Comments: <%=objRS1("Comments")%>
							<%cnt = cnt + 1
							objRS1.MoveNext
						Loop
						objRS1.Close
						Set objRS1 = Nothing%>
						</td></tr><tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><b>Primary Diagnosis:</b> <%=getDx(objRS("PrimDx"),objRS("PrimDxSpecify"),objRS("iipAIP"),objRS("iipBOOP"),objRS("iipDIP"),objRS("iipIPF"),objRS("iipNIP"),objRS("iipLIP"),objRS("iipRB"))%></td></tr>
						<%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from LungPRA Where ReferralID ="&Request.QueryString ("Referral")&" order by PRADate desc", conn_max,1,3
						%>
						<tr valign=top>
						<td><b>ABO:</b> <%=objRS("ABO")&" "&objRS("Rh")%>
						<br><b>CMV:</b> <%=getLabCMV(MRN,Request("ID"),conn_mind,conn_mindh,conn_max)%>
						<br><b>HBsAB:</b> <%=getLab(MRN,Request("ID"),"BSAB","61",conn_mind,conn_mindh,conn_max)%>
						<br><b>HCV:</b> <%=getLab(MRN,Request("ID"),"HCABR,HCABRX","63",conn_mind,conn_mindh,conn_max)%>
						<br><b>CPRA:</b> <%if not objRS1.EOF then response.Write objRS1("C")%>
						<%Set rs = conn_max.Execute("SELECT LASScore,StartDate FROM LungWaitList WHERE ReferralId = " & Request.QueryString("Referral") & " AND isnull(LASScore,0) > 0 ORDER BY StartDate")
						If Not rs.EOF Then%>
							<br><b>Listed LAS:</b> <%=rs("LASScore")%> (<%=rs("StartDate")%>)
							<%rs.Close
							Set rs = conn_max.Execute("SELECT LASScore,StartDate FROM LungWaitList WHERE ReferralId = " & Request.QueryString("Referral") & " AND isnull(LASScore,0) > 0 ORDER BY StartDate desc")
							If Not rs.EOF Then%>
								<br><b>Recent LAS:</b> <%=rs("LASScore")%> (<%=rs("StartDate")%>)
							<%End If
						End If
						rs.Close
						Set rs = conn_max.Execute("SELECT LASEst FROM PretxLungClinical WHERE ReferralId = " & Request.QueryString("Referral") & " AND Len(LASEst) > 0")
						If Not rs.EOF Then%>
							<br><b>Pre Listing LAS Estimate:</b> <%=rs("LASEst")%>
						<%End If
						rs.Close%>
						</td>
						<td><b>Ht:</b> <% If Len(objRS("cmHeight"))>0 then response.write Round(objRS("cmHeight"),2)%> cm
						<br><b>Wt:</b> <% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"),2)%> kg (<%=objRS("HeightWeightDate")%>)
						<br><b>BMI:</b> <% if objRS("BMI")>0 then response.Write Round(objRS("BMI"),2)%>&nbsp;&nbsp;
						<b>BMI of 30:</b> <%if Len(objRS("MaxAllowWeight"))>0 then response.Write Round(objRS("MaxAllowWeight"),2)%> kg&nbsp;&nbsp;
						<b>BMI of 18:</b> <%if Len(objRS("MinAllowWeight"))>0 then response.Write Round(objRS("MinAllowWeight"),2)%> kg
						<br><b>Waist Circ:</b> <%=objRS("waistCirc")%> cm
						<%Set rs = conn_max.Execute("SELECT * FROM physActivity WHERE ReferralID = " & Request.QueryString("Referral") & " AND Score is not null ORDER BY ffpDate desc")
						If Not rs.EOF Then%>
							<br><b>Grip Strength:</b> <%=rs("gripStrength")%> lbs
							<br><b>FFP Score:</b> <%=getFfpScore(Request.QueryString("ID"),Request.QueryString("Referral"),rs("ffpDate"),conn_max)%>
						<%End If
						rs.Close
						Set rs = Nothing%>
						</td></tr><tr><td colspan=2><hr></td></tr>
					</table>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=670>
						<tr><td>
						<%
						cnt = 0
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Exec qProviders @ID = " & Request.QueryString("ID"), conn_max, 1, 3
						Do While Not objRS2.EOF
							If cnt > 0 Then Response.Write "<br>"%>
							<b><%If objRS2("Referring")="True" Then Response.Write "Referrer: "
							If objRS2("PCP")="True" Then Response.Write "PCP: "%>
							<%=objRS2("LName")%>, <%=objRS2("FName")%>&nbsp;<%=objRS2("Prefixe")%></b>
							<br><%=objRS2("Address1")%><%If Len(objRS2("Address2")) > 0 Then Response.Write ", "&objRS2("Address2")%>, <%=objRS2("City")%>, <%=objRS2("State")%>&nbsp;<%=objRS2("Zip")%>
							<br>Phone: <%=objRS2("Phone")%>&nbsp;&nbsp;Fax: <%=objRS2("Fax")%>&nbsp;&nbsp;NPI: <%=objRS2("NPI")%>
							<%cnt = cnt + 1
							objRS2.MoveNext
						Loop
						objRS2.Close
						Set objRS2 = Nothing%>
						</td></tr><tr><td><hr></td></tr>
					</table>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=670>
						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * from Insurance Where PatientID = " & Request.QueryString("ID") & " and Inactive=0 Order by OrderNum", conn_max, 1, 3
						Do While Not objRS3.EOF%>
							<tr valign=top><td width=200><b>
							<%If objRS3("OrderNum") = 1 Then
								Response.Write "Primary "
							ElseIf objRS3("OrderNum") = 2 Then
								Response.Write "Secondary "
							ElseIf objRS3("OrderNum") = 3 Then
								Response.Write "Tertiary "
							End If%>
							Insurance:</td><td><%=objRS3("GroupName")&" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID")%>
							<br>Contact: <%=objRS3("Representative")&" "&objRS3("BenPhone")%></td></tr>
							<%objRS3.MoveNext
						Loop
						objRS3.Close
						Set objRS3 = Nothing%>
						<tr><td colspan=2><hr></td></tr>
					</table>
					<%
				    uag = ""
				    pType = ""
				    pTier = ""
				    Set rs = conn_max.Execute("SELECT AntigenType,Tier=1,AgVal=cast(replace(replace(replace(AgValue,'*',''),'N',''),':','.') as float),AgValue from LungUnacceptableAg WHERE ReferralID = " & Request.QueryString("Referral") & _
				    " UNION" & _
				    " SELECT AntigenType,Tier=2,AgVal=cast(replace(replace(replace(AgValue,'*',''),'N',''),':','.') as float),AgValue from max_adm.LungUnacceptableAgSecTier WHERE ReferralID = " & Request.QueryString("Referral") & _
				    " ORDER BY Tier,AntigenType,AgVal")
				    Do While Not rs.EOF
				      If pType <> rs("AntigenType") Or pTier <> rs("Tier") Then
				        If pTier <> rs("Tier") Then uag = uag & "</td></tr><tr bgcolor=#dbdbdb><td align=center colspan=2><b>UA Tier " & rs("Tier") & "</td></tr>"
				        uag = uag & "<tr valign=top><td align=center>" & rs("AntigenType") & "</td><td>"
				        newTier = True
				      End If
				      If Not newTier Then uag = uag & " - "
				      uag = uag & rs("AgValue")
				      pType = rs("AntigenType")
				      pTier = rs("Tier")
				      newTier = False
				      rs.MoveNext
				    Loop
				    rs.Close
				    Set rs = Nothing
				    If Len(uag) > 0 Then
				    	Response.Write "<br><table border=1 CELLPADDING=1 CELLSPACING=0 style='font:8pt Arial'>" & uag & "</td></tr></table><br>"
				    	If Len(objRS("AntigenCmt")) > 0 Then Response.Write "<table border=0 CELLPADDING=1 CELLSPACING=0 style='font:10pt Arial' width=670><tr valign=top><td>" & Replace(objRS("AntigenCmt"),vbcrlf,"<br>") & "</td></tr></table><br>"
				    End If
					%>
					<div style="page-break-before:always"/>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=670>
						<tr valign=top>
							<td><b>Social History:</td>
							<td><%If Len(objRS("NewSocialHx")) > 0 Then Response.Write Replace(objRS("NewSocialHx"),vbcrlf,"<br>")%></td>
						</tr>
						<tr valign=top>
							<td><b>Family History:</td>
							<td><%If Len(objRS("FamilyHx")) > 0 Then Response.Write Replace(objRS("FamilyHx"),vbcrlf,"<br>")%></td>
						</tr>
						<tr valign=top>
							<td nowrap><b>Employment/Education History:</td>
							<td><%=objRS("Education")&" "&objRS("EmploymentStatus")&" "&objRS("EmployHx")%></td>
						</tr>
						<tr valign=top>
							<td><b>Previous Blood Transfusions:</td>
							<td><%=objRS("Transfusion")%></td>
						</tr>
						<tr valign=top>
							<td><b>Pregnancies:</td>
							<td><%=objRS("Pregnancy")%></td>
						</tr>
						<tr><td colspan=2><hr></td></tr>
					</table>
					<table border=0 cellpadding="1" cellspacing="0" style="font:10pt Arial" width=670>
						<tr valign=top>
							<td><b>History of Present Illness:</td>
							<td colspan=2><%If Len(objRS("HxIllness")) > 0 Then Response.Write Replace(objRS("HxIllness"),vbcrlf,"<br>")%></td>
						</tr>
						<tr valign=top>
							<td><b>Past Medical History:</td>
							<td colspan=2><% If Len(objRS("DialysisType"))>0 Then Response.Write objRS("DialysisType")%>
											<% If objRS("PepticUlcer")="Yes, active within the last year" or objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write ", PUD: "&objRS("PepticUlcer")%>
											<% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, with no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write ", Angina/CAD: "&objRS("AnginaCAD")%>
											<% If objRS("SysHypertension")="Yes" Then Response.Write ", Systemic Hypertension"%>
											<% If objRS("CVD")="Yes" then Response.Write ", CVD"%>
											<% If objRS("PVD")="Yes" then Response.Write ", PVD"%>
											<% If objRS("Malignancy")="Yes" then response.write ", "&objRS("TypeMalignancy")&" malignancy"%>
											<% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Type II" or objRS("Diabetes")="Type Other" or objRS("Diabetes")="Type Unknown" Then Response.Write ", "&objRS("Diabetes")&" Diabetes"%>
											<% If objRS("Dyslipidemia")="Yes" Then Response.Write ", Dyslipidemia"%>
											<% If objRS("PHTN")="Primary" or objRS("PHTN")="Secondary" or objRS("PHTN")="Eisenmengers" Then Response.Write ", "&objRS("PHTN")&" PHTN"%>
											<% If objRS("SleepApnea")="Yes"  Then Response.Write ", Sleep Apnea"%>
											<% If objRS("CAD")="Yes" Then Response.Write ", CAD"%>
											<% If objRS("Depression")="Yes" Then Response.Write ", Depression"%>
											<% If objRS("Arrhythmia")="Atrial fibrillation" or objRS("Arrhythmia")="Atrial flutter" or objRS("Arrhythmia")="PSVT" or objRS("Arrhythmia")="Ventricular" or objRS("Arrhythmia")="Heart block" or objRS("Arrhythmia")="Bradycardia" Then Response.Write ", "&objRS("Arrhythmia")&" Arrhythmia"%>
											<% If objRS("PreventArrhythmia")="AICD" or objRS("PreventArrhythmia")="Pacemaker" Then Response.Write " with "&objRS("PreventArrhythmia")&" in place to prevent arrhythmia"%>
											<% If Len(objRS("Osteoporosis"))>0 then Response.Write ", Osteoporosis T-Score: "&objRS("Osteoporosis")%>
											<% If objRS("CompressionFx")="Yes" Then Response.Write ", "&objRS("SiteFx")&" compression fracture"%>
											<% If objRS("MI")="Yes" Then Response.Write ", MI"%>
											<% If objRS("Obesity")="Yes" Then Response.Write ", Obesity"%>
											<% If objRS("Pneumothoraces")="Yes" Then Response.Write ", Pneumothoraces"%>
											<% if len(objRS("OtherMedHx"))>0 then response.Write "<br>"&Replace(objRS("OtherMedHx"),vbcrlf,"<br>")%>
							</td>
						</tr>
						<tr valign=top>
							<td ><b>Prior Abdominal Surgery:</b> </td>
							<td colspan=2><%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%></td>
						</tr>
						<tr valign=top>
							<td ><b>Prior Lung Surgery:</b> </td>
							<td colspan=2><%=objRS("PrevLungSurg")%>
											<%if objRS("PrevPneureduction") then response.Write ", Pneumoreduction"%>
											<%if objRS("PrevPTSurgNodule") then Response.Write ", Pneumothorax Surgery-Nodule"%>
											<%if objRS("PrevPTDecortication") then Response.Write ", Pneumothorax Decortication"%>
											<%if objRS("PrevPneumonectomy") then Response.Write ", Pneumonectomy"%>
											<%if objRS("PrevLobectomy") then Response.Write", Lobectomy"%>
											<%if objRS("PrevLThoracotomy") then Response.Write ", Left Thoracotomy"%>
											<%if objRS("PrevRThoracotomy") then Response.Write ", Right Thoracotomy"%>
											<%if objRS("PrevLThoracoscopy") then Response.Write ", Left Thoracoscopy"%>
											<%if objRS("PrevRThoracoscopy") then Response.Write ", Right Thoracoscopy"%>
											<%=" "&objRS("PrevLungSurgSpec")%>

							</td>
						</tr>
						<tr valign=top>
							<td ><b>Prior Cardiac Surgery:</b> </td>
							<td colspan=2><%=objRS("PrevCardiacSurg")%>
											<%if objRS("PrevCABG") then response.Write ", CABG"%>
											<%if objRS("PrevValveRep") then Response.Write ", Valve Replacement/Repair"%>
											<%if objRS("PrevCongenital") then Response.Write ", Congenital"%>
											<%if objRS("PrevLVentRemodel") then Response.Write ", Left Ventricular Remodeling"%>
											<%=" "&objRS("PrevCardiacSurgSpec")%>
							</td>
						</tr>
					 	<tr valign=top>
							<td ><b>Prior Transplants:</b> </td>
							<td colspan=2><%=objRS("PreviousTx")%>
										<%If objRS("NumLungTx")="1" then Response.Write " "&objRS("PreviousLungTx")&" lung transplant"%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3%>

							<%Do While Not objRS1.EOF%>
							<br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write" failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write", comments: "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From LungTransplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3%>

							<%Do While Not objRS1.EOF%>
							<%If Len(objRS1("LungType"))>0 then Response.Write"<br>on "& objRS1("TxDate")&": "& objRS1("LungType")&" Lung transplant at UW"%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</td></tr>
						<tr valign=top>
							<td nowrap><b>Medication History:</td>
							<td colspan=2><%If Len(objRS("MedsHx")) > 0 Then Response.Write Replace(objRS("MedsHx"),vbcrlf,"<br>")%>
							<%If Len(objRS("AntibioRegimt")) > 0 Then%>
								<br><b>Post-op Antibiotic Regiment:</b> <%=objRS("AntibioRegimt")%>
							<%End If%>
							</td>
						</tr>
						<tr valign=top>
							<td><b>Alcohol History:</b></td>
							<td colspan=2><%=objRS("AlcoholHx")%></td>
						</tr>
						<tr valign=top>
							<td><b>Tobacco History:</b></td>
							<td colspan=2>Smoked? <%=objRS("Smoked")%>
							<%If objRS("Smoked")="Yes" then response.Write " "&objRS("SmokingPackYears")&" packs per year, duration of abstinence: "&objRS("SmokingQuit")%>
							<br>Chewed? <%=objRS("Chewed")%>
							<%If objRS("Chewed")="Yes" then response.Write " "&objRS("ChewingCanYears")&" cans per year, duration of abstinence: "&objRS("ChewingQuit")%></td>
						</tr>
						<tr valign=top>
							<td nowrap><b>Recreational Drug History:&nbsp;</b></td>
							<td colspan=2><%=objRS("DrugsHx")%></td>
						</tr>
						<tr><td colspan=3><hr></td></tr>
						<tr valign=top>
							<td nowrap><b>Functional Status ADL:</b></td>
							<td><%=objRS("ADL")%></td>
							<td><%If Len(objRS("ADLComment")) > 0 Then Response.Write Replace(objRS("ADLComment"),vbcrlf,"<br>")%></td>
						</tr>
					</table><br>
					<b>PFTs</b>
					<table border=1 cellpadding="2" cellspacing="0" style="font:8pt Arial">
						<tr bgcolor=#dbdbdb style="font-weight:bold">
								<td align=center rowspan=2>Date</td>
								<td colspan=4 align=center>FVC</td>
								<td colspan=4 align=center>FeV 1</td>
								<td colspan=4 align=center>FeV 1/FVC</td>
								<td colspan=2 align=center rowspan=2>VC</td>
								<td colspan=2 align=center rowspan=2>TLC</td>
								<td colspan=2 align=center rowspan=2>RV</td>
								<td colspan=2 align=center rowspan=2>DLCO</td>
								<td colspan=2 align=center rowspan=2>DLCO/VA</td>
						</tr>
						<tr bgcolor=#dbdbdb style="font-weight:bold">
								<td colspan=2 align=center>Pre-BD</td>
								<td colspan=2 align=center>Post-BD</td>
								<td colspan=2 align=center>Pre-BD</td>
								<td colspan=2 align=center>Post-BD</td>
								<td colspan=2 align=center>Pre-BD</td>
								<td colspan=2 align=center>Post-BD</td>
						</tr>
						<%Set objRS1 = conn_max.Execute("SELECT * FROM LungPFTs WHERE PatientID = " & Request.QueryString("ID") & " ORDER BY TestDate desc")
						Do While not objRS1.EOF%>
							<tr><td><%=objRS1("TestDate")%></td>
							<td align=center><%=objRS1("FVCPre")%></td>
							<td align=center><%=fmtPct(objRS1("FVCPrePercent"))%></td>
							<td align=center><%=objRS1("FVCPost")%></td>
							<td align=center><%=fmtPct(objRS1("FVCPostPercent"))%></td>
							<td align=center><%=objRS1("FEV1Pre")%></td>
							<td align=center><%=fmtPct(objRS1("FEV1PrePercent"))%></td>
							<td align=center><%=objRS1("FEV1Post")%></td>
							<td align=center><%=fmtPct(objRS1("FEV1PostPercent"))%></td>
							<td align=center><%=objRS1("FEV1FVCPre")%></td>
							<td align=center><%=fmtPct(objRS1("FEV1FVCPrePercent"))%></td>
							<td align=center><%=objRS1("FEV1FVCPost")%></td>
							<td align=center><%=fmtPct(objRS1("FEV1FVCPostPercent"))%></td>
							<td align=center><%=objRS1("VC")%></td>
							<td align=center><%=fmtPct(objRS1("VCPercent"))%></td>
							<td align=center><%=objRS1("TLC")%></td>
							<td align=center><%=fmtPct(objRS1("TLCPercent"))%></td>
							<td align=center><%=objRS1("RV")%></td>
							<td align=center><%=fmtPct(objRS1("RVPercent"))%></td>
							<td align=center><%=objRS1("DLCO")%></td>
							<td align=center><%=fmtPct(objRS1("DLCOPercent"))%></td>
							<td align=center><%=objRS1("DLCOVA")%></td>
							<td align=center><%=fmtPct(objRS1("DLCOVAPercent"))%></td></tr>
							<%objRS1.MoveNext
						Loop
					    objRS1.Close
					    Set objRS1 = Nothing%>
					</table><br>
					<b>Oxygen & Ventilation Support</b>
					<table border=1 cellpadding="2" cellspacing="0" style="font:8pt Arial">
						<tr bgcolor=#dbdbdb style="font-weight:bold">
							<td align="center">Date</td>
							<td align="center">O2 used at rest</td>
							<td align="center">6 Minute Walk/Distance</td>
							<td align="center">6 Minute Walk/Start Saturation</td>
							<td align="center">6 Minute Walk/End Saturation</td>
							<td align="center">Max O2 needed during Walk</td>
							<td align="center">Liter Flow</td>
						</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from LungNYHAQ Where ReferralID ="&Request.QueryString ("Referral")&" order by EvalDate desc", conn_max,1,3
						Do While not objRS1.EOF%>
							<tr>
							<td align=center><%=objRS1("EvalDate")%></td>
							<td align=center><%=objRS1("O2Used")%> L/min&nbsp;</td>
							<td align=center><%=objRS1("Distance")%> ft&nbsp;</td>
							<td align=center><%=objRS1("StartSaturation")%>&nbsp;</td>
							<td align=center><%=objRS1("EndSaturation")%>&nbsp;</td>
							<td align=center><%=objRS1("MaxO2")%> L/min&nbsp;</td>
							<td align=center><%=objRS1("LiterFlow")%> L&nbsp;</td>
							</tr>
							<%objRS1.MoveNext
						Loop
						objRS1.Close
						Set objRS1 = Nothing%>
					</table><br>
					<table border=1 cellpadding="2" cellspacing="0" style="font:8pt Arial">
					<tr bgcolor=#dbdbdb style="font-weight:bold">
					<td align="center">Assisted Ventilation</td>
					<td align="center">Date</td>
					<td align="center">Comments</td>
					</tr>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from LungAssistVent Where ReferralID ="&Request.QueryString ("Referral")&" order by VentDate desc", conn_max,1,3
					Do While not objRS1.EOF%>
						<tr valign=top>
						<td align="center"><%=objRS1("Ventilation")%></td>
						<td align="center"><%=objRS1("VentDate")%></td>
						<td><%=Replace(objRS1("Comment"),vbcrlf,"<br>")%>&nbsp;</td>
						</tr>
						<%objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing%>
					</table><p/>
					<%=getLabsBG()%>
					<b>Studies</b><br>
					<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:8pt Arial'>
						<%
						Set objRS4 = conn_max.Execute("SELECT catSeq=isnull(b.catSeq,999),mwSeq=isnull(b.mwSeq,999),Catg=isnull(b.Catg,'Other'),a.Study,a.Other,a.StudyDate,a.Findings" & _
						" FROM LungAdditionalStudies a,LungStudy b" & _
						" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
						" AND (a.StudyDate is not null OR Len(a.Findings) > 0)" & _
						" AND isnull(a.OtherCatg,'') = ''" & _
						" AND a.Study = b.Study" & _
						" UNION SELECT catSeq=b.catSeq,mwSeq=999,b.Catg,a.Study,a.Other,a.StudyDate,a.Findings" & _
						" FROM LungAdditionalStudies a,LungStudy b" & _
						" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
						" AND (a.StudyDate is not null OR Len(a.Findings) > 0)" & _
						" AND Len(a.Other) > 0" & _
						" AND Len(a.OtherCatg) > 0" & _
						" AND a.OtherCatg = b.Catg" & _
						" ORDER BY catSeq,mwSeq,a.Study,a.StudyDate desc")
						Do While not objRS4.EOF
							If pCatg <> objRS4("Catg") Then
								Response.Write "<tr bgcolor=#dbdbdb><td colspan=3 align=center><b>" & objRS4("Catg") & "</td></tr>"
								If objRS4("Catg") = "Cardiac" Then%>
									<tr><td colspan=3><table border=0 cellpadding="2" cellspacing="0" style="font:8pt Arial">
										<tr>
											<td colspan="4">Left Heart Cath</td>
										</tr>
										<tr>
											<td width="10%" align="right">Date: </td>
											<td width="30%" align="left"><%=objRS("LCathDate")%></td>
											<td width="8%" align="right" >LVEF: </td>
											<td width="35%" align="left" ><%=objRS("LVEF")%>%</td>
										</tr>
										<tr>
											<td align="right">L Main: </td>
											<td ><%=objRS("LMain")&" "%> <%If Len(objRS("LMainPercent"))>0 then response.Write objRS("LMainPercent")&"%"%></td>
											<td align="right">Circ: </td>
											<td ><%=objRS("Circ")&" "%> <%If Len(objRS("CircPercent"))>0 then response.Write objRS("CircPercent")&"%"%></td>
										</tr>
										<tr>
											<td align="right">LAD: </td>
											<td ><%=objRS("LAD")&" "%> <%If Len(objRS("LADPercent"))>0 then response.Write objRS("LADPercent")&"%"%></td>
											<td align="right">RCA: </td>
											<td ><%=objRS("RCA")&" "%> <%If Len(objRS("RCAPercent"))>0 then response.Write objRS("RCAPercent")&"%"%></td>
										</tr>
										<tr>
											<td align="right">OM1: </td>
											<td ><%=objRS("OM1")&" "%> <%If Len(objRS("OM1Percent"))>0 then response.Write objRS("OM1Percent")&"%"%></td>
											<td align="right">OM2: </td>
											<td ><%=objRS("OM2")&" "%> <%If Len(objRS("OM2Percent"))>0 then response.Write objRS("OM2Percent")&"%"%></td>
										</tr>
										<tr>
											<td align="right">D1: </td>
											<td ><%=objRS("D1")&" "%> <%If Len(objRS("D1Percent"))>0 then response.Write objRS("D1Percent")&"%"%></td>
											<td align="right">D2: </td>
											<td ><%=objRS("D2")&" "%> <%If Len(objRS("D2Percent"))>0 then response.Write objRS("D2Percent")&"%"%></td>
										</tr>
										<tr valign=top>
											<td align="right">Findings: </td>
											<td colspan="3" ><%=Replace(objRS("LCathFinding"),vbCrlf,"<br>")%></td>
										</tr>
									</table>
									<table border=0 cellpadding="2" cellspacing="0" style="font:8pt Arial">
										<tr>
											<td colspan="8"><hr>Right Heart Cath</td>
										</tr>
										<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
										objRS1.Open "Select * from LungRCath Where ReferralID ="&Request.QueryString ("Referral")&" order by RCathDate desc", conn_max,1,3
										Do While not objRS1.EOF%>
											<tr valign=top>
												<td>Date: <%=objRS1("RCathDate")%></td>
												<td>RVEF: <%if Len(objRS1("RVEF"))>0 then response.Write objRS1("RVEF")&"%"%></td>
												<td>PA(sys): <%If Len(objRS1("PASys"))>0 then response.Write objRS1("PASys")&" mm/Hg"%></td>
												<td>PA(dia): <%If Len(objRS1("PADia"))>0 then response.Write objRS1("PADia")&" mm/Hg"%></td>
												<td>PA(mean): <%If Len(objRS1("PAMean"))>0 then response.Write objRS1("PAMean")&" mm/Hg"%></td>
												<td>PCW(mean): <%If Len(objRS1("PCWMean"))>0 then response.Write objRS1("PCWMean")&" mm/Hg"%></td>
												<td>CO: <%If Len(objRS1("CO"))>0 then response.Write objRS1("CO")&" L/min"%></td>
												<td>Inotropes/Vasodilators: <%If Len(objRS1("InotropVasodil"))>0 then response.Write objRS1("InotropVasodil")%></td>
											</tr>
											<tr valign=top>
												<td>CI: <%If Len(objRS1("CI"))>0 then response.Write objRS1("CI")&" L/min/m2"%></td>
												<td>CVP: <%If Len(objRS1("CVP"))>0 then response.Write objRS1("CVP")&" mm/Hg"%></td>
												<td>MAP: <%If Len(objRS1("MAP"))>0 then response.Write objRS1("MAP")&" mm/Hg"%></td>
												<td>RA: <%If Len(objRS1("RA"))>0 then response.Write objRS1("RA")&" mm/Hg"%></td>
												<td>SVR: <%=objRS1("SVR")%></td>
												<td>PVR: <%=objRS1("PVR")%></td>
												<td>Tricuspid Regurg: <%=objRS1("TricuspidRegurg")%></td>
												<td>Comments: <%=Replace(objRS1("RCathComment"),vbCrlf,"<br>")%></td>
											</tr>
											<%objRS1.MoveNext
										Loop
										objRS1.Close%>
									</table></td></tr>
								<%End If
							End If%>
							<tr valign=top><td>
							<%If objRS4("Study") = "Cardio" Then
								Response.Write "Cardiology Consult"
							ElseIf objRS4("Study") = "Other" Then
								Response.Write objRS4("Other")
							Else
								Response.Write objRS4("Study")
							End If%>
							</td>
							<td><%=objRS4("StudyDate")%>&nbsp;</td>
							<td><%=Replace(objRS4("Findings"),vbCrlf,"<br>")%></td></tr>
							<%pCatg = objRS4("Catg")
							objRS4.MoveNext
						Loop
						objRS4.Close%>
					</table>
					<p/><b>Immunizations</b><br>
					<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>
					<%
					im = ImmunizAdmin(MRN,"HEPATITIS A %","HEPATITIS A","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Hepatitis A</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"HEPATITIS B%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Hepatitis B</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%HEP A%HEP B%","%hepatitis A%hepatitis B%","%HEPA%HEPB%")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Twinrix</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%PNEUMOCOCCAL%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Pneumococcus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%VARICELLA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Varicella</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%PAPILLOMA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Papillomavirus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%TDAP%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Tdap</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%INFLUENZA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Influenza</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%MMR%","%measles/mumps/rubella%","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>MMR</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%MENINGOCOCCAL%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Meningococcus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%ZOSTER%","","")
					If Len(im) > 0 Then
						Response.Write "<tr bgcolor=#dbdbdb><td colspan=2><b>Zoster</b></td></tr>"&im
					End If%>
					</table><p/>
					<b>Labs</b><br>
					<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>
                	<%=getLabs("Immunosuppression")%>
                	<%=getLabs("Chemistry")%>
                	<%=getLabs("Hematology")%>
                	<%=getLabs("Immunosuppression1")%>
                	<%=getLabs("Liver Function")%>
                	<%=getLabs("Lipids/Nutrition")%>
                	<%=getLabs("Antibiotics")%>
                	<%=getLabs("Iron Studies")%>
                	<%=getLabs("Coagulation")%>
                	<%=getLabs("Urinalysis")%>
                	<%=getLabs("Creat Clear")%>
                	<%=getLabs("Osteoporosis")%>
                	<%=getLabs("Thyroid")%>
                	<%=getLabs("Rheumatology")%>
                	<%=getLabs("Virology")%>
					</table>
				<%
				Function fmtPct(val)
					If Len(val) > 0 Then fmtPct = val & "%"
				End Function

				Function ImmunizAdmin(MRN,Immuniz1,Immuniz2,Immuniz3)
					Dim Immuniz,pImmuniz,dt,dtOrd
					If Immuniz1 = "%INFLUENZA%" Then dtOrd = " desc"
					Set rs = conn_max.Execute("SELECT Immuniz,ImmunizDt=cast(convert(char(11),ImmunizDt,113) as datetime),ImmunizDose" & _
					" FROM Immuniz" & _
					" WHERE MRN = '" & MRN & "'" & _
					" AND (Immuniz like '" & Immuniz1 & "' Or Immuniz like '" & Immuniz2 & "' Or Immuniz like '" & Immuniz3 & "')" & _
					" AND Status = 'Given'" & _
					" ORDER BY Immuniz,ImmunizDt" & dtOrd)
				    If Not rs.EOF Then
				    	Immuniz = "<tr>"
				    	Do While Not rs.EOF
				    		If rs("Immuniz") <> pImmuniz Then
				    			Immuniz = Immuniz & "</td></tr><tr><td nowrap>"&rs("Immuniz")&"<td nowrap>"
				    			dt = 0
				    		End If
				    		dt = dt + 1
				    		If Immuniz1 = "%INFLUENZA%" And dt > 1 Then
				    			'skip
				    		Else
				    			Immuniz = Immuniz & rs("ImmunizDt")
				    			If Len(rs("ImmunizDose")) > 0 And rs("ImmunizDose") <> "0" Then
				    				Immuniz = Immuniz & " ("&Replace(rs("ImmunizDose")," ","")&")"
				    			End If
				    			Immuniz = Immuniz & "&nbsp;&nbsp;&nbsp;"
				    		End If
				    		pImmuniz = rs("Immuniz")
				    		rs.MoveNext
				    	Loop
				    	Immuniz = Immuniz & "</td></tr>"
				    End If
					rs.Close
					Set rs = Nothing
					ImmunizAdmin = Immuniz
				End Function

					Function getLabs(labCat)
					  Dim labsFound,htm,sql,resultU,labDtU,resultH,labDtH,resultE,labDtE,result,labDt
					  labsFound = False

					  Set rs = conn_max.Execute("SELECT LabType,LabNum,mcode" & _
					  " FROM LungLabCode" & _
					  " WHERE LabCat = '" & labCat & "'" & _
					  " AND LabNum > 0" & _
					  " ORDER BY LabCatSeq")
					  Do While Not rs.EOF
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"

            			' get UWMC lab
					    sql = "SELECT result=isnull(convert(varchar,r.result),t.lab_result_txt),b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
            			" ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
            			" AND r.result is null" & _
            			" AND len(trim(t.lab_result_txt)) > 0" & _
            			" AND lower(t.lab_result_txt) not like '%lab ordered is the same%'" & _
            		    " AND lower(t.lab_result_txt) not like '%duplicate%'" & _
            		    " AND lower(t.lab_result_txt) not like '%cancel%'" & _
            		    " AND lower(t.lab_result_txt) not like '%correction%'" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0" & _
					    ",mcode m" & _
            			" WHERE i1.id = '" & MRN & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.result_status = 'F'" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs("mcode"),",","','") & "')" & _
            		    " ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mind.Execute(sql)
            			Do While Not rs1.EOF
            			  If Len(rs1("result")) > 0 Then
            			    resultU = rs1("result")
            			    labDtU = rs1("collect_dttm")
            			    Exit Do
            			  End If
						  rs1.MoveNext
						Loop
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			Do While Not rs1.EOF
            			  If Len(rs1("result")) > 0 Then
            			    resultH = rs1("result")
            			    labDtH = rs1("collect_dttm")
            			    Exit Do
            			  End If
						  rs1.MoveNext
						Loop
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & rs("LabNum") & _
					    " AND Len(LabValue) > 0" & _
					    " ORDER BY LabDate desc")
					    If Not rs1.EOF Then
            			  resultE = rs1("LabValue")
            			  labDtE = rs1("LabDate")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

					    If CDate(labDtU) > CDate(labDtH) And CDate(labDtU) > CDate(labDtE) Then
					      result = resultU
					      labDt = labDtU
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      labDt = labDtH
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      labDt = labDtE
					    Else
					      result = ""
					      labDt = ""
					    End If
					    If Len(result) > 0 Then
					      htm = htm & "<tr><td align=center>" & rs("LabType") & "</td><td align=center width=150>" & result & "</td><td align=center>" & labDt & "</td></tr>"
					      labsFound = True
					    End If
					    rs.MoveNext
					  Loop
					  rs.Close
					  Set rs = Nothing
					  If labsFound Then getLabs = "<tr bgcolor=#dbdbdb><td colspan=3><b>" + labCat + "</td></tr>" & htm
					End Function

				  Function getLabsBG()
					Dim labsFound,i,htm,sql,resultU,labmDt,labDtU,resultH,labDtH,resultE,labDtE,result,labDt
					labsFound = False
					conn_max.Execute("DELETE FROM LungTempBloodGas WHERE UserLogin = '" & Session("user_id") & "'")

					Set rs = conn_max.Execute("SELECT * FROM LungLabCode" & _
					" WHERE LabCat = 'Blood Gas'" & _
					" AND LabNum > 0" & _
					" ORDER BY LabCatSeq")
					Do While Not rs.EOF
					  For i = 1 to 3
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"
					    If i = 1 Then
					      labmDt = "12/31/9999"
					    ElseIf Len(labDt) > 0 Then
					      labmDt = labDt
					    Else
					      labmDt = "1/1/1900"
					    End If

            			' get UWMC lab
					    sql = "SELECT result=isnull(convert(varchar,r.result),t.lab_result_txt),b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
            			" ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
            			" AND r.result is null" & _
            			" AND len(trim(t.lab_result_txt)) > 0" & _
            			" AND lower(t.lab_result_txt) not like '%lab ordered is the same%'" & _
            		    " AND lower(t.lab_result_txt) not like '%duplicate%'" & _
            		    " AND lower(t.lab_result_txt) not like '%cancel%'" & _
            		    " AND lower(t.lab_result_txt) not like '%correction%'" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0" & _
					    ",mcode m" & _
            			" WHERE i1.id = '" & MRN & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.collect_dttm < '" & labmDt & "'" & _
            			" AND b.result_status = 'F'" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs("mcode"),",","','") & "')" & _
            		    " ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mind.Execute(sql)
            			Do While Not rs1.EOF
            			  If Len(rs1("result")) > 0 Then
            			    resultU = rs1("result")
            			    labDtU = rs1("collect_dttm")
            			    Exit Do
            			  End If
						  rs1.MoveNext
						Loop
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			Do While Not rs1.EOF
            			  If Len(rs1("result")) > 0 Then
            			    resultH = rs1("result")
            			    labDtH = rs1("collect_dttm")
            			    Exit Do
            			  End If
						  rs1.MoveNext
						Loop
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & rs("LabNum") & _
            			" AND LabDate < '" & labmDt & "'" & _
					    " AND Len(LabValue) > 0" & _
					    " ORDER BY LabDate desc")
					    If Not rs1.EOF Then
            			  resultE = rs1("LabValue")
            			  labDtE = rs1("LabDate")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

					    If CDate(labDtU) > CDate(labDtH) And CDate(labDtU) > CDate(labDtE) Then
					      result = resultU
					      labDt = labDtU
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      labDt = labDtH
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      labDt = labDtE
					    Else
					      result = ""
					      labDt = ""
					    End If
					    If Len(result) > 0 Then
					      conn_max.Execute("INSERT INTO LungTempBloodGas" & _
					      " VALUES('" & Session("user_id") & "','" & rs("LabType") & "','" & labDt & "','" & Replace(result,"'","''") & "'," & rs("LabCatSeq") & ")")
					    End If
					  Next
					  rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					htm = htm & "<tr bgcolor=#dbdbdb><td>&nbsp;</td>"
					Set rs = conn_max.Execute("SELECT distinct LabDate FROM LungTempBloodGas WHERE UserLogin = '" & Session("user_id") & "' ORDER BY LabDate desc")
					Do While Not rs.EOF
					  htm = htm & "<td align=center>" & rs("LabDate") & "</td>"
					  labsFound = True
					  rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					htm = htm & "</tr>"
					Set rs = conn_max.Execute("SELECT distinct LabType,LabCatSeq FROM LungTempBloodGas WHERE UserLogin = '" & Session("user_id") & "' ORDER BY LabCatSeq")
					Do While Not rs.EOF
					  htm = htm & "<tr><td bgcolor=#dbdbdb align=center>" & rs("LabType") & "</td>"
					  Set rs1 = conn_max.Execute("SELECT distinct LabDate FROM LungTempBloodGas WHERE UserLogin = '" & Session("user_id") & "' ORDER BY LabDate desc")
					  Do While Not rs1.EOF
					    Set rs2 = conn_max.Execute("SELECT LabValue" & _
					    " FROM LungTempBloodGas" & _
					    " WHERE UserLogin = '" & Session("user_id") & "'" & _
					    " AND LabType = '" & rs("LabType") & "'" & _
					    " AND LabDate = '" & rs1("LabDate") & "'")
					    If Not rs2.EOF Then
					      htm = htm & "<td align=center>" & rs2("LabValue") & "</td>"
					    Else
					      htm = htm & "<td>&nbsp;</td>"
					    End If
					    rs2.Close
					    Set rs2 = Nothing
					    rs1.MoveNext
					  Loop
					  rs1.Close
					  Set rs1 = Nothing
					  htm = htm & "</tr>"
					  rs.MoveNext
					Loop
					rs.Close
					Set rs = Nothing
					If labsFound Then getLabsBG = "<b>Blood Gas</b><br><table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" & htm & "</table><p/>"
				  End Function

				  objRS.Close
				  Set objRS = Nothing
				  conn_max.Close
				  Set conn_max = Nothing
				  conn_mind.Close
				  Set conn_mind = Nothing
				  conn_mindh.Close
				  Set conn_mindh = Nothing
				  %>
	</body>
</html>