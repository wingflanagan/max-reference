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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

			<tr>
				
				<td valign="top" width="597">



					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVConf = '"& Cstr(Request.Form("txtHIVConf")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", CMVDNA = '" &Cstr(Request.Form("txtCMVDNA")) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBVDNA = '" &Cstr(Request.Form("txtHBVDNA")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCRIBA = '" &Cstr(Request.Form("txtHCRIBA")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", EBVDNA = '" &Cstr(Request.Form("txtEBVDNA")) & "'"
					strSQL = strSQL & ", HBPCR = '" &Cstr(Request.Form("txtHBPCR")) & "'"
					strSQL = strSQL & ", HBaT = '" &Cstr(Request.Form("txtHBaT")) & "'"

					strSQL = strSQL & ", HIVDisease = '"& Cstr(Request.Form("txtHIVDisease")) & "'"
					strSQL = strSQL & ", CMVDisease = '"& Cstr(Request.Form("txtCMVDisease")) & "'"
					strSQL = strSQL & ", CMVCulture = '"& Cstr(Request.Form("txtCMVCulture")) & "'"
					strSQL = strSQL & ", HBVDisease = '"& Cstr(Request.Form("txtHBVDisease")) & "'"
					strSQL = strSQL & ", HBVLHistology = '"& Cstr(Request.Form("txtHBVLHistology")) & "'"
					strSQL = strSQL & ", HCVLHistology = '"& Cstr(Request.Form("txtHCVLHistology")) & "'"
					strSQL = strSQL & ", HCVDisease = '"& Cstr(Request.Form("txtHCVDisease")) & "'"
					strSQL = strSQL & ", EBVDisease = '"& Cstr(Request.Form("txtEBVDisease")) & "'"
					strSQL = strSQL & ", HDdAb = '" &Cstr(Request.Form("txtHDdAb")) & "'"
					strSQL = strSQL & ", BKDisease = '"& Cstr(Request.Form("txtBKDisease")) & "'"
					strSQL = strSQL & ", BKKHistology = '"& Cstr(Request.Form("txtBKKHistology")) & "'"
					strSQL = strSQL & ", BKDNA = '" &Cstr(Request.Form("txtBKDNA")) & "'"
					strSQL = strSQL & ", BKUrine = '" &Cstr(Request.Form("txtBKUrine")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
		End If
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From FUVisits Where VisitID="&Request.QueryString("VID")&" " , oConn, 1, 3%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr><form action="serology.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
									<td width="25%" align="center"><font face="Arial Black">HIV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="45%"><input type=radio name=txtHIVDisease value="Yes" <% If objRS("HIVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtHIVDisease value="No" <% If objRS("HIVDisease")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtHIVDisease value="Unk" <% If objRS("HIVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>

								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Screening-Ab</td>
									<td><Select name=txtHIVScreening >
											<Option <% If objRS("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HIVScreening")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HIVScreening")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HIVScreening")="UNK/Cannot Disclose" or objRS("HIVScreening")="Unknown" or objRS("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HIVScreening")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Confirmation-RNA</td>
									<td><Select name=txtHIVConf >
											<Option <% If objRS("HIVConf")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HIVConf")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HIVConf")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HIVConf")="UNK/Cannot Disclose" or objRS("HIVConf")="Unknown" or objRS("HIVConf")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HIVConf")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								</Table>

							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="25%" align="center"><font face="Arial Black">CMV</font></td>
									<td  width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtCMVDisease value="Yes" <% If objRS("CMVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtCMVDisease value="No" <% If objRS("CMVDisease")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio name=txtCMVDisease value="Unk" <% If objRS("CMVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
								</td>

								</tr>
								<tr></tr>
								<tr>
									<td ></td>
									<td  bgcolor="#dbdbdb">IgG</td>
									<td><Select name=txtCMVIgG >
											<Option <% If objRS("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVIgG")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVIgG")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVIgG")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td><Select name=txtCMVIgM >
											<Option <% If objRS("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVIgM")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVIgM")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVIgM")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtCMVDNA >
											<Option <% If objRS("CMVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVDNA")="UNK/Cannot Disclose" or objRS("CMVDNA")="Unknown" or objRS("CMVDNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Culture</td>
									<td><Select name=txtCMVCulture >
											<Option <% If objRS("CMVCulture")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CMVCulture")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("CMVCulture")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("CMVCulture")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("CMVCulture")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>

								</Table>

							</td>
						</tr>

						<tr>
						<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="25%" align="center"><font face="Arial Black">HBV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtHBVDisease value="Yes" <% If objRS("HBVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtHBVDisease value="No" <% If objRS("HBVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtHBVDisease value="Unk" <% If objRS("HBVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>

								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Liver Histology</td>
									<td><Select name=txtHBVLHistology >
											<Option <% If objRS("HBVLHistology")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBVLHistology")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBVLHistology")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBVLHistology")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HBVLHistology")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											</Select></td>
								</tr>

								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Core Antibody</td>
									<td><Select name=txtHBcAb >
											<Option <% If objRS("HBcAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBcAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBcAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBcAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Surface Antigen</td>
									<td><Select name=txtHBsAg >
											<Option <% If objRS("HBsAg")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBsAg")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBsAg")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBsAg")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>

								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtHBVDNA >
											<Option <% If objRS("HBVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HBVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HBVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HBVDNA")="UNK/Cannot Disclose" or objRS("HBVDNA")="Unknown" or objRS("HBVDNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HBVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">PCR Quant</td>
									<td><input type=text name=txtHBPCR maxlength=50 size=10 value="<%=objRS("HBPCR")%>"></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">ab Titers</td>
									<td><input type=text name=txtHBaT maxlength=50 size=10 value="<%=objRS("HBaT")%>"></td>
								</tr>
								</Table>

							</td>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td align="center" width="25%"><font face="Arial Black">HCV</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtHCVDisease value="Yes" <% If objRS("HCVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtHCVDisease value="No" <% If objRS("HCVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtHCVDisease value="Unk" <% If objRS("HCVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Liver Histology</td>
									<td><Select name=txtHCVLHistology >
											<Option <% If objRS("HCVLHistology")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCVLHistology")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCVLHistology")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCVLHistology")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("HCVLHistology")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Antibody</td>
									<td><Select name=txtHCAb >
											<Option <% If objRS("HCAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCAb")="UNK/Cannot Disclose" or objRS("HCAb")="Unknown" or objRS("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">RIBA</td>
									<td><Select name=txtHCRIBA >
											<Option <% If objRS("HCRIBA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCRIBA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCRIBA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCRIBA")="UNK/Cannot Disclose" or objRS("HCRIBA")="Unknown" or objRS("HCRIBA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCRIBA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">HCV RNA</td>
									<td><Select name=txtHCVRNA >
											<Option <% If objRS("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HCVRNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HCVRNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HCVRNA")="UNK/Cannot Disclose" or objRS("HCVRNA")="Unknown" or objRS("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HCVRNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr></tr>
								</Table>

							</td>
						</tr>

						<tr>
							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="25%" align="center"><font face="Arial Black">HDV</font></td>
									<td width="45%" bgcolor="#dbdbdb">Delta Antibody</td>
									<td width="30%"><Select name=txtHDdAb >
											<Option <% If objRS("HDdAb")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("HDdAb")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("HDdAb")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("HDdAb")="UNK/Cannot Disclose" or objRS("HDdAb")="Unknown" or objRS("HDdAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("HDdAb")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>

								</Table>
							</td>

							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="40%" align="center"><font face="Arial Black">Epstein Barr Virus</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtEBVDisease value="Yes" <% If objRS("EBVDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtEBVDisease value="No" <% If objRS("EBVDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtEBVDisease value="Unk" <% If objRS("EBVDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgG</td>
									<td><Select name=txtEBVIgG >
											<Option <% If objRS("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVIgG")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVIgG")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVIgG")="UNK/Cannot Disclose" or objRS("EBVIgG")="Unknown" or objRS("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVIgG")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">IgM</td>
									<td><Select name=txtEBVIgM >
											<Option <% If objRS("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVIgM")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVIgM")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVIgM")="UNK/Cannot Disclose" or objRS("EBVIgM")="Cannot Disclose" or objRS("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVIgM")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtEBVDNA >
											<Option <% If objRS("EBVDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("EBVDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("EBVDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("EBVDNA")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("EBVDNA")="UNK/Cannot Disclose" or objRS("EBVDNA")="Cannot Disclose" or objRS("EBVDNA")="Unknown" then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("EBVDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								</Table>

							</td>
							<td>
							</td>
						</tr>
						<tr>
							<td>	</td>

							<td><Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="40%" align="center"><font face="Arial Black">BK Virus</font></td>
									<td width="32%" bgcolor="#dbdbdb">Clinical Disease</td>
									<td width="46%"><input type=radio name=txtBKDisease value="Yes" <% If objRS("BKDisease")="Yes" Then Response.Write "CHECKED"%>>Yes
									<input type=radio name=txtBKDisease value="No" <% If objRS("BKDisease")="No" Then Response.Write "CHECKED"%>>No
									<input type=radio name=txtBKDisease value="Unk" <% If objRS("BKDisease")="Unk" Then Response.Write "CHECKED"%>>Unk
									</td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Kidney Histology</td>
									<td><Select name=txtBKKHistology >
											<Option <% If objRS("BKKHistology")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BKKHistology")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("BKKHistology")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("BKKHistology")="Not Done" Then Response.Write "Selected"%>>Not Done
											<Option <% If objRS("BKKHistology")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">DNA</td>
									<td><Select name=txtBKDNA >
											<Option <% If objRS("BKDNA")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BKDNA")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("BKDNA")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("BKDNA")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("BKDNA")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>

								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Urine Cytology</td>
									<td><Select name=txtBKUrine >
											<Option <% If objRS("BKUrine")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("BKUrine")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS("BKUrine")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS("BKUrine")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK/Cannot Disclose
											<Option <% If objRS("BKUrine")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								</Table>

							</td>
							<td>
							</td>
						</tr>

						</table>
						<br>

					<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>
						<input type=submit name=btnSubmit value="Save">
					<%end If%>

						</form>


			<%


		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

