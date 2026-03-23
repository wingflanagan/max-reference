<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<style>
	.break { page-break-before: always; }
	</style>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim objCmd2
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim objRS3
					Dim objRS1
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
					Dim LinesCount
					Dim addBlank

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	
' *******************************************************************************************************
' * Step1: Display the Op report of a selected Kidney donor
' *******************************************************************************************************
		
					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from qKDonorProcPatient where PatientID =" & Request.QueryString("ID")&"  ", Oconn, 1, 3
						%>


						<p><center><font face="Arial Black" color="#191995" >Living Kidney Procurement Note</font></center>
						<p>
						
							<br>Name: <%=objRS("FirstName")&" "& objRS("LastName")%>
							<br>Hospital Number: <%=objRS("HospitalNum")%>
							<br>Date of Service: <%=objRS("OpDate")%>
							<br>
							<br><font face="Arial Black">Pre-op Diagnosis: </font><%=objRS("DxPreOp")%><%if len(objRS("DxPreOpOther"))>0 then response.Write "<br>"& objRS("DxPreOpOther")%>
							<br>
							<br><font face="Arial Black">Name of Surgeon: </font><%="Dr. "&objRS("Surgeon1")%>
							<br><font face="Arial Black">Name of Assistants: </font><%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%>
							<%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident"%>
												<%if Len(objRS("ResidentName"))>0 then response.Write ", Dr. "&objRS("ResidentName")%>
												<%if Len(objRS("OtherSurgeon"))>0 then response.Write ", Dr. "&objRS("OtherSurgeon")%>
							<br>					
							<br><font face="Arial Black">Name of Procedure: </font><%=objRS("TypeOP")%>
							<br>Start time: <%=objRS("StartTimeonly")%>; Stop time: <%=objRS("EndTimeonly")%>
							<br>Type of Incision: <%=objRS("IncisionType")&" "&objRS("IncisionTypeOther")%>
							<br>Surgical area: <%=objRS("SurgicalArea")%>
							<br>Was conversion to open required for laparoscopic procedure? <%=objRS("Conversion")%>
							<br>Reason for Aborted: <%=objRS("ReasonAborted")%>
							<br>Kidney Removed: <%=objRS("WhereRemoved")%>
							<br>Other Procedures: 
							<%If Len(objRS("Proc1"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc1")&"", Oconn, 1, 3
								%>
							<br><%=objRS3("CPTText")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If%>
							<%If Len(objRS("Proc2"))>0 then
								Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * from CPTCodes where Code="&objRS("Proc2")&"", Oconn, 1, 3
								%>
							<br><%=objRS3("CPTText")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
							End If%>
						
							<br>					
							<br><font face="Arial Black">Findings</font>
							<br>Number of Renal Artery: <%=objRS("RenalArtery")%>
							<br>Number of Renal Vein: <%=objRS("RenalVein")%>
							<br>Number of Ureter: <%=objRS("Ureter")%>
							<br>Other Findings: <%=objRS("Findings")%>
							
							<br>					
							<br><font face="Arial Black">Estimated Blood Loss: </font><%=objRS("BloodLoss")%> ccs
							<%if Len(objRS("XClampTime"))>0 then response.Write "<br>X clamp time "&objRS("XClampTime")%>
							
							<br>Was blood transfused: <%=objRS("Transfused")%>
							<br>
							
							<%if Len(objRS("PRBC"))>0 then response.Write "PRBC "&objRS("PRBC")&"cc"%>
							<%if Len(objRS("WholeBlood"))>0 then response.Write "; Whole Blood "&objRS("WholeBlood")&"cc"%>
							<%if Len(objRS("CellSaver"))>0 then response.Write "; Cell Saver "&objRS("CellSaver")&"cc"%>	
							<%if Len(objRS("Crystalloid"))>0 then response.Write "; Crystalloid "&objRS("Crystalloid")&"cc"%>
							<%if Len(objRS("Colloid"))>0 then response.Write "; Colloid "&objRS("Colloid")&"cc"%>
						
							<br>					
							<br><font face="Arial Black">Specimen Removed: </font><%=objRS("WhereRemoved")%>
							<%If Len(objRS("SpecimenOther"))>0 then response.Write "<br>Other: "&objRS("SpecimenOther")%>
							<br>					
							<br><font face="Arial Black">Other Considerations: </font><%=objRS("Considerations")%>
							<br>Condition: <%=objRS("Condition")%> 
							<br>Disposition: <%=objRS("Disposition")%> 
							
							<br>
							<br><font face="Arial Black">Post-op Diagnosis: </font><%=objRS("DxPostOp")%><%if len(objRS("DxPostOpOther"))>0 then response.Write "<br>"& objRS("DxPostOpOther")%>
							
							
							<br><br><font face="Arial Black">Attending's signature</font>
							<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
							<br>Today's Date/Time: <%=Date&" "&Time%>

							
						
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
						
									
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
