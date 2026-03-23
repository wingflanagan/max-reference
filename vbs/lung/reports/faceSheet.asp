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




					<%
					'Declare variables needed
					Dim strInsert
					Dim FSO
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim strSQL3
					Dim objRS2
					Dim objRS4
					Dim objCmd2
					Dim objParm2
					Dim MindRS1
					Dim MindRS3
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim conn_tatyana
					Dim adInteger
					Dim adParamInput,cnt

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "RefID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput

					objParm.Value = Request.Form("txtRefID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<center><b><font face="Arial Black" color="#191995" size=+1>Lung Transplant Recipient
						<br>Face Sheet/Contact Information</b></font></center>
						<br>
						<br>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td width="30%"><font size=+1>NAME:</td>
							<td width="70%"><font size=+1><%=objRS("LastName")&", "& objRS("FirstName")&" "& objRS("MiddleName")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>UW Medicine ID NUMBER</td>
							<td><font size=+1><%=objRS("HospitalNum")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>UW Medicine PULMONOLOGIST</td>
							<td><font size=+1><%=objRS("Name")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>DOB <%=objRS("DOB")%></td>
							<td><font size=+1>SSN <%=objRS("SSN")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>ADDRESS(LOCAL)</td>
							<td><font size=+1><%=objRS("LocalAddress")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>PHONE(LOCAL)</td>
							<td><font size=+1><%=objRS("AltPhone")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>ADDRESS(PERMANENT)</td>
							<td><font size=+1><%=objRS("Address")&" "&objRS("Address2")&"<br>"&objRS("City")&", "& objRS("State")&" "& objRS("Zip")&" "& objRS("Zipext")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>PHONE(PERMANENT)</td>
							<td><font size=+1><%=objRS("HomePhone")%>
											<%if Len(objRS("CellPhone"))>0 then response.Write "<br>Cell: "&objRS("CellPhone")%>
											<%if Len(objRS("WorkPhone"))>0 then response.Write "<br>Work: "&objRS("WorkPhone")%>
											<%if Len(objRS("Pager"))>0 then response.Write "<br>"&objRS("Pager")%></td>
						</tr>
						<tr><td><br></td></tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL1 = "Select * from EmergencyContacts Where PatientID =" & Request.QueryString ("ID") &" order by PriorityNumber "
						objRS1.Open strSQL1, oConn,1 , 3%>
						<tr valign=top><td><font size=+1>EMERGENCY CONTACTS</td>
							<td><font size=+1>
							<%Do While Not objRS1.EOF%>
							<%=objRS1("PriorityNumber")&" "&objRS1("Relationship")&": "&objRS1("FirstName")&" "&objRS1("LastName")&"<br>"%>
							<%objRS1.MoveNext
							Loop
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>
						</tr>
						<tr><td><br></td></tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL1 = "Select * from OtherContacts Where PatientID =" & Request.QueryString("ID") &" order by LastName,FirstName,MiddleName"
						objRS1.Open strSQL1, oConn,1 , 3%>
						<tr valign=top><td><font size=+1>OTHER CONTACTS</td>
							<td><font size=+1>
							<%Do While Not objRS1.EOF%>
							<%=objRS1("Relationship")&": "&objRS1("FirstName")&" "&objRS1("LastName")&"<br>"%>
							<%objRS1.MoveNext
							Loop
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>TRANSPLANT DATE</td>
							<td><font size=+1><%=objRS("TxDate")%> LUNG RECEIVED  <%=objRS("LungType")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>IDEAL BODY WEIGHT</td>
							<td><font size=+1><%=Left(objRS("IdealBodyWeight"),4)%>kg.</td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>UNDERLYING DIAGNOSIS</td>
							<td><font size=+1><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
						</tr>
						<%Set FSO = CreateObject("Scripting.FileSystemObject")
						Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")

						Set MindRS1 = Server.CreateObject("ADODB.Recordset")
						MindRS1.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode in ('CMVGR','CMVMR','CMVRES') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3
						Set MindRS3 = Server.CreateObject("ADODB.Recordset")
						MindRS3.open "SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE vw_lab_result_mcode.mcode ='EBVIGG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc",conn_tatyana ,1,3

						Set objRS2 =  Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Select* from LabValues where (PatientID ="&Request.QueryString ("ID")&" and LabNum=59) order by LabDate desc", oConn, 1, 3
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from LabValues where (PatientID ="&Request.QueryString ("ID")&" and LabNum=71) order by LabDate desc", oConn, 1, 3

							%>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>CMV RECIPIENT <%if not objRS2.EOF then response.Write objRS2("labValue")%><%if not MindRS1.EOF then response.Write MindRS1("lab_result_txt")%></td>
							<td><font size=+1>CMV DONOR <%=objRS("LCMV")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>EBV RECIPIENT <%if not objRS4.EOF then response.Write objRS4("labValue")%><%if not MindRS3.EOF then response.Write MindRS3("lab_result_txt")%></td>
							<td><font size=+1>EBV DONOR <%=objRS("LEBV")%></td>
						</tr>
						<%
					objRS2.Close
					Set objRS2 = Nothing
					objRS4.Close
					Set objRS4 = Nothing

					MindRS1.Close
					Set MindRS1 = Nothing
					MindRS3.Close
					Set MindRS3 = Nothing%>
					<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					strSQL3 = "Select * from Insurance Where PatientID =" &Request.QueryString("ID")&" and Inactive=0 Order by OrderNum "
					objRS3.Open strSQL3, oConn,1 , 3%>
					<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>INSURANCE</td>
							<td><font size=+1>PRIMARY: <%if not objRS3.EOF then Response.Write objRS3("Type")&" "&objRS3("GroupName") &" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID")%>
											<%if not objRS3.EOF then objRS3.MoveNext%>
											<br>SECONDARY: <%if not objRS3.EOF then Response.Write objRS3("Type")&" "&objRS3("GroupName")&" "&objRS3("MedicareNum")&" "&objRS3("MedicaidNum")&" "&objRS3("GroupID") %></td>
						</tr>
						<%objRS3.Close
					Set objRS3 = Nothing%>
						<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>PHARMACIES</td>
							<td><font size=+1><%=objRS("Pharmacy")%><br><%=objRS("Pharmacy2")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>LABS</td>
							<td><font size=+1><%=objRS("Laboratory")%><br><%=objRS("Laboratory2")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr valign=top><td><font size=+1>OTHER MEDICAL FACILITIES</td>
							<td><font size=+1><%=objRS("MedFacility")%><br><%=objRS("MedFacility2")%></td>
						</tr>
						<tr><td><br></td></tr>
						<tr><td><font size=+1>HOME INFUSION/VNS/O2 COMPANIES</td>
							<td><font size=+1><%=objRS("HomeInfusion")%></td>
						</tr>
						<tr><td><br></td></tr>
						<%
					'Set the SQL2 string
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qProviders"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					Do While not objRS2.EOF%>
						<tr valign=top>
						    <td><font size=+1>
						      <% If cnt = 0 Then Response.Write "PHYSICIANS" %>
						    </td>
							<td><font size=+1><%=objRS2("LName")%>, <%=objRS2("FName")%>, <%=objRS2("Prefixe")%>
							  <%
							  If Len(objRS2("Address1")) > 0 Then Response.Write "<br>"&objRS2("Address1")
							  If Len(objRS2("Address2")) > 0 Then Response.Write "<br>"&objRS2("Address2")
							  %>
							  <br><%=objRS2("City")%>, <%=objRS2("State")%>&nbsp<%=objRS2("Zip")%>
							  <br>Phone: <%=objRS2("Phone")%>
							  <br>Fax: <%=objRS2("Fax")%>
							  <br>Email: <%=objRS2("Email")%>
							  <br>NPI: <%=objRS2("NPI")%>
							  <br>Comments: <%=objRS2("Comments")%><br>&nbsp
							</td>
						</tr>
					    <%
					    cnt = cnt + 1
					    objRS2.MoveNext
					Loop
					objRS2.Close
					Set objRS2 = Nothing

					Set objParm2 = Nothing
					Set objCmd2 = Nothing%>


						</table>

				<%

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
						conn_tatyana.Close
					Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
