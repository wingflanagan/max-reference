<%Option Explicit%>
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >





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
					Dim objParm3
					Dim oRS1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim maxnum2
					Dim MRN
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrpound(str)
					newstrpound = Replace(Replace(str, "#", "''"), CHR(34), "&pound;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qDonorPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute


					%>

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width=670 bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left">
							<Font color="#191995" size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%>&nbsp;&nbsp;U<%=Replace(objRS("HospitalNum"),"-","")%></b></Font></td>
							<td align="center">
							<Font color="#191995" size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right">
							<Font color="#191995" size=3>
								<b>DOB <%=objRS("DOB")%>&nbsp;&nbsp;Age <%=objRS("PatientAge")%></b></Font></td>
							</tr>
					</table>
					<p/>
					
			 <%If objRS("Organ")="Kidney" Then 		
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from qPotentialRecipient where (DonorPatientID=" &Request.QueryString("ID")&") order by ReferralID desc ", oConn, 1, 3%>
					<Table border=0 cellpadding="0" cellspacing="0" width=670 >
						<tr>
						<td width="20%">Date of referral: <%=objRS("ReferralDate")%></td>
						<td width="20%">Date of initial screening: <input type=text name=txtDateScreening size=9 maxlength=10 onBlur="validate_date(this,'Screening Date')" value="<%=objRS("DateScreening")%>" ></td>
						<td width="20%">Screening done by:  <%=objRS("WhoScreening")%></td>
						<td width="40%">Donor Type: <input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Directed
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH
							<br /><input type=checkbox name="txtDonorAgreeDE" value=1 <% If InStr(objRS("DonorAgree"),"DE") Then Response.Write "CHECKED"%>>DE<input type=checkbox name="txtDonorAgreeNKR" value=1 <% If InStr(objRS("DonorAgree"),"NKR") Then Response.Write "CHECKED"%>>NKR
							<input type=checkbox name="txtDonorAgreeNondirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Non-directed
							<br /><input type=checkbox name="txtDonorAgreeLocalLab" value=1 <% If InStr(objRS("DonorAgree"),"Local lab") Then Response.Write "CHECKED"%>>Local lab (King County)
							<input type=checkbox name="txtDonorAgreeOutsideLab" value=1 <% If InStr(objRS("DonorAgree"),"Outside lab") Then Response.Write "CHECKED"%>>Outside lab
							<input type=checkbox name="txtDonorAgreeOutsideEval" value=1 <% If InStr(objRS("DonorAgree"),"Outside eval") Then Response.Write "CHECKED"%>>Outside eval
							<input type=checkbox name="txtDonorAgreeIntSwap" value=1 <% If InStr(objRS("DonorAgree"),"Internal swap") Then Response.Write "CHECKED"%>>Internal swap
							</td>
						</tr>
					</Table>
					<p/>
					<%if objRS3.EOF then%>
						<Table border=1 cellpadding="0" cellspacing="0" width=670 ID="Table1">
						<tr>
							<td width="20%"><font face="Arial Black">Recipient</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Kidney Disease:</td>
							<td width="25%" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<td></td>
							<td colspan="2"></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Other donors for this recipient:</td>

							<td colspan="2">No</td>

						</tr>

					</table>

					<p/>
					<Table border=1 cellpadding="0" cellspacing="0" width=670 ID="Table2">
						<tr>
							<td width="30%"><p><font face="Arial Black">Donor</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">Relationship:</td>
							<td width="30%"></td>
						</tr>
						<tr></tr>
					<%else%>
					<Table border=1 cellpadding="0" cellspacing="0" width=670 >
						<tr>
							<td width="20%"><font face="Arial Black">Recipient</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="40%"><%=objRS3("LastName")&", "&objRS3("FirstName")&" "&objRS3("MiddleName")&"("&objRS3("PatientStatus")&")"%></td>

						</tr>
						<tr></tr>
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Recipient Name:</td>
							<td ><input type=text name="txtChildRecName" size=30 maxlength=50 value="<%=objRS3("ChildRecName")%>" >
							Age:<input type=text name="txtChildRecAge" size=5 maxlength=5 value="<%=objRS3("ChildRecAge")%>" ></td>

						</tr>
						<tr></tr>
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td ><input type=text name="txtChildRecDiagnosis" size=50 maxlength=500 value="<%=objRS3("ChildRecDiagnosis")%>" ></td>
							<%ELse%>
							<td ><%=objRS3("KPrimDx")&" "&objRS3("KPrimDxSpecify")&" "&objRS3("OtherDx")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td><Select name="txtChildRecABO" >
											<Option <% If objRS3("ChildRecABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS3("ChildRecABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS3("ChildRecABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS3("ChildRecABO")="AB" Then Response.Write "Selected"%>>AB
								</Select>
								PRA: class1 <input type=text name="txtChildRecPRA1" size=3 maxlength=5 value="<%=objRS3("ChildRecPRA1")%>" >, class2 <input type=text name="txtChildRecPRA2" size=3 maxlength=5 value="<%=objRS3("ChildRecPRA2")%>" >,
								<br>CMVIgG: <Select name="txtChildRecCMV" >
											<Option <% If objRS3("ChildRecCMV")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecCMV")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS3("ChildRecCMV")="Negative" Then Response.Write "Selected"%>>Negative
								</Select></td>
							<%ELse%>
							<td><%=objRS3("ABO")%>
							CPRA: <%=objRS3("CPRA")%>, CMVIgG: <%=objRS3("CMVIgG")%>, CMVAb: <%=objRS3("CMVAb")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<%If objRS3("PatientID")<>8082 then%>
							<%

							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qCandidatesLvgDonor"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS3("PatientID")
							objCmd1.Parameters.Append objParm1


							Set objRS1 = objCmd1.Execute%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&"-"&objRS1("Specify")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

							End If%>

							<%If objRS3("PatientID")=8082 and Len(objRS3("ChildRecName"))>0 then%>
							<%
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * from max_adm.qChildRecName where ChildRecName='"&objRS3("ChildRecName")&"' ", oConn, 1, 3
							%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing

							End If%>


						</tr>

					</table>
					<%objRS3.MoveFirst%>
					<p/>
					<Table border=1 cellpadding="0" cellspacing="0" width=670>
						<tr>
							<td width="30%"><p><font face="Arial Black">Donor</font></p></td>
							<td width="40%" bgcolor="#dbdbdb">Relationship:</td>
							<td width="30%"><%=objRS3("ReUnrelated")&" "&objRS3("Specify")%></td>
						</tr>
						<tr></tr>
					<%end IF%>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><%=objRS("ReferralReason")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">1. Is your intended recipient a patient at UW or Children's? </td>
							<td><input type=radio name=txtUWRecipient value="Yes" <% If objRS("UWRecipient")="Yes" Then Response.Write "CHECKED"%> ID="Radio55"> Yes
								<input type=radio name=txtUWRecipient value="No" <% If objRS("UWRecipient")="No" Then Response.Write "CHECKED"%> ID="Radio56"> No
							</td>
						</tr>
						<tr></tr>

						<tr>
							<td bgcolor="#dbdbdb">2. Blood type:</td>
							<td bgcolor="#dbdbdb"><Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB

											</Select>

							Blood type match:</td>
							<td><input type=radio name=txtBloodTypeMatch value="Yes" <% If objRS("BloodTypeMatch")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodTypeMatch value="No" <% If objRS("BloodTypeMatch")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td colspan="2" bgcolor="#dbdbdb">Height:<input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("ftHeightInterview")%>>ft.
							<input type=text name=txtInHeightInterview maxlength=5 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("inHeightInterview")%>>in.
							<%If objRS("cmHeightInterview")>0 Then
										Response.Write objRS("cmHeightInterview")
										Response.Write " cm."
										Else
										Response.Write "&nbsp;"
									End If %>
							Weight:</td>
							<td><input type=text name=txtLbsWeightInterview maxlength=6 onBlur="checkNumeric(this,0,1000,'','.','');" size=6 value=<%=objRS("lbsWeightInterview")%>>lbs.
							<%If objRS("kgWeightInterview")>0 Then
										Response.Write Round(objRS("kgWeightInterview"),1)
										Response.Write " kg."
										Else
										Response.Write "&nbsp;"
									End If %>

						<%If objRS("BMIInterview")>0 Then%>
						BMI: <%=Round(objRS("BMIInterview"),1)%></td>
						</tr>
						<%End If%>
						</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">3. Is the candidate morbidly obese, BMI>35? </td>
							<td><input type=radio name=txtObese value="Yes" <% If objRS("Obese")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
								<input type=radio name=txtObese value="No" <% If objRS("Obese")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">4. Have you ever been told that you have high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes, Unknown Duration" <% If objRS("PastHypertension")="Yes, Unknown Duration" or objRS("PastHypertension")="Yes, 0-5 Years" or objRS("PastHypertension")="Yes, 6-10 Years" or objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtPastHypertension value="No" <% If objRS("PastHypertension")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">5. Do you take medications for high blood pressure? </td>
							<td><input type=radio name=txtMedsForHTN value="Yes" <% If objRS("MedsForHTN")="Yes" Then Response.Write "CHECKED"%> ID="Radio5"> Yes
								<input type=radio name=txtMedsForHTN value="No" <% If objRS("MedsForHTN")="No" Then Response.Write "CHECKED"%> ID="Radio6"> No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("DiabetesTreatmt")="Insulin" or objRS("DiabetesTreatmt")="Oral medication" then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">6. Have you been told that you have diabetes? </td>
							<td><font color="red"><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio7"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio8"> No
								Treatment:<Select name=txtDiabetesTreatmt >
											<Option <% If objRS("DiabetesTreatmt")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DiabetesTreatmt")="Insulin" Then Response.Write "Selected"%>>Insulin
											<Option  <% If objRS("DiabetesTreatmt")="Oral medication" Then Response.Write "Selected"%>>Oral medication
											<Option  <% If objRS("DiabetesTreatmt")="None" Then Response.Write "Selected"%>>None
											<Option  <% If objRS("DiabetesTreatmt")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							</td>
						</tr>
						<%else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you been told that you have high blood sugar or diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio31"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio32"> No
								Treatment:<Select name=txtDiabetesTreatmt ID="Select2">
											<Option <% If objRS("DiabetesTreatmt")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DiabetesTreatmt")="Insulin" Then Response.Write "Selected"%>>Insulin
											<Option  <% If objRS("DiabetesTreatmt")="Oral medication" Then Response.Write "Selected"%>>Oral medication
											<Option  <% If objRS("DiabetesTreatmt")="None" Then Response.Write "Selected"%>>None
											<Option  <% If objRS("DiabetesTreatmt")="Other" Then Response.Write "Selected"%>>Other
											</Select>
							</td>
						</tr>
						<%end If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. Do you take medications for diabetes? </td>
							<td><input type=radio name=txtDiabetesMeds value="Yes" <% If objRS("DiabetesMeds")="Yes" then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtDiabetesMeds value="No" <% If objRS("DiabetesMeds")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Do your parents, or children or siblings have diabetes? </td>
							<td><input type=radio name=txtFamilyDiabetes value="Yes" <% If objRS("FamilyDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio9"> Yes
								<input type=radio name=txtFamilyDiabetes value="No" <% If objRS("FamilyDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio10"> No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" <% If objRS("PregnantDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtPregnantDiabetes value="No" <% If objRS("PregnantDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Do you have a family history of coronary artery disease? </td>
							<td><input type=radio name=txtFamilyCAD value="Yes" <% If objRS("FamilyCAD")="Yes" Then Response.Write "CHECKED"%>  > Yes
								<input type=radio name=txtFamilyCAD value="No" <% If objRS("FamilyCAD")="No" Then Response.Write "CHECKED"%>  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you ever had kidney stones? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" <% If objRS("KidneyStones")="Yes" Then Response.Write "CHECKED"%> ID="Radio11"> Yes
								<input type=radio name=txtKidneyStones value="No" <% If objRS("KidneyStones")="No" Then Response.Write "CHECKED"%> ID="Radio12"> No
							If Yes: Number <input type=text name=txtNumKStones  size=4 value="<%=objRS("NumKStones")%>" > <br>when: <%=objRS("WhenKStones")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you had more than 2 kidney stones in your lifetime? </td>
							<td><input type=radio name=txtMore2KStones value="Yes" <% If objRS("More2KStones")="Yes" Then Response.Write "CHECKED"%>  > Yes
								<input type=radio name=txtMore2KStones value="No" <% If objRS("More2KStones")="No" Then Response.Write "CHECKED"%>  > No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("PolycysticKDisease")="Yes" then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" ><font color="red">12. Have you ever had Polycystic Kidney Disease or a genetic renal disease? </font></td>
							<td><font color="red"><input type=radio name=txtPolycysticKDisease value="Yes" <% If objRS("PolycysticKDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
								<input type=radio name=txtPolycysticKDisease value="No" <% If objRS("PolycysticKDisease")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
							</font></td>
						</tr>
						<%Else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever had Polycystic Kidney Disease or a genetic renal disease? </td>
							<td><input type=radio name=txtPolycysticKDisease value="Yes" <% If objRS("PolycysticKDisease")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtPolycysticKDisease value="No" <% If objRS("PolycysticKDisease")="No" Then Response.Write "CHECKED"%>> No
							</td>
						</tr>
						<%End If%>
						<tr></tr>
						<% If objRS("TypeMalignancy")="Breast" or objRS("TypeMalignancy")="Skin Melanoma" or objRS("TypeMalignancy")="Leukemia/Lymphoma" or objRS("TypeMalignancy")="Lung" or objRS("TypeMalignancy")="Pancreas" or objRS("TypeMalignancy")="Ovarian" or objRS("TypeMalignancy")="Kidney" Then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">13. Have you ever had cancer? </td>
							<td><font color="red"><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio21"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio22"> No
							If Yes what type<Select name=txtTypeMalignancy >
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>when: <%=objRS("WhenMalignancy")%></td>
						</tr>
						<%else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio29"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio30"> No
							If Yes what type<Select name=txtTypeMalignancy ID="Select1">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Kidney" Then Response.Write "Selected"%>>Kidney
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Ovarian" Then Response.Write "Selected"%>>Ovarian
											<Option <% If objRS("TypeMalignancy")="Pancreas" Then Response.Write "Selected"%>>Pancreas
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
											<br>when: <%=objRS("WhenMalignancy")%></td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever had recurrent bladder or kidney infections? </td>
							<td><input type=radio name=txtBladderKInfect value="Yes" <% If objRS("BladderKInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtBladderKInfect value="No" <% If objRS("BladderKInfect")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever been told you had protein or blood in your urine or had other kidney problems? </td>
							<td><input type=radio name=txtBloodPrUrine value="Yes" <% If objRS("BloodPrUrine")="Yes" Then Response.Write "CHECKED"%> ID="Radio15"> Yes
								<input type=radio name=txtBloodPrUrine value="No" <% If objRS("BloodPrUrine")="No" Then Response.Write "CHECKED"%> ID="Radio16"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had any heart disease/coronary artery disease? </td>
							<td><input type=radio name=txtHeartDisease value="Yes" <% If objRS("HeartDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio37"> Yes
								<input type=radio name=txtHeartDisease value="No" <% If objRS("HeartDisease")="No" Then Response.Write "CHECKED"%> ID="Radio38"> No
							</td>
						</tr>
						<tr></tr>
						<% If objRS("HeartAttack")="Yes" Then%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"><font color="red">17. Have you ever had a heart attack? </td>
							<td><font color="red"><input type=radio name=txtHeartAttack value="Yes" <% If objRS("HeartAttack")="Yes" Then Response.Write "CHECKED"%> ID="Radio33"> Yes
								<input type=radio name=txtHeartAttack value="No" <% If objRS("HeartAttack")="No" Then Response.Write "CHECKED"%> ID="Radio34"> No
							</td>
						</tr>
						<%Else%>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a heart attack? </td>
							<td><input type=radio name=txtHeartAttack value="Yes" <% If objRS("HeartAttack")="Yes" Then Response.Write "CHECKED"%> ID="Radio35"> Yes
								<input type=radio name=txtHeartAttack value="No" <% If objRS("HeartAttack")="No" Then Response.Write "CHECKED"%> ID="Radio36"> No
							</td>
						</tr>
						<%End If%>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes" <% If objRS("Stroke")="Yes" Then Response.Write "CHECKED"%> ID="Radio59"> Yes
								<input type=radio name=txtStroke value="No" <% If objRS("Stroke")="No" Then Response.Write "CHECKED"%> ID="Radio60"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Have you ever had a bleeding or a clotting disorder? </td>
							<td><input type=radio name=txtBloodClot value="Yes" <% If objRS("BloodClot")="Yes" Then Response.Write "CHECKED"%> ID="Radio17"> Yes
								<input type=radio name=txtBloodClot value="No" <% If objRS("BloodClot")="No" Then Response.Write "CHECKED"%> ID="Radio18"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" <% If objRS("ChronicInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio61"> Yes
								<input type=radio name=txtChronicInfect value="No" <% If objRS("ChronicInfect")="No" Then Response.Write "CHECKED"%> ID="Radio62"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had HIV ? </td>
							<td><input type=radio name=txtHasHIV value="Yes" <% If objRS("HasHIV")="Yes" Then Response.Write "CHECKED"%> ID="Radio23"> Yes
								<input type=radio name=txtHasHIV value="No" <% If objRS("HasHIV")="No" Then Response.Write "CHECKED"%> ID="Radio24"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had an autoimmune disease, such as gout, rheumatoid arthritis, or Lupus? </td>
							<td><input type=radio name=txtJointDisease value="Yes" <% If objRS("JointDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio25"> Yes
								<input type=radio name=txtJointDisease value="No" <% If objRS("JointDisease")="No" Then Response.Write "CHECKED"%> ID="Radio26"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Have you ever had you have breathing problems? </td>
							<td><input type=radio name=txtBreathingPb value="Yes" <% If objRS("BreathingPb")="Yes" Then Response.Write "CHECKED"%> ID="Radio27"> Yes
								<input type=radio name=txtBreathingPb value="No" <% If objRS("BreathingPb")="No" Then Response.Write "CHECKED"%> ID="Radio28"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Do you have pain for which you take pain medication more than two times per week? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" <% If objRS("TakePainMeds")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtTakePainMeds value="No" <% If objRS("TakePainMeds")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. Mental health diagnosis: </td>
							
							<td>
							<%=objRS("MentalHealthPb")%> 
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;Hospitalized because of a mental health <br />&emsp;&emsp;&emsp;condition? </td>
							<td><input type=radio name=txtMentalHealthPbHospital value="Yes" <% If objRS("MentalHealthPbHospital")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPbHospital value="No" <% If objRS("MentalHealthPbHospital")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;Thoughts of harming yourself or attempted <br />&emsp;&emsp;&emsp;suicide? </td>
							<td><input type=radio name=txtMentalHealthPbSuicide value="Yes" <% If objRS("MentalHealthPbSuicide")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPbSuicide value="No" <% If objRS("MentalHealthPbSuicide")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. How much alcohol do you drink per week (one drink equals 5oz. wine, 12 oz. beer, or 1.5oz. hard liquor)? </td>
							<td>
							<%=objRS("AlcoholDrinks")%>
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> &emsp;&emsp;&emsp;How many times in the past year have<br /> &emsp;&emsp;&emsp;you had over 5(M)/4(F) drinks in a day? </td>
							<td>
							<textarea rows=2 cols=40 name="txtAlcoholDrinksBeenDrunk" style="font:10pt Arial"><%=objRS("AlcoholDrinksBeenDrunk")%></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. Have you ever had a problem with alcohol or drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" <% If objRS("AlcoholDrugPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtAlcoholDrugPb value="No" <% If objRS("AlcoholDrugPb")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. Drugs used in the past year? </td>
							<td>
							<%=objRS("DrugUsed")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Do you use marijuana? </td>
							<td><input type=radio name=txtMarijuana value="Yes" <% If objRS("Marijuana")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMarijuana value="No" <% If objRS("Marijuana")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Do you use tobacco? </td>
							<td><input type=radio name=txtSmoking value="Yes" <% If objRS("Smoking")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtSmoking value="No" <% If objRS("Smoking")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. List any other medical problems: </td>
							<td>
							<%=objRS("SpecConsider")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. List any medications (other than vitamins/herbs): </td>
							<td>
							<%=objRS("Medications")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. Have you had gastric bypass surgery? </td>
							<td><input type=radio name=txtGastricBypass value="Yes" <% If objRS("GastricBypass")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtGastricBypass value="No" <% If objRS("GastricBypass")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. Have you had other surgeries? </td>
							<td>
							<%=objRS("Surgeries")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">35. Requested HP? </td>
							<td><input type=radio name=txtRequestHP value="Yes" <% If objRS("RequestHP")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtRequestHP value="No" <% If objRS("RequestHP")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">36. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" <% If objRS("BloodProducts")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodProducts value="No" <% If objRS("BloodProducts")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">37. Patient read the Patient Acknowledgement: </td>
							<td><input type=radio name=txtReadPtAcknowlgmt value="Yes" <% If objRS("ReadPtAcknowlgmt")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtReadPtAcknowlgmt value="No" <% If objRS("ReadPtAcknowlgmt")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">38. Do you have health insurance? </td>
							<td><input type=radio name=txtHealthIns value="Yes" <% If objRS("HealthIns")="Yes" Then Response.Write "CHECKED"%> ID="Radio65"> Yes
								<input type=radio name=txtHealthIns value="No" <% If objRS("HealthIns")="No" Then Response.Write "CHECKED"%> ID="Radio66"> No
							Name: <input type=text name=txtHealthInsName  size=18 value="<%=objRS("HealthInsName")%>" ></td>
						</tr>
						</tr>

					</Table>
					<p/>
					<Table border=1 cellpadding="0" cellspacing="0" width=670 >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint >
											<Option <% If objRS("WhenFirstAppoint")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhenFirstAppoint")="ASAP" Then Response.Write "Selected"%>>ASAP
											<Option <% If objRS("WhenFirstAppoint")="Not sure" Then Response.Write "Selected"%>>Not sure
											<Option  <% If objRS("WhenFirstAppoint")="<30 days" Then Response.Write "Selected"%>><30 days
											<Option  <% If objRS("WhenFirstAppoint")="1-3 months" Then Response.Write "Selected"%>>1-3 months
											</Select>
											</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" <% If objRS("DoLocalTest")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDoLocalTest value="No" <% If objRS("DoLocalTest")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2" bgcolor="#dbdbdb">Do you want to participate in National Kidney Registry?</td>
							<td>	<input type=radio name=txtNationalKRegistry value="Yes" <% If objRS("NationalKRegistry")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtNationalKRegistry value="No" <% If objRS("NationalKRegistry")="No" Then Response.Write "CHECKED"%>> No
								<input type=radio name=txtNationalKRegistry value="Maybe" <% If objRS("NationalKRegistry")="Maybe" Then Response.Write "CHECKED"%>>Maybe
								</td>
						</tr>

						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorAdvocate") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox12">
						<%end If%>
						Informed patient of Donor Advocate role</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorProcess") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox1">
						<%end If%>
						Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><%=Replace(objRS("ScreeningComments"),vbcrlf,"<br>")%></td>
						</tr>
						<tr></tr>
					</table>
<%ElseIf objRS("Organ")="Liver" Then 

                    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from max_adm.qLiverPotentialRecipient where (DonorPatientID=" &Request.QueryString("ID")&") order by ReferralID desc ", oConn, 1, 3%>
					<Table border=0 cellpadding="0" cellspacing="0" width=670 >
						<tr>
						<td width="30%">Date of referral: <%=objRS("ReferralDate")%></td>
						<td width="30%">Date of initial screening:<%=objRS("DateScreening")%></td>
						<td width="30%">Screening done by: <%=objRS("WhoScreening")%></td>
						
						</tr>
					</Table>
				
					<br>How did you learn about the UWMC Living Liver Donor Program?
					<br><%=objRS("FoundUWProgVia")%>
					<br>
					<%if objRS3.EOF then%>
						<Table border=1 cellpadding="0" cellspacing="0" width=670 ID="Table3">
						<tr>
							<td width="20%"><font face="Arial Black">Liver donation is to</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="20%"></td>
							<td width="20%" bgcolor="#dbdbdb">Liver Disease:</td>
							<td width="25%" ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ><font face="Arial Black"></font></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<td></td>
							<td colspan="2"></td>

						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td colspan="2" bgcolor="#dbdbdb">Other donors for this recipient:</td>

							<td colspan="2">No</td>

						</tr>
						<tr>
						    <td></td>
						    <td colspan="2"><hr color="#191995"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Relationship:</td>
							<td ></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><%=objRS("ReferralReason")%></td>
						</tr>

					</table>
                <%else%>
					<Table border=0 cellpadding="0" cellspacing="0" width=670 >
						<tr>
							<td ><font face="Arial Black">Liver donation is to</font></td>
							<td colspan="2">
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH Recipient
							<input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Specific individual
							<input type=checkbox name="txtDonorAgreenonDirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Anyone in need
							</td>
						</tr>
					
						<tr>
							<td width="20%"></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="40%"><%=objRS3("LastName")&", "&objRS3("FirstName")&" "&objRS3("MiddleName")&"("&objRS3("PatientStatus")&")"%></td>

						</tr>
						<tr></tr>
						<%If Len(objRS3("ChildRecName"))>0 then%>
					    <tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Recipient Name:</td>
							<td ><input type=text name="txtChildRecName" size=30 maxlength=50 value="<%=objRS3("ChildRecName")%>" >
							Age:<input type=text name="txtChildRecAge" size=5 maxlength=5 value="<%=objRS3("ChildRecAge")%>" ></td>

						</tr>
						<tr></tr>
						<%end if %>
					<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td ><input type=text name="txtChildRecDiagnosis" size=50 maxlength=500 value="<%=objRS3("ChildRecDiagnosis")%>" ></td>
							<%ELse%>
							<td ><%=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")&" "&objRS3("SecDx")%></td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Blood Type:</td>
							<%If objRS3("PatientID")=8082 then%>
							<td><Select name="txtChildRecABO" >
											<Option <% If objRS3("ChildRecABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS3("ChildRecABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS3("ChildRecABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS3("ChildRecABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS3("ChildRecABO")="AB" Then Response.Write "Selected"%>>AB
								</Select>
								</td>
							<%ELse%>
							<td><%=objRS3("ABO")%>
							</td>
							<%End If%>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>

							<%If objRS3("PatientID")<>8082 then%>
							<%

							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qCandidatesLvgDonor"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS3("PatientID")
							objCmd1.Parameters.Append objParm1


							Set objRS1 = objCmd1.Execute%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&"-"&objRS1("Specify")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing

							End If%>

							<%If objRS3("PatientID")=8082 and Len(objRS3("ChildRecName"))>0 then%>
							<%
							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * from max_adm.qChildRecName where ChildRecName='"&objRS3("ChildRecName")&"' ", oConn, 1, 3
							%>
							<td bgcolor="#dbdbdb" >All donors for this recipient:</td>
							<td>
							<%Do while not objRS1.EOF %>
							<%=objRS1("FirstName")&" "&objRS1("LastName")&" ("&objRS1("PatientStatus")&"), "%>

							<%objRS1.MoveNext
							Loop%>
							</td>
							<%objRS1.Close
							Set objRS1 = Nothing

							End If%>


						</tr>
						<%objRS3.MoveFirst%>
						
						<tr>
						    <td></td>
						    <td colspan="2"><hr color="#191995"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Relationship:</td>
							<td ><%=objRS3("ReUnrelated")&" - "&objRS3("Specify")%></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td ><%=objRS("ReferralReason")%></td>
						</tr>

					</table>
					<%end IF%>	
					<hr>
					
				<Table border=0 cellpadding="0" cellspacing="0" width=670 >
						<tr>
							<td width="25%"><p><font face="Arial Black">Donor Information</font></p></td>
							<td width="25%" ></td>
							<td width="20%"></td>
							<td width="30%"></td>
						</tr>
						<tr>
							<td >Home Phone: <%=objRS("HomePhone") %></td>
							<td  >Cell Phone: <%=objRS("CellPhone") %></td>
							<td  >Work Phone: <%=objRS("WorkPhone") %></td>
							<td  >Email: <%=objRS("Email") %></td>

						</tr>
						<tr>
							<td  >Age: <%=objRS("PatientAge") %> </td>
							<td  >Preferred Language:<%=objRS("PrimLanguage") %> </td>
							<td >Gender: <%=objRS("Gender") %></td>
							<td >Other Gender/Preferred Pronoun: <%=objRS("PreferredPronoun") %></td>

						</tr>
						<tr>
							<td >Race:<%=objRS("Race") %> </td>
							<td  colspan="2" >Ethnicity:<%=objRS("Ethnicity") %> </td>
							<td >Other Origin:<%=objRS("HomeCountry")%> </td>

						</tr>
						<tr>
							<td >Marital Status:<%=objRS("MaritalStatus") %> </td>
							<td colspan="2" >Employment Status:<%=objRS("EmploymentStatus") %> </td>
							<td  >Other Employ.:<%=objRS("EmployHx") %> </td>

						</tr>
					</Table>
                    <Table border=0 cellpadding="0" cellspacing="1" width=670 >
                        <tr>
							<td bgcolor="#dbdbdb" colspan="2" >1. Does your work require lifting >10 lbs at a time: </td>
							<td ><input type=radio name=txtLiftingAtWork value="Yes" <% If objRS("LiftingAtWork")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtLiftingAtWork value="No" <% If objRS("LiftingAtWork")="No" Then Response.Write "CHECKED"%>> No </td>
						</tr>
						<tr>	
							<td bgcolor="#dbdbdb" colspan="2"  >2. Will you have time off (6-8 weeks) to recuperate: </td>
							<td  ><input type=radio name=txtTimeOffToDonate value="Yes" <% If objRS("TimeOffToDonate")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtTimeOffToDonate value="No" <% If objRS("TimeOffToDonate")="No" Then Response.Write "CHECKED"%>> No </td>
                        </tr>
                        <tr>
							<td bgcolor="#dbdbdb" colspan="2">3. Do you have health insurance: </td>
                            <td colspan="2"><input type=radio name=txtHealthIns value="Yes" <% If objRS("HealthIns")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtHealthIns value="No" <% If objRS("HealthIns")="No" Then Response.Write "CHECKED"%>> No
							Insurance co.:<%=objRS("HealthInsName")%> </td>
						</tr>
						<tr>
							<td width="30%" bgcolor="#dbdbdb">4. Blood type:</td>
							<td width="40%" bgcolor="#dbdbdb"><Select name=txtABO >
											<Option <% If objRS("ABO")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ABO")="O" Then Response.Write "Selected"%>>O
											<Option <% If objRS("ABO")="A" Then Response.Write "Selected"%>>A
											<Option <% If objRS("ABO")="B" Then Response.Write "Selected"%>>B
											<Option <% If objRS("ABO")="AB" Then Response.Write "Selected"%>>AB

											</Select>

							Blood type match:</td>
							<td width="30%"><input type=radio name=txtBloodTypeMatch value="Yes" <% If objRS("BloodTypeMatch")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodTypeMatch value="No" <% If objRS("BloodTypeMatch")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>

							<td colspan="2" bgcolor="#dbdbdb">5. Height:<input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("ftHeightInterview")%>>ft.
							<input type=text name=txtInHeightInterview maxlength=5 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 value=<%=objRS("inHeightInterview")%>>in.
							<%If objRS("cmHeightInterview")>0 Then
										Response.Write objRS("cmHeightInterview")
										Response.Write " cm."
										Else
										Response.Write "&nbsp;"
									End If %>
							Weight:</td>
							<td><input type=text name=txtLbsWeightInterview maxlength=6 onBlur="checkNumeric(this,0,1000,'','.','');" size=6 value=<%=objRS("lbsWeightInterview")%>>lbs.
							<%If objRS("kgWeightInterview")>0 Then
										Response.Write Round(objRS("kgWeightInterview"),1)
										Response.Write " kg."
										Else
										Response.Write "&nbsp;"
									End If %>

						<%If objRS("BMIInterview")>0 Then%>
						BMI: <%=Round(objRS("BMIInterview"),1)%></td>
						</tr>
						<%End If%>
						</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you ever been told that you have high cholesterol? </td>
							<td><input type=radio name=txtcholesterol value="Yes" <% If objRS("cholesterol")="Yes" Then Response.Write "CHECKED"%> ID="Radio43"> Yes
								<input type=radio name=txtcholesterol value="No" <% If objRS("cholesterol")="No" Then Response.Write "CHECKED"%> ID="Radio44"> No

							</td>
						</tr>
						
						<tr></tr>

						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" <% If objRS("PregnantDiabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio49"> Yes
								<input type=radio name=txtPregnantDiabetes value="No" <% If objRS("PregnantDiabetes")="No" Then Response.Write "CHECKED"%> ID="Radio50"> No
							</td>
						</tr>

						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Have you ever been told you have pre-diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes" <% If objRS("Diabetes")="Yes" Then Response.Write "CHECKED"%> ID="Radio77"> Yes
								<input type=radio name=txtDiabetes value="No" <% If objRS("Diabetes")="No" Then Response.Write "CHECKED"%> ID="Radio78"> No
								<br ><%=objRS("DiabetesDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Have you ever been told you have diabetes, or are you on treatment for diabetes? </td>
							<td><input type=radio name=txtDiabetesTreatmt value="Yes" <% If objRS("DiabetesTreatmt")="Yes" Then Response.Write "CHECKED"%> ID="Radio79"> Yes
								<input type=radio name=txtDiabetesTreatmt value="No" <% If objRS("DiabetesTreatmt")="No" Then Response.Write "CHECKED"%> ID="Radio80"> No
								<br /><%=objRS("DiabetesTreatmtDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you ever been told you have high blood pressure, or are you on treatment for high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes" <% If objRS("PastHypertension")="Yes, Unknown Duration" or objRS("PastHypertension")="Yes" or objRS("PastHypertension")="Yes, 0-5 Years" or objRS("PastHypertension")="Yes, 6-10 Years" or objRS("PastHypertension")="Yes, >10 Years" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtPastHypertension value="No" <% If objRS("PastHypertension")="No" Then Response.Write "CHECKED"%> > No
							    <br /><%=objRS("PastHypertensionDetail") %>
							</td>
						</tr>

						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio57"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio58"> No
							<br>If Yes what type:  <%=objRS("TypeMalignancy")%>
							detail: <%=objRS("WhenMalignancy")%></td>
						</tr>

                        
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever undergone radiation or chemotherapy at any time in your life? </td>
							<td><input type=radio name=txtRadChemo value="Yes" <% If objRS("RadChemo")="Yes" Then Response.Write "CHECKED"%> ID="Radio39"> Yes
								<input type=radio name=txtRadChemo value="No" <% If objRS("RadChemo")="No" Then Response.Write "CHECKED"%> ID="Radio40"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had lung disease (ie. emphysema, bronchitis)? </td>
							<td><input type=radio name=txtLungDisease value="Yes" <% If objRS("LungDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio41"> Yes
								<input type=radio name=txtLungDisease value="No" <% If objRS("LungDisease")="No" Then Response.Write "CHECKED"%> ID="Radio42"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever had kidney disease, kidney stones, blood in your urine? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" <% If objRS("KidneyStones")="Yes" Then Response.Write "CHECKED"%> ID="Radio45"> Yes
								<input type=radio name=txtKidneyStones value="No" <% If objRS("KidneyStones")="No" Then Response.Write "CHECKED"%> ID="Radio46"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever had autoimmune disease? </td>
							<td><input type=radio name=txtJointDisease value="Yes" <% If objRS("JointDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio67"> Yes
								<input type=radio name=txtJointDisease value="No" <% If objRS("JointDisease")="No" Then Response.Write "CHECKED"%> ID="Radio68"> No
							    <br><%=objRS("JointDiseaseDetail")%>
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had any heart disease/coronary artery disease? </td>
							<td><input type=radio name=txtHeartDisease value="Yes" <% If objRS("HeartDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio63"> Yes
								<input type=radio name=txtHeartDisease value="No" <% If objRS("HeartDisease")="No" Then Response.Write "CHECKED"%> ID="Radio64"> No
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes" <% If objRS("Stroke")="Yes" Then Response.Write "CHECKED"%> ID="Radio69"> Yes
								<input type=radio name=txtStroke value="No" <% If objRS("Stroke")="No" Then Response.Write "CHECKED"%> ID="Radio70"> No
							    <br ><%=objRS("StrokeDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a blood clot (PE or DVT or other)? </td>
							<td><input type=radio name=txtBloodClot value="Yes" <% If objRS("BloodClot")="Yes" Then Response.Write "CHECKED"%> ID="Radio81"> Yes
								<input type=radio name=txtBloodClot value="No" <% If objRS("BloodClot")="No" Then Response.Write "CHECKED"%> ID="Radio82"> No
							    <br /><%=objRS("BloodClotDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Do you have a bleeding disorder? </td>
							<td><input type=radio name=txtBleedingDisorder value="Yes" <% If objRS("BleedingDisorder")="Yes" Then Response.Write "CHECKED"%> ID="Radio83"> Yes
								<input type=radio name=txtBleedingDisorder value="No" <% If objRS("BleedingDisorder")="No" Then Response.Write "CHECKED"%> ID="Radio84"> No
							    <br /><%=objRS("BleedingDisorderDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtHasHepatitis value="Yes" <% If objRS("HasHepatitis")="Yes" Then Response.Write "CHECKED"%> ID="Radio71"> Yes
								<input type=radio name=txtHasHepatitis value="No" <% If objRS("HasHepatitis")="No" Then Response.Write "CHECKED"%> ID="Radio72"> No
							    <br><%=objRS("HasHepatitisDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had HIV? </td>
							<td><input type=radio name=txtHasHIV value="Yes" <% If objRS("HasHIV")="Yes" Then Response.Write "CHECKED"%> ID="Radio71"> Yes
								<input type=radio name=txtHasHIV value="No" <% If objRS("HasHIV")="No" Then Response.Write "CHECKED"%> ID="Radio72"> No
							    <br><%=objRS("HasHIVDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had any chronic infection? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" <% If objRS("ChronicInfect")="Yes" Then Response.Write "CHECKED"%> ID="Radio75"> Yes
								<input type=radio name=txtChronicInfect value="No" <% If objRS("ChronicInfect")="No" Then Response.Write "CHECKED"%> ID="Radio76"> No
							    <br /><%=objRS("ChronicInfectDetail") %>
							</td>
						</tr>
						
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Have you ever had any liver disease? </td>
							<td><input type=radio name=txtLiverDisease value="Yes" <% If objRS("LiverDisease")="Yes" Then Response.Write "CHECKED"%> ID="Radio51"> Yes
								<input type=radio name=txtLiverDisease value="No" <% If objRS("LiverDisease")="No" Then Response.Write "CHECKED"%> ID="Radio52"> No
							<br /><%=objRS("LiverDiseaseDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Have you ever been jaundiced? </td>
							<td><input type=radio name=txtJaundice value="Yes" <% If objRS("Jaundice")="Yes" Then Response.Write "CHECKED"%> ID="Radio53"> Yes
								<input type=radio name=txtJaundice value="No" <% If objRS("Jaundice")="No" Then Response.Write "CHECKED"%> ID="Radio54"> No
							<br /><%=objRS("JaundiceDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. Do you have chronic pain, or have you ever needed to use pain medications for a prolonged period of time? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" <% If objRS("TakePainMeds")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtTakePainMeds value="No" <% If objRS("TakePainMeds")="No" Then Response.Write "CHECKED"%> > No
							    <br /><%=objRS("TakePainMedsDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. Do you have a history of or a current mental health diagnosis? </td>
							<td><input type=radio name=txtMentalHealthPb value="Yes" <% If objRS("MentalHealthPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMentalHealthPb value="No" <% If objRS("MentalHealthPb")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. Have you ever been seen or evaluated by a psychiatrist? </td>
							<td>
							<%=objRS("MentalHealthPbPsych")%> 
							</td>
						</tr>
						<tr></tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. How many drinks of alcohol do you consume, on average, per week? </td>
							<td><%=objRS("AlcoholDrinks")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Do you currently smoke cigarettes or cigars ? </td>
							<td><input type=radio name=txtSmoking value="Yes" <% If objRS("Smoking")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtSmoking value="No" <% If objRS("Smoking")="No" Then Response.Write "CHECKED"%> > No
								</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#cigarettes/cigars per day, on average:</td>
							<td><%=objRS("SmokingPerDay") %>
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb" align=right>#years smoking:</td>
							<td><%=objRS("SmokingDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Do you smoke, vape or otherwise use marijuana/THC products? </td>
							<td><input type=radio name=txtMarijuana value="Yes" <% If objRS("Marijuana")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtMarijuana value="No" <% If objRS("Marijuana")="No" Then Response.Write "CHECKED"%> > No
								<br>Currently using:<%=objRS("MarijuanaDetail") %>
							</td>
						</tr>
						
						<tr></tr>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. Do you actively use, or have a history of using, non-prescription or recreational drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" <% If objRS("AlcoholDrugPb")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtAlcoholDrugPb value="No" <% If objRS("AlcoholDrugPb")="No" Then Response.Write "CHECKED"%> > No
							  <%=objRS("DrugPbDetail") %>
							</td>
							
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. Have you ever snorted or injected recreational drugs? </td>
							<td><input type=radio name=txtDrugInject value="Yes" <% If objRS("DrugInject")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtDrugInject value="No" <% If objRS("DrugInject")="No" Then Response.Write "CHECKED"%> > No
								<br><%=objRS("DrugInjectDetail")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. Any other recreational drugs use information: </td>
							<td><%=objRS("DrugUsed")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. List any medications including vitamins and supplements (herbal and non-herbal): </td>
							<td><%=objRS("Medications")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">35. Do you use, or have a history of using, oral contraceptive pills? </td>
							<td><input type=radio name=txtUsePills value="Yes" <% If objRS("UsePills")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtUsePills value="No" <% If objRS("UsePills")="No" Then Response.Write "CHECKED"%> > No
								<br>Currently using:<%=objRS("UsePillsDetail") %>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">36. Have you ever had an operation or surgical procedure? </td>
							<td><%=objRS("Surgeries")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">37. List any other medical problems: </td>
							<td>
							<%=objRS("SpecConsider")%>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">38. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" <% If objRS("BloodProducts")="Yes" Then Response.Write "CHECKED"%> > Yes
								<input type=radio name=txtBloodProducts value="No" <% If objRS("BloodProducts")="No" Then Response.Write "CHECKED"%> > No
							</td>
						</tr>
						
					</Table>
					<p/>
					<Table border=1 cellpadding="0" cellspacing="0" width=670 >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint >
											<Option <% If objRS("WhenFirstAppoint")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("WhenFirstAppoint")="ASAP" Then Response.Write "Selected"%>>ASAP
											<Option <% If objRS("WhenFirstAppoint")="Not sure" Then Response.Write "Selected"%>>Not sure
											<Option  <% If objRS("WhenFirstAppoint")="<30 days" Then Response.Write "Selected"%>><30 days
											<Option  <% If objRS("WhenFirstAppoint")="1-3 months" Then Response.Write "Selected"%>>1-3 months
											</Select>
											</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" <% If objRS("DoLocalTest")="Yes" Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDoLocalTest value="No" <% If objRS("DoLocalTest")="No" Then Response.Write "CHECKED"%>> No
								</td>
						</tr>
						
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorAdvocate") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox2">
						<%end If%>
						Informed patient of Donor Advocate role</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb">
						<%if objRS("InformDonorProcess") then%>
						<font face=Wingdings size=+1>ü</font>
						<%Else%>
						<input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox1">
						<%end If%>
						Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><%=Replace(objRS("ScreeningComments"),vbcrlf,"<br>")%></td>
						</tr>
						<tr></tr>
					</table>
                 <p/>
										
					<font face="Arial Black">IDA Phone Visit</font>
					<%if len(objRS("IDAPhoneVisit"))>0 then %>
					    <br><%=Replace(objRS("IDAPhoneVisit"),vbCrLf,"<BR>")%>
					    <br /><i>Entered by: <%= objRS("IDAPhoneVisitBy")%></i>
					    
					<%end if%>

<%end if %>
					<p/>
					<font face="Arial Black">Follow-up</font>


					<Table border=1 cellpadding="0" cellspacing="0" width=670 >
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Employee</td>
						<td  bgcolor="#dbdbdb" align="center">Type</td>
						<td  bgcolor="#dbdbdb" align="center">Message</td>
						<td colspan="2" bgcolor="#dbdbdb" align="center">Time/Date Stamp</td>
						</tr>

		<%
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from Communication INNER JOIN dbo.Employees ON dbo.Communication.EmployeeID = dbo.Employees.EmployeeID where (PatientID=" & Request.QueryString("ID") &")  order by ComDate desc ", oConn, 1, 3

						Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("ComDate")%></td>

							<td align="center"><%=objRS1("EmployLName")&", "& objRS1("EmployFName")%></td>
							<td align="center"><%=objRS1("Type")%></td>
							<td height="50" ><%=objRS1("Message")%></td>
							<td align="center"><%=objRS1("CreationDate")%></td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing%>


					</table>


					<p/>
					<font face="Arial Black">Assessment/Plan</font>


					<Table border=1 cellpadding="0" cellspacing="0" width=670 >
						<tr>
						<td bgcolor="#dbdbdb" width="25%">Current Patient Status:</td>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientDonorStatus order by statusOrder", Oconn, 1, 3
								%>
							<td ><Select name=txtPatientStatus >
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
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
						<tr></tr>
						<tr><td bgcolor="#dbdbdb" >Comments:</td>
						<td><%=objRS("PlanComments")%></td>
						</tr>
					</Table>
					<Table border=1 cellpadding="0" cellspacing="0" width=670>
						<tr>
							<td bgcolor="#dbdbdb">Denial Date:</td>
							<td><input type=text name=txtTransferred size=10 onBlur="validate_date(this,'Date')" maxlength=10 value=<%=objRS("Transferred")%> ></td>
							<td bgcolor="#dbdbdb">Denial Reasons:</td>
							<td><%=objRS("TransferList")%><br><%=objRS("TransferReason")%></td>
						</tr>
					</table>
				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

	</body>

</html>

