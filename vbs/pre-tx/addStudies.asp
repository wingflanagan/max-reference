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
					Dim objCmd
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfoReferral"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>

					<hr>


				<%Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qAdditionalStudies"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDReferral"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("Referral")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute%>

					<font face="Arial Black">Additional Studies</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Completed</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">SC Deferred For</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							</tr>




						<%Do While not objRS1.EOF%>
						<%if  objRS1("SortBy")>0 then %>
						<TR>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><%=objRS1("Study")&", "& objRS1("Other")%>&nbsp;</td>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox1" NAME="Checkbox1"></td>			
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><%=objRS1("StudyDate")%>&nbsp;</td>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("Completed") Then Response.Write "CHECKED"%> ID="Checkbox6"></td>			
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("LDeferredFor") Then Response.Write "CHECKED"%> ID="Checkbox2"></td>			
							<td height="50" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%>  ><%If Len(objRS1("Findings"))>0 then response.write Replace(objRS1("Findings"),vbCrLf,"<BR>")%>&nbsp;</td>

						</TR>
						<%end if %>
							<%objRS1.MoveNext
						Loop

					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing	
					
			If objRS("Organ")="Liver" then		
					Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qIDClinical"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDPatient"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute
					
					If not objRS1.EOF then%>
					
					<TR>
							<td align="center">Vaccinations</td>
							<td align="center"></td>			
							<td align="center">&nbsp;</td>
							<td align="center"></td>		
							<td align="center"></td>		
							<td height="50" ><%If objRS1("VaccHepA")="Yes" then response.Write "Hep A "&objRS1("VaccHepADose1")&" "&objRS1("VaccHepADose2")%>
							<%If objRS1("VaccHepB")="Yes" then response.Write "Hep B "&objRS1("VaccHepBDose1")&" "&objRS1("VaccHepBDose2")&" "&objRS1("VaccHepBDose3")&" "&objRS1("VaccHepBComment")%>
							<%If objRS1("VaccHPapillom")="Yes" then response.Write "<br>Human Papillomavitus "&objRS1("VaccHPapillomDose1")&" "&objRS1("VaccHPapillomDose2")&" "&objRS1("VaccHPapillomDose3")%>
							<%If objRS1("VaccFlu")="Yes" then response.Write "<br>Flu "&objRS1("VaccFluDose1")%>
							<%If objRS1("VaccMumps")="Yes" then response.Write "<br>Mumps "&objRS1("VaccMumpsDose1")&" "&objRS1("VaccMumpsDose2")&" "&objRS1("VaccMumpsDose3")%>
							<%If objRS1("VaccMeasles")="Yes" then response.Write "<br>Measles "&objRS1("VaccMeaslesDose1")&" "&objRS1("VaccMeaslesDose2")&" "&objRS1("VaccMeaslesDose3")%>
							<%If objRS1("VaccRubella")="Yes" then response.Write "<br>Rubella "&objRS1("VaccRubellaDose1")&" "&objRS1("VaccRubellaDose2")&" "&objRS1("VaccRubellaDose3")%>
							<%If objRS1("VaccMeningo")="Yes" then response.Write "<br>Meningococcus "&objRS1("VaccMeningoDose1")&" "&objRS1("VaccMeningoDose2")&" "&objRS1("VaccMeningoDose3")%>
							<%If objRS1("VaccPneumovax")="Yes" then response.Write "<br>Pneumovax "&objRS1("VaccPneumovaxDose1")&" "&objRS1("VaccPneumovaxDose2")%>
							<%If objRS1("VaccTetDiph")="Yes" then response.Write "<br>Tetanus/Diphtheria "&objRS1("VaccTetDiphDose1")&" "&objRS1("VaccTetDiphDose2")&" "&objRS1("VaccTetDiphDose3")%>
							<%If objRS1("VaccPertussis")="Yes" then response.Write "<br>Pertussis "&objRS1("VaccPertussisDose1")&" "&objRS1("VaccPertussisDose2")&" "&objRS1("VaccPertussisDose3")%>
							<%If objRS1("VaccVaricella")="Yes" then response.Write "<br>Varicella "&objRS1("VaccVaricellaDose1")&" "&objRS1("VaccVaricellaDose2")%>
							<%If objRS1("VaccZoster")="Yes" then response.Write "<br>Zoster "&objRS1("VaccZosterDose1")%>
							<%If objRS1("VaccOther")="Yes" then response.Write "<br>"&objRS1("VaccOtherName")&" "&objRS1("VaccOtherDose1")&" "&objRS1("VaccOtherDose2")&" "&objRS1("VaccOtherDose3")%>
							&nbsp;</td>

						</TR>
					
					<%	End If			
					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing	
					
		End If%>


                    <%Set objCmd1 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS1 = Server.CreateObject("ADODB.recordset")

					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = "qAdditionalStudies"
					objCmd1.CommandType = adCmdStoredProc

					objParm1.Name = "IDReferral"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("Referral")

					objCmd1.Parameters.Append objParm1

					Set objRS1 = objCmd1.Execute%>

					

						<%Do While not objRS1.EOF%>
						<%if  objRS1("SortBy")<=0 or Len(objRS1("SortBy"))=0 or IsNull(objRS1("SortBy")) then %>
						<TR>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><%=objRS1("Study")&", "& objRS1("Other")%>&nbsp;</td>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox3" NAME="Checkbox1"></td>			
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><%=objRS1("StudyDate")%>&nbsp;</td>
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("Completed") Then Response.Write "CHECKED"%> ID="Checkbox4"></td>			
							<td align="center" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%> ><input type=checkbox  <% If objRS1("LDeferredFor") Then Response.Write "CHECKED"%> ID="Checkbox5"></td>			
							<td height="50" <% If objRS1("LDeferredFor") Then Response.Write "bgcolor=#dbdbdb"%>  ><%If Len(objRS1("Findings"))>0 then response.write Replace(objRS1("Findings"),vbCrLf,"<BR>")%>&nbsp;</td>

						</TR>
						<%end if %>
							<%objRS1.MoveNext
						Loop

					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing	%>

					</table>

				<%

					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing%>

					</p>

	</body>

</html>
