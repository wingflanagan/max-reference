<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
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
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim oConn
					Dim objParm1
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim strSQL1
					Dim oRS2
					Dim objRMELD
					Dim oRS3
					Dim objParm
					Dim objParm2
					Dim icounter
					Dim adCmdText
					Dim oRS1
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim RSUser
					Dim objRSNC
					Dim objRSNC2
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set RSUser =  Server.CreateObject("ADODB.Recordset")
					RSUser.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for insurance screen
' *******************************************************************************************************
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qInsuranceForm"
					objCmd.CommandType = adCmdStoredProc

					objParm1.Name = "inID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("inID")
					objCmd.Parameters.Append objParm1

					Set objRS = objCmd.Execute
					
					

					If not objRS.EOF then
					
					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				    objRSNC.Open "Select * from qNurseEmail where PatientID ="&objRS("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3
						
					Set objRSNC2 =  Server.CreateObject("ADODB.Recordset")
				    objRSNC2.Open "Select * from qNurseEmail where PatientID ="&objRS("PatientID")&" and Organ<>'Liver' order by ReferralDate desc ", Oconn, 1, 3
						
						
					Set objRMELD =  Server.CreateObject("ADODB.Recordset")
				    objRMELD.Open "Select * from Waitlist where ReferralID ="&objRSNC("ReferralID")&"  order by StartDate desc ", Oconn, 1, 3
									
                                        
                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRSNC("ReferralID")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
                    %>
						
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>							
							<td width="65%">Date: <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%></td>
							<td width="35%"></td>
						</tr>
						<tr><td > <br /><br /></td>
							<td ><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b></td>
						</tr>
						<tr><td >Payor Name: <%=objRS("GroupName")%></td>
							<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Liver Transplant Program<o:p></o:p></span></b></td>
						</tr>

						
						<tr><td >Network: <%=objRS("NetworkName")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						
						<tr>
							<td>Policy: <%=objRS("PolicyID")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span></td>
						</tr>
						<tr>
							<td></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175</span></td>
						</tr>
						<tr>
							<td>Attention: <%=objRS("CaseManager")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr>
							<td>Phone: <%=objRS("AuthPhone")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: <%=RSUser("Phone") %></span></td>
						</tr>
						<tr>
							<td>Fax: <%=objRS("Fax")%></td>
							<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Fax: 206-598-6179</span></td>
						</tr>
						<tr><td ><br></td>
							<td></td>
						</tr>
						<tr>
							<td>RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%></td>
							<td></td>
						</tr>
						
						<tr>
							<td>DOB: <%=objRS("DOB")%></td>
							<td></td>
						</tr>
						
						</table>
										
						<br>To Whom It May Concern:
						<br>
						<br>I would like to request authorization for multi-organ liver-kidney transplantation for <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%> 
						diagnosed with end stage liver disease secondary to <%=Lcase(Right(objRSNC("PrimDx"),Len(objRSNC("PrimDx"))-6))&" "&objRSNC("PrimDxSpecify")%>, and with end stage renal disease secondary to <%=Lcase(Right(objRSNC2("KPrimDx"),Len(objRSNC2("KPrimDx"))-6))%><%If Len(objRSNC2("KPrimDxSpecify"))>0 then response.write " (ICD-9 "&objRSNC2("KPrimDxSpecify")&")"%>. 
						<br />
						
						<br>Members of the transplant team at the University of Washington Medical Center evaluated <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>.
						<%If objRS("Gender")="M" then Response.write "His "%><%if objRS("Gender")="F" then Response.Write "Her "%> case was reviewed at Transplant Selection Conference and <%If objRS("Gender")="M" then Response.write "he "%><%if objRS("Gender")="F" then Response.Write "she "%>
						was "accepted" for transplant by the committee. We plan on adding <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s name on the active waiting list as soon as authorization is obtained
						from your agency.  <%If objRS("Gender")="M" then Response.write "His "%><%if objRS("Gender")="F" then Response.Write "Her "%> evaluation included a psychosocial assessment and serologic screening, specifically:
						<br />
						<br><b>Jeff Harder, MSW interviewed <%=objRS("FirstName")&" "&objRS("LastName")%> in the Transplant Clinic.</b> From a psychosocial point of view <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> appears to be a good
						candidate for kidney transplant. There are no apparent issues that would interfere with <%If objRS("Gender")="M" then Response.write "his "%><%if objRS("Gender")="F" then Response.Write "her "%> ability to understand transplant educational material or to comply with post-transplant self-care guidelines and medication management.
						<br>
						<br><b><%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s recent serologies were reviewed and do not preclude transplantation.</b>
						<br />
						
						<br>Currently, <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> is suffering multiple complications of liver disease including: decreased hepatic reserve (total bilirubin of <%=objRSNC("TotBilirubin") %> mg/dL, albumin of <%=objRSNC("albumin") %> g/dL), as well as increasing fatigue 
						and decreased quality of life. Current MELD score: 
						<%if objRMELD.EOF then %>
						<input type=text maxlength=10 size=2 >
						<%else %>
						<%=objRMELD("MeldScore")%>
						<%end if %>
						<br />
						
						<br />We appreciate your review of the enclosed information and will await your decision regarding funding for the liver-kidney transplant. If you need any additional information, please do not hesitate to contact our <%=RSUser("Title") %>, <%=RSUser("EmployFName")&" "& RSUser("EmployLName")%> at <%=RSUser("Phone") %>.
												
						<br>
						<br>Sincerely, 
						<br>
						
						<br><img src="ReyesSignature.jpg">
						<br>Jorge D. Reyes, M.D.
						<br />Director, Liver Transplant Program
						<br />UWMC Liver Transplantation Program
						<br />1959 NE Pacific Street, Box 356175
						<br />Seattle, WA 98195-6175
						<br />
						<br>
						<br />cc: Financial Counseling, Debbie Sweeney
						

						

				<%	
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing
				
				
				objRMELD.Close
				Set objRMELD = Nothing
				objRSNC.Close
				Set objRSNC = Nothing
				
				objRSNC2.Close
				Set objRSNC2 = Nothing
				
				End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing
					
					RSUser.Close
					Set RSUser = Nothing
					

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
