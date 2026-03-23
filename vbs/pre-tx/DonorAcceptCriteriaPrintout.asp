<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">



	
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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Dim Username
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					Username = UserRS("UserName")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>
			<tr>

				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="150%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=4>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=4>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=4>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%

					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc", Oconn, 1, 3
						    
					%>
					
					<p>Donor Acceptance Criteria Review - Cadaveric Liver Transplant</font></p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="150%">
                        <tr>
							<td width="10%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Criteria Reviewed <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Segmental Liver </td>
							<td width="10%" bgcolor="#dbdbdb" align="center">DCD Donor</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV Core Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV NAT +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV NAT +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">SCV-2 +</td>
							<td width="20%" bgcolor="#dbdbdb" >Comments</td>
							
                        </tr>
						
							<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							<td align="center" ><font size="-2"><input type=radio name=txtReviewedYN value=Yes >Yes
								<input type=radio name=txtReviewedYN value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSegmentalL value=Yes >Yes
								<input type=radio name=txtAcceptSegmentalL value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptDCD value=Yes >Yes
								<input type=radio name=txtAcceptDCD value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBcAb value=Yes >Yes
								<input type=radio name=txtAcceptHBcAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBNAT value=Yes >Yes
								<input type=radio name=txtAcceptHBNAT value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCAb value=Yes >Yes
								<input type=radio name=txtAcceptHCAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCNAT value=Yes >Yes
								<input type=radio name=txtAcceptHCNAT value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSCV2 value=Yes >Yes
								<input type=radio name=txtAcceptSCV2 value=No >No
							</td>
							
							<td><font size="-2"><textarea rows=2 cols=25 name=txtReviewComment ></textarea></td>
							
						</tr>
							
					    	<%If not objRS.EOF then %>	
						    <TR bgcolor="#dbdbdb">
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("ReviewedYN")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("ReviewedYN")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptSegmentalL")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("AcceptSegmentalL")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptDCD")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptDCD")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHBcAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHBcAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHBNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHBNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptHCAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHCAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHCNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHCNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptSCV2")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptSCV2")="No" Then Response.Write "CHECKED"%>>No
							</td>
							
							
							
							<td align="center"><font size="-2"><%=objRS("ReviewComment") %></td>
							
						</tr>
						<%end if %>

						
						<%
							
					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
			%>	
						
					    	
						
					</table>
					
					<hr color="#191995">
					
		<%
					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxLiveDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc", Oconn, 1, 3
						    
					%>
					
					<p>Living Donor Liver Transplant - Eligibility Criteria</font><p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="160%">
                            <tr>
							<td width="5%"  bgcolor="#dbdbdb" align="center">Review Date <font color="Red">*</font></td>
							<td width="12%" bgcolor="#dbdbdb" align="center">Patient interested in Live Liver Donor Transplant</td>
							<td width="32%" bgcolor="#dbdbdb" align="center">Step 1: Inclusion Criteria </td>
							<td width="30%" bgcolor="#dbdbdb" align="center">Step 2: Exclusion Criteria </td>
							<td width="15%" bgcolor="#dbdbdb"  align="center" >Provider/Comments</td>
							
                            </tr>
											        	
						<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							<td align="center" ><font size="-2"><input type=radio name=txtInterested value=Yes >Yes
								<input type=radio name=txtInterested value=No >No
								<br /><input type=radio name=txtInterested value=Unk >Unk
							</td>
							<td align="center" >
							    <table width="100%">
							        <tr>
							            <td align=left width="60%"><font size="-2">Age &le; 65 </font><br /><font size="-3">(older patient with good functional status may be considered on a case by case):</td>
							            <td align=left width="40%"><font size="-2"><input type=radio name=txtAge65 value=Yes >Yes
								            <input type=radio name=txtAge65 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">BMI &le; 35:</td>
							            <td align=left><font size="-2"><input type=radio name=txtBMI35 value=Yes >Yes
								            <input type=radio name=txtBMI35 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">MELD-Na &le; 25:</td>
							            <td align=left><font size="-2"><input type=radio name=txtMELD25 value=Yes >Yes
								            <input type=radio name=txtMELD25 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent main portal vein:</td>
							            <td align=left><font size="-2"><input type=radio name=txtMainPortalVein value=Yes >Yes
								            <input type=radio name=txtMainPortalVein value=No >No
								            <input type=radio name=txtMainPortalVein value=Unk >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent SMV:</td>
							            <td align=left><font size="-2"><input type=radio name=txtSMV value=Yes >Yes
								            <input type=radio name=txtSMV value=No >No
								            <input type=radio name=txtSMV value=Unk >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent splenic vein:</td>
							            <td align=left><font size="-2"><input type=radio name=txtSplenicVein value=Yes >Yes
								            <input type=radio name=txtSplenicVein value=No >No
								            <input type=radio name=txtSplenicVein value=Unk >Unk</td>
							        </tr>
							       
							        <tr>
							            <td align=left width="60%"><font size="-2">Otherwise suitable candidate<br />for liver transplant from medical/psychosocial perspectives:</font></td>
							            <td align=left width="40%"><font size="-2"><input type=radio name=txtSuitableCandidate value=Yes >Yes
								            <input type=radio name=txtSuitableCandidate value=No >No
								            <input type=radio name=txtSuitableCandidate value=Unk >Unk
								            </td>
							        </tr>
							        
							    </table>
							
							</td>
							<td align="center" >
							     <table width="100%">
							        <tr>
							            <td  width="60%" align=left><font size="-2">History of open upper abdominal surgery <br />Exception: lap chole, lap RFA, and lap fundoplication <b>are acceptable</b>:</td>
							            <td  width="40%" align=left><font size="-2"><input type=radio name=txtOpenAbdSurg value=Yes >Yes
								            <input type=radio name=txtOpenAbdSurg value=No >No
								            </td>
							        </tr>
							       
							        <tr>
							            <td align=left><font size="-2">Acute liver failure:</td>
							            <td align=left><font size="-2"><input type=radio name=txtAcuteLFailure value=Yes >Yes
								            <input type=radio name=txtAcuteLFailure value=No >No
								            </td>
							        </tr>
							         <tr>
							            <td align=left><font size="-2">Dialysis-dependent Renal Failure <br />(defined as: need for acute or chronic dialysis; and/or being considered for combined liver-kidney transplant):</td>
							            <td align=left><font size="-2"><input type=radio name=txtRenalFailure value=Yes >Yes
								            <input type=radio name=txtRenalFailure value=No >No
								            </td>
							        </tr>
							        
							         <tr>
							            <td align=left><font size="-2">Severe portopulmonary hypertension <br />that qualifies the patient for portopulmonary MELD exception points:</td>
							            <td align=left><font size="-2"><input type=radio name=txtHTN value=Yes >Yes
								            <input type=radio name=txtHTN value=No >No
								            <input type=radio name=txtHTN value=Unk >Unk
								            </td>
							        </tr>
							        
							        							        
							    </table>
							</td>
												
							<td><font size="-2">
							Should patient be seen by tx surgery to determine candidacy for LDLT?
							<br /><input type=radio >Yes, arrange LDLT discussion with surgeon
							<br><br ><input type=radio >No, not suitable LDLT recipient
							<br><br /><input type=radio >Maybe, but discuss in SC as to whether to proceed
							
							<br /><textarea rows=4 cols=18 name=txtReviewComment ></textarea></td>
							
						</tr>
						
					 
					
						 <%If not objRS.EOF  then %>	 
						<TR bgcolor="#dbdbdb">
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("Interested")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("Interested")="No" Then Response.Write "CHECKED"%>>No
								<br /><input type=radio  <% If objRS("Interested")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
							<td align="center" >
							    <table width="100%">
							        <tr>
							            <td align=left width="60%"><font size="-2">Age &le; 65 </font><br /><font size="-3">(older patient with good functional status may be considered on a case by case):</td>
							            <td align=left width="40%"><font size="-2"><input type=radio <% If objRS("Age65")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("Age65")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">BMI &le; 35:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("BMI35")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("BMI35")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">MELD-Na &le; 25:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("MELD25")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("MELD25")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent main portal vein:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("MainPortalVein")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("MainPortalVein")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("MainPortalVein")="Unk" Then Response.Write "CHECKED"%> >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent SMV:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("SMV")="Yes" Then Response.Write "CHECKED"%>>Yes
								            <input type=radio <% If objRS("SMV")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SMV")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent splenic vein:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("SplenicVein")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("SplenicVein")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SplenicVein")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							        </tr>
							       
							        <tr>
							            <td align=left width="60%"><font size="-2">Otherwise suitable candidate<br />for liver transplant from medical/psychosocial perspectives:</font></td>
							            <td align=left width="40%"><font size="-2"><input type=radio <% If objRS("SuitableCandidate")="Yes" Then Response.Write "CHECKED"%>>Yes
								            <input type=radio <% If objRS("SuitableCandidate")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SuitableCandidate")="Unk" Then Response.Write "CHECKED"%> >Unk
								            </td>
							        </tr>
							        
							    </table>
							
							</td>
							<td align="center" >
							     <table width="100%">
							        <tr>
							            <td  width="60%" align=left><font size="-2">History of open upper abdominal surgery <br />Exception: lap chole, lap RFA, and lap fundoplication <b>are acceptable</b>:</td>
							            <td  width="40%" align=left><font size="-2"><input type=radio  <% If objRS("OpenAbdSurg")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("OpenAbdSurg")="No" Then Response.Write "CHECKED"%>  >No
								            </td>
							        </tr>
							       
							        <tr>
							            <td align=left><font size="-2">Acute liver failure:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("AcuteLFailure")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("AcuteLFailure")="No" Then Response.Write "CHECKED"%>  >No
								            </td>
							        </tr>
							         <tr>
							            <td align=left><font size="-2">Dialysis-dependent Renal Failure <br />(defined as: need for acute or chronic dialysis; and/or being considered for combined liver-kidney transplant):</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("RenalFailure")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("RenalFailure")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        
							         <tr>
							            <td align=left><font size="-2">Severe portopulmonary hypertension <br />that qualifies the patient for portopulmonary MELD exception points:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("HTN")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("HTN")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("HTN")="Unk" Then Response.Write "CHECKED"%> >Unk
								            </td>
							        </tr>
							         
							        							        
							    </table>
							</td>
												
							<td align="center"><font size="-2"><%=objRS("MDOpinion") %><br><%=objRS("ReviewComment") %></td>
						
						</tr>
						
						
						<%End if 
							
					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
			%>	
						
					    	
						
					</table>
				
					<hr color="#191995">
					
					
			
			
			<%Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxFunctStatusReview where PatientID='"&Request.QueryString("ID")&"'  order by ReviewDate desc", Oconn, 1, 3
					%>
            
            
         
					
					<p>Functional Status Review</font></p>
					
					<Table border=0 cellpadding="0" cellspacing="0" width="150%">
					<tr><td>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="80%">
                    <tr>
							<td width="10%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="70%" bgcolor="#dbdbdb" align="center">Functional Status <font color="Red">*</font></td>
							<td width="15%" bgcolor="#dbdbdb" >Comments</td>
																		
					</tr>		
					
					<tr>
					<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
					
					<td width="60%"><font size="-2">100%-Normal, no complaints, no evidence of disease
					<br />90%-Able to carry on normal activity: minor symptoms of disease
					<br />80%-Normal activity with effort: some symptoms of disease
					<br />70%-Cares for self: unable to carry on normal activity or active work
					<br />60%-Requires occasional assistance but is able to care for needs
					<br />50%-Requires considerable assistance and frequent medical care
					<br />40%-Disabled: requires special care and assistance
					<br />30%-Severely disabled: hospitalization is indicated, death not imminent
					<br />20%-Very sick, hospitalization necessary: active treatment necessary
					<br />10%-Moribund, fatal processes progressing rapidly</td>
					<td><font size="-2"><textarea rows=2 cols=13 name=txtReviewComment ></textarea></td>
					</tr>
					<%If not objRS.EOF  then %>	 
						<TR bgcolor="#dbdbdb">
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td  ><font size="-2"><%=objRS("FunctionStatus") %>
							</td>
							
							<td align="center"><font size="-2"><%=objRS("ReviewComment") %></td>
							
						</tr>
						
						<%End if

				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing%>
					</Table>
			</td>
			<td>
			<Table border=1 cellpadding="0" cellspacing="0" width="70%">
			<tr><td><br /><br /><br /><br />...........ChartLabel...........<br /><br /><br /></td></tr>
			</table>
			</td>
			</tr>		
			</table>
	<%			

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

