
									
			<%If objRS("Type")="Self" or objRS("Type")="Donation" or objRS("Type")="Free Care" Then%>
					<br>
					<%=objRS("Type")%> INFORMATION
					<br><b>Current on date: </b><%=objRS("CurrentEligibleOn")%>
					
					
			<%ElseIf objRS("Type")="Pending" Then%>
					<br>
					PENDING SECONDARY PAYOR INFORMATION
						<br><%if Len(objRS("ForeignGvt"))>0 then response.write "<b>Foreign government: </b>"&objRS("ForeignGvt")%>
						
					<br><b>Current on date: </b><%=objRS("CurrentEligibleOn")%>
					<br><b>Date Applied: </b><%=objRS("AppliedDate")%>	
					<br><b>Applied For</b><%=objRS("AppliedFor")%>	
					<br><b>Caseworker Name</b><%=objRS("CaseWorker")%>
			<%Elseif objRS("Type")="Public Insurance - Medicaid" Then%>
					<br>
					SECONDARY MEDICAID INFORMATION
						<br><%if Len(objRS("ForeignGvt"))>0 then response.write "Foreign government: "&objRS("ForeignGvt")%>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td  ><b>Payor Name: </b><%=objRS("GroupName")%></td>	
							<td ></td>	
							<td   colspan="3"><b>Benefits Customer Svc(Phone#): </b><%=objRS("BenPhone")%></td>
						</tr>
						
						<tr>
							<td  ><b>Payor Address: </b><%=objRS("Address")%></td>	
							<td ></td>	
							<td  ><b>Is Payor Contracted? </b><%=objRS("Contracted")%></td>
							<td ></td>	
							<td  ><b>In Transplant Network? </b><%=objRS("TxNetwork")%></td>
						</tr>
						
						<tr>
							<td  ><b>Network Name: </b><%=objRS("NetworkName")%></td>	
							<td ></td>	
							<td  ><b>IP Notification Phone#: </b><%=objRS("CaseMgtCoPhone")%></td>
							<td ></td>	
							<td  ><b>IP Fax#: </b><%=objRS("CaseMgtCoFax")%></td>
						</tr>
						
						<tr>
							<td colspan="5" ><b>Plan Name: </b><%=objRS("PlanName")%>  <b>Cobra Plan? </b><%=objRS("Cobra")%><%if objRS("Cobra")="Yes" Then Response.Write "<b>Cobra Expiration Date: </b>"&objRS("CobraExpDate")%></td>
																			
						</tr>

						<tr>
							<td  width="51%"><b>Case Management Co.: </b><%=objRS("Representative")%>  <b>Case Manager Name: </b><%=objRS("CaseManager")%></td>	
							<td width="2%"></td>	
							<td   width="25%"><b>Pre-auth. Contact Phone#: </b><%=objRS("AuthPhone")%></td>
							<td width="2%"></td>	
							<td  width="20%"><b>Fax#: </b><%=objRS("Fax")%></td>	
							
						</tr>
						
					</table>
					SUBSCRIBER INFORMATION
						<br><b>Is the patient the subscriber? </b><%=objRS("SubPatient")%>
						<%If objRS("SubPatient")="No" Then%>
						
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="51%" ><b>Subscriber Name: </b><%=objRS("SubName")%></td>
							<td width="2%"></td>	
							<td width="47%" ><b>Subscriber SSN: </b><%=objRS("SubSSN")%></td>
							
						</tr>
						
						<tr>
							<td  ><b>Subscriber Relationship to Patient: </b><%=objRS("Relationship")%></td>	
							<td ></td>	
							<td    ><b>Subscriber Employer: </b><%=objRS("SubEmployer")%></td>
							
						</tr>
						
						</table>
						<%end If%>


						<hr>

						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>MEDICAL PLAN INFORMATION</p></td>	
						</tr>
						<tr><td  width="21%"><b>Group ID#: </b><%=objRS("GroupID")%></td>	
							<td width="2%"></td>	
							<td  width="30%"><b>Policy ID#: </b><%=objRS("PolicyID")%></td>	
							<td width="2%"></td>	
							<td   width="30%"><b>Eligibility Date: </b><%=objRS("EligibleDate")%></td>
							<td width="1%"></td>	
							<td   width="32%"><b>Current on Date: </b><%=objRS("CurrentEligibleOn")%></td>
						</tr>
						
						
						<tr>
							<td colspan="2" ><b>Medicaid PIC#: </b><%=objRS("MedicaidNum")%> </td>	
							<td colspan="5" ><b>Case#: </b><%=objRS("CaseNum")%></td>	
							
						</tr>
					
						
						</table>
						
						<hr>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>PHARMACY BENEFITS</p></td>	
						</tr>	
						<tr>
							<td width="52%"><b>Pharmacy Vendor: </b><%=objRS("PharmManager")%></td>	
							<td width="2%"></td>	
							<td width="11%"><b>Phone#: </b><%=objRS("PharmPhone")%></td>
							<td width="11%"><b>BIN#: </b><%=objRS("PharmBIN")%></td>
							<td width="2%"></td>
							<td width="11%" ><b>PCN#: </b><%=objRS("PharmPCN")%></td>
							<td width="11%" ><b>Group#: </b><%=objRS("PharmGroup")%></td>
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Immunosuppression coverage: </b><%=objRS("PharmImmuno")%><%if len(objRS("PharmImmunoDetail"))>0 then response.write ", "&objRS("PharmImmunoDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Other oral medications coverage: </b><%=objRS("PharmOralMeds")%><% if Len(objRS("PharmOralMedsDetail"))>0 then response.write ", "&objRS("PharmOralMedsDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Home infusion coverage: </b><%=objRS("PharmHomeInf")%><% if Len(objRS("HomeInfusion"))>0 then response.write ", "&objRS("HomeInfusion")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  ><b>Medicare Prescription Gap: </b><%=objRS("MedicareRxGap")%></td>
							<td colspan="6"></td>	
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Pharmacy co-pays/deductibles: </b><%=objRS("PharmDeductible")%></td>	
						</tr>
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Other pharmacy coverage information: </b><%=objRS("Drugs")%></td>	
						</tr>
						
						</table>
						
					<hr>
					IF MEDICAID MANAGED CARE
					</table>
						<hr>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><b>Organ transplant benefit?</b></td>	
							<td colspan="4"><input type=radio name=txtTxCov value=Yes <%If objRS("TxCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtTxCov value=No <%If objRS("TxCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>
						<tr>
							
							<td  ><b>Authorizes transplant services at UWMC?</b></td>	
							<td colspan="4"><input type=radio name=txtUWCov value=Yes <%If objRS("UWCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtUWCov value=No <%If objRS("UWCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>

						<tr>
							<td ><b>Covers Living Donor?</b></td>	
							<td colspan="4">evaluation:<input type=radio name=txtLRDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLRDwu value=No > No
							, donor surgery:<input type=radio name=txtLRDproc value=Yes <% If objRS("LRDproc")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDproc value=No <% If objRS("LRDproc")="No" Then Response.Write "CHECKED"%>> No
							<br>post-surgery:<input type=radio name=txtLRDpost value=Yes <% If objRS("LRDpost")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDpost value=No <% If objRS("LRDpost")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDpostDetail")%>
							, post-complication:<input type=radio name=txtLRDcompl value=Yes <% If objRS("LRDcompl")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDcompl value=No <% If objRS("LRDcompl")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDcomplDetail")%>
							</td>	
						</tr>
						<tr></tr>

						<tr>	
						
							<td ><b>Covers Living Unrelated Donor?</b></td>
							<td colspan="4" >evaluation:<input type=radio name=txtLURDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLURDwu value=No > No
							, donor surgery:<input type=radio name=txtLURDproc value=Yes <% If objRS("LURDproc")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLURDproc value=No <% If objRS("LURDproc")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						
						
						<tr>
							<td width="35%"><b>Transplant Waiting period?</b></td>	
							<td width="19%"><input type=radio name=txtWaitPeriodYN value=Yes <%If objRS("WaitPeriodYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtWaitPeriodYN  value=No <%If objRS("WaitPeriodYN")="No" Then Response.Write "CHECKED"%>>  No
							<br>Date met: <%=objRS("WaitPeriod")%></td>	
							<td width="2%"></td>
							<td width="25%"></td>
							<td width="19%"></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>
						<tr> 	<td ><b>Annual maximum benefit: </b></td>
							<td colspan="3">
							<input type=radio name=txtMaxAnnualYN value=Yes <%If objRS("MaxAnnualYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxAnnualYN  value=No <%If objRS("MaxAnnualYN")="No" Then Response.Write "CHECKED"%>>  No
							<input type=radio name=txtMaxAnnualYN  value=N/A <%If objRS("MaxAnnualYN")="N/A" Then Response.Write "CHECKED"%>>  N/A
							</td>
							
							<td></td>
						</tr>	
						<tr><td colspan="5"><br></td></tr>

						<tr> 	<td ><b>Lifetime maximum benefit: </b></td>
							<td >
							<input type=radio name=txtMaxLifeYN value=Yes <%If objRS("MaxLifeYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxLifeYN  value=No <%If objRS("MaxLifeYN")="No" Then Response.Write "CHECKED"%>>  No
							Amount:	<%=objRS("MaxLife")%></td>
							<td></td>
							<td  ><b>How much has been used to date: </b></td>
							<td><%=objRS("MaxLifeUsed")%></td>
						</tr>	
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							
							<td><b>Transplant maximum benefit: </b></td>
							<td><%=objRS("TxMax")%></td>
							<td></td>
							<td><b>How much has been used to date: </b></td>
							<td><%=objRS("TxMaxUsed")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>							
							
							
							<td ><b>Organ acquisition maximum: </b></td>
							<td colspan="4"><%=objRS("MaxProcurement")%></td>
							
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Catastrophic cap: </b></td>
							<td><%=objRS("CataCap")%></td>
							<td ></td>
							<td></td>
							<td ></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td ><b>Annual Deductibles/Copays: </b></td>
							<td colspan="4"><%=objRS("Deductible")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td  ><b>Maximum out-of-pocket before the insurance pays 100% for all covered services: </b></td>	
							<td colspan="4"><%=objRS("MaxOutPocket")%></td>	
						</tr>
						<tr><td colspan="5"><br></td></tr>
					
						<tr>
							<td ><b>Physician Rate: </b></td>	
							<td ><%=objRS("PhysRate")%></td>
							<td ></td>
							<td  ><b>Facility Rate: </b></td>
							<td ><%=objRS("FacRate")%></td>
							
						</tr>
						

						<tr><td colspan="5"><br></td></tr>
								
						<tr>
							<td><b>Travel services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("TravelBenefits")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Nutrition services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NutritionBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Psychiatric services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("PsychBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						

						<tr>
							<td ><b>Skilled nursing facility placement covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NursingHome")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Home health services covered under the policy: </b></td>
							<td colspan="4"><%=objRS("HomeHealth")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						
						<tr>
							<td ><b>Inpatient physical rehabilitation covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("Rehab")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							<td><b>Outpatient physical rehabilitation covered under the policy: </b></td>
							<td colspan="4"><%=objRS("OPRehab")%></td>
							
						</tr>
						
						
					</table>
					AUTHORIZATION INFORMATION
						<br><b>Is Referral Auth. Needed? </b><%=objRS("ReferralNeeded")%>
						<%=objRS("AuthNum")&" "&objRS("AuthInfo")%>
					<br><br>PRE VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>	<td  width="15%"><b>Type of Visit</td>
								<td  width="15%"><b>Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS2.EOF%>
							<tr>	<td><%=objRS2("VisitType")%></td>
								<td><%=objRS2("Auth")%></td>
								<td><%=objRS2("StartDate")%></td>
								<td><%=objRS2("EndDate")%></td>
								<td><%=objRS2("Comment")%></td>
							</tr>			
							<%objRS2.MoveNext	
							Loop%>	
						</table>
						<br>TRANSPLANT
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Organ</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS3.EOF%>
							<tr><td><%=objRS3("TypeIns")%></td>
								<td><%=objRS3("PreAuthNum")%></td>
								<td><%=objRS3("StartDate")%></td>
								<td><%=objRS3("EndDate")%></td>
								<td><%=objRS3("Comment")%></td>
							</tr>			
							<%objRS3.MoveNext	
							Loop%>	
						</table>
						<br>POST VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Procedure Name</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS4.EOF%>
							<tr><td><%=objRS4("ProcIns")%></td>
								<td><%=objRS4("PreAuthNum")%></td>
								<td><%=objRS4("StartDate")%></td>
								<td><%=objRS4("EndDate")%></td>
								<td><%=objRS4("Comment")%></td>
							</tr>			
							<%objRS4.MoveNext	
							Loop%>	
						</table>
				
						
			<%Elseif objRS("Type")="Public Insurance - Medicare" or objRS("Type")="Public Insurance - Medicare PFFS" Then%>

					<br>
					SECONDARY MEDICARE INFORMATION
						<br><%if Len(objRS("ForeignGvt"))>0 then response.write "Foreign government: "&objRS("ForeignGvt")%>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td  ><b>Payor Name: </b><%=objRS("GroupName")%></td>	
							<td ></td>	
							<td   colspan="3"><b>Benefits Customer Svc(Phone#): </b><%=objRS("BenPhone")%></td>
						</tr>
						
						<tr>
							<td  ><b>Payor Address: </b><%=objRS("Address")%></td>	
							<td ></td>	
							<td  ><b>Is Payor Contracted? </b><%=objRS("Contracted")%></td>
							<td ></td>	
							<td  ><b>In Transplant Network? </b><%=objRS("TxNetwork")%></td>
						</tr>
						
						<tr>
							<td  ><b>Network Name: </b><%=objRS("NetworkName")%></td>	
							<td ></td>	
							<td  ><b>IP Notification Phone#: </b><%=objRS("CaseMgtCoPhone")%></td>
							<td ></td>	
							<td  ><b>IP Fax#: </b><%=objRS("CaseMgtCoFax")%></td>
						</tr>
						
						<tr>
							<td colspan="5" ><b>Plan Name: </b><%=objRS("PlanName")%>  <b>Cobra Plan? </b><%=objRS("Cobra")%><%if objRS("Cobra")="Yes" Then Response.Write "<b>Cobra Expiration Date: </b>"&objRS("CobraExpDate")%></td>
																			
						</tr>

						<tr>
							<td  width="51%"><b>Case Management Co.: </b><%=objRS("Representative")%>  <b>Case Manager Name: </b><%=objRS("CaseManager")%></td>	
							<td width="2%"></td>	
							<td   width="25%"><b>Pre-auth. Contact Phone#: </b><%=objRS("AuthPhone")%></td>
							<td width="2%"></td>	
							<td  width="20%"><b>Fax#: </b><%=objRS("Fax")%></td>	
							
						</tr>
						
					</table>
					SUBSCRIBER INFORMATION
						<br><b>Is the patient the subscriber? </b><%=objRS("SubPatient")%>
						<%If objRS("SubPatient")="No" Then%>
						
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="51%" ><b>Subscriber Name: </b><%=objRS("SubName")%></td>
							<td width="2%"></td>	
							<td width="47%" ><b>Subscriber SSN: </b><%=objRS("SubSSN")%></td>
							
						</tr>
						
						<tr>
							<td  ><b>Subscriber Relationship to Patient: </b><%=objRS("Relationship")%></td>	
							<td ></td>	
							<td    ><b>Subscriber Employer: </b><%=objRS("SubEmployer")%></td>
							
						</tr>
						
						</table>
						<%end If%>


						<hr>

						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>MEDICAL PLAN INFORMATION</p></td>	
						</tr>
						<tr><td  width="21%"><b>Group ID#: </b><%=objRS("GroupID")%></td>	
							<td width="2%"></td>	
							<td  width="30%"><b>Policy ID#: </b><%=objRS("PolicyID")%></td>	
							<td width="2%"></td>	
							<td   width="30%"><b>Eligibility Date: </b><%=objRS("EligibleDate")%></td>
							<td width="1%"></td>	
							<td   width="32%"><b>Current on Date: </b><%=objRS("CurrentEligibleOn")%></td>
						</tr>
						
						
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
							<td ><b>Medicare#: </b><%=objRS("MedicareNum")%></td>	
							<td ></td>	
							<td ><b>HIC#: </b><%=objRS("HICNum")%></td>	
							<td ></td>
							<td ><b>PartA Effective Date: </b><%=objRS("PartA")%></td>
							<td></td>
							<td ><b>PartB Effective Date: </b><%=objRS("PartB")%></td>
							<td ></td>
							<td ><b>PartD Effective Date: </b><%=objRS("PartD")%></td>
						</tr>
						<tr>
							<td colspan="9"  >LTRSV Days: <%=objRS("LTRSVDays")%>
								As Of: <%=objRS("LTRSVDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="9" >Current Full Hospital Days Left: <%=objRS("IPLeftDays")%>
								As Of: <%=objRS("IPLeftDate")%></td>
						</tr>
						<tr>
							<td  colspan="9"><b>Medicare Entitlement Reason: </b>
							<input type=checkbox name="txtMedicareReasonOver65" value=1 <%if objRS("MedicareReasonOver65") then Response.Write "CHECKED"%>>Age >65 yrs
								<input type=checkbox name="txtMedicareReasonESRD" value=1 <%if objRS("MedicareReasonESRD") then Response.Write "CHECKED"%>>End Stage Renal Disease
								<input type=checkbox name="txtMedicareReasonDisable" value=1 <%if objRS("MedicareReasonDisable") then Response.Write "CHECKED"%>>Disability
							<%If len(objRS("MedicareChange"))>0 then response.write "<br>"&objRS("MedicareChange")%>
							</td>
						
						</tr>
												
						</table>
					
						
					<hr>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>PHARMACY BENEFITS</p></td>	
						</tr>	
						<tr>
							<td width="52%"><b>Pharmacy Vendor: </b><%=objRS("PharmManager")%></td>	
							<td width="2%"></td>	
							<td width="11%"><b>Phone#: </b><%=objRS("PharmPhone")%></td>
							<td width="11%"><b>BIN#: </b><%=objRS("PharmBIN")%></td>
							<td width="2%"></td>
							<td width="11%" ><b>PCN#: </b><%=objRS("PharmPCN")%></td>
							<td width="11%" ><b>Group#: </b><%=objRS("PharmGroup")%></td>
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Immunosuppression coverage: </b><%=objRS("PharmImmuno")%><%if len(objRS("PharmImmunoDetail"))>0 then response.write ", "&objRS("PharmImmunoDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Other oral medications coverage: </b><%=objRS("PharmOralMeds")%><% if Len(objRS("PharmOralMedsDetail"))>0 then response.write ", "&objRS("PharmOralMedsDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Home infusion coverage: </b><%=objRS("PharmHomeInf")%><% if Len(objRS("HomeInfusion"))>0 then response.write ", "&objRS("HomeInfusion")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  ><b>Medicare Prescription Gap: </b><%=objRS("MedicareRxGap")%></td>
							<td colspan="6"></td>	
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Pharmacy co-pays/deductibles: </b><%=objRS("PharmDeductible")%></td>	
						</tr>
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Other pharmacy coverage information: </b><%=objRS("Drugs")%></td>	
						</tr>
						
						</table>
						
					<hr>
					IF MEDICARE MANAGED CARE
					</table>
						<hr>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><b>Organ transplant benefit?</b></td>	
							<td colspan="4"><input type=radio name=txtTxCov value=Yes <%If objRS("TxCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtTxCov value=No <%If objRS("TxCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>
						<tr>
							
							<td  ><b>Authorizes transplant services at UWMC?</b></td>	
							<td colspan="4"><input type=radio name=txtUWCov value=Yes <%If objRS("UWCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtUWCov value=No <%If objRS("UWCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>

						<tr>
							<td ><b>Covers Living Donor?</b></td>	
							<td colspan="4">evaluation:<input type=radio name=txtLRDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLRDwu value=No > No
							, donor surgery:<input type=radio name=txtLRDproc value=Yes <% If objRS("LRDproc")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDproc value=No <% If objRS("LRDproc")="No" Then Response.Write "CHECKED"%>> No
							<br>post-surgery:<input type=radio name=txtLRDpost value=Yes <% If objRS("LRDpost")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDpost value=No <% If objRS("LRDpost")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDpostDetail")%>
							, post-complication:<input type=radio name=txtLRDcompl value=Yes <% If objRS("LRDcompl")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDcompl value=No <% If objRS("LRDcompl")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDcomplDetail")%>
							</td>	
						</tr>
						<tr></tr>

						<tr>	
						
							<td ><b>Covers Living Unrelated Donor?</b></td>
							<td colspan="4" >evaluation:<input type=radio name=txtLURDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLURDwu value=No > No
							, donor surgery:<input type=radio name=txtLURDproc value=Yes <% If objRS("LURDproc")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLURDproc value=No <% If objRS("LURDproc")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						
						
						<tr>
							<td width="35%"><b>Transplant Waiting period?</b></td>	
							<td width="19%"><input type=radio name=txtWaitPeriodYN value=Yes <%If objRS("WaitPeriodYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtWaitPeriodYN  value=No <%If objRS("WaitPeriodYN")="No" Then Response.Write "CHECKED"%>>  No
							<br>Date met: <%=objRS("WaitPeriod")%></td>	
							<td width="2%"></td>
							<td width="25%"></td>
							<td width="19%"></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>
						<tr> 	<td ><b>Annual maximum benefit: </b></td>
							<td colspan="3">
							<input type=radio name=txtMaxAnnualYN value=Yes <%If objRS("MaxAnnualYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxAnnualYN  value=No <%If objRS("MaxAnnualYN")="No" Then Response.Write "CHECKED"%>>  No
							<input type=radio name=txtMaxAnnualYN  value=N/A <%If objRS("MaxAnnualYN")="N/A" Then Response.Write "CHECKED"%>>  N/A
							</td>
							
							<td></td>
						</tr>	
						<tr><td colspan="5"><br></td></tr>

						<tr> 	<td ><b>Lifetime maximum benefit: </b></td>
							<td >
							<input type=radio name=txtMaxLifeYN value=Yes <%If objRS("MaxLifeYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxLifeYN  value=No <%If objRS("MaxLifeYN")="No" Then Response.Write "CHECKED"%>>  No
							Amount:	<%=objRS("MaxLife")%></td>
							<td></td>
							<td  ><b>How much has been used to date: </b></td>
							<td><%=objRS("MaxLifeUsed")%></td>
						</tr>	
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							
							<td><b>Transplant maximum benefit: </b></td>
							<td><%=objRS("TxMax")%></td>
							<td></td>
							<td><b>How much has been used to date: </b></td>
							<td><%=objRS("TxMaxUsed")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>							
							
							
							<td ><b>Organ acquisition maximum: </b></td>
							<td colspan="4"><%=objRS("MaxProcurement")%></td>
							
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Catastrophic cap: </b></td>
							<td><%=objRS("CataCap")%></td>
							<td ></td>
							<td ></td>
							<td ></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td ><b>Annual Deductibles/Copays: </b></td>
							<td colspan="4"><%=objRS("Deductible")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td  ><b>Maximum out-of-pocket before the insurance pays 100% for all covered services: </b></td>	
							<td colspan="4"><%=objRS("MaxOutPocket")%></td>	
						</tr>
						<tr><td colspan="5"><br></td></tr>
					
						<tr>
							<td ><b>Physician Rate: </b></td>	
							<td ><%=objRS("PhysRate")%></td>
							<td ></td>
							<td  ><b>Facility Rate: </b></td>
							<td ><%=objRS("FacRate")%></td>
							
						</tr>
						

						<tr><td colspan="5"><br></td></tr>
								
						<tr>
							<td><b>Travel services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("TravelBenefits")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Nutrition services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NutritionBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Psychiatric services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("PsychBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						

						<tr>
							<td ><b>Skilled nursing facility placement covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NursingHome")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Home health services covered under the policy: </b></td>
							<td colspan="4"><%=objRS("HomeHealth")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						
						<tr>
							<td ><b>Inpatient physical rehabilitation covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("Rehab")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							<td><b>Outpatient physical rehabilitation covered under the policy: </b></td>
							<td colspan="4"><%=objRS("OPRehab")%></td>
							
						</tr>
						
						
					</table>
					AUTHORIZATION INFORMATION
						<br><b>Is Referral Auth. Needed? </b><%=objRS("ReferralNeeded")%>
						<%=objRS("AuthNum")&" "&objRS("AuthInfo")%>
					<br><br>PRE VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>	<td  width="15%"><b>Type of Visit</td>
								<td  width="15%"><b>Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS2.EOF%>
							<tr>	<td><%=objRS2("VisitType")%></td>
								<td><%=objRS2("Auth")%></td>
								<td><%=objRS2("StartDate")%></td>
								<td><%=objRS2("EndDate")%></td>
								<td><%=objRS2("Comment")%></td>
							</tr>			
							<%objRS2.MoveNext	
							Loop%>	
						</table>
						<br>TRANSPLANT
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Organ</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS3.EOF%>
							<tr><td><%=objRS3("TypeIns")%></td>
								<td><%=objRS3("PreAuthNum")%></td>
								<td><%=objRS3("StartDate")%></td>
								<td><%=objRS3("EndDate")%></td>
								<td><%=objRS3("Comment")%></td>
							</tr>			
							<%objRS3.MoveNext	
							Loop%>	
						</table>
						<br>POST VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Procedure Name</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS4.EOF%>
							<tr><td><%=objRS4("ProcIns")%></td>
								<td><%=objRS4("PreAuthNum")%></td>
								<td><%=objRS4("StartDate")%></td>
								<td><%=objRS4("EndDate")%></td>
								<td><%=objRS4("Comment")%></td>
							</tr>			
							<%objRS4.MoveNext	
							Loop%>	
						</table>
				
			
							
			<%Else%><br>
					
					SECONDARY PAYOR INFORMATION
						<br><%if Len(objRS("ForeignGvt"))>0 then response.write "Foreign government: "&objRS("ForeignGvt")%>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td  ><b>Payor Name: </b><%=objRS("GroupName")%></td>	
							<td ></td>	
							<td   colspan="3"><b>Benefits Customer Svc(Phone#): </b><%=objRS("BenPhone")%></td>
						</tr>
						
						<tr>
							<td  ><b>Payor Address: </b><%=objRS("Address")%></td>	
							<td ></td>	
							<td  ><b>Is Payor Contracted? </b><%=objRS("Contracted")%></td>
							<td ></td>	
							<td  ><b>In Transplant Network? </b><%=objRS("TxNetwork")%></td>
						</tr>
						
						<tr>
							<td  ><b>Network Name: </b><%=objRS("NetworkName")%></td>	
							<td ></td>	
							<td  ><b>IP Notification Phone#: </b><%=objRS("CaseMgtCoPhone")%></td>
							<td ></td>	
							<td  ><b>IP Fax#: </b><%=objRS("CaseMgtCoFax")%></td>
						</tr>
						
						<tr>
							<td colspan="5" ><b>Plan Name: </b><%=objRS("PlanName")%>  <b>Cobra Plan? </b><%=objRS("Cobra")%><%if objRS("Cobra")="Yes" Then Response.Write "<b>Cobra Expiration Date: </b>"&objRS("CobraExpDate")%></td>
																			
						</tr>
						<tr>
							<td  width="51%"><b>Case Management Co.: </b><%=objRS("Representative")%>  <b>Case Manager Name: </b><%=objRS("CaseManager")%></td>	
							<td width="2%"></td>	
							<td   width="25%"><b>Pre-auth. Contact Phone#: </b><%=objRS("AuthPhone")%></td>
							<td width="2%"></td>	
							<td  width="20%"><b>Fax#: </b><%=objRS("Fax")%></td>	
							
						</tr>
						
					</table>
					SUBSCRIBER INFORMATION
						<br><b>Is the patient the subscriber? </b><%=objRS("SubPatient")%>
						<%If objRS("SubPatient")="No" Then%>
						
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="51%" ><b>Subscriber Name: </b><%=objRS("SubName")%></td>
							<td width="2%"></td>	
							<td width="47%" ><b>Subscriber SSN: </b><%=objRS("SubSSN")%></td>
							
						</tr>
						
						<tr>
							<td  ><b>Subscriber Relationship to Patient: </b><%=objRS("Relationship")%></td>	
							<td ></td>	
							<td    ><b>Subscriber Employer: </b><%=objRS("SubEmployer")%></td>
							
						</tr>
						
						</table>
						<%end If%>


						<hr>

						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>MEDICAL PLAN INFORMATION</p></td>	
						</tr>
						<tr><td  width="21%"><b>Group ID#: </b><%=objRS("GroupID")%></td>	
							<td width="2%"></td>	
							<td  width="30%"><b>Policy ID#: </b><%=objRS("PolicyID")%></td>	
							<td width="2%"></td>	
							<td   width="30%"><b>Eligibility Date: </b><%=objRS("EligibleDate")%></td>
							<td width="1%"></td>	
							<td   width="32%"><b>Current on Date: </b><%=objRS("CurrentEligibleOn")%></td>
						</tr>
						
						<tr>
							<td colspan="7" ><p>IF SECONDARY MEDICARE</p></td>	
						</tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
							<td ><b>Medicare#: </b><%=objRS("MedicareNum")%></td>	
							<td ></td>	
							<td ><b>HIC#: </b><%=objRS("HICNum")%></td>	
							<td ></td>
							<td ><b>PartA Effective Date: </b><%=objRS("PartA")%></td>
							<td></td>
							<td ><b>PartB Effective Date: </b><%=objRS("PartB")%></td>
							<td ></td>
							<td ><b>PartD Effective Date: </b><%=objRS("PartD")%></td>
						</tr>
						<tr>
							<td colspan="9"  >LTRSV Days: <%=objRS("LTRSVDays")%>
								As Of: <%=objRS("LTRSVDate")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="9" >Current Full Hospital Days Left: <%=objRS("IPLeftDays")%>
								As Of: <%=objRS("IPLeftDate")%></td>
						</tr>
						</table>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
							<td  colspan="7"><b>Medicare Entitlement Reason: </b>
							<input type=checkbox name="txtMedicareReasonOver65" value=1 <%if objRS("MedicareReasonOver65") then Response.Write "CHECKED"%>>Age >65 yrs
								<input type=checkbox name="txtMedicareReasonESRD" value=1 <%if objRS("MedicareReasonESRD") then Response.Write "CHECKED"%>>End Stage Renal Disease
								<input type=checkbox name="txtMedicareReasonDisable" value=1 <%if objRS("MedicareReasonDisable") then Response.Write "CHECKED"%>>Disability
							<%If len(objRS("MedicareChange"))>0 then response.write "<br>"&objRS("MedicareChange")%>
							</td>
						
						</tr>
						
						
						<tr>
							<td colspan="7" ><p>IF SECONDARY MEDICAID</p></td>	
						</tr>
						<tr>
							<td colspan="2" ><b>Medicaid DSHS#: </b><%=objRS("MedicaidNum")%> </td>	
							<td colspan="5" ><b>Aces#: </b><%=objRS("CaseNum")%></td>	
							
						</tr>
						<tr>
							<td colspan="7"  >State: <%=objRS("MedicaidState")%>	
								County: <%=objRS("MedicaidCounty")%>
								Effective Date:  <%=objRS("MedicaidEffDate")%></td>
						</tr>
					
						
						</table>
						<hr>
						<table border="0" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><b>Organ transplant benefit?</b></td>	
							<td colspan="4"><input type=radio name=txtTxCov value=Yes <%If objRS("TxCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtTxCov value=No <%If objRS("TxCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>
						<tr>
							
							<td  ><b>Authorizes transplant services at UWMC?</b></td>	
							<td colspan="4"><input type=radio name=txtUWCov value=Yes <%If objRS("UWCov")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtUWCov value=No <%If objRS("UWCov")="No" Then Response.Write "CHECKED"%>> No</td>		
						</tr>
						<tr></tr>

						<tr>
							<td ><b>Covers Living Donor?</b></td>	
							<td colspan="4">evaluation:<input type=radio name=txtLRDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLRDwu value=No > No
							, donor surgery:<input type=radio name=txtLRDproc value=Yes <% If objRS("LRDproc")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDproc value=No <% If objRS("LRDproc")="No" Then Response.Write "CHECKED"%>> No
							<br>post-surgery:<input type=radio name=txtLRDpost value=Yes <% If objRS("LRDpost")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDpost value=No <% If objRS("LRDpost")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDpostDetail")%>
							, post-complication:<input type=radio name=txtLRDcompl value=Yes <% If objRS("LRDcompl")="Yes" Then Response.Write "CHECKED"%>> Yes	
							<input type=radio name=txtLRDcompl value=No <% If objRS("LRDcompl")="No" Then Response.Write "CHECKED"%>> No <%=objRS("LRDcomplDetail")%>
							</td>	
						</tr>
						<tr></tr>

						<tr>	
						
							<td ><b>Covers Living Unrelated Donor?</b></td>
							<td colspan="4" >evaluation:<input type=radio name=txtLURDwu value=Yes CHECKED> Yes
							<input type=radio name=txtLURDwu value=No > No
							, donor surgery:<input type=radio name=txtLURDproc value=Yes <% If objRS("LURDproc")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtLURDproc value=No <% If objRS("LURDproc")="No" Then Response.Write "CHECKED"%>> No</td>
						</tr>
						
						
						<tr>
							<td width="35%"><b>Transplant Waiting period?</b></td>	
							<td width="19%"><input type=radio name=txtWaitPeriodYN value=Yes <%If objRS("WaitPeriodYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtWaitPeriodYN  value=No <%If objRS("WaitPeriodYN")="No" Then Response.Write "CHECKED"%>>  No
							<br>Date met: <%=objRS("WaitPeriod")%></td>	
							<td width="2%"></td>
							<td width="25%"></td>
							<td width="19%"></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr> 	<td ><b>Annual maximum benefit: </b></td>
							<td colspan="3">
							<input type=radio name=txtMaxAnnualYN value=Yes <%If objRS("MaxAnnualYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxAnnualYN  value=No <%If objRS("MaxAnnualYN")="No" Then Response.Write "CHECKED"%>>  No
							<input type=radio name=txtMaxAnnualYN  value=N/A <%If objRS("MaxAnnualYN")="N/A" Then Response.Write "CHECKED"%>>  N/A
							</td>
							
							<td></td>
						</tr>	
						<tr><td colspan="5"><br></td></tr>

						<tr> 	<td ><b>Lifetime maximum benefit: </b></td>
							<td >
							<input type=radio name=txtMaxLifeYN value=Yes <%If objRS("MaxLifeYN")="Yes" Then Response.Write "CHECKED"%>> Yes
							<input type=radio name=txtMaxLifeYN  value=No <%If objRS("MaxLifeYN")="No" Then Response.Write "CHECKED"%>>  No
							Amount:	<%=objRS("MaxLife")%></td>
							<td></td>
							<td  ><b>How much has been used to date: </b></td>
							<td><%=objRS("MaxLifeUsed")%></td>
						</tr>		
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							
							<td><b>Transplant maximum benefit: </b></td>
							<td><%=objRS("TxMax")%></td>
							<td></td>
							<td><b>What's been used to date: </b></td>
							<td><%=objRS("TxMaxUsed")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>							
							
							
							<td ><b>Organ acquisition maximum: </b></td>
							<td colspan="4"><%=objRS("MaxProcurement")%></td>
							
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Catastrophic cap: </b></td>
							<td><%=objRS("CataCap")%></td>
							<td ></td>
							<td ></td>
							<td ></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td ><b>Annual Deductibles/Copays: </b></td>
							<td colspan="4"><%=objRS("Deductible")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							<td  ><b>Maximum out-of-pocket before the insurance pays 100% for all covered services: </b></td>	
							<td colspan="4"><%=objRS("MaxOutPocket")%></td>	
						</tr>
						<tr><td colspan="5"><br></td></tr>
					
						<tr>
							<td ><b>Physician Rate: </b></td>	
							<td ><%=objRS("PhysRate")%></td>
							<td ></td>
							<td  ><b>Facility Rate: </b></td>
							<td ><%=objRS("FacRate")%></td>
							
						</tr>
						

						<tr><td colspan="5"><br></td></tr>
								
						<tr>
							<td><b>Travel services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("TravelBenefits")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Nutrition services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NutritionBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						<tr>
							<td><b>Psychiatric services covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("PsychBenefits")%></td>
						</tr>
						
						<tr><td colspan="5"><br></td></tr>
						

						<tr>
							<td ><b>Skilled nursing facility placement covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("NursingHome")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>	
							
							<td  ><b>Home health services covered under the policy: </b></td>
							<td colspan="4"><%=objRS("HomeHealth")%></td>
							
						</tr>
						<tr><td colspan="5"><br></td></tr>

						
						<tr>
							<td ><b>Inpatient physical rehabilitation covered under the policy: </b></td>	
							<td colspan="4"><%=objRS("Rehab")%></td>
						</tr>
						<tr><td colspan="5"><br></td></tr>

						<tr>
							
							<td><b>Outpatient physical rehabilitation covered under the policy: </b></td>
							<td colspan="4"><%=objRS("OPRehab")%></td>
							
						</tr>
						
						
					</table>
					<hr>
					
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan="7"><p>PHARMACY BENEFITS</p></td>	
						</tr>	
						<tr>
							<td width="52%"><b>Pharmacy Vendor: </b><%=objRS("PharmManager")%></td>	
							<td width="2%"></td>	
							<td width="11%"><b>Phone#: </b><%=objRS("PharmPhone")%></td>
							<td width="11%"><b>BIN#: </b><%=objRS("PharmBIN")%></td>
							<td width="2%"></td>
							<td width="11%" ><b>PCN#: </b><%=objRS("PharmPCN")%></td>
							<td width="11%" ><b>Group#: </b><%=objRS("PharmGroup")%></td>
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Immunosuppression coverage: </b><%=objRS("PharmImmuno")%><%if len(objRS("PharmImmunoDetail"))>0 then response.write ", "&objRS("PharmImmunoDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Other oral medications coverage: </b><%=objRS("PharmOralMeds")%><% if Len(objRS("PharmOralMedsDetail"))>0 then response.write ", "&objRS("PharmOralMedsDetail")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  colspan="7"><b>Home infusion coverage: </b><%=objRS("PharmHomeInf")%><% if Len(objRS("HomeInfusion"))>0 then response.write ", "&objRS("HomeInfusion")%></td>
						</tr>
						<tr><td colspan="7"><br></td></tr>
						<tr>
							<td  ><b>Medicare Prescription Gap: </b><%=objRS("MedicareRxGap")%></td>
							<td colspan="6"></td>	
						</tr>
						
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Pharmacy co-pays/deductibles: </b><%=objRS("PharmDeductible")%></td>	
						</tr>
						<tr><td colspan="7"><br></td></tr>
						
						<tr>
							<td  colspan="7"><b>Other pharmacy coverage information: </b><%=objRS("Drugs")%></td>	
						</tr>
						
						</table>
						
					<hr>
					AUTHORIZATION INFORMATION
						<br><b>Is Referral Auth. Needed? </b><%=objRS("ReferralNeeded")%>
						<%=objRS("AuthNum")&" "&objRS("AuthInfo")%>
					<br><br>PRE VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>	<td  width="15%"><b>Type of Visit</td>
								<td  width="15%"><b>Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS2.EOF%>
							<tr>	<td><%=objRS2("VisitType")%></td>
								<td><%=objRS2("Auth")%></td>
								<td><%=objRS2("StartDate")%></td>
								<td><%=objRS2("EndDate")%></td>
								<td><%=objRS2("Comment")%></td>
							</tr>			
							<%objRS2.MoveNext	
							Loop%>	
						</table>
						<br>TRANSPLANT
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Organ</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS3.EOF%>
							<tr><td><%=objRS3("TypeIns")%></td>
								<td><%=objRS3("PreAuthNum")%></td>
								<td><%=objRS3("StartDate")%></td>
								<td><%=objRS3("EndDate")%></td>
								<td><%=objRS3("Comment")%></td>
							</tr>			
							<%objRS3.MoveNext	
							Loop%>	
						</table>
						<br>POST VISITS/TESTS
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td  width="15%"><b>Procedure Name</td>
								<td  width="15%"><b>Pre-Auth#</td>
								<td  width="14%"><b>Start Date</td>
								<td  width="14%"><b>End Date</td>
								<td  width="42%"><b>Comment</td>
							</tr>
							
							<%Do While not objRS4.EOF%>
							<tr><td><%=objRS4("ProcIns")%></td>
								<td><%=objRS4("PreAuthNum")%></td>
								<td><%=objRS4("StartDate")%></td>
								<td><%=objRS4("EndDate")%></td>
								<td><%=objRS4("Comment")%></td>
							</tr>			
							<%objRS4.MoveNext	
							Loop%>	
						</table>
						
				<%End If%>	
				
				
