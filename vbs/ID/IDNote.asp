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
					Dim MindRS1
					Dim MindRS
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qIDClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>

					<p><font face="Arial Black" color="#191995" >Transplant Clinic Note For Infectious Disease</font>
						<br>
						<hr color="#191995">
						<p><font face="Arial Black">Patient Information</font>
							<br>Name: <%=objRS2("FirstName")&" "& objRS2("LastName")%>,
											Age: <%=objRS2("PatientAge")%> years,
											Sex: <%=objRS2("Gender")%>
							<br>U#: <%=objRS2("HospitalNum")%>
					<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='QFINT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
					<br>
					<br><font face="Arial Black">TB Assessment</font>
					<%If Len(objRS("TBDx"))>0 then response.Write "<br>Prior TB Diagnosis: "&objRS("TBDx")%>
					<%If Len(objRS("TBExpose"))>0 then response.Write "<br>TB Exposure: "&objRS("TBExpose")%>
					<br>PPD Skin test done: <%=objRS("PPDSkin")%> <%if Len(objRS("PPDSkinDate"))>0 then response.Write ". Done on "&objRS("PPDSkinDate")&", result: "&objRS("PPDSkinResult")&" "&objRS("PPDSkinDetail")%>


					<%MindRS.Close
					Set MindRS = Nothing%>


					<br><br><font face="Arial Black">Other Infectious Risks</font>
					<%if Len(objRS("HxInfections"))>0 then response.Write "<br>History of unusual or severe recurrent or chronic infections: "&objRS("HxInfections")%>
					<%if Len(objRS("Granulomatous"))>0 then response.Write "<br>Radiology evidence of prior granulomatous disease: "&objRS("Granulomatous")%>
					<%if Len(objRS("ToInfectLocation"))>0 then response.Write "<br>Birth/residence or travel to Africa, Middle East, South or Central America: "&objRS("ToInfectLocation")%>
					<%If len(objRS("OtherID"))>0 then%>
					<br><%=objRS("OtherID")%>
					<%end If%>
					<br><br>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr>
									<td width="15%" ><font face="Arial Black">Serology</font></td>
									<td width="15%"  ></td>
									<td width="10%"  ></td>
									<td width="15%" ><i>Lab Date</i></td>
									<td width="45%" ><i>Result</i></td>

					</tr>
					</table>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr>
						<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='QFINT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">TB Test</font>&nbsp;</td>
									<td width="15%"  bgcolor="#dbdbdb">Quantiferon&nbsp;</td>
									<td width="10%"><%=objRS("Quantiferon")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

								<tr></tr>
								<tr>
									<td >&nbsp;</td>
									<td bgcolor="#dbdbdb">TSpot&nbsp;</td>
									<td ><%=objRS("TSpotTB")%>	&nbsp;</td>
									<td width="15%" >&nbsp;</td>
									<td width="45%" >&nbsp;</td>
								</tr>
								</Table>
							&nbsp;</td>
							</tr>
						<tr>
						<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='H12ER' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
						<td>  <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HIV</font>&nbsp;</td>
									<td width="15%"  bgcolor="#dbdbdb">HIV1&2 EIA&nbsp;</td>
									<td width="10%"><%=objRS("HIVScreening")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

							<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='H1WR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
								<tr></tr>
								<tr>
									<td >&nbsp;</td>
									<td bgcolor="#dbdbdb">Western Blot&nbsp;</td>
									<td ><%=objRS("HIVWBlot")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>

							<%MindRS.Close
							Set MindRS = Nothing%>

							<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HRRSLT' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
								<tr></tr>
								<tr>
									<td >&nbsp;</td>
									<td bgcolor="#dbdbdb">RNA&nbsp;</td>
									<td ><%=objRS("HIVRNA")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								</Table>
							&nbsp;</td>
							</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">

								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='CMVRES' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
						%>
								<tr>
									<td width="15%"  align="center"><font face="Arial Black">CMV</font>&nbsp;</td>
									<td width="15%"   bgcolor="#dbdbdb">Antibody&nbsp;</td>
									<td  width="10%"><%=objRS("CMVAb")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<tr>
									<td >&nbsp;</td>
									<td  bgcolor="#dbdbdb"><font color="Purple">IgG&nbsp;</td>
									<td><%=objRS("CMVIgG")%>&nbsp;</td>
									<td width="15%" >&nbsp;</td>
									<td width="45%" >&nbsp;</td>
								</tr>
								<tr></tr>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb"><font color="Purple">IgM&nbsp;</td>
									<td><%=objRS("CMVIgM")%>&nbsp;</td>
									<td width="15%" >&nbsp;</td>
									<td width="45%" >&nbsp;</td>
								</tr>

								</Table>
							&nbsp;</td>
							</tr>
							<tr>
							<td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
									<tr>
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HA' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<td width="15%" align="center"><font face="Arial Black">HAV</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Antibody&nbsp;</td>
									<td width="10%"><%=objRS("HAV")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							&nbsp;</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table8">
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='BCAB' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HBV</font>&nbsp;</td>
									<td width="15%"  bgcolor="#dbdbdb"><font color="Purple">Core Antibody&nbsp;</td>
									<td width="10%"><%=objRS("HBcAb")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HBAG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb"><font color="Purple">Surface Antigen&nbsp;</td>
									<td><%=objRS("HBsAg")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

							<tr></tr>
							<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='BSAB' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td align="center">&nbsp;</td>
									<td bgcolor="#dbdbdb">Surface Antibody&nbsp;</td>
									<td><%=objRS("HBsAb")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>

								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm FROM vw_lab_batt_result_mcode WHERE  test_mcode ='IUAB' and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">Antibody Titer&nbsp;</td>
									<td><%=objRS("HBaT")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("result")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HEAG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">E Antigen&nbsp;</td>
									<td><%=objRS("HBeAg")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HBVPQR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">PCR Quant&nbsp;</td>
									<td><%=objRS("HBPCR")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

								</Table>
							&nbsp;</td>
							</tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
								<tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HCABR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<td align="center" width="15%"><font face="Arial Black">HCV</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">Antibody&nbsp;</td>
									<td width="10%"><%=objRS("HCAb")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HCQNI' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">HCV RNA&nbsp;</td>
									<td><%=objRS("HCVRNA")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								</Table>
							&nbsp;</td>
							</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVIGG' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">EBV</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb"><font color="Purple">IgG&nbsp;</td>
									<td width="10%"><%=objRS("EBVIgG")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<tr></tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVIGM' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">IgM&nbsp;</td>
									<td><%=objRS("EBVIgM")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<tr></tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='EBVNA' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<td>&nbsp;</td>
									<td bgcolor="#dbdbdb">Nuclear Antibody&nbsp;</td>
									<td><%=objRS("EBVNA")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							&nbsp;</td></tr>
							<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HSWBR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">HSV</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Type I&nbsp;</td>
									<td width="10%"><%=objRS("HSV1")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='HSWBR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td >&nbsp;</td>
									<td  bgcolor="#dbdbdb">Type II&nbsp;</td>
									<td ><%=objRS("HSV2")%>	&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>

								</Table>
							&nbsp;</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RPR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">Syphilis</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">RPR&nbsp;</td>
									<td width="10%"><%=objRS("RPR")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>

									<tr></tr>
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='SYPHGI' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center">&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Antibody EIA&nbsp;</td>
									<td width="10%"><%=objRS("SyphEIA")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<tr>
									<td width="15%" align="center">&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">VDRL&nbsp;</td>
									<td width="10%"><%=objRS("VDRL")%>&nbsp;</td>
									<td width="15%">&nbsp;</td>
									<td width="45%" >&nbsp;</td>
								</tr>
								<tr></tr>
								<tr>
									<td width="15%" align="center">&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">VDRL Titer&nbsp;</td>
									<td width="10%"><%=objRS("VDRLT")%>&nbsp;</td>
									<td width="15%">&nbsp;</td>
									<td width="45%" >&nbsp;</td>
								</tr>
								</tr>


								</table>
							&nbsp;</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table15">
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='VZS' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<%Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='IN15' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Varicella</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">VZV&nbsp;</td>
									<td width="10%"><%=objRS("VZV")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%><%If not MindRS1.EOF then response.Write ". "&MindRS1("lab_result_txt")%></i></font>&nbsp;</td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
							<%MindRS1.Close
							Set MindRS1 = Nothing%>
								</table>
							&nbsp;</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table16">
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='MPISR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td width="15%" align="center"><font face="Arial Black">MMR</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Mumps&nbsp;</td>
									<td width="10%" ><%=objRS("Mumps")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
							<tr></tr>
									<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RBISR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Measles(Rubeola)&nbsp;</td>
									<td width="10%"><%=objRS("Rubeola")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>


								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RUAS' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Rubella(German Measles)&nbsp;</td>
									<td width="10%"><%=objRS("Rubella")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								</Table>
							&nbsp;</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode in ('TXIS','TXGE','TOXOGI') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Toxoplasma</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">IgG&nbsp;</td>
									<td width="10%"><%=objRS("Toxoplasma")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
								</table>
							&nbsp;</td></tr>
							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RHTLVC' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">HTLV</font>&nbsp;</td>
									<td width="15%" bgcolor="#dbdbdb">Western Blot&nbsp;</td>
									<td width="10%"><%=objRS("HTLV")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
								</table>
							</td></tr>

							<tr><td>
									<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table18">
								<%Set MindRS =conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RSTR2G' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Strongyloides</font></td>
									<td width="15%" bgcolor="#dbdbdb">Antibody</td>
									<td width="10%"><%=objRS("StrongylAb")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i></font>&nbsp;</td>
									</tr>
									<%MindRS.Close
							Set MindRS = Nothing%>
								</table>
							</td></tr>

						<tr>
							<td>
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table21">
								<tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RCOCCF' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
									<tr>
									<td width="15%" align="center"><font face="Arial Black">Coccidioides</font></td>
									<td width="15%" bgcolor="#dbdbdb">Ab by CF</td>
									<td width="10%"><%=objRS("CoccidiCF")%>&nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i>&nbsp;</font></td>
								</tr>
								<%MindRS.Close
							Set MindRS = Nothing%>
								<tr></tr>
								<%Set MindRS = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode ='RCOCID' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")
									%>
								<tr>
									<td></td>
									<td bgcolor="#dbdbdb">Ab by ID</td>
									<td><%=objRS("CoccidiID")%> &nbsp;</td>
									<td width="15%" ><i><%If not MindRS.EOF then response.Write Left(MindRS("collect_dttm"),10)%></i>&nbsp;</td>
									<td width="45%" ><font size=-2><i><%If not MindRS.EOF then response.Write MindRS("lab_result_txt")%></i>&nbsp;</font></td>
								</tr>
								</Table>
							</td>
							</tr>
							<%MindRS.Close
							Set MindRS = Nothing%>

						</table>

					<br>

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td ><font face="Arial Black">Vaccinations </font></td>
							<td ><i>Dose 1</i></td>
							<td ><i>Dose 2</i></td>
							<td ><i>Dose 3</i></td>
						</tr>
						<tr>

							<td width="22%">Hepatitis A: <%=objRS("VaccHepA")%></td>
							<td  width="15%" ><%=objRS("VaccHepADose1")%></td>
							<td  width="15%" ><%=objRS("VaccHepADose2")%></td>
							<td  width="15%" ><%=objRS("VaccHepADose3")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td >Hepatitis B: <%=objRS("VaccHepB")%></td>
							<td ><%=objRS("VaccHepBDose1")%></td>
							<td ><%=objRS("VaccHepBDose2")%></td>
							<td ><%=objRS("VaccHepBDose3")%></td>
						</tr>
						<tr>
							<td ></td>
							<td colspan="3" ><%=objRS("VaccHepBComment")%></td>

						</tr>

						<tr></tr>
						<tr>
							<td >Influenza: <%=objRS("VaccFlu")%> </td>
							<td ><%=objRS("VaccFluDose1")%></td>
							<td ></td>
							<td ></td>
						</tr>


						<tr></tr>
						<tr>
							<td >Mumps: <%=objRS("VaccMumps")%></td>
							<td><%=objRS("VaccMumpsDose1")%></td>
							<td ><%=objRS("VaccMumpsDose2")%></td>
							<td ><%=objRS("VaccMumpsDose3")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td>Measles: <%=objRS("VaccMeasles")%></td>
							<td ><%=objRS("VaccMeaslesDose1")%></td>
							<td ><%=objRS("VaccMeaslesDose2")%></td>
							<td ><%=objRS("VaccMeaslesDose3")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td>Rubella: <%=objRS("VaccRubella")%></td>
							<td ><%=objRS("VaccRubellaDose1")%></td>
							<td ><%=objRS("VaccRubellaDose2")%></td>
							<td ><%=objRS("VaccRubellaDose3")%></td>
						</tr>

						<tr></tr>
						<tr>
							<td>Pneumovax: <%=objRS("VaccPneumovax")%></td>
							<td ><%=objRS("VaccPneumovaxDose1")%></td>
							<td ><%=objRS("VaccPneumovaxDose2")%></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td>Prevnar: <%=objRS("VaccPrevnar")%></td>
							<td ><%=objRS("VaccPrevnarDose1")%></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td>Tetanus/Diphtheria: <%=objRS("VaccTetDiph")%></td>
							<td ><%=objRS("VaccTetDiphDose1")%></td>
							<td ><%=objRS("VaccTetDiphDose2")%></td>
							<td ><%=objRS("VaccTetDiphDose3")%></td>
						</tr>

						<tr></tr>
						<tr>
							<td>Pertussis: <%=objRS("VaccPertussis")%></td>
							<td ><%=objRS("VaccPertussisDose1")%></td>
							<td ><%=objRS("VaccPertussisDose2")%></td>
							<td ><%=objRS("VaccPertussisDose3")%></td>
						</tr>
						<tr></tr>
						<tr>
							<td>Varicella: <%=objRS("VaccVaricella")%></td>
							<td><%=objRS("VaccVaricellaDose1")%></td>
							<td ><%=objRS("VaccVaricellaDose2")%></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td >Zoster:<%=objRS("VaccZoster")%></td>
							<td ><%=objRS("VaccZosterDose1")%></td>
							<td ></td>
							<td ></td>
						</tr>
						<%if len(objRS("VaccOtherName"))>0 then%>
						<tr></tr>
						<tr>
							<td><%=objRS("VaccOtherName")%>: <%=objRS("VaccOther")%></td>
							<td ><%=objRS("VaccOtherDose1")%></td>
							<td ><%=objRS("VaccOtherDose2")%></td>
							<td ><%=objRS("VaccOtherDose3")%></td>
						</tr>
						<%end If%>
					</table>


				<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		conn_mind.Close
		Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing%>

	</body>

</html>
