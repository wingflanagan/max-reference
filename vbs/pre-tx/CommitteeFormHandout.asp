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
' * Step1: Display the activation sheet for recipient
' *******************************************************************************************************

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", conn_max, 1, 3


					MRN = "U"&Replace(objRS("HospitalNum"),"-","")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
						Set conn_mindh = Server.CreateObject("ADODB.Connection")
						conn_mindh.Open Session("conn_mindh")
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=+1>UWMC <%=objRS("Organ") %> Pre-Transplant Medical Workup</font></td>

					</tr>

					</table>
						<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size=+1 >Patient: <b><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></b></font></td>
							<td align="right"><font size=+1><b><%If objRS("Gender")="M" then response.Write "Male"%><%If objRS("Gender")="F" then response.Write "Female"%></b></td>
						</tr>

						<tr>
							<td ><font size=+1>Hospital #: <b><%=objRS("HospitalNum")%></b></td>
							<td align="right"><font size=+1><b><%=objRS("Ethnicity")%></td>
						</tr>
						<tr>
							<td ></td>
							<td align="right"><font size=+1>Age: <b><%=objRS("RecipientAge")%>, <%=objRS("DOB")%></b></td>
						</tr>
						<tr><td colspan="2"><hr></td></tr>
						<tr><td colspan="2"><font size=+1><b>Primary Diagnosis: </b><%=objRS("PrimDx")&" "&objRS("PrimDxSpecify")%> 
						<%if len(objRS("SecDx"))>0 or Len(objRS("SecDxSpecify"))>0 or len(objRS("OtherLiverDx"))>0 then response.write "<br><b>Secondary Diagnosis: </b>"&objRS("SecDx")&" "&objRS("SecDxSpecify")&" "&objRS("OtherLiverDx")%></td>
							</tr>
					</table>
					<hr>
					
					<%						
				Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select* from IDClinical where (PatientID ="&Request.QueryString ("ID")&" ) ", conn_max, 1, 3

                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				objRS3.Open "Select * from ProposedCommitteeConf where PatientID = "&Request.QueryString("ID")&" order by CommitteeDate desc ", conn_max, 1, 3
					
            
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr valign=top>
						<td><font size=+1><b>ABO:</b> <%=objRS("ABO")&" "&objRS("Rh")%>
						<br><b>CMV:</b> <%if not objRS2.EOF then response.Write objRS2("CMVAb")%>
						<br><b>HBsAB:</b> <%if not objRS2.EOF then response.Write objRS2("HBsAb")%>
						<br><b>HCV:</b> <%if not objRS2.EOF then response.Write objRS2("HCAb")%>
						
						</td>
						<td><b><font size=+1>Ht:</b> <% If Len(objRS("cmHeight"))>0 then response.write Round(objRS("cmHeight"),2)%>cm
						<br><b>Wt:</b> <% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"),2)%>kg
						<br><b>BMI:</b> <% if objRS("BMI")>0 then response.Write Round(objRS("BMI"),2)%>
						</td>
						<td></td>
					</tr>
					<tr>
						<td colspan="2"><font size=+1><b>Lab MELD Score:</b> <%=objRS3("MeldScore")&" (as of "&objRS3("MeldDate")&")"%></td>
					</tr>
						
					<%Set rs = conn_max.Execute("SELECT * FROM WaitList WHERE ReferralId = " & Request.QueryString("Referral") & " ORDER BY StartDate desc")
					If Not rs.EOF Then%>
						<tr>
						<td colspan="2"><font size=+1><b>Current Wait List MELD Score:</b> <%=rs("MELDScore")&" (as of "&rs("StartDate")&")"%></td></tr>
					<%End If
					rs.Close%>
					</table>
					<%
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
				   
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
					objRS1.Open strSQL1, conn_max,1 , 3%>
					<hr><table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
					<tr>
						<td><font size=+1><b>Address: </b><%=objRS("Address")&", "&objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%> </td>
						<td><font size=+1><b>Travel time: </b><%=objRS("TravelTime")%></td>
					<tr>
						<td><font size=+1><b>Home phone: </b><%=objRS("HomePhone")%> </td>
						<td><font size=+1><b>Work phone: </b><%=objRS("WorkPhone")%> </td>
					</tr>
					<tr>
						<td><font size=+1><b>Pager: </b><%=objRS("Pager")%></td>
						<td><font size=+1><b>Cell phone: </b><%=objRS("CellPhone")%></td>
					</tr>
					<tr>
						<td><font size=+1><b>Alt. Phone: </b><%=objRS("AltPhone")%></td>
						<td></td>
					</tr>
					<tr>
						<td><font size=+1><b>Emergency Contacts: </b></td>
						<td align="right"></td>
					</tr>
					<%Do While Not objRS1.EOF%>

					<tr>
						<td><b><%=objRS1("PriorityNumber")&" "&objRS1("FirstName")&" "&objRS1("LastName")%></b><%="("&objRS1("Relationship")&") "&"Home:"&objRS1("HomePhone")&" Work:"&objRS1("WorkPhone")&" Other:"&objRS1("OtherPhone")&"<br>"&objRS1("Comments")%></td>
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
							<td><font size=+1><b>MD: <%If objRS2("Referring")="True" Then Response.Write "Referrer"%>
							<%If objRS2("PCP")="True" Then Response.Write "PCP"%></b></td>
							<td><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%></td>
							<td><%=objRS2("Address1")&", "&objRS2("Address2")&", "&objRS2("City")&", "&objRS2("State")&" "&objRS2("Zip")%></td>
							<td>Phone: <%=objRS2("Phone")%></td>
							<td>Fax: <%=objRS2("Fax")%></td>
							<td>Email: <%=objRS2("Email")%></td>
							<td>NPI: <%=objRS2("NPI")%></td>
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
					<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					strSQL3 = "Select * from Insurance Where PatientID =" &Request.QueryString("ID")&" and Inactive=0 Order by OrderNum "
					objRS3.Open strSQL3, conn_max,1 , 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td><font size=+1><b>Insurance: </b></td>
							<td  >Primary Coverage: <%if not objRS3.EOF then Response.Write objRS3("Type")&" "&objRS3("GroupName") &" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID")%></td>
							<%if not objRS3.EOF then objRS3.MoveNext%>
							<td  >Secondary Coverage: <%if not objRS3.EOF then Response.Write objRS3("Type")&" "&objRS3("GroupName")&" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID") %></td>

						</tr>
						<tr>
							<td></td>
							<%if not objRS3.EOF then objRS3.MoveFirst%>
							<td  >Contact: <%if not objRS3.EOF then Response.Write objRS3("Representative")&" "&objRS3("BenPhone") %></td>
							<%if not objRS3.EOF then objRS3.MoveNext%>
							<td  >Contact: <%if not objRS3.EOF then Response.Write objRS3("Representative")&" "&objRS3("BenPhone") %></td>

						</tr>

					</table><hr>
					<%objRS3.Close
					Set objRS3 = Nothing%>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="10%"><font size=+1><b>Personal History:</b></td>
							<%If Len(objRS("MaritalStatus"))>0 then %>
							<td align=left width="20%"><font size=-1><b>Social History: </td>
							<td align=left width="70%"><font size=-1>Marital status: <%=objRS("MaritalStatus")%></td>
						    <%else %>
						    <td align=left width="20%"></td>
						    <td align=left width="70%"></td>
						    <%end If %>
						</tr>
						<%if len(objRS("FamilyHx"))>0 or len(objRS("FamilyHxDetail"))>0 or objRS("FamilyHeartPb")="Yes" or objRS("FamilyAllergy")="Yes" or objRS("FamilyDiabetes")="Yes" or objRS("FamilyCancer")="Yes" or objRS("FamilyBleeding")="Yes" or objRS("FamilyNeurological")="Yes" or objRS("FamilyAnesthesiaPb")="Yes" or objRS("FamilyLiverDz")="Yes" or objRS("FamilyRenalDz")="Yes" then %>
						<tr>
							<td width="10%"></td>
							<td align=left ><font size=-1><b>Family History: </td>
							<td align=left ><%=objRS("FamilyHx")&" "&objRS("FamilyHxDetail")%>
							<%If objRS("FamilyHeartPb")="Yes" then response.write "<br>Heart problems: "&objRS("FamilyHeartPbDetail") %>
							<%If objRS("FamilyAllergy")="Yes" then response.write "<br>Allergy: "&objRS("FamilyAllergyDetail") %>
							<%If objRS("FamilyDiabetes")="Yes" then response.write "<br>Diabetes: "&objRS("FamilyDiabetesDetail") %>
							<%If objRS("FamilyCancer")="Yes" then response.write "<br>Cancer: "&objRS("FamilyCancerDetail") %>
							<%If objRS("FamilyBleeding")="Yes" then response.write "<br>Bleeding disorders: "&objRS("FamilyBleedingDetail") %>
							<%If objRS("FamilyNeurological")="Yes" then response.write "<br>Neurological disorders: "&objRS("FamilyNeurologicalDetail") %>
							<%If objRS("FamilyAnesthesiaPb")="Yes" then response.write "<br>Anesthesia problems: "&objRS("FamilyAnesthesiaPbDetail") %>
							<%If objRS("FamilyLiverDz")="Yes" then response.write "<br>Liver disease: "&objRS("FamilyLiverDzDetail") %>
							<%If objRS("FamilyRenalDz")="Yes" then response.write "<br>Renal disease: "&objRS("FamilyRenalDzDetail") %>
							</td>
						</tr>
						<%end if %>
						<tr><td><br /></td></tr>
						<tr>
							<td ></td>
							<td align=left ><font size=-1><b>Employment/Education History: </td>
							<td align=left ><%if len(objRS("Education"))>0 then response.write "Highest educationlevel: "&objRS("Education")&"<br>" %><%=objRS("EmploymentStatus")&". "&objRS("EmployHx")%></td>
						</tr>
						
						
					</table>
					<hr>
							
				
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td align=center><p><font face="Arial Black" color="#191995" size=+1>Medical/Surgical History</font></td>

					</tr>
					</table>
					<hr color="#191995">	
				
					
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				objRS3.Open "Select * from ProposedCommitteeConf where PatientID = "&Request.QueryString("ID")&" order by CommitteeDate desc ", conn_max, 1, 3
				 %>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
							<td width="10%"><font size=+1><b>Medical History:</b></td>
							<td align=left width="20%"><font size=-1><b>History of Present Illnes:</b> </td>
							<td align=left width="70%">Blood Type: <%=objRS("ABO")&" "&objRS("Rh")%>; 
							                           MELD Score: <%=objRS3("MeldScore")&" (as of "&objRS3("MeldDate")&")"%>;
							                           Dx: <%=objRS("PrimBriefDx")&" "&objRS("SecBriefDx")%>      
							                        <br /><%=objRS("HxIllness")%></td>
						</tr>
				<%objRS3.Close
					Set objRS3 = Nothing%>		
						<tr>
							<td ></td>
							<td align=left ><font size=-1><b>Past Med History:</b> </td>
							<td align=left ><% If Len(objRS("SpecConsider"))>0 Then Response.Write objRS("SpecConsider")&" "%>
											<% If objRS("Ascites")="Yes" Then Response.Write "Ascites"%>
											<% If objRS("VaricealBleed2weeks")="Yes" Then Response.Write ", Variceal bleeding"%>
											<% If objRS("TIPSS")="Yes"  Then Response.Write ", TIPSS"%>
											<% If objRS("PortalVein")="Yes" Then Response.Write ", Portal vein thrombosis"%>
											<% If Len(objRS("DialysisType"))>0 Then Response.Write ", "&objRS("DialysisType")%>
											<% If objRS("PepticUlcer")="Yes, active within the last year" or objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write ", PUD: "&objRS("PepticUlcer")%>
											<% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, with no documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write ", Angina/CAD: "&objRS("AnginaCAD")%>
											<% If objRS("SysHypertension")="Yes" Then Response.Write ", Systemic Hypertension"%>
											<% If objRS("CVD")="Yes" then Response.Write ", CVD"%>
											<% If objRS("PVD")="Yes" then Response.Write ", PVD"%>
											<% If objRS("Malignancy")="Yes" then response.write ", "&objRS("TypeMalignancy")&" malignancy"%>
											<% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" or objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" or objRS("Diabetes")="Type Other" or objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown"  Then Response.Write ", "&objRS("Diabetes")&" Diabetes"%>
											<% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease"  or objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown"  Then Response.Write ", CAD: "&objRS("AnginaCAD")%>
											<% If objRS("COPD")="Yes" Then Response.Write ", COPD"%>
											<% If Len(objRS("OtherFactors"))>0 Then Response.Write "<br>"&objRS("OtherFactors")%>
											<% if len(objRS("OtherMedHx"))>0 then response.Write "<br>"&objRS("OtherMedHx")%>
							</td>

						</tr>
						<tr>
							<td ><font size=+1><b>Surgical History:</b></td>
							<td align=left ><font size=-1><b>Prior Abdominal Surgery:</b> </td>
							<td align=left ><%=objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")%></td>
						</tr>

						
					 	<tr>
							<td ></td>
							<td align=left ><font size=-1><b>Prior Transplants:</b> </td>
							

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3%>
                    
                    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate" , conn_max, 1, 3%>
                    
                    <%if objRS1.EOF and objRS2.EOF then%>
                        <td align=left >None</td>
                    <%else %>
                            <td align=left >
							<%Do While Not objRS1.EOF%>
							<font size=-1><br>on <%=objRS1("TxDate")&": "& objRS1("Organ")&" transplant "%>
							<%If Len(objRS1("GFailureDate"))>0 Then Response.Write"<font size=-1> failed on: "& objRS1("GFailureDate")%>
							<%If Len(objRS1("Comments"))>0 Then Response.Write"<font size=-1>, "&objRS1("Comments")%>
							<%objRS1.MoveNext

							Loop
							%>

						
							<%Do While Not objRS2.EOF%>
							  <%If Len(objRS2("LiverType"))>0 then Response.Write"<font size=-1><br>on "& objRS2("TxDate")&": "& objRS2("LiverType")&" Liver transplant at UW"%>
							  <%If Len(objRS2("KidneyType"))>0 then Response.Write"<font size=-1><br>on "& objRS2("TxDate")&": "& objRS2("KidneyType")&" Kidney transplant at UW"%>
							  <%If Len(objRS2("PancreasType"))>0 then Response.Write"<font size=-1><br>on "& objRS2("TxDate")&": "& objRS2("PancreasType")&" Pancreas transplant at UW"%>
							  <%If Len(objRS2("IntestineType"))>0 then Response.Write"<font size=-1><br>on "& objRS2("TxDate")&": "& objRS2("IntestineType")&" Intestine transplant at UW"%>

						<%objRS2.MoveNext

						Loop%>
						
						</td>

					<%End If
						'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
						objRS2.Close
						Set objRS2 = Nothing%>
						
						</tr>
					</table>
					<hr>
					<font face="arial" size=+1><b>Medication History:<font size=-1></b> <%=objRS("Medications")%>
				
					<hr>
					
										
					<font face="arial" size=+1><b>Allergy:<font size=-1></b> <%If Len(objRS("Allergies"))>0 then response.write objRS("Allergies") else response.write "NKA"%>
				
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr>
							<td width="18%"><font size=+1><b>Alcohol History:</b></td>
							<td align=left width="82%"><%=objRS("AlcoholHx")%></td>
						</tr>
						<tr>
							<td ><font size=+1><b>Tobacco History:</b></td>
							<td align=left>Smoked? <%=objRS("Smoked")%>
							<%If Len(objRS("SmokingHx"))>0 then response.write "<br>"&objRS("SmokingHx")%></td>
						</tr>
						
						
					</table>
					<hr />
					
				
			
<%
				
				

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