<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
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
					Dim objCmd
					Dim strSQL3
					Dim objCmd1
					Dim oConn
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
					Dim item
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim adParamInput,rs,rs1,rs2,MRN,im,uag,pType,pTier,newTier,pCatg

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					'Set required variables
				    adCmdText = 1
					
					

		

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
					               
					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr valign=top>
						<td align = "left"><font size=-1><b>ABO:</b> 
						 <%=objRS("ABO")%>
						<font size=-1><b>Rh:</b> 
							<input type=radio name=txtRh value=POS onclick="return false;" <% If objRS("Rh")="POS" Then Response.Write "CHECKED"%> ID="Radio1">POS
							<input type=radio name=txtRh value=NEG onclick="return false;" <% If objRS("Rh")="NEG" Then Response.Write "CHECKED"%> ID="Radio2">NEG
					
					
						<Table border=0 cellpadding="0" cellspacing="0" width="50%">
							<tr>
								<td width="5%"></td>
								<td width="10%">A</td>
								<td width="10%">A</td>
								<td width="10%">B</td>
								<td width="10%">B</td>
								<td width="10%">DRB1</td>
								<td width="10%">DRB1</td>
								<td width="5%">BW4</td>
								<td width="5%">BW6</td>
							</tr>
							<tr>
								<td><b>HLA: </b></td>
								<td><% =objRS("HLAA1")%></td>
								<td> <% =objRS("HLAA2")%></td>
								<td><%=objRS("HLAB1")%> </td>
								<td> <%=objRS("HLAB2")%></td>
								<td> <% =objRS("HLADR1")%></td>
								<td><%=objRS("HLADR2")%></td>
								<td><%=objRS("HLABW4")%></td>
								<td> <%=objRS("HLABW6")%></td>
							</tr>
							<tr>
								<td width="5%"></td>
								<td width="10%">DQB1</td>
								<td width="10%">DQB1</td>
								<td width="10%">CW</td>
								<td width="10%">CW</td>
								<td width="10%">DR53/4/5</td>
								<td width="10%">DR53/4/5</td>
								<td width="5%"></td>
								<td width="5%"></td>
							</tr>
							<tr>
								<td></td>
								<td><%=objRS("HLADQ1")%></td>
								<td> <%=objRS("HLADQ2")%> </td>
								<td> <%=objRS("HLACW1")%> </td>
								<td> <%=objRS("HLACW2")%> </td>
								
								<td><%=objRS("HLADR345_1")%></td>
								<td> <%=objRS("HLADR345_2")%></td>
								<td></td>
								<td></td>
							</tr>
														
							
							
							</table>
						
						
						</td>
						<td><b><font size=-1>Ht:</b> <%=objRS("cmHeight")%>cm.
						<br><b>Wt:</b> <%=objRS("kgWeight")%>kg.
						<br><b>BMI:</b> <% if objRS("BMI")>0 then response.Write Round(objRS("BMI"),2)%>
						</td>
						
						
					</tr>
					
					</table>
					<%					
				   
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
					
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
							<td><font size=-1><b>Insurance: </b> <%=objRS("HealthInsName")%>
							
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
							<td width="15%"><font size=-1><b>Social History:<br /><br /><br /><br /></b></td>
							<td width="85%"><%=objRS("PsySocial")%></td>
																    
						</tr>
					<tr><td colspan="2"><hr /></td></tr>							
						<tr>
							
							<td ><font size=-1><b>Family History: <br /><br /><br /><br /></td>
							<td ><%=objRS("FamMedHx")%></td>
							
						</tr>
			
					<tr><td colspan="2"><hr /></td></tr>							
					
						<tr>
							<td width="15%"><font size=-1><b>Medical History:</b></td>
							<td width="85%"><%=objRS("PatientMedHx")%></td>
							
						</tr>
						<tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Surgical History:</b></td>
							<td align=left ><%=objRS("Surgeries")%></td>
						</tr>
                        <tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Medication:</b></td>
							<td align=left ><%=objRS("Medications")%></td>
						</tr>
						<tr>
						    <td colspan="2"><hr /></td>
						</tr>
						<tr>
							<td ><font size=-1><b>Allergy:</b></td>
							<td align=left ><%=objRS("Allergies")%></td>
						</tr>
						
										
					</table></p>
					<hr>
					   
					<p><font size=-1><b>Labs</b></font><br>
					<table border=1 cellpadding=2 width="100%" cellspacing=0 style='font:8pt Arial'>
                	<%=getLabs("Chemistry")%>
                	<%=getLabs("Hematology")%>
                	<%=getLabs("Liver Function")%>
                	<%=getLabs("Coagulation")%>
                	 <tr><td align=center bgcolor=#dbdbdb>Factor V Leiden Mutation</td>
					    <td align="center"><%=objRS("FactorV")%></td>
						
							<td align="center"><%=objRS("FactorVDate")%></td>
					    </tr>
				       
				          <tr><td align=center bgcolor=#dbdbdb>Prothrombin Mutation</td>
					    <td align="center"><%=objRS("Prothrombin")%></td>
						
							<td align="center"><%=objRS("ProthrombinDate")%></td>
					    </tr>
                	<%=getLabs("Other Labs")%>
                	 <tr><td align=center bgcolor=#dbdbdb>Alpha 1 Antitrypsin Phenotype</td>
					    <td align="center"><%=objRS("Alpha1Antitrypsin")%></td>
						
							<td align="center"><%=objRS("Alpha1AntitrypsinDate")%></td>
					    </tr>
					  
                	<%=getLabs("Virology")%>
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
                        	
                	<tr><td ><font size=-1><b>Bloodworks NAT Testing</td><td align="center">Result</td><td align="center">Date</b></font></td></tr>
                	<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from IDClinical where PatientID =" & Request.QueryString ("ID") &"   ",conn_max, 1, 3
                       %>
                        <tr valign=top><td align=center bgcolor=#dbdbdb>HCV NAT</td>
							<td align="center"><%=objRS1("HCVNAT")%></td>
							<td align="center"><%=objRS1("HCVNATDate")%></td>
					    </tr>	
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HCV NAT</td>
							<td align="center"> <%=objRS("RepeatHCVNAT")%></td>
							<td align="center"><%=objRS("RepeatHCVNATDate")%></td>
					    </tr>	
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HCV AB</td>
					            <td align="center">  <%=objRS1("HCAb")%></td>
								<td align="center"><%=objRS1("HCAbDate")%></td>
					    </tr>	
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HCV AB</td>
					            <td align="center">  <%=objRS("RepeatHCAb")%></td>
								<td align="center"><%=objRS("RepeatHCAbDate")%></td>
					    </tr>		
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HCV RNA</td>
					            <td align="center"> <%=objRS1("HCVRNA")%></td>
								<td align="center"><%=objRS1("HCVRNADate")%></td>
					    </tr>		
					  <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HCV RNA</td>
					            <td align="center"><%=objRS("RepeatHCVRNA")%></td>
								<td align="center"><%=objRS("RepeatHCVRNADate")%></td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HBV NAT</td>
							<td align="center"> <%=objRS1("HBVNAT")%></td>
							<td align="center"><%=objRS1("HBVNATDate")%></td>
					    </tr>
					    <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HBV NAT</td>
							<td align="center"> <%=objRS("RepeatHBVNAT")%></td>
							<td align="center"><%=objRS("RepeatHBVNATDate")%></td>
					    </tr>
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HBV sAG</td>		
						         <td align="center"> <% =objRS1("HBsAg")%></td>
						    <td align="center"><%=objRS1("HBsAgDate")%></td>
					    </tr>
					   <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HBV sAG</td>		
						         <td align="center"> <%=objRS("RepeatHBsAg")%></td>
						    <td align="center"><%=objRS("RepeatHBsAgDate")%></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HBV cAB</td>	
						         <td align="center"> <% =objRS1("HBcAb")%></td>
						         <td align="center"><%=objRS1("HBcAbDate")%></td>
					    </tr>
						<tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HBV cAB</td>	
						         <td align="center"> <%=objRS("RepeatHBcAb")%></td>
						         <td align="center"><%=objRS("RepeatHBcAbDate")%></td>
					    </tr>				    
					    <tr valign=top><td align=center bgcolor=#dbdbdb>HIV NAT</td>
							<td align="center"> <%=objRS1("HIVNAT")%></td>
							<td align="center"><%=objRS1("HIVNATDate")%></td>
					    </tr>
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>HIV NAT</td>
							<td align="center"> <%=objRS("RepeatHIVNAT")%></td>
							<td align="center"><%=objRS("RepeatHIVNATDate")%></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>HIV AB</td>
					              <td align="center"><%=objRS1("HIVScreening")%></td>
						            <td align="center"><%=objRS1("HIVScreeningDate")%></td>
					    </tr>
					    <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 28 days out from planned surgery</i><br>HIV AB</td>
					              <td align="center"><%=objRS("RepeatHIVScreening")%></td>
						            <td align="center"><%=objRS("RepeatHIVScreeningDate")%></td>
					    </tr>
										    
					    <tr valign=top><td align=center bgcolor=#dbdbdb>WNV NAT</td>
					    <td align="center"><%=objRS1("WestNileNAT")%></td>
						
							<td align="center"><%=objRS1("WestNileNATDate")%></td>
					    </tr>
					      <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 14 days out from planned surgery</i><br>WNV NAT</td>
					         <td align="center"><%=objRS("RepeatWestNileNAT")%></td>
						     <td align="center"><%=objRS("RepeatWestNileNATDate")%></td>
					    </tr>
					     <tr valign=top><td align=center bgcolor=#dbdbdb>COVID ND PCR</td>
					    <td align="center"><% =objRS1("COVIDPCR")%></td>
						
							<td align="center"><%=objRS1("COVIDPCRDate")%></td>
					    </tr>
					     <tr><td align=center bgcolor=#dbdbdb><i>Repeat, if prior testing > 72 hours from planned surgery</i><br>COVID ND PCR</td>
					    <td align="center"> <%=objRS("RepeatCOVIDPCR")%></td>
						
							<td align="center"><%=objRS("RepeatCOVIDPCRDate")%></td>
					    </tr>
					    
                        <%
                         objRS1.Close
				        Set objRS1 = Nothing
				         %> 
				        					   
				         
                	
					</table><p/>
					
					<br /><font size=-1><b>Studies</b></font><br>
					<table border=1 CELLPADDING=2 width="100%" CELLSPACING=0 style='font:8pt Arial'>
						<tr>
						<td bgcolor=#dbdbdb><b>Study</td>
						<td bgcolor=#dbdbdb><b>Test Date</td>
						<td bgcolor=#dbdbdb><b>Findings</td>
						<td bgcolor=#dbdbdb><b>LDLT Team Comments</td>
						</tr>
						<%						
					    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='CXR' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CXR</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='EKG' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>EKG</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where (Study ='CT' or Study ='CTA' or Study ='CTAbdomen') and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CT</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='MRI' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>MRI</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='ECHO' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>ECHO</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Cardiac Stress' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Cardiac Stress</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='PFT' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>PFT</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Biopsy' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Biopsy</td>
						<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Pap Smear' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Pap Smear</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Mammogram' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Mammogram</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='PSA' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>PSA</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='Colonoscopy' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>Colonoscopy</td>
							<td></td>
							<td></td>
                            <td></td>
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where Study ='CTChest' and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        If not objRS4.EOF then
						    Do While not objRS4.EOF %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						 else%>
							<tr valign=top><td>CTChest</td>
							<td></td>
							<td></td>
                            <td></td>	
							</tr>
						<%End if 
						
						objRS4.Close
						Set objRS4 = Nothing
						
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from AdditionalStudies where (Study <>'CTChest' and Study <>'Colonoscopy' and Study <>'PSA' and Study <>'Mammogram' and Study <>'Pap Smear' and Study <> 'Biopsy' and Study <>'Cardiac Stress' and Study <>'PFT' and Study <>'CTAbdomen' and Study <>'ECHO' and Study <>'MRI' and Study <>'CT' and Study <>'CTA' and Study <>'EKG' and Study <>'CXR') and  ReferralID =" & Request.QueryString ("Referral") &"   ",conn_max, 1, 3
				        
						    Do While not objRS4.EOF %>
						    <%if objRS4("Study")="Other" or objRS4("Study")="Other specify" then %>
							<tr valign=top><td>	<%=objRS4("Other")%></td>
							<%else %>
							<tr valign=top><td>	<%= objRS4("Study")&" "&objRS4("Other")%></td>
							<%end if%>
							<td><%=objRS4("StudyDate")%></td>
							<td ><%=objRS4("Findings")%></td>
                            <td ><%=objRS4("MDReviews")%></td>
                            </tr>
							<%objRS4.MoveNext
						    Loop
						
						
						objRS4.Close
						Set objRS4 = Nothing%>
							
					</table>
										
				
					
					
					 <p/><font size=-1><b>Consents/Scheduling</b></font>   
				    <br>  <input type=checkbox name="txtPHSIncrRiskDonor" value=1 onclick="return false;"  <%if objRS("PHSIncrRiskDonor") then Response.Write "CHECKED"%>>PHS increased risk form signed by donor
				    <br>  <input type=checkbox name="txtConsentSignedNA" value=1 onclick="return false;" <%if objRS("ConsentSignedNA") then Response.Write "CHECKED"%>>Patient acknowledgement form signed by donor
				    <br>  <input type=checkbox name="txtSCSignedNA" value=1 onclick="return false;" <%if objRS("SCSignedNA") then Response.Write "CHECKED"%>>Donor Selection Criteria signed
				    <br>  <input type=checkbox name="txtSurgeonVisitNA" value=1 onclick="return false;" <%if objRS("SurgeonVisitNA") then Response.Write "CHECKED"%>>Surgery pre-op visit with box for the date: <%=objRS("SurgeonAppointDate")%>
					
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from CommitteeConf where ReferralID =" & Request.QueryString ("Referral") &" order by Committee ",conn_max, 1, 3
                      %>
                        <p/><font size=-1><b>Selection Committee Presentation</b></font><br>
					    <table border=1 cellpadding=2 width="60%" cellspacing=0 style='font:8pt Arial'>
                        <tr><td width="18%" bgcolor=#dbdbdb><font size=-1><b>Date<font color="Red">*</font></b></td>
							<td align=left width="82%" bgcolor=#dbdbdb><font size=-1><b>Discussion/Outcome</b></td>
                        </tr>
                        <%Do While not objRS1.EOF%>
                        
                        <tr valign=top><td><%=objRS1("Committee")%></td>
						<td ><%=objRS1("CommComments")%></td>
						</tr>
                        
                          <%objRS1.MoveNext
			                Loop%>
			          
			            </table><p/>
                            
                         <%
                            
				        objRS1.Close
				        Set objRS1 = Nothing
				       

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