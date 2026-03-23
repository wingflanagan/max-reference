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
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL2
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


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  TxID, LiverType, KidneyType, PancreasType  from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the Op report of a Liver Recipient
' *******************************************************************************************************
		If Len(objRS4("LiverType"))>0 Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLBack"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><center><font face="Arial Black" color="#191995" >Operative Report</font></center>
						<hr color="#191995"></p>
							Date of Operations: <%=objRS("BacktableDate")%>
							<br>Recipient Information: <%=objRS("FirstName")&" "& objRS("LastName")%>
							<table ID="Table1">
							<tr><td>Pre-operation Diagnosis:</td>
								<td><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
									<%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%></td>
							</tr>
							<%If Len(objRS("OtherDx"))>0  Then%>
							<tr><td></td>
								<td><%=objRS("OtherDx")%></td>
							</tr>
							<%End If%>
							<%If Len(objRS("SecDx"))>0 or Len(objRS("SecDxSpecify"))>0 Then%>
							<tr><td></td>
								<td><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%></td>
							</tr>
							<%End If%>
							<tr><td>Post-operation Diagnosis:</td>
								<td><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
									<%=objRS("PostPrimDx")&" "& objRS("PostPrimDxSpecify")%></td>
							</tr>
							<%If Len(objRS("PostOtherDx"))>0  Then%>
							<tr><td></td>
								<td><%=objRS("PostOtherDx")%></td>
							</tr>
							<%End If%>
							<%If Len(objRS("PostSecDx"))>0 or Len(objRS("PostSecDxSpecify"))>0 Then%>
							<tr><td></td>
								<td><%=objRS("PostSecDx")&" "& objRS("PostSecDxSpecify")%></td>
							</tr>
							<%End If%>
							</table>
							<br>Procedure Performed: <%=Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)%>
							<%If Len(objRS("BacktableProc2"))>0 then%>
								<br><%=Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)%>
							<%End If%>	
							<br>Organ: liver
							<br>
							<br>Surgical team: 
							<br><%="Attending Surgeon: Dr. "&objRS("Surgeon1")%>,<%If objRS("BacktableAttendingPresent") Then response.Write " I was present for the entire procedure."%>
																				<%If objRS("BacktableAttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("BacktableScrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon3")%><%If objRS("BacktableScrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon4")%><%If objRS("BacktableScrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							
						<p><font face="Arial Black">Donor Data:</font>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("LCheck1")%> and <%=objRS("LCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("LCadaverUNOSID")%>. Cause of death: <%=objRS("DonorDeath")&" "&objRS("DonorDeathOther")%>; Age <%=objRS("LAge")%> years; <%=objRS("LGender")%>;
						 <% If objRS("BrainDeath") Then response.Write "Brain Death."%><% If objRS("Asystole") Then response.Write "Asystole."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						<br>Height <%=objRS("LHeight")%> cm., Weight <%=objRS("LWeight")%> kg.
						<br>A liver biopsy <% If objRS("LiverBiopsied")="Yes" Then %>
											was
											<%Else%>
											was not
											<%End If%>
											performed
						<% If objRS("LiverBiopsied")="Yes" Then%>
						<br>The results were as follows: Fat content <%=objRS("Fat")&"%"%> <% If objRS("Fibrosis")="Yes" Then response.write", Fibrosis present"%> <% If objRS("Lymphocyte")="Yes" Then response.write", Lymphocytic infiltrate"%>
						<%End If%>
						
									<br>Blood type: <%=objRS("LABO")&" "&objRS("LRh")%>
									<br>CMV Status: <%=objRS("LCMV")%>
									<br>EBV: <%=objRS("LEBV")%>
									<br>Hep C: <%=objRS("LHCV")%>
									<br>Hep B Surface Antigen: <%=objRS("LHBsAgV")%>
								
							<p ><font face="Arial Black">Donor Anatomy:</font>
							<%If objRS("LiverType")="Orthotopic Living Partial" or objRS("LiverType")="Heterotopic Living Partial" Then%>

										<br>The segments used were:
										<% If objRS("Segment1")="True" Then response.write"segment 1, "%>
										<% If objRS("Segment2")="True" Then response.write"segment 2, "%>
										<% If objRS("Segment3")="True" Then response.write"segment 3, "%>
										<% If objRS("Segment4")="True" Then response.write"segment 4, "%>
										<% If objRS("Segment5")="True" Then response.write"segment 5, "%>
										<% If objRS("Segment6")="True" Then response.write"segment 6, "%>
										<% If objRS("Segment7")="True" Then response.write"segment 7, "%>
										<% If objRS("Segment8")="True" Then response.write"segment 8 "%>
										<br>The technique is <%=objRS("PartialDonorProc")%>
										<br>Hepatic vein anatomy
										<% If objRS("HVALHep")="True" Then response.write"left hepatic, "%>
										<% If objRS("HVAMHep")="True" Then response.write"middle hepatic, "%>
										<% If objRS("HVARHep")="True" Then response.write"right hepatic, "%>
										<% If objRS("HVAAberrant")="True" Then response.write"aberrant right hepatic, "%>
										<% If objRS("HVAIVC")="True" Then response.write"IVC "%>
										<br>Hepatic artery anatomy:
										<% If objRS("PartialHAALHep")="True" Then response.write"left hepatic, "%>
										<% If objRS("PartialHAARHep")="True" Then response.write"right hepatic, "%>
										<% If objRS("PartialHAAOffLHep")="True" Then response.write"artery off left hepatic, "%>
										<% If objRS("PartialHAAOffRHep")="True" Then response.write"artery off right hepatic, "%>
										<% If objRS("PartialHAACommon")="True" Then response.write"common hepatic, "%>
										<% If objRS("PartialHAACeliac")="True" Then response.write"celiac trunk, "%>
										<% If objRS("PartialHAAOther")="True" Then response.write"other "%>
										<%If objRS("LOnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("LOnCarrelPatch")="No" Then%>
														  and  <%=objRS("LArteryReconstruct")%>
														  <%End If%>
										<%If objRS("LOnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>

										<br>Portal vein anatomy:
										<% If objRS("PVALeft")="True" Then response.write"left potal vein, "%>
										<% If objRS("PVARight")="True" Then response.write"right potal vein, "%>
										<% If objRS("PVAMain")="True" Then response.write"main potal vein "%>
										<br>Bile duct anatomy:
										<% If objRS("BDALeft")="True" Then response.write"left bile duct, "%>
										<% If objRS("BDARight")="True" Then response.write"right bile duct, "%>
										<% If objRS("BDAMain")="True" Then response.write"main bile duct, "%>
										<% If objRS("BDAOffLeft")="True" Then response.write"bill duct off left bile duct, "%>
										<% If objRS("BDAOffRight")="True" Then response.write"bill duct off right bile duct, "%>
										<% If objRS("BDAOther")="True" Then response.write"other "%>

							<%Else%>
										<br>Arterial anatomy:
										<% If objRS("WholeHAAConventional")="True" Then response.write"conventional, "%>
										<% If objRS("WholeHAAHepOff")="True" Then response.write"left hepatic off left gastric, "%>
										<% If objRS("WholeHAAAberrant")="True" Then response.write"aberrant right hepatic, "%>
										<% If objRS("WholeHAACeliom")="True" Then response.write"celiomesenteric, "%>
										<%=objRS("OtherHAA")%>
										<%If objRS("LOnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("LOnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>
							<%End If%>
						</p>
						<p><font face="Arial Black">Preservation Information:</font>
							<br>Organ Transplanted: Liver
							<br>Cold ischemia time: <%=objRS("LTotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("LWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("LAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("LTotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("LPreservSolution")&" "& objRS("LOtherSolution")%>
													
						<%strSQL2 = "Select * from VesselStorage Where UNOSID='"&objRS("LCadaverUNOSID")&"' and  (UsedByTxID =" & Request.Form("txtTxID")&") "
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open strSQL2, Oconn, 1, 3
					
						If not objRS2.EOF then%>
					<p><font face="Arial Black">Donor Vessel Used:</font>
					
						<%Do While not objRS2.EOF%>	
							<br>On <%=objRS2("UsedDate")%>, <%=objRS2("UsedCm")%>cm of <%=objRS2("Vessel")&" "&objRS2("OtherVessel")%> was used during the transplant procedure.
														
						<%objRS2.MoveNext
						Loop%>
					<%End If%>
						
							<p><font face="Arial Black">Donor Surgical Information:</font>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
						</p>
						<br><br><font face="Arial Black">Attendings signature</font>
						<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>

							
				<%	'Close and dereference database objects


					objRS2.Close
					Set objRS2 = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the Op report of a selected KP Recipient
' *******************************************************************************************************

		Else
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPBack"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><center><font face="Arial Black" color="#191995" >Operative Report</font></center>
						<hr color="#191995"></p>
							<br>Date of Operation: <%=objRS("BacktableDate")%>
							<br>Recipient Information: <%=objRS("FirstName")&" "& objRS("LastName")%>
										
							<table ID="Table2">
							<tr><td>Pre-operation Diagnosis:</td>
								<td><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
									<%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")%></td>
							</tr>
							<%If Len(objRS("OtherDx"))>0  Then%>
							<tr><td></td>
								<td><%=objRS("OtherDx")%></td>
							</tr>
							<%End If%>
							<%If Len(objRS("PPrimDx"))>0 or Len(objRS("PPrimDxSpecify"))>0 Then%>
							<tr><td></td>
								<td><%=objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%></td>
							</tr>
							<%End If%>
							<tr><td>Post-operation Diagnosis:</td>
								<td><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
									<%=objRS("PostPrimDx")&" "& objRS("PostPrimDxSpecify")%></td>
							</tr>
							<%If Len(objRS("PostOtherDx"))>0  Then%>
							<tr><td></td>
								<td><%=objRS("PostOtherDx")%></td>
							</tr>
							<%End If%>
							<%If Len(objRS("PostSecDx"))>0 or Len(objRS("PostSecDxSpecify"))>0 Then%>
							<tr><td></td>
								<td><%=objRS("PostSecDx")&" "& objRS("PostSecDxSpecify")%></td>
							</tr>
							<%End If%>
							</table>
							<br>Procedure Performed: <%=Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)%>
							<%If Len(objRS("BacktableProc2"))>0 then%>
								<br><%=Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)%>
							<%End If%>	
							<br>Organ: <%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
										Kidney/Pancreas
										<%ElseIf Len(objRS("KidneyType"))>0 Then %>
										Kidney
										<%ElseIf Len(objRS("PancreasType"))>0 Then %>
										Pancreas
										<%End If%>
							<br>
							<br>Surgical team: 
							<br><%="Attending Surgeon: Dr. "&objRS("Surgeon1")%>,<%If objRS("BacktableAttendingPresent") Then response.Write " I was present for the entire procedure."%>
																				<%If objRS("BacktableAttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("BacktableScrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon3")%><%If objRS("BacktableScrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon4")%><%If objRS("BacktableScrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>	
							
						<p><font face="Arial Black">Donor Data:</font>
						<%If Len(objRS("KidneyType"))>0 then%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("KCheck1")%> and <%=objRS("KCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("KCadaverUNOSID")&objRS("KLivingUNOSID")%>. <%If Len(objRS("KCadaverUNOSID"))>0  then response.Write "Cause of death: "&objRS("DonorDeath")&" "&objRS("DonorDeathOther")&"; "%> Age <%=objRS("KAge")%> years; <%=objRS("KGender")%>;
						 <% If objRS("BrainDeath") Then response.Write "Brain Death."%><% If objRS("Asystole") Then response.Write "Asystole."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						<br>Height <%=objRS("KHeight")%> cm., Weight <%=objRS("KWeight")%> kg.
						
						<%Else%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("PCheck1")%> and <%=objRS("PCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("PCadaverUNOSID")%>. Cause of death: <%=objRS("PDonorDeath")&" "&objRS("PDonorDeathOther")%>; Age <%=objRS("PAge")%> years; <%=objRS("PGender")%>;
						 <% If objRS("PBrainDeath") Then response.Write "Brain Death."%><% If objRS("PAsystole") Then response.Write "Asystole."%><% If objRS("PExpandedDonor") Then response.Write "Expanded Donor."%>
						<br>Height <%=objRS("PHeight")%> cm., Weight <%=objRS("PWeight")%> kg.
						<%End IF%>
						
								<%If Len(objRS("KidneyType"))>0 Then%>
									<br>Kidney Donor
									<br>Blood type: <%=objRS("KABO")&" "&objRS("KRh")%>
									<br>CMV Status: <%=objRS("KCMV")%>
									<br>EBV: <%=objRS("KEBV")%>
									<br>Hep C: <%=objRS("KHCV")%>
									<br>Hep B Surface Antigen: <%=objRS("KHBsAgV")%>
								
								<%End If%>
								<%If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then%>
									<br><br>Pancreas Donor
									<br>Blood type: <%=objRS("PABO")&" "&objRS("PRh")%>
									<br>CMV Status: <%=objRS("PCMV")%>
									<br>EBV: <%=objRS("PEBV")%>
									<br>Hep C: <%=objRS("PHCV")%>
									<br>Hep B Surface Antigen: <%=objRS("PHBsAgV")%>
								<%End If%>
								
							
						<p><font face="Arial Black">Donor Anatomy:</font>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br>Right Kidney:
								<%Else%>
								<br>Kidney:
								<%End IF%>
										<%=objRS("ArteryAnatomy")%> renal arterie(s)
										<%If objRS("OnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("OnCarrelPatch")="No" and not objRS("ArteryReconstruct")="Other" Then%>
														  and  <%=objRS("ArteryReconstruct")%>
														  <%End If%>
										<%If objRS("OnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>
										<br><%=objRS("VeinAnatomy")%> renal vein(s)
										<%If objRS("VeinAnatomy")>1 and not objRS("VeinReconstruct")="Other" Then%>
										 					<%=objRS("VeinReconstruct")%>
															<%End If%>
										<br><%=objRS("Ureter")%> ureter(s)
										<%If objRS("Ureter")>1 and not objRS("UreterReconstruct")="Other" Then%>
										 					<%=objRS("UreterReconstruct")%>
															<%End If%>

							<%End If%>

							<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
							<br>
							<br>Left Kidney: <%=objRS("2ndLArteryAnatomy")%> renal arterie(s)
										<%If objRS("2ndLOnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("2ndLOnCarrelPatch")="No" and not objRS("2ndLArteryReconstruct")="Other" Then%>
														  and  <%=objRS("2ndLArteryReconstruct")%>
														  <%End If%>
										<%If objRS("2ndLOnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>
										<br><%=objRS("2ndLVeinAnatomy")%> renal vein(s)
										<%If objRS("2ndLVeinAnatomy")>1 and not objRS("2ndLVeinReconstruct")="Other" Then%>
										 					<%=objRS("2ndLVeinReconstruct")%>
															<%End If%>
										<br><%=objRS("2ndLUreter")%> ureter(s)
										<%If objRS("2ndLUreter")>1 and not objRS("2ndLUreterReconstruct")="Other" Then%>
										 					<%=objRS("2ndLUreterReconstruct")%>
															<%End If%>
							<%End If%>

							<%If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then%>
							
							<br>
							<br>Pancreas:
										<%If objRS("SplenicArtery")="Yes" Then response.write"Splenic artery, "%>
										<%If objRS("GDA")="Yes" Then response.write"SMA, "%>
										<%If objRS("GDA")="No" and not objRS("GDAReconstruct")="Other" Then%>
															SMA <%=objRS("GDAReconstruct")%>
															<%End If%>
										<br><%If objRS("PortalVein")="Yes" Then response.write"Portal vein " else response.write"No portal vein "%>
										<%If objRS("VeinExtension")="Yes" Then response.write"with extension graft " else response.write"without extension graft "%>
										<%If Len(objRS("OtherVein"))>0 Then%>
													, <%=objRS("OtherVein")%>
															<%End If%>
										<br><%=objRS("DuctDrainage")%>
										<%If Len(objRS("OtherDuctDrainage"))>0 Then%>
													, <%=objRS("OtherDuctDrainage")%>
															<%End If%>
										drainage
							<%End If%>
						<p><font face="Arial Black">Preservation Information:</font>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<br>Organ Transplanted: <%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
														Right Kidney
														<%Else%>
														Kidney
														<%End IF%>
								<br>Cold ischemia time: <%=objRS("KTotalColdIschemia")%>
								<br>Warm ischemia time: <%=objRS("KWarmIschemiaTime")%>min
								<br>Anastomotic time: <%=objRS("KAnastomoticTime")%>min
								<br>Total ischemia time: <%=objRS("KTotalIschemiaTime")%>
								<br>Preservation type: <%=objRS("Preservation")%>
								<br>Preservation solution: <%=objRS("KPreservSolution")&" "& objRS("KOtherSolution")%>
							<%End If%>
							<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br><br>Organ Transplanted: Left Kidney
								<br>Cold ischemia time: <%=objRS("2ndLKTotalColdIschemia")%>
								<br>Warm ischemia time: <%=objRS("2ndLKWarmIschemiaTime")%>min
								<br>Anastomotic time: <%=objRS("2ndLKAnastomoticTime")%>min
								<br>Total ischemia time: <%=objRS("2ndLKTotalIschemiaTime")%>
								<br>Preservation type: <%=objRS("Preservation")%>
								<br>Preservation solution: <%=objRS("KPreservSolution")&" "& objRS("KOtherSolution")%>
								
							<%End If%>
							<%If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then%>
								
								<br><br>Organ Transplanted: Pancreas
								<br>Cold ischemia time: <%=objRS("PTotalColdIschemia")%>
								<br>Warm ischemia time: <%=objRS("PWarmIschemiaTime")%>min
								<br>Anastomotic time: <%=objRS("PAnastomoticTime")%>min
								<br>Total ischemia time: <%=objRS("PTotalIschemiaTime")%>
								<br>Preservation type: <%=objRS("Preservation")%>
								<br>Preservation solution: <%=objRS("PPreservSolution")&" "& objRS("POtherSolution")%>
								
							<%End If%>

						<%strSQL2 = "Select * from VesselStorage Where UNOSID='"&objRS("KCadaverUNOSID")&"' and  (UsedByTxID =" & Request.Form("txtTxID")&") "
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open strSQL2, Oconn, 1, 3
					
						If not objRS2.EOF then%>
					<p><font face="Arial Black">Donor Vessel Used:</font>
					
						<%Do While not objRS2.EOF%>	
							<br>On <%=objRS2("UsedDate")%>, <%=objRS2("UsedCm")%>cm of <%=objRS2("Vessel")&" "&objRS2("OtherVessel")%> was used during the transplant procedure.
														
						<%objRS2.MoveNext
						Loop%>
					<%End If%>
						<p><font face="Arial Black">Donor Surgical Information:</font>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
						</p>
						
							
						
						<br><font face="Arial Black">Attendings signature</font>
						<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>
						
							
						</p>
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
		End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
