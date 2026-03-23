<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objRS3
					Dim objCmd
					Dim objCmd1
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim rs
					Dim strInsert
					Dim strValues
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.qLocalLab"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" and ReferralID='"&Request.Form("txtRefID")&"' and (Inactive = 0 or Inactive is null)  "
	
	objRS.Open strOpen , Oconn, 1, 3
								
	
Set objRS3 =  Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
								
'Add the communication as the View and Add Communication button was pressed	
	If Request.Form("btnSubmit")="View and Add Communication" then
	
	                'Set required variables
					adCmdText = 1
					
	                'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "
					
					if Request.Form("txtMedFacility")=1 then 
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Fax to CareDx: ordering Allosure. "&newstr(Request.Form("txtText"))&"' "
					Else
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Fax to CareDx: ordering Allosure. "&newstr(Request.Form("txtText"))&"' "
					End If

					'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing        
	
	End If
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						<tr><td><font size=+3>CONFIDENTIAL</font>
										<br><font size=+2>TRANSPLANT SERVICES
										<br>1959 NE Pacific Street, Box 356174
										<br>Seattle, WA 98195</font></td>
							<td></td>
						</tr>
						</table>
											
					<hr size=5 color=black>
						<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>
						
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font size=+2>To: CareDx</td>
							<td ><font size=+2>From: <%=objRS3("EmployFName")&" "& objRS3("EmployLName")%>, <%=objRS3("Prefixe")%></td>
						</tr>
						<tr><td ><font size=+2><br>Phone: 888-255-6627</td>
							<td ><font size=+2><br>Phone: <%=objRS3("Phone")%></td>
						</tr>
						<tr>
							<td ><font size=+2><br>Fax CareDx: 415-287-2456<br />Fax RemoTrac: 415-287-2364</td>
							<td><font size=+2><br>Fax: <%=objRS3("Fax")%></td>
						</tr>
						
						<tr><td width="50%"><font size=+2><br>Date: <%=Date%></b></td>
							<td width="50%"><font size=+2><br>Pages: <%=Request.Form("txtPages") %>
														<br>(including this cover page)</td>
						</tr>
						<tr><td colspan="2"><font size=+2><br><b>Z94.0 KIDNEY TRANSPLANT ORDERS FOR ALLOSURE</b><br></td></tr>
						
						<tr><td colspan="2"><font size=+2><br><b>Regarding Patient: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&", U"&Replace(objRS("HospitalNum"),"-","")%></b>
						<br />Address: <%=objRS("PtAddress")&" "&objRS("PtCity") &", "&objRS("PtState")&" "&objRS("PtZip")%>
						<br />Phone: <%=objRS("HomePhone")&" "&objRS("WorkPhone")&" "&objRS("CellPhone")%>
						<br />Insurance:
						<%Set rs = oConn.Execute("SELECT CoordOfBenefitsPriority,InsCoName,InsPlanIdDesc,PlanEffectiveDate,PolicyNo FROM EpicIns" & _
                        " WHERE MRN = 'U"&Replace(objRS("HospitalNum"),"-","") & "'" & _
                        " AND IsDeleted = 'N'" & _
                        " ORDER BY Left(CoordOfBenefitsPriority,1),PlanEffectiveDate desc,InsCoName,InsPlanIdDesc") 
						Do While Not rs.EOF%>
						<%=rs("InsCoName")&" (POLICY: "&rs("PolicyNo")&"), "%>&nbsp;&nbsp;
						<%rs.MoveNext
                        Loop
                        rs.Close
                        Set rs = Nothing%>
						 <br />Date of Transplant: <%=objRS("TxDate") %>
						 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Transplants Where PatientID="&Request.QueryString("ID")&" and Len(KidneyType)>0 and TxDate<'"&objRS("TxDate")&"' order by TxDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write "<br>Prior UW Kidney Transplant(s): "%>

						<%Do While Not objRS1.EOF%>
							<%=objRS1("TxDate")&" "%>
							
						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From PreviousTX Where PatientID="&Request.QueryString("ID")&" and Organ='Kidney' and TxDate<'"&objRS("TxDate")&"' order by TxDate" , oConn, 1, 3%>

							<% If Not objRS1.EOF Then Response.Write"<br>Prior Kidney Transplant(s): "%>

							<%Do While Not objRS1.EOF%>
							 <%=objRS1("TxDate")&" "%>
							<%objRS1.MoveNext

							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						
						 <br />Type: 
						 <input type=checkbox  <%if not InStr(objRS("KidneyType"), "Unrelated") = 0 then response.write "Checked"%> >Living unrelated donor
						 <input type=checkbox <%if not InStr(objRS("KidneyType"), " Related") = 0 then response.write "checked"%> >Living related donor
						 <input type=checkbox <%if not InStr(objRS("KidneyType"), "Cadaveric") = 0 then response.write "checked"%> >Deceased donor
						 </font>
						
						 						 
						<%if not InStr(objRS("KidneyType"), " Related") = 0 then 
						    Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    objRS1.Open "Select Specify, ReUnrelated from LivingDonors Where PatientID="&Request.QueryString("ID")&" and Donated='Yes' ", Oconn, 1, 3
						    If not objRS1.EOF then%>
						    <font size=+1><br><i>If living related donor, please select the relationship of donor to recipient:</i>
						     <input type=checkbox <%if objRS1("ReUnrelated")="Parent" then response.write "checked"%> >Parent
						     <input type=checkbox <%if objRS1("ReUnrelated")="Child" then response.write "checked"%> >Child
						     <input type=checkbox <%if objRS1("Specify")="Grandmother" or objRS1("Specify")="Grandfather" then response.write "checked"%> >Grandparent
						     <br /><input type=checkbox <%if objRS1("Specify")="Grandson" or objRS1("Specify")="Granddaughter"   or objRS1("Specify")="Grandchild" then response.write "checked"%> >Grandchild
						     <input type=checkbox <%if objRS1("ReUnrelated")="Sibling" then response.write "checked"%> >Sibling
						     <input type=checkbox <%if objRS1("ReUnrelated")="Half Sibling" then response.write "checked"%> >Half-sibling
						     <input type=checkbox <%if objRS1("Specify")="Twin" or objRS1("Specify")="Twin sister" or objRS1("Specify")="Twin brother" then response.write "checked"%> >Fraternal twin
						     <input type=checkbox <%if objRS1("Specify")="Identical" or objRS1("Specify")="Identical twin" or objRS1("Specify")="identical twin brother" or objRS1("Specify")="identical twin sister"  then response.write "checked"%> >Identical twin
						     <input type=checkbox <%if objRS1("Specify")="Aunt" then response.write "checked"%> >Aunt
						     <input type=checkbox <%if objRS1("Specify")="Uncle" then response.write "checked"%> >Uncle
						     <input type=checkbox <%if objRS1("Specify")="Great aunt" then response.write "checked"%> >Great aunt
						     <br /><input type=checkbox <%if objRS1("Specify")="Great uncle" then response.write "checked"%> >Great uncle
						     <input type=checkbox <%if objRS1("Specify")="Niece" then response.write "checked"%> >Niece
						     <input type=checkbox <%if objRS1("Specify")="Nephew" then response.write "checked"%> >Nephew
						     <input type=checkbox <%if objRS1("Specify")="Great niece" then response.write "checked"%> >Great niece
						     <input type=checkbox <%if objRS1("Specify")="Great uncle" then response.write "checked"%> >Great nephew
						     <input type=checkbox <%if objRS1("Specify")="Cousin" or objRS1("Specify")="1st cousin"  then response.write "checked"%> >Cousin
						    </font>
						    <%end if 
						     objRS1.Close
				    	    Set objRS1 = Nothing%>
				 <%Else%>
						     <font size=+1><br><i>If living related donor, please select the relationship of donor to recipient:</i>
						     <input type=checkbox  >Parent
						     <input type=checkbox >Child
						     <input type=checkbox >Grandparent
						     <br /><input type=checkbox >Grandchild
						     <input type=checkbox  >Sibling
						     <input type=checkbox  >Half-sibling
						     <input type=checkbox  >Fraternal twin
						     <input type=checkbox >Identical twin
						     <input type=checkbox  >Aunt
						     <input type=checkbox >Uncle
						     <input type=checkbox  >Great aunt
						     <br /><input type=checkbox  >Great uncle
						     <input type=checkbox  >Niece
						     <input type=checkbox  >Nephew
						     <input type=checkbox  >Great niece
						     <input type=checkbox  >Great nephew
						     <input type=checkbox  >Cousin
						    </font>
						    
						<%end if %>
						</td>
							
						</tr>
						</table>
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr><td width="50%"><font size=+2><b>
					<%if Request.Form("txtLabs")=1 then %>
					<br>&#8226 Patient will get labs drawn at UW on <%=Request.Form("txtLabDate1") %>
					<%elseif Request.Form("txtLabs")=2 then %>
					<br>&#8226 Patient will get labs drawn at <%=Request.Form("txtLabPlace") %> on <%=Request.Form("txtLabDate2") %>
					<%elseif Request.Form("txtLabs")=3 then %>
					<br>&#8226 Please contact patient to determine where labs will be drawn <%if len(Request.Form("txtLabDate3"))>0 then response.write " on "&Request.Form("txtLabDate3") %>
					<%end if %>
					<%if Request.Form("txtLabs")=2 or Request.Form("txtLabs")=3 or Request.Form("txtKit")=1 then  %>
					<br><br>&#8226 CareDx will need to send draw kit to the patient
					<%end if %>
					</td>	
					<td width="50%"><center><font size=+2><b>
					<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * from Attendings where UPIN='"&Request.Form("txtMDUpin")&"' ", Oconn, 1, 3 %>		
							
							Allosure ordering physician: 
							<br><%=objRS4("FullName")%>, MD 
							<br>NPI: <%=objRS4("NPI")%>
						
							</b></center></td>
					</tr>
					<%if Len(Request.Form("txtText"))>0 then%>
					<tr><td colspan="2"><font size=+2><br><%=Request.Form("txtText")%></td></tr>
					<%end if %>
					</table>	
				
					<%objRS4.Close
					Set objRS4 = Nothing %>
					<hr>
					<table border=1 ID="Table1">
					<tr><td>
					<font size=-0>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that </b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
					</td></tr>
								
					</table>	
	

<%
'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing	
		objRS3.Close
		Set objRS3 = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
