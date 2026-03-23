<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					DIm MindRS1
					DIm MindRS2
					Dim MindRS3
					Dim MindRS4
					Dim objRS2
					Dim resultDate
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
					Dim MindRS
					Dim objParm
					Dim sql
					Dim objParm1
					Dim objParm4
					Dim FSO
					Dim conn_mind,conn_mindh
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput,rs,rs1,rs2,MRN,im,uag,pType,pTier,newTier,pCatg

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the activation sheet for living liver donor
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qDonorPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3


					MRN = "U"&Replace(objRS("HospitalNum"),"-","")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
						Set conn_mindh = Server.CreateObject("ADODB.Connection")
						conn_mindh.Open Session("conn_mindh")
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=+1>UWMC Living Liver Donor Medical Workup</font></td>

					</tr>

					</table>
						<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 >Patient: <b><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></b></font></td>
							<td align="right"><font size=-1><b>Living Donor Sex: </b><%If objRS("Gender")="M" then response.Write "Male"%><%If objRS("Gender")="F" then response.Write "Female"%></td>
						</tr>

						<tr>
							<td ><font size=+1>Hospital #: <b>U<%=objRS("HospitalNum")%></b></td>
							<td align="right"><font size=-1><b>Living Donor Race/Ethnicity: </b><%=objRS("Race")&", "&objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td ></td>
							<td align="right"><font size=-1><b>Living Donor Age: </b><%=objRS("RecipientAge")%> years, DOB: <%=objRS("DOB")%></td>
						</tr>
						
						<tr><td colspan="2" align="center"><font size=-1><b>Primary Diagnosis: </b>Living Liver Donor
						</td>
							</tr>
					</table>
					<hr>
					<%						
				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from qPotentialRecipient where (DonorPatientID=" & Request.QueryString ("ID")&") order by ReferralID desc", conn_max, 1, 3

               
					if not objRS2.EOF then%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<%if objRS2("FirstName")="Recipient" then %>
						<tr>
							<td><font size=-1 ><i>Intended Recipient: <%=objRS2("ChildRecName")%> (Children's Hospital)</i></font></td>
							<td align="left"><font size=-1 ><i>Recipient Age: <%=objRS2("ChildRecAge")%></i></font></td>
							<td></td>
						</tr>
						<%else %>
						<tr>
							<td><font size=-1 ><i>Intended Recipient: <%=objRS2("LastName")&", "& objRS2("FirstName")&" "& objRS2("MiddleName")%></i></font></td>
							<td><font size=-1 ><i>Recipient Age: <%=Left(DateDiff("d",objRS2("DOB"),date())/365.25,2)%> years</i></font></td>
							<td><font size=-1 ><i>Recipient DOB: <%=objRS2("DOB")%></i></font></td>
						</tr>
						<%end if %>
					</table>
					<hr>	
					
					<%End if
					objRS2.Close
					Set objRS2 = Nothing	
					
										
				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from IDClinical where (PatientID ="&Request.QueryString ("ID")&" ) ", conn_max, 1, 3

               
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr valign=top>
						<td><font size=-1><b>ABO:</b> <%=objRS("ABO")&" "&objRS("Rh")%>
						<br>
						<br ><b>HLA: </b>
						<%if Len(objRS("HLAA1"))>0 then response.write " A: "&objRS("HLAA1")%>
						<%if Len(objRS("HLAA2"))>0 then response.write " A: "&objRS("HLAA2")%>
						<%if Len(objRS("HLAB1"))>0 then response.write " B: "&objRS("HLAB1")%>
						<%if Len(objRS("HLAB2"))>0 then response.write " B: "&objRS("HLAB2")%>
						<%if Len(objRS("HLADR1"))>0 then response.write " DRB1: "&objRS("HLADR1")%>
						<%if Len(objRS("HLADR2"))>0 then response.write " DRB1: "&objRS("HLADR2")%>
						<%if Len(objRS("HLABW4"))>0 then response.write " BW4: "&objRS("HLABW4")%>
						<%if Len(objRS("HLABW6"))>0 then response.write " BW6: "&objRS("HLABW6")%>
						<%if Len(objRS("HLADQ1"))>0 then response.write " DQB1: "&objRS("HLADQ1")%>
						<%if Len(objRS("HLADQ2"))>0 then response.write " DQB1: "&objRS("HLADQ2")%>
						<%if Len(objRS("HLACW1"))>0 then response.write " CW: "&objRS("HLACW1")%>
						<%if Len(objRS("HLACW2"))>0 then response.write " CW: "&objRS("HLACW2")%>
						</td>
						<td><b><font size=-1>Ht:</b> <% If Len(objRS("cmHeight"))>0 then response.write Round(objRS("cmHeight"),2)%>cm
						<br><b>Wt:</b> <% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"),2)%>kg
						<br><b>BMI:</b> <% if objRS("BMI")>0 then response.Write Round(objRS("BMI"),2)%>
						</td>
						<td><font size=-1><b>HBsAB:</b> <%if not objRS2.EOF then response.Write objRS2("HBsAb")%>
						<br><b>HBsAG:</b> <%if not objRS2.EOF then response.Write objRS2("HBsAg")%>
						<br><b>HBNAT:</b> <%if not objRS2.EOF then response.Write objRS2("HBVNAT")%>
						<br><b>HBcAB:</b> <%if not objRS2.EOF then response.Write objRS2("HBcAb")%>
						</td>
						<td><font size=-1><b>HCV Ab:</b> <%if not objRS2.EOF then response.Write objRS2("HCAb")%>
						<br><b>HCV NAT:</b> <%if not objRS2.EOF then response.Write objRS2("HCVNAT")%>
						<br><b>HIV Ab:</b> <%if not objRS2.EOF then response.Write objRS2("HIVScreening")%>
						<br><b>HIV NAT:</b> <%if not objRS2.EOF then response.Write objRS2("HIVNAT")%>
						</td>
						
					</tr>
					
					</table>
					<%
					objRS2.Close
					Set objRS2 = Nothing
					
				   
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					objRS1.Open strSQL1, conn_max,1 , 3%>
					<hr><table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr>
						<td><font size=-1><b>Address: </b><%=objRS("Address")&", "&objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%> </td>
						<td></td>
					<tr>
						<td><font size=-1><b>Home phone: </b><%=objRS("HomePhone")%> </td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b>Cell phone: </b><%=objRS("CellPhone")%></td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b>Work phone: </b><%=objRS("WorkPhone")%> </td>
						<td></td>
					</tr>
					<tr>
						<td><font size=-1><b><br >Emergency Contacts: </b></td>
						<td align="right"></td>
					</tr>
					<%Do While Not objRS1.EOF%>

					<tr>
						<td><%=objRS1("PriorityNumber")&". Relationship to Donor: "&objRS1("Relationship")%><br><%=objRS1("FirstName")&" "&objRS1("LastName")%>
						<br>Home Phone: <%=objRS1("HomePhone")&" Work Phone:"&objRS1("WorkPhone")&" Cell Phone:"&objRS1("OtherPhone")%></td>
						<td></td>
					</tr>

					<%objRS1.MoveNext

							Loop

					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


					</table>
					<hr>
					<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objCmd2.ActiveConnection = conn_max
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<%Do While not objRS2.EOF%>
						<tr>
							<td><font size=-1><b><%If objRS2("Referring")="True" Then Response.Write "Referrer: "%>
							<%If objRS2("PCP")="True" Then Response.Write "Primary Provider: "%></b>
							<br><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>
							<td><%=objRS2("Address1")&"<br>"&objRS2("Address2")&"<br>"&objRS2("City")&", "&objRS2("State")&" "&objRS2("Zip")%></td>
							<td>Phone: <%=objRS2("Phone")%>
							<br>Fax: <%=objRS2("Fax")%></td>
							
							
						</tr>
						<%
					objRS2.MoveNext
					Loop
					objRS2.Close
					Set objRS2 = Nothing

					Set objParm2 = Nothing
					Set objCmd2 = Nothing%>
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td><font size=-1><b>Insurance: </b><%=objRS("HealthInsName") %>
							
						</tr>
						

					</table>
					<hr>
												
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=-1>Medical/Surgical History</font></td>

					</tr>
					</table>
					<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="10%"><font size=-1><b>Social History:</b></td>
							<td align=left width="45%"><font size=-1><b>Caregiver if becomes a donor: </td>
							<td align=left width="45%"><font size=-1><b>Highest Education Level: </b><%=objRS("Education")%></td>
													    
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr>
							<td width="10%"></td>
							<td  ><font size=-1><b>Marital status: </b><%=objRS("MaritalStatus")%></td>
							<td ><font size=-1><b>Employment:</b> <%=objRS("EmploymentStatus")&". "&objRS("EmployHx")%></td>
													    
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr>
							<td width="10%"></td>
							<td align=left ><font size=-1><b>Children: </b></td>
							<td ><font size=-1><b>Psychiatric Hx:</b><%=objRS("MentalHealthPbPsych")%></td>
										    
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr>
							<td width="10%"></td>
							<td align=left><font size=-1><b>Tobacco hx: </b>
							<%If Len(objRS("Smoked"))>0  then response.write "Ever smoked: "&objRS("Smoked")%>
							<%If Len(objRS("PackSmoked"))>0 then response.write ", "&objRS("PackSmoked")&" pack per year"%>
							<%If Len(objRS("Abstinence"))>0 then response.write ", "&objRS("Abstinence")&" of abstinence"%>
							<%If Len(objRS("SmokingHx"))>0 then response.write ", "&objRS("SmokingHx")%>
							<%If Len(objRS("Smoking"))>0  then response.write "<br>Currently smoking: "&objRS("Smoking")%>
							<%If Len(objRS("SmokingPerDay"))>0 then response.write ", "&objRS("SmokingPerDay")&" per day"%>
							
							</td>
							<td ><font size=-1><b>Other: </b>
							<% If objRS("MentalHealthPb")="Yes" Then Response.Write "Mental health diagnosis"%>
							<br /><%=objRS("PsySocial")%></td>
						    
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr><td></td>
						    <td ><font size=-1><b>Marijuana use hx: </b><%=objRS("Marijuana")%>
							<%If Len(objRS("MarijuanaDetail"))>0 then response.write ", "&objRS("MarijuanaDetail")%></td>
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr><td></td>
							<td ><font size=-1><b>Alcohol use hx: </b><%If Len(objRS("AlcoholDrinks"))>0 then response.write "consumption per week: "&objRS("AlcoholDrinks")%></td>
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr><td></td>
							<td ><font size=-1><b>Nasal or IVDU hx: </b><%=objRS("DrugInject") %><%If Len(objRS("DrugInjectDetail"))>0 then response.write ", "&objRS("DrugInjectDetail")%></td>
						</tr>
						<tr>
                            <td></td>	
                            <td colspan = "2"><hr /></td>					
						</tr>
						<tr><td></td>
							<td ><font size=-1><b>Other drug use: </b><%=objRS("DrugUsed") %><%If Len(objRS("DrugInjectDetail"))>0 then response.write ", "&objRS("DrugInjectDetail")&"<br>"%>
							<%=objRS("DrugPbDetail")%></td>
						</tr>
						<tr>
                            <td colspan = "3"><hr /></td>					
						</tr>
						
						
						<tr>
							
							<td align=left ><font size=-1><b>Family History: </td>
							<td align=left colspan="2">
							<%If objRS("ODiabetes") or objRS("FDiabetes") or objRS("MDiabetes") then response.write "<br>Diabetes"%>
							<%If objRS("OCancer") or objRS("FCancer") or objRS("MCancer") then response.write "<br>Cancer"%>
							<%If objRS("OHypertension") or objRS("FHypertension") or objRS("MHypertension") then response.write "<br>Hypertension"%>
							<%If objRS("ORenal") or objRS("FRenal") or objRS("MRenal") then response.write "<br>Renal disease"%>
							<%If objRS("OCardiac") or objRS("FCardiac") or objRS("MCardiac") then response.write "<br>Cardiac disease"%>
							<%If objRS("OArthritis") or objRS("FArthritis") or objRS("MArthritis") then response.write "<br>Rheumatoid arthritis"%>
							<%If objRS("OAutoimmune") or objRS("FAutoimmune") or objRS("MAutoimmune") then response.write "<br>Autoimmune disease"%>
							<%If objRS("OBleeding") or objRS("FBleeding") or objRS("MBleeding") then response.write "<br>Bleeding Disorder"%>
							<%If objRS("OLiver") or objRS("FLiver") or objRS("MLiver") then response.write "<br>Liver Disease"%>
							<%If objRS("OClotting") or objRS("FClotting") or objRS("MClotting") then response.write "<br>Clotting Disorder"%>
							<%If Len(objRS("FamMedHx"))>0 then response.write "<br>Other: "&objRS("FamMedHx")%>
							</td>
							
						</tr>
						
						
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td width="10%"><font size=-1><b>Medical History:</b></td>
							<td width="90%">
							<% If objRS("cholesterol")="Yes" Then Response.Write "High cholesterol"%>
							<% If objRS("PregnantDiabetes")="Yes" Then Response.Write "<br>Diabetes during pregnancy"%>
							<% If objRS("Diabetes")="Yes" Then Response.Write "<br>Diabetes, "&objRS("DiabetesDetail")%>
							<%If objRS("DiabetesTreatmt")="Yes" Then Response.Write "<br>Diabetes treatment, "&objRS("DiabetesTreatmtDetail") %>
											<% If Len(objRS("GestDiabetes"))>0 Then Response.Write "<br>Gestional diabetes: "&objRS("GestDiabetes")%>
							<% if len(objRS("PastHypertension"))>0 then response.Write "<br>Hypertension: "&objRS("PastHypertension")&", "&objRS("PastHypertensionDetail")%>				
											<% If objRS("LiverBx")="Yes" Then Response.Write "<br>Liver biospy: "%>
											<%If Len(objRS("MacroVesicularFat"))>0 then response.write " "&objRS("MacroVesicularFat")&"% macro vesicular fat "%>
											<%If Len(objRS("MicroVesicularFat"))>0 then response.write ", "&objRS("MicroVesicularFat")&"% micro vesicular fat "%>
											
											<% If objRS("Malignancy")="Yes" then response.write "<br>"&objRS("TypeMalignancy")&" malignancy"%>
											<% If Len(objRS("PastCancer"))>0 then response.write "<br>"&objRS("PastCancer")&" cancer "&objRS("PastCancerSpecify")%>
											<%If Len(objRS("CancerFreeYears"))>0 then response.write ", "&objRS("CancerFreeYears")&"years cancer free"%>
											<% If objRS("RadChemo")="Yes" then response.write "<br>Undergone radiation or chemotherapy"%>
											<% If objRS("LungDisease")="Yes" Then Response.Write "<br>Lung disease"%>
											<% If objRS("KidneyStones")="Yes" Then Response.Write "<br>Kidney disease"%>
											<% If objRS("JointDisease")="Yes" Then Response.Write "<br>Autoimmune disease, "&objRS("JointDiseaseDetail")%>
											<% If objRS("HeartDisease")="Yes" Then Response.Write "<br>Heart disease"%>
											<% If objRS("Stroke")="Yes" Then Response.Write "<br>Stroke, "&objRS("StrokeDetail")%>
											<% If objRS("BloodClot")="Yes" Then Response.Write "<br>Blood clot (PE or DVT or other), "&objRS("BloodClotDetail")%>
											<% If objRS("BleedingDisorder")="Yes" Then Response.Write "<br>Bleeding disorder, "&objRS("BleedingDisorderDetail")%>
											<% If objRS("HasHepatitis")="Yes" Then Response.Write "<br>Hepatitis, "&objRS("HasHepatitisDetail")%>
											<% If objRS("HasHIV")="Yes" Then Response.Write "<br>HIV+, "&objRS("HasHIVDetail")%>
											<% If objRS("ChronicInfect")="Yes" Then Response.Write "<br>Chronic infection, "&objRS("ChronicInfectDetail")%>
											<% If objRS("LiverDisease")="Yes" Then Response.Write "<br>Liver disease, "&objRS("LiverDiseaseDetail")%>
											<% If objRS("Jaundice")="Yes" Then Response.Write "<br>Jaundice, "&objRS("JaundiceDetail")%>
											<% If objRS("TakePainMeds")="Yes" Then Response.Write "<br>Chronic pain, "&objRS("TakePainMedsDetail")%>
							                <%If Len(objRS("SpecConsider"))>0 then response.write "<br>Other medical problems: "&objRS("SpecConsider")%>
							</td>

						</tr>
						<tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Surgical History:</b></td>
							<td align=left ><font size=-1><%if Len(objRS("Surgeries"))>0 then response.write objRS("Surgeries") else response.write "none"%></td>
						</tr>

						
					 	
					</table>
					<hr>
					<font face="arial" size=-1><b>Medication and Supplements:<font size=-1></b> <%=objRS("Medications")%>
				
					<hr>
									
										
					<font face="arial" size=-1><b>Allergy:<font size=-1></b> <%If Len(objRS("Allergies"))>0 then response.write objRS("Allergies") else response.write "NKA"%>
				
					
					
					<hr>
					      
					<font size=-1><b>Labs</b></font><br>
					<table border=1 cellpadding=2 width="100%" cellspacing=0 style='font:8pt Arial'>
                	<%=getLabs("Chemistry")%>
                	<%=getLabs("Hematology")%>
                	<%=getLabs("Liver Function")%>
                	<%=getLabs("Coagulation")%>
                	<%=getLabs("Other Labs")%>
                	<%=getLabs("Virology")%>
                	<tr><td colspan="3"><font size=-1><b>Bloodworks NAT Testing</b></font></td></tr>
                	<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from IDClinical where PatientID =" & Request.QueryString ("ID") &"   ",conn_max, 1, 3
                        If not objRS1.EOF then%>
                        <tr valign=top><td align=center bgcolor=#dbdbdb>HCV NAT</td>
							<td align="center"><%= objRS1("HCVNAT")%>&nbsp;</td>
							<td align="center"><%= objRS1("HCVNATDate")%>&nbsp;</td>
					    </tr>		
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HBV NAT</td>
							<td align="center"><%= objRS1("HBVNAT")%>&nbsp;</td>
							<td align="center"><%= objRS1("HBVNATDate")%>&nbsp;</td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HIV NAT</td>
							<td align="center"><%= objRS1("HIVNAT")%>&nbsp;</td>
							<td align="center"><%= objRS1("HIVNATDate")%>&nbsp;</td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>WNV NAT</td>
							<td align="center"><%= objRS1("WestNileNAT")%>&nbsp;</td>
							<td align="center"><%= objRS1("WestNileNATDate")%>&nbsp;</td>
					    </tr>
                        <%end if
                         objRS1.Close
				        Set objRS1 = Nothing
				         %> 
				    <%=getLabs("Urine Analysis")%>     
                	<tr><td colspan="3"><font size=-1><b>Standard Drug Screen (Urine)</b></font></td></tr>
                	
                	<%
						 sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UAMTQL')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm desc" 
            		
            		Set MindRS = conn_mind.Execute(sql)
            		if not MindRS.EOF then
            		            resultDate = MindRS("collect_dttm")
            		            MindRS.Close
					            Set MindRS = Nothing
                        		
                        		
            		            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,m.mcode_label,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		            " LEFT JOIN lab_result_txt t" & _
            		            " ON r.pat_no = t.pat_no" & _
            		            " AND r.lab_result_seq = t.lab_result_seq" & _
            		            " AND t.lab_result_txt_order = 0" & _
            		            " AND t.note_no = 0" & _
            		            " AND t.lab_result_txt not like '%Wrong test%'" & _
            		            " AND t.lab_result_txt not like '%Canceled%'" & _
            		            " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		            " mcode m" & _
            		            " WHERE i1.id = '" & MRN & "'" & _
            		            " AND i1.ent_id = i2.ent_id" & _
            		            " AND i2.id = b.pat_no " & _
            		            " AND b.pat_no = r.pat_no" & _
            		            " AND b.collect_dttm = '"&resultDate&"'" & _
            		            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		            " AND m.mcode in ('UNICQL','UCOTQL','UBRBQL','UBNZQL','UCOCQL','UETOH','UMDNQL','UOPIQL','UPCPQL','UTHCQL','UTRIQL','UAMTQL','RPETHR','UTYLQL')"& _
            		            " AND r.test_mcode_seq = m.mcode_seq"& _
            		            " ORDER BY b.collect_dttm" 
                        		
            		            Set MindRS = conn_mind.Execute(sql)
            		                        		            
            		            Do While not MindRS.EOF%>
            		                <tr valign=top><td align=center bgcolor=#dbdbdb><%=MindRS("mcode_label")%></td>
							        <td align="center"><%= MindRS("result_txt")%>&nbsp;</td>
							        <td align="center"><%= MindRS("collect_dttm")%>&nbsp;</td>
					                 </tr>	
            		                        		            
            		            <%MindRS.MoveNext
				                Loop

					            MindRS.Close
					            Set MindRS = Nothing
            		End If
            		%>
                        	
                	
					</table><p/>
					
					<font size=-1><b>Studies</b></font><br>
					<table border=1 CELLPADDING=2 width="100%" CELLSPACING=0 style='font:8pt Arial'>
						<%
						Set objCmd4 = Server.CreateObject("ADODB.command")
					    Set objParm4 = Server.CreateObject("ADODB.Parameter")
					    Set objRS4 = Server.CreateObject("ADODB.recordset")

					    Set objCmd4.ActiveConnection = conn_max
					    objCmd4.CommandText = "qAdditionalStudies"
					    objCmd4.CommandType = adCmdStoredProc

					    objParm4.Name = "IDReferral"
					    objParm4.Type = adInteger
					    objParm4.Direction = adParamInput
					    objParm4.Value = Request.QueryString("Referral")

					    objCmd4.Parameters.Append objParm4

					    Set objRS4 = objCmd4.Execute
					    
						Do While not objRS4.EOF 
							 %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%>&nbsp;</td>
							<td><%if Len(objRS4("Findings"))>0 then response.write Replace(objRS4("Findings"),vbCrlf,"<br>")%></td></tr>
							<%
							objRS4.MoveNext
						Loop
						
						objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing%>
						
						
									
						
					</table>
					<p/><font size=-1><b>Immunizations</b></font><br>
					<table border=1 cellpadding=2 width="100%" cellspacing=0 style='font:8pt Arial'>
					<%
					im = ImmunizAdmin(MRN,"HEPATITIS A %","HEPATITIS A","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Hepatitis A</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"HEPATITIS B%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Hepatitis B</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%HEP A%HEP B%","%hepatitis A%hepatitis B%","%HEPA%HEPB%")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Twinrix</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%PNEUMOCOCCAL%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Pneumococcus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%VARICELLA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Varicella</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%PAPILLOMA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Papillomavirus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%TDAP%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Tdap</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%INFLUENZA%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Influenza</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%MMR%","%measles/mumps/rubella%","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>MMR</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%MENINGOCOCCAL%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Meningococcus</b></td></tr>"&im
					End If
					im = ImmunizAdmin(MRN,"%ZOSTER%","","")
					If Len(im) > 0 Then
						Response.Write "<tr><td colspan=2><b>Shingrix</b></td></tr>"&im
					End If%>
					</table><p/>
					
					
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from CommitteeConf where ReferralID =" & Request.QueryString ("Referral") &" order by Committee desc ",conn_max, 1, 3
                        If not objRS1.EOF then%>
                        <p/><font size=-1><b>Selection Committee Presentation</b></font><br>
					    <table border=1 cellpadding=2 width="60%" cellspacing=0 style='font:8pt Arial'>
                        <tr><td width="18%" bgcolor=#dbdbdb><font size=-1><b>Date</b></td>
							<td align=left width="82%" bgcolor=#dbdbdb><font size=-1><b>Discussion/Outcome</b></td>
                        </tr>
                        <%Do While not objRS1.EOF%>
                        
                        <tr valign=top><td>	<%= objRS1("Committee")%></td>
						<td ><%=objRS1("CommComments")%>&nbsp;</td>
						</tr>
                        
                          <%objRS1.MoveNext
			                Loop%>
			            
			            </table><p/>
                            
                         <%end if
                            
				        objRS1.Close
				        Set objRS1 = Nothing
				         %>  
					
				   

			
<%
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
				    			Immuniz = Immuniz & "</td></tr><tr><td >"&rs("Immuniz")&"<td >"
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
					  Dim labsFound,htm,sql,resultU,resultTxtU,labDtU,resultH,resultTxtH,labDtH,resultE,labDtE,result,resultTxt,labDt
					  labsFound = False

					  Set rs = conn_max.Execute("SELECT LabType,LabNum,mcode" & _
					  " FROM LabCode" & _
					  " WHERE LabCat = '" & labCat & "'" & _
					  " AND LabNum > 0" & _
					  " ORDER BY LabCatSeq")
					  Do While Not rs.EOF
            			labDtU = "1/1/1900"
            			labDtH = "1/1/1900"
            			labDtE = "1/1/1900"

            			' get UWMC lab
					    sql = "SELECT DISTINCT r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.collect_dttm" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
					    " ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0" & _
            		    " AND t.lab_result_txt not like '%Wrong test%'" & _
            		    " AND t.lab_result_txt not like '%Canceled%'" & _
            		    " AND t.lab_result_txt not like '%Please see%'" & _
            		    " AND t.lab_result_txt not like '%Data entry correction%'," & _
            			" mcode m" & _
            			" WHERE i1.id = '" & MRN & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
            			" AND b.result_status not in ('P','X')" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs("mcode"),",","','") & "')" & _
            			" ORDER BY b.collect_dttm desc"
            			Set rs1 = conn_mind.Execute(sql)
            			If Not rs1.EOF Then
            			  resultU = rs1("result")&" <font color=red>"&rs1("abn_flag")&"</font>"
            			  resultTxtU = rs1("result_txt")
            			  labDtU = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get HMC lab
            			Set rs1 = conn_mindh.Execute(sql)
            			If Not rs1.EOF Then
            			  resultH = rs1("result")&" <font color=red>"&rs1("abn_flag")&"</font>"
            			  resultTxtH = rs1("result_txt")
            			  labDtH = rs1("collect_dttm")
            			End If
					    rs1.Close
					    Set rs1 = Nothing

            			' get External lab
					    Set rs1 = conn_max.Execute("SELECT LabValue,LabDate" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request.QueryString("ID") & _
					    " AND LabNum = " & rs("LabNum") & _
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
					      labDt = labDtU
					    ElseIf CDate(labDtH) > CDate(labDtU) And CDate(labDtH) > CDate(labDtE) Then
					      result = resultH
					      resultTxt = resultTxtH
					      labDt = labDtH
					    ElseIf CDate(labDtE) > CDate("1/1/1900") Then
					      result = resultE
					      resultTxt = ""
					      labDt = labDtE
					    Else
					      result = ""
					      resultTxt = ""
					      labDt = ""
					    End If

					    If Len(result) > 0 Then
					      If Len(resultTxt) > 0 Then
					        result = result & "<br>" & resultTxt
					      End If
					    ElseIf Len(resultTxt) > 0 Then
					      result = resultTxt
					    Else
					      result = ""
					    End If
					    If Len(result) > 0 Then
					      htm = htm & "<tr><td align=center bgcolor=#dbdbdb>" & rs("LabType") & "</td><td align=center width=150>" & result & "</td><td align=center>" & labDt & "</td></tr>"
					      labsFound = True
					    End If
					    rs.MoveNext
					  Loop
					  rs.Close
					  Set rs = Nothing
					  If labsFound Then getLabs = "<tr><td colspan=3><b>" + labCat + "</td></tr>" & htm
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
					</p>
	</body>
</html>