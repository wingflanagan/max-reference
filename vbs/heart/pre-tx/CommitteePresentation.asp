<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
	<head>
		<title>MAX Report</title>
	</head>
	<body bgcolor=white style="font:10pt Arial">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS6
					Dim objRS7
					Dim MindRS1
					Dim MindRS2
					Dim MindRS3
					Dim objRS2
					Dim objCmd3
					Dim objCmd4
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim conn_max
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
					Dim objParm
					Dim objParm1
					Dim objParm4
					Dim FSO
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mind,conn_mindh
					Dim rs,rs1,sql,MRN
					Dim resultU,resultTxtU,labDtU,resultH,resultTxtH,labDtH,resultE,labDtE,result,resultTxt,labDt
					Dim print,width,Attending,delim,txt,studyYr,pStudyYr,dStudyYr
                    Function sqlStr(str)
					  sqlStr = Replace(Replace(str,"'","''"),CHR(34),"&quot;")
					End Function

				Set conn_max = Server.CreateObject("ADODB.connection")
				conn_max.Open Session("conn_max")
				Set conn_mind = Server.CreateObject("ADODB.Connection")
				conn_mind.Open Session("conn_mind")
				Set conn_mindh = Server.CreateObject("ADODB.Connection")
				conn_mindh.Open Session("conn_mindh")

				Set rs = conn_max.Execute("SELECT * FROM HeartCommittee WHERE ReferralID = " & Request("Referral"))
				If rs.EOF Then conn_max.Execute("INSERT INTO HeartCommittee (ReferralID,PatientID) VALUES (" & Request("Referral") & "," & Request("ID") & ")")
				rs.Close

				If Request.Form("btnSubmit") = "Save & Print Preview" Then
					conn_max.Execute("UPDATE HeartCommittee SET" & _
					" AHFTherapy = '" & sqlStr(Request("AHFTherapy")) & "'" & _
					",TxBarrier = '" & sqlStr(Request("TxBarrier")) & "'" & _
					",OnsetDate = '" & Request("OnsetDate") & "'" & _
					",FunctionalStatus = '" & sqlStr(Request("FunctionalStatus")) & "'" & _
					",PriorCardiacSurgery = '" & sqlStr(Request("PriorCardiacSurgery")) & "'" & _
					",PriorPercRev = '" & sqlStr(Request("PriorPercRev")) & "'" & _
					",ICDPacerStatus = '" & sqlStr(Request("ICDPacerStatus")) & "'" & _
					",MedicalRegimen = '" & sqlStr(Request("MedicalRegimen")) & "'" & _
					",RxHist = '" & sqlStr(Request("RxHist")) & "'" & _
					",Neurologic = '" & sqlStr(Request("Neurologic")) & "'" & _
					",Dental = '" & sqlStr(Request("Dental")) & "'" & _
					",Hepatic = '" & sqlStr(Request("Hepatic")) & "'" & _
					",Endocrine = '" & sqlStr(Request("Endocrine")) & "'" & _
					",Pulmonary = '" & sqlStr(Request("Pulmonary")) & "'" & _
					",GI = '" & sqlStr(Request("GI")) & "'" & _
					",Renal = '" & sqlStr(Request("Renal")) & "'" & _
					",Vascular = '" & sqlStr(Request("Vascular")) & "'" & _
					",Oncology = '" & sqlStr(Request("Oncology")) & "'" & _
					",Nutrition = '" & sqlStr(Request("Nutrition")) & "'" & _
					",SocialSituation = '" & sqlStr(Request("SocialSituation")) & "'" & _
					",PalliativeCare = '" & sqlStr(Request("PalliativeCare")) & "'" & _
					",Insurance = '" & sqlStr(Request("Insurance")) & "'" & _
					",Teaching = '" & sqlStr(Request("Teaching")) & "'" & _
					",ReviewBarrier = '" & sqlStr(Request("ReviewBarrier")) & "'" & _
					",FurtherTesting = '" & sqlStr(Request("FurtherTesting")) & "'" & _
					",Listing = '" & sqlStr(Request("Listing")) & "'" & _
					",ImmunTreatment = '" & sqlStr(Request("ImmunTreatment")) & "'" & _
					",FUSchedule = '" & sqlStr(Request("FUSchedule")) & "'" & _
					"WHERE ReferralID = " & Request("Referral"))
					print = True
					width = "width=680"
				Else
					print = False
					width = ""
				End If

				Set objRS = conn_max.Execute("Exec qHeartPreTxClinical @IDReferral = " & Request.QueryString("Referral"))
				MRN = "U" & Replace(objRS("HospitalNum"),"-","")
				If Len(objRS("Name")) > 0 Then
				  Attending = objRS("Name")
				Else
				  Attending = ""
				End If

				Set objRS1 = conn_max.Execute("SELECT * FROM HeartPRA Where ReferralID ="&Request.QueryString ("Referral")&" order by PRADate desc")

				Set objRS5 = conn_max.Execute("SELECT * FROM HeartCommittee WHERE ReferralID = " & Request.QueryString("Referral"))

				Set objRS6 = conn_max.Execute("Exec qHeartPreTxCommittee @IDReferral = " & Request.QueryString("Referral"))

				Set objRS7 = conn_max.Execute("Exec qProviders @ID = " & Request.QueryString("ID"))
					%>
					<form action=CommitteePresentation.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%> method=post>
					<table border=0 cellpadding=2 cellspacing=0 width=680 style="font:12pt Arial">
						<tr>
							<td><b>Presentation Template: Advanced Heart Failure Therapies</td>
							<%If Not print Then
								Response.Write "<td align=right><input type=submit name=btnSubmit value='Save & Print Preview'></td>"
				    		End If%>
				    	</tr>
					</table><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr>
							<td colspan=2><b>Name:</b> <%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></td>
							<td><b>Age:</b> <%=objRS("RecipientAge")%></td>
							<td><b>Gender:</b> <%If objRS("Gender")="M" Then Response.Write "Male"%><%If objRS("Gender")="F" Then Response.Write "Female"%></td>
						</tr>
						<tr>
							<td><b>Height:</b> <%=objRS("cmHeight")%> cm</td>
							<td><b>Weight:</b> <% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%> kg</td>
							<td><b>BMI:</b> <%If objRS("BMI") > 0 Then response.Write Round(objRS("BMI"),1)%></td>
							<td><b>Blood type/PRA:</b> <%if not objRS1.EOF then response.Write "T"&objRS1("T")&" B"&objRS1("B")%></td>
						</tr>
						<tr>
							<td colspan=2><b>Residence:</b> <%=objRS("Address")&" "&objRS("Address2")&", "&objRS("City")&", "&objRS("State")&" "& objRS("Zip")&" "&objRS("Zipext")%></td>
							<td colspan=2><b>Referring Provider: </b>
						    <%Do While Not objRS7.EOF
								If objRS7("Referring") = "True" Then
								    Response.Write objRS7("LName")&", "&objRS7("FName")&", "&objRS7("Prefixe")
								End If
								objRS7.MoveNext
							Loop%>
							</td>
						</tr>
						<tr>
							<td colspan=3><b>UW Cardiologist:</b> <%=Attending%></td>
							<td><b>Initial UW Eval. Date:</b> <%If Not objRS6.EOF Then Response.Write objRS6("Committee")%></td>
						</tr>
						<tr>
							<td colspan=4><b>Concurrent Providers: </b>
						    <%delim = ""
						    objRS7.Requery
						    Do While Not objRS7.EOF
								If objRS7("Referring") = "False" And objRS7("LName") <> Attending Then
								    Response.Write delim&objRS7("LName")&", "&objRS7("FName")&", "&objRS7("Prefixe")
								    If objRS7("PCP") = "True" Then Response.Write " (PCP)"
								    delim = "; "
								End If
								objRS7.MoveNext
							Loop
							objRS7.Close
							Set objRS7 = Nothing%>
							</td>
						</tr>
						<tr>
							<td colspan=4><b>AHF Therapies Considered: </b>
							<%If print Then
								Response.Write Replace(objRS5("AHFTherapy"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=AHFTherapy style="font:10pt Arial"><%=objRS5("AHFTherapy")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=4><b>Potential Barriers to Transplant: </b>
							<%If print Then
								Response.Write Replace(objRS5("TxBarrier"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=TxBarrier style="font:10pt Arial"><%=objRS5("TxBarrier")%></textarea>
							<%End If%>
							</td>
						</tr>
					</table><br><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr bgcolor=lightgrey>
							<td colspan=2 align=center><b>CARDIAC HISTORY | Etiology of Heart Disease</td>
						</tr>
						<tr valign=top>
							<td><b>Date of Onset: </b>
							<%If print Then
								Response.Write objRS5("OnsetDate")
							Else%>
								<br><input type=text name=OnsetDate maxlength=10 size=10 value="<%If Len(objRS5("OnsetDate")) > 0 Then Response.Write Replace(objRS5("OnsetDate"),"1/1/1900","")%>" onBlur="validate_date(this,'Onset Date')">
							<%End If%>
							</td>
							<td><b>Functional Status: </b>
							<%If print Then
								Response.Write Replace(objRS5("FunctionalStatus"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=85 name=FunctionalStatus style="font:10pt Arial"><%=objRS5("FunctionalStatus")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=2><b>Prior Cardiac Surgeries: </b>
							<%If print Then
								Response.Write Replace(objRS5("PriorCardiacSurgery"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=PriorCardiacSurgery style="font:10pt Arial"><%=objRS5("PriorCardiacSurgery")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=2><b>Prior Percutaneous Revascularization: </b>
							<%If print Then
								Response.Write Replace(objRS5("PriorPercRev"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=PriorPercRev style="font:10pt Arial"><%=objRS5("PriorPercRev")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=2><b>ICD/Pacer Status: </b>
							<%If print Then
								Response.Write Replace(objRS5("ICDPacerStatus"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=ICDPacerStatus style="font:10pt Arial"><%=objRS5("ICDPacerStatus")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=2><b>Present Medical Regimen: </b>
							<%If print Then
								Response.Write Replace(objRS5("MedicalRegimen"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=MedicalRegimen style="font:10pt Arial"><%=objRS5("MedicalRegimen")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td colspan=2><b>Pertinent RX History: </b>
							<%If print Then
								Response.Write Replace(objRS5("RxHist"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=RxHist style="font:10pt Arial"><%=objRS5("RxHist")%></textarea>
							<%End If%>
							</td>
						</tr>
							<%
							Set rs = conn_mind.Execute("SELECT convert(varchar,i.sv_dt,101),trim(t.svc_cd)" & _
            				" FROM sv_ip i,transfer t" & _
            				" WHERE i.pat_no = '" & MRN & "'" & _
            				" AND i.pat_no = t.pat_no" & _
            				" AND i.sv_seq = t.sv_seq" & _
            				" AND t.last_trans = 'y'" & _
            				" ORDER BY i.sv_dt desc")
            				If Not rs.EOF Then
            					Response.Write "<tr><td colspan=2 width=680><b>Hospitalizations: </b>"
            					delim = ""
						    	Do While Not rs.EOF
									Response.Write delim&rs(0)&" - "&rs(1)
									delim = "; "
									rs.MoveNext
								Loop
								rs.Close
								Set rs = Nothing
								Response.Write "</td></tr>"
							End If%>
					</table><br><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr bgcolor=lightgrey>
							<td colspan=3 align=center><b>CARDIAC STUDIES</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td><b>Year</td>
							<td><b>Study</td>
							<td><b>Finding</td>
						</tr>
						<%
						pStudyYr = ""
						Set objRS4 = conn_max.Execute("SELECT a.* FROM HeartOtherStudies a,HeartStudyCode b" & _
						" WHERE a.ReferralID = " & Request.QueryString("Referral") & _
						" AND a.Study <> 'Entered By'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.StudyDt desc,b.StudySeq")
						Do While not objRS4.EOF
							studyYr = Datepart("yyyy",objRS4("StudyDt"))
							If studyYr <> pStudyYr Then
							  dStudyYr = studyYr
							  pStudyYr = studyYr
							Else
							  dStudyYr = ""
							End If
							%>
							<tr valign=top>
							<td><%=dStudyYr%></td>
							<td><%=objRS4("Study")%></td>
							<td><%=Replace(objRS4("Finding"),vbcrlf,"<br>")%></td>
							</tr>
							<%objRS4.MoveNext
						Loop
						objRS4.Close
						Set objRS4 = Nothing%>
					</table><br><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr bgcolor=lightgrey>
							<td colspan=6 align=center><b>SIGNIFICANT COMORBIDIDIES (HEAD TO TOE)</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td align=center colspan=2><b>Neurologic</b></td>
							<td align=center colspan=2><b>Dental</b></td>
							<td align=center colspan=2><b>Hepatic</b></td>
						</tr>
						<tr>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Neurologic"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=Neurologic style="font:10pt Arial"><%=objRS5("Neurologic")%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Dental"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=Dental style="font:10pt Arial"><%=objRS5("Dental")%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Hepatic"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=Hepatic style="font:10pt Arial"><%=objRS5("Hepatic")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td align=center colspan=3><b>Endocrine</b></td>
							<td align=center colspan=3><b>Pulmonary</b></td>
						</tr>
						<tr>
							<td colspan=3>
							<%If print Then
								Response.Write Replace(objRS5("Endocrine"),vbcrlf,"<br>")
							Else
								If Len(objRS5("Endocrine")) > 0 Then
									txt = objRS5("Endocrine")
								Else
									txt = getLab("Albumin","ALB",27) & vbcrlf & getLab("Creatinine","CRE",7)
								End If%>
								<textarea rows=3 cols=77 name=Endocrine style="font:10pt Arial"><%=txt%></textarea>
							<%End If%>
							</td>
							<td colspan=3>
							<%If print Then
								Response.Write Replace(objRS5("Pulmonary"),vbcrlf,"<br>")
							Else
								If Len(objRS5("Pulmonary")) > 0 Then
									txt = objRS5("Pulmonary")
								Else
									Set rs = conn_max.Execute("SELECT * FROM LungPFTs" & _
                    				" WHERE PatientID = " & Request.QueryString("ID") & _
                    				" AND TestDate <> '1/1/1900'" & _
                    				" ORDER BY TestDate desc")
						    		If Not rs.EOF Then
                        				txt = "PFT "&rs("TestDate")&": FVC "&rs("FVCPre")&" "&rs("FVCPrePercent")&"%"&_
                        				"  FeV1 "&rs("FEV1Pre")&" "&rs("FEV1PrePercent")&"%"&_
                        				"  FeV1/FVC "&rs("FEV1FVCPre")&" "&rs("FEV1FVCPrePercent")&"%"&_
                        				"  VC "&rs("VC")&" "&rs("VCPercent")&"%"&_
                        				"  TLC "&rs("TLC")&" "&rs("TLCPercent")&"%"&_
                        				"  RV "&rs("RV")&" "&rs("RVPercent")&"%"&_
                        				"  DLCO "&rs("DLCO")&" "&rs("DLCOPercent")&"%"&_
                        				"  DLCO/VA "&rs("DLCOVA")&" "&rs("DLCOVAPercent")&"%"
									Else
										txt = ""
									End If
									rs.Close
									Set rs = Nothing
								End If%>
								<textarea rows=3 cols=77 name=Pulmonary style="font:10pt Arial"><%=txt%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td align=center colspan=2><b>GI</b></td>
							<td align=center colspan=2><b>Renal</b></td>
							<td align=center colspan=2><b>Vascular</b></td>
						</tr>
						<tr>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("GI"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=GI style="font:10pt Arial"><%=objRS5("GI")%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Renal"),vbcrlf,"<br>")
							Else
								If Len(objRS5("Renal")) > 0 Then
									txt = objRS5("Renal")
								Else
									txt = getLab("Creatinine","CRE",7)
								End If%>
								<textarea rows=3 cols=50 name=Renal style="font:10pt Arial"><%=txt%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Vascular"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=Vascular style="font:10pt Arial"><%=objRS5("Vascular")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td align=center colspan=2><b>Heme/Oncology</b></td>
							<td align=center colspan=2><b>Nutritional Status</b></td>
							<td align=center colspan=2><b>Social Situation</b></td>
						</tr>
						<tr>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Oncology"),vbcrlf,"<br>")
							Else
								If Len(objRS5("Oncology")) > 0 Then
									txt = objRS5("Oncology")
								Else
									txt = getLab("Hemoglobin","HB,HBG",94)
								End If%>
								<textarea rows=3 cols=50 name=Oncology style="font:10pt Arial"><%=txt%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("Nutrition"),vbcrlf,"<br>")
							Else
								If Len(objRS5("Nutrition")) > 0 Then
									txt = objRS5("Nutrition")
								Else
									txt = getLab("Albumin","ALB",27)
								End If%>
								<textarea rows=3 cols=50 name=Nutrition style="font:10pt Arial"><%=txt%></textarea>
							<%End If%>
							</td>
							<td colspan=2>
							<%If print Then
								Response.Write Replace(objRS5("SocialSituation"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=50 name=SocialSituation style="font:10pt Arial"><%=objRS5("SocialSituation")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr bgcolor=#E0FFFF>
							<td align=center colspan=3><b>Palliative Care Consult</b></td>
							<td align=center colspan=3><b>Insurance/Financial Clearance</b></td>
						</tr>
						<tr>
							<td colspan=3>
							<%If print Then
								Response.Write Replace(objRS5("PalliativeCare"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=77 name=PalliativeCare style="font:10pt Arial"><%=objRS5("PalliativeCare")%></textarea>
							<%End If%>
							</td>
							<td colspan=3>
							<%If print Then
								Response.Write Replace(objRS5("Insurance"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=77 name=Insurance style="font:10pt Arial"><%=objRS5("Insurance")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr><td width=16% height=0></td><td width=17% height=0></td><td width=17% height=0></td><td width=17% height=0></td><td width=17% height=0></td><td width=16% height=0></td></tr>
					</table><br><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr bgcolor=lightgrey>
							<td align=center><b>TEACHING</td>
						</tr>
						<tr>
							<td>
							<%If print Then
								Response.Write Replace(objRS5("Teaching"),vbcrlf,"<br>")
							Else%>
								<textarea rows=3 cols=108 name=Teaching style="font:10pt Arial"><%=objRS5("Teaching")%></textarea>
							<%End If%>
							</td>
						</tr>
					</table><br><br>
					<table border=1 cellpadding=2 cellspacing=0 <%=width%> style="font:10pt Arial">
						<tr bgcolor=lightgrey>
							<td align=center><b>DECISIONS/RECOMMENDATIONS</td>
						</tr>
						<tr>
							<td><b>Review Barriers: </b>
							<%If print Then
								Response.Write Replace(objRS5("ReviewBarrier"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=ReviewBarrier style="font:10pt Arial"><%=objRS5("ReviewBarrier")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td><b>Further Testing: </b>
							<%If print Then
								Response.Write Replace(objRS5("FurtherTesting"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=FurtherTesting style="font:10pt Arial"><%=objRS5("FurtherTesting")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td><b>Listing: </b>
							<%If print Then
								Response.Write Replace(objRS5("Listing"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=Listing style="font:10pt Arial"><%=objRS5("Listing")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td><b>Treatment of Allo-immunization: </b>
							<%If print Then
								Response.Write Replace(objRS5("ImmunTreatment"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=ImmunTreatment style="font:10pt Arial"><%=objRS5("ImmunTreatment")%></textarea>
							<%End If%>
							</td>
						</tr>
						<tr>
							<td><b>Follow-up Schedule: </b>
							<%If print Then
								Response.Write Replace(objRS5("FUSchedule"),vbcrlf,"<br>")
							Else%>
								<br><textarea rows=3 cols=108 name=FUSchedule style="font:10pt Arial"><%=objRS5("FUSchedule")%></textarea>
							<%End If%>
							</td>
						</tr>
					</table><br>
					<%
					If Not print Then
						Response.Write "<input type=submit name=btnSubmit value='Save & Print Preview'>"
				    End If
					objRS.Close
					Set objRS = Nothing
					conn_max.Close
					Set conn_max = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing

					Function getLab(mcode_label,mcode,LabNum)
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"

            			' get UWMC lab
					    sql = "SELECT DISTINCT r.result,result_txt=trim(isnull(t.lab_result_txt,'')),b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
					    " ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0," & _
            			" mcode m" & _
            			" WHERE i1.id = 'U" & Replace(objRS("HospitalNum"),"-","") & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.result_status not in ('P','X')" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            			" ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mind.Execute(sql)
            			If Not rs1.EOF Then
            			  resultU = rs1("result")
            			  resultTxtU = rs1("result_txt")
            			  labDtU = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			If Not rs1.EOF Then
            			  resultH = rs1("result")
            			  resultTxtH = rs1("result_txt")
            			  labDtH = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & LabNum & _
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
					      resultTxt = resultTxtU
					      labDt = FormatDateTime(labDtU,2)
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      resultTxt = resultTxtH
					      labDt = FormatDateTime(labDtH,2)
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      resultTxt = ""
					      labDt = FormatDateTime(labDtE,2)
					    Else
					      result = ""
					      resultTxt = ""
					      labDt = "&nbsp"
					    End If

					    If Len(result) > 0 Then
					      getLab = mcode_label & ": " & result & " - " & labDt
					    ElseIf Len(resultTxt) > 0 Then
					      getLab = mcode_label & ": " & resultTxt & " - " & labDt
					    Else
					      getLab = ""
					    End If
					End Function
					%>
					</form>
	</body>
</html>