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
					Dim strSQL2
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


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  TxID, LiverType, IntestineType,  KidneyType, PancreasType  from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the Op report of a Liver Recipient
' *******************************************************************************************************
		If Len(objRS4("LiverType"))>0 Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><center><font face="Arial Black" color="#191995" >Transplant Operative Report</font></center>
						</p>
						<p><hr color="#191995"></p>
						<p><font face="Arial Black">Transplant Surgery Note:</font>
							<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
							<br>Date of Transplant/1st Anastomosis: <%=objRS("LStartAnastomDateTime")%>
							<br >Location: University of Washington Medical Center
							<br>Recipient Information: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											DOB: <%=objRS("DOB")%>,
											Race: <%=objRS("Race")%>,
											Sex: <%=objRS("Gender")%>
							<table>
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
							<br>With the Following Risk Factors:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
										<%If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1-2" or objRS("Encephalopathy")="3-4" Then response.write"Encephalopathy, "%>
										<%If objRS("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl, "%>
										<%If objRS("UncontrolVB")="Yes"  Then response.write"Uncontrollable Variceal Bleeding,"%>
										<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
										<%If objRS("Ascites")="Yes" or objRS("Ascites")="Light"  Then response.write"Ascites,"%>
										<%If objRS("Obesity")="Yes"  Then response.write"Obesity,"%>
										<%If objRS("Ventilator")="Yes"  Then response.write"On Ventilator,"%>
										<%If objRS("TumorFound")="Yes"  Then response.write"Incidental Tumor found at time of Tx,"%>
										<%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
										<%If objRS("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis,"%>
										<%If objRS("Inotropes")="Yes"  Then response.write"Inotropes for Blood Pressure Support,"%>
										<%If objRS("Prothrombin")="Yes"  Then response.write"Prothrombin Time => 25 seconds,"%>
										<%If objRS("Dialysis")="Yes"  Then response.write"Dialysis,"%>
										<%If objRS("PrevNonFunct")="Yes"  Then response.write" Previous Primary Non-function post-tx,"%>
										<%If objRS("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis,"%>
										<%If objRS("TIPSS")="Yes"  Then response.write"TIPSS"%>
							<br>
							<p><font face="Arial Black">Procedures:</font>
							<br><%=objRS("LiverType")&" liver transplant"%>
										 <%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
										 <%End If%>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS1.EOF then
								If len(objRS1("Proc1"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc2"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
									<%if len(objRS1("Proc2Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc2Description")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc3"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
									<%if len(objRS1("Proc3Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc3Description")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								If len(objRS1("Proc4"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
									<%if len(objRS1("Proc4Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc4Description")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If Len(objRS1("Other"))>0 Then response.Write "<br>"&objRS1("Other")&"<br>Procedure details: "&objRS1("ProcOtherDescription")
								
							End If
							objRS1.Close
							Set objRS1 = Nothing%>
							<br>
							<p><font face="Arial Black">Surgical Team:</font>
							<br><%="Attending Surgeon: Dr. "&objRS("Surgeon1")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon3")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon4")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<p><font face="Arial Black">Anesthesia:</font>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>

						</p>
						</p>
						<p><font face="Arial Black">Donor Information:</font>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("LCheck1")%> and <%=objRS("LCheck2")%>.
						<%if objRS4("LiverType")="Orthotopic Living Partial" then%>
						    <br>UNOS Donor ID# is <%=objRS("LLivingUNOSID")%>. 
						    
						<%else %>
						    <br>UNOS Donor ID# is  <%=objRS("LCadaverUNOSID")%>. 
						     <% If objRS("BrainDeath") Then response.Write " Brain Death."%><% If objRS("Asystole") Then response.Write " DCD."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						
						<%end if %>
						
						 <%If objRS("LHighRiskDonorViral")="Yes" then response.Write " PHS increased risk donor: Yes."%>
						 <%If objRS("LHighRiskDonorViral")="No" then response.Write " PHS increased risk donor: No."%>
						<br>A liver biopsy <% If objRS("LiverBiopsied")="Yes" Then %>
											was
											<%Else%>
											was not
											<%End If%>
											performed
						<% If objRS("LiverBiopsied")="Yes" Then%>
						<br>The results were as follows: Fat content <%=objRS("Fat")&"%"%> <% If objRS("Fibrosis")="Yes" Then response.write", Fibrosis present"%> <% If objRS("Lymphocyte")="Yes" Then response.write", Lymphocytic infiltrate"%>
						<%End If%>
						<p><font face="Arial Black">Organ Donor Risk Factors:</font>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<p><font face="Arial Black">Preservation Information:</font>
							<br>Organ Transplanted: Liver
							<%if len(objRS("LDCDWarmIschemiaTime"))>0 then %>
							<br>DCD Warm ischemia time: <%=objRS("LDCDWarmIschemiaTime")%>min.
							<%end if %>
							<br>Cold ischemia time: <%=objRS("LTotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("LWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("LAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("LTotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("LPreservSolution")&" "& objRS("LOtherSolution")%>
													
						
						<p><font face="Arial Black">Donor Anatomy:</font>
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
							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<p><font face="Arial Black">Donor Surgical Information:</font>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
						</p>
						<%End If%>
						<%strSQL2 = "Select * from VesselStorage Where  (UsedByTxID ='" & Request.Form("txtTxID")&"') "
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open strSQL2, Oconn, 1, 3
					
						If not objRS2.EOF then%>
						<p><font face="Arial Black">Donor Vessel Used:</font>
					
						<%Do While not objRS2.EOF%>	
							<br>On <%=objRS2("UsedDate")%>, <%=objRS2("Vessel")&" "&objRS2("OtherVessel")%> from UNOS Donor ID# <%=objRS2("UNOSID")%>  was used during the transplant procedure.
							<br />I have verified that the vessels being used for this transplant recipient are from Donor ID <%=objRS2("UNOSID")%>. 
							<br />The donor's blood type and the recipient's blood type are blood type compatible.
							<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate.
							<br />Vessel recovery date was <%=objRS2("StorageDate") %>. Vessels used in this procedure are within 14 days of recovery. 							
						<%objRS2.MoveNext
						Loop%>
						<%End If
						objRS2.Close
						Set objRS2 = Nothing%>
						
						<p><font face="Arial Black">Surgical Information:</font>
							<br>Surgical incision: <%=objRS("LIncision")&" "& objRS("LOtherIncision")%>
							
							<%if len(objRS("LVeinManagt"))>0 then response.Write "<br>Hepatic vein management: "&objRS("LVeinManagt")%>
							<%if len(objRS("LArterialManagt"))>0 then response.Write "<br>Arterial management: "&objRS("LArterialManagt")%> <%If objRS("LArterialExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("LArterialExtensionGraft")="No" Then response.write" without extension graft "%>
							<%if len(objRS("LVenousManagt"))>0 then response.Write "<br>Portal vein management: "&objRS("LVenousManagt")%> <%If objRS("LVenousExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("LVenousExtensionGraft")="No" Then response.write" without extension graft "%>
							<%if len(objRS("BileManagt"))>0 then response.Write "<br>Bile Duct: "&objRS("BileManagt")%> <%If objRS("StentBileManagt")<>"None" Then response.write" with "&objRS("StentBileManagt")%>
							<%if len(objRS("IOpDialysis"))>0  then response.Write "<br>Intra-operative dialysis: "&objRS("IOpDialysis")&" "& objRS("IOpDialysisDetail")%>
							<%response.Write "<br>Graft reperfusion: "&objRS("LSpeedReperfusion")&" "& objRS("LLocationReperfusion")%>
							<br>Liver function at closing: <% if objRS("MakingBile")="Yes" Then response.write"making bile" else if objRS("MakingBile")="No" then response.write"Not making bile "%>
							
						<br>Findings: <%if len(objRS("ArteryFlow"))>0 then response.Write "Hepatic artery flow: "&objRS("ArteryFlow")&"ml/min, "%>
									<%if Len(objRS("VeinFlow"))>0 then response.Write "Portal vein flow: "&objRS("VeinFlow")&"l/min"%>
						<br>Abdominal: <%if Len(objRS("AscitesFinding"))>0 then response.Write objRS("AscitesFinding")&" liter(s) of ascites"%> 

						<br>Other findings:
									 <%If objRS("NormalFindings")="Yes" Then%>
									 Normal
									 <%else%>
									 <%=objRS("Findings")%>
									 <%end If%>

						<br>Complications: <%If objRS("YesComplications")="No" Then%>
									 None
									 <%else%>
									 <%=objRS("Complications")%>
									 <%end If%>
						<br>

						<br>Fluids Given: Crystalloid <%=objRS("Crystalloid")%>ccs, Colloid <%=objRS("Colloid")%>ccs, Mannitol <%=objRS("Mannitol")%>g
						<%if Len(objRS("EBL"))>0 then response.write "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"%>
							
							<br>Blood Products Given: PRBC <%=objRS("PRBC")%>ccs, Whole Blood <%=objRS("WholeBlood")%>ccs, FFP <%=objRS("FFP")%>ccs, Plts <%=objRS("Plts")%>ccs, Cell-Saver Blood <%=objRS("CellSaver")%>ccs, Cryoprecipitate <%=objRS("Cryoprecipit")%>ccs
							
						
						<%If objRS("Drains")="Yes" Then%>
							<br>Number of drains: <%=objRS("NumberDrains")%> drain(s), type: <%=objRS("TypeDrains")%>
							<%end If%>
						<%If Len(objRS("Abdomen"))>0 Then response.Write "<br>The abdomen was "&objRS("Abdomen")&". "%>	
						<%If objRS("PacksInAbd")="Yes" Then%>
							 <%=objRS("NumberPacks")%> pack(s) left in abdomen.
							<%end If%>
						<% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "<br>The sponge and needle count was correct."%> 	
						<% If objRS("SpongeNeedleCount")="No" Then Response.Write "<br>The sponge and needle count was not correct."%> 
						<% If Len(objRS("Specimen"))>0 Then Response.Write "<br>The following specimens were collected: "&objRS("Specimen")&"."%> 
						<br>Condition Leaving OR: <%=objRS("ConditionOR")%>, Disposition: <%=objRS("Disposition")%>


						</p>
						<p><font face="Arial Black">Protocols:</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then response.write"<br>None"%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Donor and Recipient Information:</font>
						
								<br>Liver Donor: 
									<br>Blood type: <%=objRS("LABO")&" "&objRS("LRh")%>
									<br>CMV Status: <%=objRS("LCMV")%>
									<br>Height: <%=objRS("LHeight")%>cm and Weight: <%=objRS("LWeight")%>kg
								<br><br>Recipient:
									<br>Blood type: <%=objRS("ABO")&" "&objRS("Rh")%>
									<br>CMV Status: <%If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then%>
														POSITIVE
														<%ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then%>
														NEGATIVE
														<%End If%>
													
									<br>Height: <%=objRS("TxHeight")%>cm and Weight: <%=objRS("TxWeight")%>kg
												
								
							<%Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRS("TxID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><font face="Arial Black">Plan of Care</font>
					<%End IF
					
					Do While not objRS2.EOF%>
					
					<%If objRS2("RequestType")="Consultation" Then Response.Write "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Transfer of Care" Then Response.Write "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then Response.Write "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")%>
						<%If Len(objRS2("Concern2"))>0 then response.Write ", "&objRS2("Concern2")%>
						<%If Len(objRS2("Concern3"))>0 then response.Write ", "&objRS2("Concern3")%>								
						<%If Len(objRS2("Concern4"))>0 then response.Write ", "&objRS2("Concern4")%>
						<%If Len(objRS2("Concern5"))>0 then response.Write ", "&objRS2("Concern5")%>								
						<%If Len(objRS2("Concern6"))>0 then response.Write ", "&objRS2("Concern6")%>
						<%If Len(objRS2("ConcernOther"))>0 then response.Write ", "&objRS2("ConcernOther")%>								
					
							<%objRS2.MoveNext
							Loop
							
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
						%>	
						
						<%If Len(objRS("SurgeonNote"))>0 Then%>
						<br><br><font face="Arial Black">Surgeon Note</font>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>
							
						<br><br><font face="Arial Black">Attendings signature</font>
						<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>

						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

						
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						
							
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					
	
' *******************************************************************************************************
' * Step1: Display the Op report of a Intestine Recipient
' *******************************************************************************************************
		ElseIf Len(objRS4("IntestineType"))>0 Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportIOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><center><font face="Arial Black" color="#191995" >Transplant Operative Report</font></center>
						</p>
						<p><hr color="#191995"></p>
						<p><font face="Arial Black">Transplant Surgery Note:</font>
							<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
							<br>Date of Transplant/1st Anastomosis: <%=objRS("IStartAnastomDateTime")%>
							<br >Location: University of Washington Medical Center
							<br>Recipient Information: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											DOB: <%=objRS("DOB")%>,
											Race: <%=objRS("Race")%>,
											Sex: <%=objRS("Gender")%>
							<table>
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
							<br>With the Following Risk Factors:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
										<%If objRS("Septicemia")="Yes"  Then response.write"Recent Septicemia, "%>
										<%If objRS("ExhaustedVA")="Yes"  Then response.write"Exhausted Vascular Access, "%>
										<%If objRS("NoFunctBowelSeg")="Yes"  Then response.write"Dilated/Non-functional Bowel Segments,"%>
										<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
										<%If objRS("Ascites")="Yes" or objRS("Ascites")="Light" Then response.write"Ascites,"%>
									    <%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
										
							<br>
							<p><font face="Arial Black">Procedures:</font>
							<br><%=objRS("IntestineType")&" transplant"%>
										 <%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
										 <%End If%>
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Proc1, Proc2, Proc3, Proc4,Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS1.EOF then
								If len(objRS1("Proc1"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc2"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc2Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc2Description")%>
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc3"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc3Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc3Description")%>
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								If len(objRS1("Proc4"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc4Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc4Description")%>
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If Len(objRS1("Other"))>0 Then response.Write "<br>"&objRS1("Other")&"<br>Procedure details: "&objRS1("ProcOtherDescription")
								
							End If
							objRS1.Close
							Set objRS1 = Nothing%>
							<br>
							<p><font face="Arial Black">Surgical Team:</font>
							<br><%="Attending Surgeon: Dr. "&objRS("Surgeon1")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon3")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon4")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<p><font face="Arial Black">Anesthesia:</font>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>

						</p>
						</p>
						<p><font face="Arial Black">Donor Information:</font>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("ICheck1")%> and <%=objRS("ICheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("ICadaverUNOSID")%>. 
						 <% If objRS("BrainDeath") Then response.Write " Brain Death."%><% If objRS("Asystole") Then response.Write " DCD."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						<%If objRS("IHighRiskDonorViral")="Yes" then response.Write " PHS increased risk donor: Yes."%>
						 <%If objRS("IHighRiskDonorViral")="No" then response.Write " PHS increased risk donor: No."%>
						<br>A intestine biopsy <% If objRS("IntestineBiopsied")="Yes" Then %>
											was
											<%Else%>
											was not
											<%End If%>
											performed
						<% If objRS("IntestineBiopsied")="Yes" Then%>
						<br>The results were as follows: Fat content <%=objRS("Fat")&"%"%> <% If objRS("Fibrosis")="Yes" Then response.write", Fibrosis present"%> <% If objRS("Lymphocyte")="Yes" Then response.write", Lymphocytic infiltrate"%>
						<%End If%>
						<p><font face="Arial Black">Organ Donor Risk Factors:</font>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<p><font face="Arial Black">Preservation Information:</font>
							<br>Organ Transplanted: Intestine
							<br>Cold ischemia time: <%=objRS("ITotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("IWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("IAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("ITotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("IPreservSolution")&" "& objRS("IOtherSolution")%>
													
						
						<p><font face="Arial Black">Donor Anatomy:</font>
						
										<br>Arterial anatomy:
										<% If objRS("WholeHAAConventional")="True" Then response.write"conventional, "%>
										<% If objRS("WholeHAAHepOff")="True" Then response.write"left hepatic off left gastric, "%>
										<% If objRS("WholeHAAAberrant")="True" Then response.write"aberrant right hepatic, "%>
										<% If objRS("WholeHAACeliom")="True" Then response.write"celiomesenteric, "%>
										<%=objRS("OtherHAA")%>
										<%If objRS("IOnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("IOnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>
							
						</p>
							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<p><font face="Arial Black">Donor Surgical Information:</font>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
						<%End If%>
						</p>
						<%strSQL2 = "Select * from VesselStorage Where  (UsedByTxID ='" & Request.Form("txtTxID")&"') "
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open strSQL2, Oconn, 1, 3
					
						If not objRS2.EOF then%>
						<p><font face="Arial Black">Donor Vessel Used:</font>
					
						<%Do While not objRS2.EOF%>	
							<br>On <%=objRS2("UsedDate")%>, <%=objRS2("Vessel")&" "&objRS2("OtherVessel")%> from UNOS Donor ID# <%=objRS2("UNOSID")%>  was used during the transplant procedure.
							<br />I have verified that the vessels being used for this transplant recipient are from Donor ID <%=objRS2("UNOSID")%>. 
							<br />The donor's blood type and the recipient's blood type are blood type compatible.
							<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate.
							<br />Vessel recovery date was <%=objRS2("StorageDate") %>. Vessels used in this procedure are within 14 days of recovery. 							
						<%objRS2.MoveNext
						Loop%>
						<%End If
						objRS2.Close
						Set objRS2 = Nothing%>
					
						<p><font face="Arial Black">Surgical Information:</font>
							<br>Surgical incision: <%=objRS("IIncision")&" "& objRS("IOtherIncision")%>
							
							<br>Intestine Venous Drainage: <%=objRS("IVenousDrainage")%>
						    <br>Native Viscera Venous Drainage: <%=objRS("VisceraVenousDrainage")%>
							<%response.Write "<br>Graft reperfusion: "&objRS("ISpeedReperfusion")&" "& objRS("ILocationReperfusion")%>
					
							
						
						<%if Len(objRS("AscitesFinding"))>0 then response.Write "<br>"&objRS("AscitesFinding")&" liter(s) of ascites"%> 

						<br>Other findings:
									 <%If objRS("NormalFindings")="Yes" Then%>
									 Normal
									 <%else%>
									 <%=objRS("Findings")%>
									 <%end If%>

						<br>Complications: <%If objRS("YesComplications")="No" Then%>
									 None
									 <%else%>
									 <%=objRS("Complications")%>
									 <%end If%>
						<br>

						<br>Fluids Given: Crystalloid <%=objRS("Crystalloid")%>ccs, Colloid <%=objRS("Colloid")%>ccs, Mannitol <%=objRS("Mannitol")%>g
						<%if Len(objRS("EBL"))>0 then response.write "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"%>
							
							<br>Blood Products Given: PRBC <%=objRS("PRBC")%>ccs, Whole Blood <%=objRS("WholeBlood")%>ccs, FFP <%=objRS("FFP")%>ccs, Plts <%=objRS("Plts")%>ccs, Cell-Saver Blood <%=objRS("CellSaver")%>ccs, Cryoprecipitate <%=objRS("Cryoprecipit")%>ccs
							
						
						<%If objRS("Drains")="Yes" Then%>
							<br>Number of drains: <%=objRS("NumberDrains")%> drain(s), type: <%=objRS("TypeDrains")%>
							<%end If%>
						<%If Len(objRS("Abdomen"))>0 Then response.Write "<br>The abdomen was "&objRS("Abdomen")&". "%>	
						<%If objRS("PacksInAbd")="Yes" Then%>
							 <%=objRS("NumberPacks")%> pack(s) left in abdomen.
							<%end If%>
						<% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "<br>The sponge and needle count was correct."%> 	
						<% If objRS("SpongeNeedleCount")="No" Then Response.Write "<br>The sponge and needle count was not correct."%> 
						<% If Len(objRS("Specimen"))>0 Then Response.Write "<br>The following specimens were collected: "&objRS("Specimen")&"."%> 
						<br>Condition Leaving OR: <%=objRS("ConditionOR")%>, Disposition: <%=objRS("Disposition")%>


						</p>
						<p><font face="Arial Black">Protocols:</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then response.write"<br>None"%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Donor and Recipient Information:</font>
						
								<br>Intestine Donor: 
									<br>Blood type: <%=objRS("IABO")&" "&objRS("IRh")%>
									<br>CMV Status: <%=objRS("ICMV")%>
									<br>Height: <%=objRS("IHeight")%>cm and Weight: <%=objRS("IWeight")%>kg
								<br><br>Recipient:
									<br>Blood type: <%=objRS("ABO")&" "&objRS("Rh")%>
									<br>CMV Status: <%If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then%>
														POSITIVE
														<%ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then%>
														NEGATIVE
														<%End If%>
													
									<br>Height: <%=objRS("TxHeight")%>cm and Weight: <%=objRS("TxWeight")%>kg
												
								
							<%Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRS("TxID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><font face="Arial Black">Plan of Care</font>
					<%End IF
					
					Do While not objRS2.EOF%>
					
					<%If objRS2("RequestType")="Consultation" Then Response.Write "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Transfer of Care" Then Response.Write "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then Response.Write "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")%>
						<%If Len(objRS2("Concern2"))>0 then response.Write ", "&objRS2("Concern2")%>
						<%If Len(objRS2("Concern3"))>0 then response.Write ", "&objRS2("Concern3")%>								
						<%If Len(objRS2("Concern4"))>0 then response.Write ", "&objRS2("Concern4")%>
						<%If Len(objRS2("Concern5"))>0 then response.Write ", "&objRS2("Concern5")%>								
						<%If Len(objRS2("Concern6"))>0 then response.Write ", "&objRS2("Concern6")%>
						<%If Len(objRS2("ConcernOther"))>0 then response.Write ", "&objRS2("ConcernOther")%>								
					
							<%objRS2.MoveNext
							Loop
							
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
						%>	
						
						<%If Len(objRS("SurgeonNote"))>0 Then%>
						<br><br><font face="Arial Black">Surgeon Note</font>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>
							
						<br><br><font face="Arial Black">Attendings signature</font>
						<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>

						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

						
							objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						
							
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				

' *******************************************************************************************************
' * Step2: Display the Op report of a selected KP Recipient
' *******************************************************************************************************
' *******************************************************************************************************
' * Note NO ISLET CELLS INFO SHOWN YET
' *******************************************************************************************************
		Else
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>


						<p><center><font face="Arial Black" color="#191995" >Transplant Operative Report</font></center>
						</p>
						<p><hr color="#191995"></p>
						<p><font face="Arial Black">Transplant Surgery Note:</font>
							<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
							<br>Date of Transplant/1st Anastomosis: <%=objRS("KStartAnastomDateTime")&" "&objRS("PStartAnastomDateTime")%>
							<br >Location: University of Washington Medical Center
							<br>Recipient Information: <%=objRS("FirstName")&" "& objRS("LastName")%>,
											Age: <%=objRS("RecipientAge")%> years,
											DOB: <%=objRS("DOB")%>,
											Race: <%=objRS("Race")%>,
											Sex: <%=objRS("Gender")%>
							<table>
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
							<%if objRS("Hosp90DaysPrior")="Yes" or objRS("Transferred")="Yes"  then%>
							<br>With the Following Risk Factors:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
							<%end If%>
							<br>
							<p><font face="Arial Black">Procedures:</font>
							<br><%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
										<%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%>
										<%ElseIf Len(objRS("KidneyType"))>0 Then %>
										<%="Kidney "&objRS("KidneyType")&" (V42.0)"%>
										<%ElseIf Len(objRS("PancreasType"))>0 Then %>
										<%="Pancreas "& objRS("PancreasType")&" (V42.83)"%>
										<%End If%>
										<%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
										 <%End If%>
										
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Proc1, Proc2, Proc3, Proc4, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription, Other from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS1.EOF then
								If len(objRS1("Proc1"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc2"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc2Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc2Description")%>
									
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS1("Proc3"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc3Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc3Description")%>
									
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								If len(objRS1("Proc4"))>0 then 
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>
								    <%if len(objRS1("Proc4Description"))>0 then  response.write "<br>Procedure details: "&objRS1("Proc4Description")%>
									
									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If Len(objRS1("Other"))>0 Then response.Write "<br>"&objRS1("Other")&"<br>Procedure details: "&objRS1("ProcOtherDescription")
								
							End If
							objRS1.Close
							Set objRS1 = Nothing%>
							<br>
							<p><font face="Arial Black">Surgical Team:</font>
							<br><%="Attending Surgeon: Dr. "&objRS("Surgeon1")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "Dr. "&objRS("Surgeon2")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon3")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>Dr. "&objRS("Surgeon4")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<p><font face="Arial Black">Anesthesia:</font>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>

						</p>
						<p><font face="Arial Black">Donor Information:</font>
						<%If Len(objRS("KidneyType"))>0 then%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("KCheck1")%> and <%=objRS("KCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("KCadaverUNOSID")&objRS("KLivingUNOSID")%>. 
						 <% If objRS("BrainDeath") Then response.Write " Brain Death."%><% If objRS("Asystole") Then response.Write " DCD."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						<%If objRS("KHighRiskDonorViral")="Yes" then response.Write " PHS increased risk donor: Yes."%>
						 <%If objRS("KHighRiskDonorViral")="No" then response.Write " PHS increased risk donor: No."%>
						<%Else%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("PCheck1")%> and <%=objRS("PCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("PCadaverUNOSID")%>. 
						 <% If objRS("PBrainDeath") Then response.Write " Brain Death."%><% If objRS("PAsystole") Then response.Write " DCD."%><% If objRS("PExpandedDonor") Then response.Write "Expanded Donor."%>
						<%End IF%>
						<p><font face="Arial Black">Organ Donor Risk Factors:</font>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<p><font face="Arial Black">Preservation Information:</font>
							
							<%If Len(objRS("KidneyType"))>0 Then%>
								<br>Organ Transplanted: <%if objRS("KidneyType")="Right&Left Cadaveric" Then%>
														Right Kidney
														<%Else%>
														<%=objRS("KidneyType")%>
														<%End IF%>
								<%if len(objRS("KDCDWarmIschemiaTime"))>0 then %>						
								<br>DCD Warm ischemia time: <%=objRS("KDCDWarmIschemiaTime")%>min
								<%end if %>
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

							
						<p><font face="Arial Black">Donor Anatomy:</font>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br>Right Kidney:
								<%Else%>
								<br>
								<%=objRS("KidneyType")%>:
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
										<%if Len(objRS("Ureter"))>0 then response.write "<br>"&objRS("Ureter")&" ureter(s)"%>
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
										<%if Len(objRS("2ndLUreter"))>0 then response.write "<br>"&objRS("2ndLUreter")&" ureter(s)"%>
									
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
						</p>
						
							
							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<p><font face="Arial Black">Donor Surgical Information:</font>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
							<%End If%>
							</p>
						<%strSQL2 = "Select * from VesselStorage Where   (UsedByTxID ='"& Request.Form("txtTxID")&"') "
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open strSQL2, Oconn, 1, 3
					
						If not objRS2.EOF then%>
						<p><font face="Arial Black">Donor Vessel Used:</font>
					
						<%Do While not objRS2.EOF%>	
							<br>On <%=objRS2("UsedDate")%>, <%=objRS2("Vessel")&" "&objRS2("OtherVessel")%> from UNOS Donor ID# <%=objRS2("UNOSID")%> was used during the transplant procedure.
							<br />I have verified that the vessels being used for this transplant recipient are from Donor ID <%=objRS2("UNOSID")%>. 
							<br />The donor's blood type and the recipient's blood type are blood type compatible.
							<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate.
							<br />Vessel recovery date was <%=objRS2("StorageDate") %>. Vessels used in this procedure are within 14 days of recovery. 							
						<%objRS2.MoveNext
						Loop%>
						<%End If
						objRS2.Close
						Set objRS2 = Nothing%>
					
							
						<p><font face="Arial Black">Surgical Information:</font>
							<br>Surgical incision: <%=objRS("KIncision")&" "& objRS("KOtherIncision")%>
						
								<%If Len(objRS("KidneyType"))>0 Then%>
								<br>Organ Transplanted: <%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
														Right Kidney
														<%Else%>
														<%=objRS("KidneyType")%>
														<%End IF%>
								<%If len(objRS("KGraftPlacement"))>0 then response.Write "<br>Graft placement: "&objRS("KGraftPlacement")%>
								<%if len(objRS("KOpTechnique"))>0 then response.Write "<br>Operative technique: "&objRS("KOpTechnique")%>
								<%if len(objRS("KArterialManagt"))>0 then response.Write "<br>Arterial management: "&objRS("KArterialManagt")%> <%If objRS("KArterialExtensionGraft")="Yes" Then response.write" with extension graft " else if objRS("KArterialExtensionGraft")="No" then response.write" without extension graft "%>
								<%if Len(objRS("KVenousManagt"))>0 then response.Write "<br>Venous management: "&objRS("KVenousManagt")%> <%If objRS("KVenousExtensionGraft")="Yes" Then response.write" with extension graft " else if objRS("KVenousExtensionGraft")="No" then response.write" without extension graft "%>
								<br>Ureter/Duct: <%=objRS("UreterManagt")&" "&objRS("OtherUreterManagt")%>
								<br>Graft reperfusion: <%=objRS("KSpeedReperfusion")&" "& objRS("KLocationReperfusion")%>
								<br>Kidney function at closing: <%If objRS("MakingUrine")="Yes" Then response.write"making urine " else If objRS("MakingUrine")="No" Then  response.write"not making urine "%>
								<%End If%>
								<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br><br>Organ Transplanted: Left Kidney
								<%If len(objRS("KGraftPlacement"))>0 then response.Write "<br>Graft placement: "&objRS("KGraftPlacement")%>
								<%if len(objRS("KOpTechnique"))>0 then response.Write "<br>Operative technique: "&objRS("KOpTechnique")%>
								<%if len(objRS("2ndLKArterialManagt"))>0 then response.Write "<br>Arterial management: "&objRS("2ndLKArterialManagt")%> <%If objRS("2ndLKArterialExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("2ndLKArterialExtensionGraft")="No" Then response.write" without extension graft "%>
								<%if Len(objRS("2ndLKVenousManagt"))>0 then response.Write "<br>Venous management: "&objRS("2ndLKVenousManagt")%> <%If objRS("2ndLKVenousExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("2ndLKVenousExtensionGraft")="No" Then response.write" without extension graft "%>
								<br>Ureter/Duct: <%=objRS("2ndLUreterManagt")&" "&objRS("2ndLOtherUreterManagt")%>
								<br>Graft reperfusion: <%=objRS("2ndLKSpeedReperfusion")&" "& objRS("2ndLKLocationReperfusion")%>
								<br>Left kidney function at closing: <%If objRS("2ndLMakingUrine")="Yes" Then response.write"making urine " else If objRS("2ndLMakingUrine")="No" Then response.write"not making urine "%>
								<%End If%>
								<%If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then%>
								
								<br><br>Organ Transplanted: Pancreas
								<%If len(objRS("PGraftPlacement"))>0 then response.Write "<br>Graft placement: "&objRS("PGraftPlacement")%>
								<%if len(objRS("POpTechnique"))>0 then response.Write "<br>Operative technique: "&objRS("POpTechnique")%>
								<%if len(objRS("PArterialManagt"))>0 then response.Write "<br>Arterial management: "&objRS("PArterialManagt")%> <%If objRS("PArterialExtensionGraft")="Yes" Then response.write" with extension graft " else if objRS("PArterialExtensionGraft")="No" then response.write" without extension graft "%>
								<%if Len(objRS("PVenousManagt"))>0 then response.Write "<br>Venous management: "&objRS("PVenousManagt")%> <%If objRS("PVenousExtensionGraft")="Yes" Then response.write" with extension graft " else if objRS("PVenousExtensionGraft")="No" then response.write" without extension graft "%>
								<br>Ureter/Duct: <%=objRS("UreterManagt")&" "&objRS("OtherUreterManagt")%>
								<br>Graft reperfusion: <%=objRS("PSpeedReperfusion")&" "& objRS("PLocationReperfusion")%>
								<br>Pancreas function at closing: <%If objRS("LessInsulinReq")="Yes" Then response.write"less insulin requirements" else If objRS("LessInsulinReq")="No" Then response.write"no less insulin requirements"%>
								
								<%End If%>

						<br>Findings: <%If objRS("NormalFindings")="Yes" Then%>
									 Normal
									 <%else%>
									 <%=objRS("Findings")%>
									 <%end If%>
						<br>Complications: <%If objRS("YesComplications")="No" Then%>
									 None
									 <%else%>
									 <%=objRS("Complications")%>
									 <%end If%>
						<br>
						 <%If Len(objRS("JStent"))>0 then response.Write "<br>Number of J-stents: "&objRS("JStent") %>
						 <%If objRS("StentToFoley")="Yes" then response.write " sutured to Foley" %>	
						 <%If Len(objRS("2ndJStent"))>0 then response.Write " + "&objRS("2ndJStent") %>		 
						 <%If objRS("2ndStentToFoley")="Yes" then response.write " sutured to Foley" %>		
						 <%If Len(objRS("FoleyRemovalDays"))>0 then response.write ", Foley removal plan in "&objRS("FoleyRemovalDays")&" post-op days." %>
						 				
						<br>
						<br>Fluids Given: Crystalloid <%=objRS("Crystalloid")%>ccs, Colloid <%=objRS("Colloid")%>ccs, Mannitol <%=objRS("Mannitol")%>g
						<%if Len(objRS("EBL"))>0 then response.write "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"%>
							
							<br>Blood Products Given: PRBC <%=objRS("PRBC")%>ccs, Whole Blood <%=objRS("WholeBlood")%>ccs, FFP <%=objRS("FFP")%>ccs, Plts <%=objRS("Plts")%>ccs, Cell-Saver Blood <%=objRS("CellSaver")%>ccs, Cryoprecipitate <%=objRS("Cryoprecipit")%>ccs
							
						
						<%If objRS("Drains")="Yes" Then%>
							<br>Number of drains: <%=objRS("NumberDrains")%> drain(s), type: <%=objRS("TypeDrains")%>
							<%end If%>
						<%If Len(objRS("Abdomen"))>0 Then response.Write "<br>The abdomen was "&objRS("Abdomen")&". "%>	
						<%If objRS("PacksInAbd")="Yes" Then%>
							 <%=objRS("NumberPacks")%> pack(s) left in abdomen.
							<%end If%>	
						<% If objRS("SpongeNeedleCount")="Yes" Then Response.Write "<br>The sponge and needle count was correct."%> 	
						<% If objRS("SpongeNeedleCount")="No" Then Response.Write "<br>The sponge and needle count was not correct."%> 
						<% If Len(objRS("Specimen"))>0 Then Response.Write "<br>The following specimens were collected: "&objRS("Specimen")&"."%> 
							
						<br>Condition Leaving OR: <%=objRS("ConditionOR")%>, Disposition: <%=objRS("Disposition")%>


						</p>
						<p><font face="Arial Black">Protocols:</font>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then response.write"<br>None"%>
						<%Do While Not objRS1.EOF%>
						<br>start on <%=objRS1("StartDate")&" "& objRS1("Type")&" "&objRS1("OtherType")&": "&objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("OtherMed")%>

						<%
						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						</p>
						<p><font face="Arial Black">Donor and Recipient Information:</font>
							<br>
								<%If Len(objRS("KidneyType"))>0 Then%>
								Kidney Donor
									<br>ABO: <%=objRS("KABO")&" "&objRS("KRh")%>
									<br>CMV Status: <%=objRS("KCMV")%>
									<br>HLA: A<%=objRS("KHLAA1")%> A<%=objRS("KHLAA2")%> B<%=objRS("KHLAB1")%> B<%=objRS("KHLAB2")%> DR<%=objRS("KHLADR1")%> DR<%=objRS("KHLADR2")%>
									<br>Height: <%=objRS("KHeight")%>cm
									<br>Weight: <%=objRS("KWeight")%>kg
								
								<%End If%>
								<%If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then%>
								
								<br>Pancreas Donor
									<br>ABO: <%=objRS("PABO")&" "&objRS("PRh")%>
									<br>CMV Status: <%=objRS("PCMV")%>
									<br>HLA: A<%=objRS("PHLAA1")%> A<%=objRS("PHLAA2")%> B<%=objRS("PHLAB1")%> B<%=objRS("PHLAB2")%> DR<%=objRS("PHLADR1")%> DR<%=objRS("PHLADR2")%>
									<br>Height: <%=objRS("PHeight")%>cm
									<br>Weight: <%=objRS("PWeight")%>kg
								<%End If%>
								<br>Recipient
									<br>ABO: <%=objRS("ABO")&" "&objRS("Rh")%>
									<br>CMV Status: <%If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then%>
														POS
														<%ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then%>
														NEG
														<%End If%>
													
									<br>HLA: A<%=objRS("HLAA1")%> A<%=objRS("HLAA2")%> B<%=objRS("HLAB1")%> B<%=objRS("HLAB2")%> DR<%=objRS("HLADR1")%> DR<%=objRS("HLADR2")%>
									<br>Height: <%=objRS("TxHeight")%>cm
									<br>Weight: <%=objRS("TxWeight")%>kg
								
						<%Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRS("TxID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><font face="Arial Black">Plan of Care</font>
					<%End IF
					
					Do While not objRS2.EOF%>
					
					<%If objRS2("RequestType")="Consultation" Then Response.Write "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Transfer of Care" Then Response.Write "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")%>
					<%If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then Response.Write "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")%>
						<%If Len(objRS2("Concern2"))>0 then response.Write ", "&objRS2("Concern2")%>
						<%If Len(objRS2("Concern3"))>0 then response.Write ", "&objRS2("Concern3")%>								
						<%If Len(objRS2("Concern4"))>0 then response.Write ", "&objRS2("Concern4")%>
						<%If Len(objRS2("Concern5"))>0 then response.Write ", "&objRS2("Concern5")%>								
						<%If Len(objRS2("Concern6"))>0 then response.Write ", "&objRS2("Concern6")%>
						<%If Len(objRS2("ConcernOther"))>0 then response.Write ", "&objRS2("ConcernOther")%>								
					
							<%objRS2.MoveNext
							Loop
							
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
						%>	
						<%If Len(objRS("SurgeonNote"))>0 Then%>
						<br><br><font face="Arial Black">Surgeon Note</font>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>
						<br><br><font face="Arial Black">Attendings signature</font>
						<br><%if Len(objRS("Surgeon1"))>0 then response.write "Dr. "&objRS("Surgeon1")%>
						<br>Today's Date/Time: <%=Date&" "&Time%>

						<p><font face="Arial Black">Referring Physicians</font>

						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute

							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<%if objRS1("Referring")="True" and objRS1("Inactive")="False" then%>
							<br>Referring physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("PCP")="True" and objRS1("Inactive")="False" then%>
							<br>Primary care physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If%>

							<%if objRS1("Referring")="False" and objRS1("PCP")="False" and objRS1("Inactive")="False" then%>
							<br>Other physician:
							<%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&", "&objRS1("Specialty")%> Phone: <%=objRS1("Phone")%> Fax: <%=objRS1("Fax")%>
							<%End If

								objRS1.MoveNext


							Loop%>


							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>

							</p>

						
							
				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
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
