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
	<style>
	.break { page-break-before: always; }
	</style>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS3
					Dim objCmd3
					Dim strSQL2

					Dim objCmd2
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim patno
					Dim note
					Dim myMail
					Dim ProviderSection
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

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  TxID, LiverType,IntestineType, KidneyType, PancreasType  from Transplants where TxID=" &Request.QueryString("Tx")&" ", Oconn, 1, 3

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
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute



			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", BacktableAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", BacktableAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("BacktableAuthenticatedDate"))>0 then
					strSQL = strSQL & ", BacktableReAuthent = 1 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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

			

				objRS.Requery
			'Create the Mindscape note
				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If objRS("BacktableReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>"

				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Service date: "&objRS("BacktableDate")
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><b>RECIPIENT INFORMATION</b>"
				note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
				note = note &"<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>"
				note = note &"<br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("PrimDx"))>0 then note = note &Mid(objRS("PrimDx"),7, Len(objRS("PrimDx")))
				
				If Len(objRS("OtherDx"))>0  Then note = note &"<br>"&objRS("OtherDx")
				If Len(objRS("SecDx"))>0 Then
				note = note &"<br>"
				if len(objRS("SecDx"))>0 then note = note &Mid(objRS("SecDx"),7,Len(objRS("SecDx")))
				
				End If
				note = note &"<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b><br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("PostPrimDx"))>0 then note = note &Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))
				
				If Len(objRS("PostOtherDx"))>0 Then
					note = note &"<br>"&objRS("PostOtherDx")
				End If
				If Len(objRS("PostSecDx"))>0 Then
				note = note &"<br>"
				If Len(objRS("PostSecDx"))>0 then note = note &Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))
				
				End If
				note = note &"<br><br><b>PROCEDURE(s) PERFORMED</b>"
				note = note &"<br>"&Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)
				If Len(objRS("BacktableProc2"))>0 then note = note &"<br>"&Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)
                If Len(objRS("BacktableProc3"))>0 then note = note &"<br>"&Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)
                If Len(objRS("BacktableProc4"))>0 then note = note &"<br>"&Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)
                If Len(objRS("BacktableProcOther"))>0 then note = note &"<br>"&objRS("BacktableProcOther")

				note = note &"<br>Organ: liver<br>"

				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>"&objRS("MDTitle")&": "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&", "
				If objRS("BacktableAttendingPresent") Then note = note & "I was present for the entire procedure."
				If objRS("BacktableAttendingPresent")=False Then note = note & "I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("BacktableScrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("BacktableScrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("BacktableScrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If

				note = note &"<br><br><b>DONOR DATA</b>"
				note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("LCheck1")&" and "&objRS("LCheck2")&"."
				note = note &"<br>UNOS Donor ID# is  "&objRS("LCadaverUNOSID")&". "
				If objRS("BrainDeath") Then note = note & " Brain Death."
				If objRS("Asystole") Then note = note & " DCD."
				If objRS("ExpandedDonor") Then note = note & "Expanded Donor."
				If objRS("LHighRiskDonorViral")="Yes" then note = note & " PHS increased risk donor: Yes."
				If objRS("LHighRiskDonorViral")="No" then note = note & " PHS increased risk donor: No."
				
				note = note &"<br>A liver biopsy "
				If objRS("LiverBiopsied")="Yes" Then
								note = note &"was"
						Else
								note = note &"was not"
				End If
				note = note &" performed."
				If objRS("LiverBiopsied")="Yes" Then
						note = note &"<br>The results were as follows: Fat content "&objRS("Fat")&"%"
						 If objRS("Fibrosis")="Yes" Then note = note &", Fibrosis present"
						 If objRS("Lymphocyte")="Yes" Then note = note &", Lymphocytic infiltrate"
				End If
				note = note &"<br>Blood type: "&objRS("LABO")&" "&objRS("LRh")
				note = note &"<br>CMV Status: "&objRS("LCMV")
				note = note &"<br>EBV: "&objRS("LEBV")
				note = note &"<br>Hep C: "&objRS("LHCV")
				note = note &"<br>Hep B Surface Antigen: "&objRS("LHBsAgV")

				note = note &"<br>"

				note = note &"<br><b>DONOR ANATOMY</b>"
				If objRS("LiverType")="Orthotopic Living Partial" or objRS("LiverType")="Heterotopic Living Partial" Then

								note = note &"<br>The segments used were: "
								If objRS("Segment1")="True" Then note = note &"segment 1, "
										 If objRS("Segment2")="True" Then note = note &"segment 2, "
										 If objRS("Segment3")="True" Then note = note &"segment 3, "
										 If objRS("Segment4")="True" Then note = note &"segment 4, "
										 If objRS("Segment5")="True" Then note = note &"segment 5, "
										 If objRS("Segment6")="True" Then note = note &"segment 6, "
										 If objRS("Segment7")="True" Then note = note &"segment 7, "
										 If objRS("Segment8")="True" Then note = note &"segment 8 "
										note = note &"<br>The technique is "&objRS("PartialDonorProc")
										note = note &"<br>Hepatic vein anatomy "
										 If objRS("HVALHep")="True" Then note = note &"left hepatic, "
										 If objRS("HVAMHep")="True" Then note = note &"middle hepatic, "
										 If objRS("HVARHep")="True" Then note = note &"right hepatic, "
										 If objRS("HVAAberrant")="True" Then note = note &"aberrant right hepatic, "
										 If objRS("HVAIVC")="True" Then note = note &"IVC "
										note = note &"<br>Hepatic artery anatomy: "
										 If objRS("PartialHAALHep")="True" Then note = note &"left hepatic, "
										 If objRS("PartialHAARHep")="True" Then note = note &"right hepatic, "
										 If objRS("PartialHAAOffLHep")="True" Then note = note &"artery off left hepatic, "
										 If objRS("PartialHAAOffRHep")="True" Then note = note &"artery off right hepatic, "
										 If objRS("PartialHAACommon")="True" Then note = note &"common hepatic, "
										 If objRS("PartialHAACeliac")="True" Then note = note &"celiac trunk, "
										 If objRS("PartialHAAOther")="True" Then note = note &"other "
										If objRS("LOnCarrelPatch")="No" Then note = note &"not on a carrel patch "
										If objRS("LOnCarrelPatch")="No" Then
												note = note &"and  "&objRS("LArteryReconstruct")
										End If
										If objRS("LOnCarrelPatch")="Yes" Then note = note &" on a carrel patch"

										note = note &"<br>Portal vein anatomy: "
										 If objRS("PVALeft")="True" Then note = note &"left potal vein, "
										 If objRS("PVARight")="True" Then note = note &"right potal vein, "
										 If objRS("PVAMain")="True" Then note = note &"main potal vein "
										note = note &"<br>Bile duct anatomy: "
										 If objRS("BDALeft")="True" Then note = note &"left bile duct, "
										 If objRS("BDARight")="True" Then note = note &"right bile duct, "
										 If objRS("BDAMain")="True" Then note = note &"main bile duct, "
										 If objRS("BDAOffLeft")="True" Then note = note &"bill duct off left bile duct, "
										 If objRS("BDAOffRight")="True" Then note = note &"bill duct off right bile duct, "
										 If objRS("BDAOther")="True" Then note = note &"other "

							Else
										note = note &"<br>Arterial anatomy: "
										 If objRS("WholeHAAConventional")="True" Then note = note &"conventional, "
										 If objRS("WholeHAAHepOff")="True" Then note = note &"left hepatic off left gastric, "
										 If objRS("WholeHAAAberrant")="True" Then note = note &"aberrant right hepatic, "
										 If objRS("WholeHAACeliom")="True" Then note = note &"celiomesenteric, "
										note = note &objRS("OtherHAA")
										If objRS("LOnCarrelPatch")="No" Then note = note &" not on a carrel patch "
										If objRS("LOnCarrelPatch")="Yes" Then note = note &" on a carrel patch"
							End If
				note = note &"<br>"
				note = note &"<br><b>PRESERVATION INFORMATION</b>"
						note = note &"<br>Organ Transplanted: Liver"
						if len(objRS("LDCDWarmIschemiaTime"))>0 then note = note &"<br>DCD Warm ischemia time: "&objRS("LDCDWarmIschemiaTime")&"min"
						note = note &"<br>Cold ischemia time: "&objRS("LTotalColdIschemia")
						note = note &"<br>Warm ischemia time: "&objRS("LWarmIschemiaTime")&"min"
						note = note &"<br>Anastomotic time: "&objRS("LAnastomoticTime")&"min"
						note = note &"<br>Total ischemia time: "&objRS("LTotalIschemiaTime")
						note = note &"<br>Preservation solution: "&objRS("LPreservSolution")&" "& objRS("LOtherSolution")

				

				note = note &"<br><br><b>DONOR SURGICAL INFORMATION</b>"
				note = note &"<br>The liver was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities."
				If objRS("BacktableNormalFindings")="Yes" then note = note &"<br>No damage or abnormality was identified."	
				If objRS("BacktableNormalFindings")="No" then  note = note &"<br>Damage or abnormality was identified."
				note = note &objRS("BacktableFindings")	
				note = note &"<br />The excess "&objRS("BacktableFatExcess")&" fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis."
				note = note &objRS("BacktableFatExcessComment") 
				If objRS("BacktableInvestingPeriHep") then note = note &"<br>The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks."	
				note = note &objRS("BacktableInvestingPeriHepComment")
				If objRS("BacktableReconstVessel")="Yes" then note = note &"<br>Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the "&objRS("BacktableSewingHepArtery")&"."  
				note = note &objRS("BacktableWhatReconstructed")   
				If objRS("BacktableDissectingHepArtery") then note = note &"<br>A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact."
				note = note &objRS("BacktableDissectingHepArteryComment")
				If objRS("BacktableSplitLiver") then note = note &"<br>The liver was split along a plane slightly medial to the falciform ligament separating liver segments 2/3 from the remainder of the graft."
				note = note &objRS("BacktableSplitLiverComment")
				
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
				note = note &"<br>"


				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>"&objRS("MDTitle")&"<br>Box 356174<br>Seattle, WA"
				note = note & "</html>"
                
                if Len(objRS("CutDate"))>0 then
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),"","","","","",""
				End If
				
				'response.Write note
			Else%>
			<form target="report" action="../reports/OpNoteBackMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
					<%If objRS("BacktableReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>
					<%end If%>
					<br>
					<br>Operative Report Authenticated
					<br>Service Date: <%=objRS("BacktableDate")%>
					<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
					<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>

							<br><br><b>RECIPIENT INFORMATION</b>
							<br><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PrimDx"))>0 then response.Write Mid(objRS("PrimDx"),7, Len(objRS("PrimDx")))%>
						<%If Len(objRS("OtherDx"))>0  Then%>
							<br><%=objRS("OtherDx")%>
						<%End If%>
						<%If Len(objRS("SecDx"))>0 Then%>
							<br><%if len(objRS("SecDx"))>0 then response.Write Mid(objRS("SecDx"),7,Len(objRS("SecDx")))%>
						<%End If%>
						<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PostPrimDx"))>0 then response.Write Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))%>
						<%If Len(objRS("PostOtherDx"))>0  Then%>
							<br><%=objRS("PostOtherDx")%>
						<%End If%>
						<%If Len(objRS("PostSecDx"))>0 Then%>
							<br><%If Len(objRS("PostSecDx"))>0 then response.Write Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))%>
						<%End If%>
							<br><br><b>PROCEDURE(s) PERFORMED</b>
							<br><%=Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)%>
							<%If Len(objRS("BacktableProc2"))>0 then%>
								<br><%=Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc3"))>0 then%>
								<br><%=Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc4"))>0 then%>
								<br><%=Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProcOther"))>0 then%>
								<br><%=objRS("BacktableProcOther")%>
							<%End If%>
							<br>Organ: liver
							<br>
							<br><b>SURGICAL TEAM</b>
							<br><%=objRS("MDtitle")&": Dr. "&objRS("Surgeon1")%>,<%If objRS("BacktableAttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("BacktableAttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("BacktableScrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("BacktableScrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("BacktableScrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
						<br><b>DONOR DATA</b>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("LCheck1")%> and <%=objRS("LCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("LCadaverUNOSID")%>. 
						 <% If objRS("BrainDeath") Then response.Write " Brain Death."%><% If objRS("Asystole") Then response.Write " DCD."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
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

							<br>Blood type: <%=objRS("LABO")&" "&objRS("LRh")%>
									<br>CMV Status: <%=objRS("LCMV")%>
									<br>EBV: <%=objRS("LEBV")%>
									<br>Hep C: <%=objRS("LHCV")%>
									<br>Hep B Surface Antigen: <%=objRS("LHBsAgV")%>
							<br>
							<br><b>DONOR ANATOMY</b>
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

						<br><br><b>PRESERVATION INFORMATION</b>
							<br>Organ Transplanted: Liver
							<%if len(objRS("LDCDWarmIschemiaTime"))>0 then %>
							<br>DCD Warm ischemia time: <%=objRS("LDCDWarmIschemiaTime")%>min.
							<%end if %>
							<br>Cold ischemia time: <%=objRS("LTotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("LWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("LAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("LTotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("LPreservSolution")&" "& objRS("LOtherSolution")%>

						

						<br><br><b>DONOR SURGICAL INFORMATION</b>
						<br />The liver was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities.
						<% If objRS("BacktableNormalFindings")="Yes" then Response.Write "<br>No damage or abnormality was identified."%>	
						<% If objRS("BacktableNormalFindings")="No" then  Response.Write "<br>Damage or abnormality was identified."%>	
						<%=objRS("BacktableFindings")%>	
						<br />The excess <%=objRS("BacktableFatExcess") %> fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis.
						<%=objRS("BacktableFatExcessComment") %>	
						<% If objRS("BacktableInvestingPeriHep") then Response.Write "<br>The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks."%>	
						<%=objRS("BacktableInvestingPeriHepComment")%>
						<% If objRS("BacktableReconstVessel")="Yes" then Response.Write "<br>Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the "&objRS("BacktableSewingHepArtery")&"."%>  
						<%=objRS("BacktableWhatReconstructed")%>    
						<% If objRS("BacktableDissectingHepArtery") then Response.Write "<br>A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact."%>
					    <%=objRS("BacktableDissectingHepArteryComment")%>
					    <% If objRS("BacktableSplitLiver") then Response.Write "<br>The liver was split along a plane slightly medial to the falciform ligament separating liver segments 2/3 from the remainder of the graft."%>
						<%=objRS("BacktableSplitLiverComment")%>   
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br><%=objRS("MDtitle") %>
						<br>Box 356174
						<br>Seattle, WA

					<%'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the Op report of a Intestine Recipient
' *******************************************************************************************************
		elseIf Len(objRS4("IntestineType"))>0 Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportIBack"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute



			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", BacktableAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", BacktableAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("BacktableAuthenticatedDate"))>0 then
					strSQL = strSQL & ", BacktableReAuthent = 1 "
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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

			

				objRS.Requery
			'Create the Mindscape note
				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If objRS("BacktableReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>"

				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Service date: "&objRS("BacktableDate")
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><b>RECIPIENT INFORMATION</b>"
				note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
				note = note &"<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>"
				note = note &"<br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("PrimDx"))>0 then note = note &Mid(objRS("PrimDx"),7, Len(objRS("PrimDx")))
				
				If Len(objRS("OtherDx"))>0  Then note = note &"<br>"&objRS("OtherDx")
				If Len(objRS("SecDx"))>0  Then
				note = note &"<br>"
				if len(objRS("SecDx"))>0 then note = note &Mid(objRS("SecDx"),7,Len(objRS("SecDx")))
				
				End If
				note = note &"<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b><br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("PostPrimDx"))>0 then note = note &Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))
				
				If Len(objRS("PostOtherDx"))>0 Then
					note = note &"<br>"&objRS("PostOtherDx")
				End If
				If Len(objRS("PostSecDx"))>0  Then
				note = note &"<br>"
				If Len(objRS("PostSecDx"))>0 then note = note &Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))
				
				End If
				note = note &"<br><br><b>PROCEDURE(s) PERFORMED</b>"
				note = note &"<br>"&Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)
				If Len(objRS("BacktableProc2"))>0 then note = note &"<br>"&Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)
                If Len(objRS("BacktableProc3"))>0 then note = note &"<br>"&Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)
                If Len(objRS("BacktableProc4"))>0 then note = note &"<br>"&Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)
                If Len(objRS("BacktableProcOther"))>0 then note = note &"<br>"&objRS("BacktableProcOther")

				note = note &"<br>Organ: intestine<br>"

				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>"&objRS("MDtitle")&": "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&", "
				If objRS("BacktableAttendingPresent") Then note = note & "I was present for the entire procedure."
				If objRS("BacktableAttendingPresent")=False Then note = note & "I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("BacktableScrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("BacktableScrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("BacktableScrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If

				note = note &"<br><br><b>DONOR DATA</b>"
				note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("ICheck1")&" and "&objRS("ICheck2")&"."
				note = note &"<br>UNOS Donor ID# is  "&objRS("ICadaverUNOSID")&". "
				If objRS("BrainDeath") Then note = note & " Brain Death."
				If objRS("Asystole") Then note = note & " DCD."
				If objRS("ExpandedDonor") Then note = note & "Expanded Donor."
				If objRS("IHighRiskDonorViral")="Yes" then note = note & " PHS increased risk donor: Yes."
				If objRS("IHighRiskDonorViral")="No" then note = note & " PHS increased risk donor: No."
				
				note = note &"<br>A intestine biopsy "
				If objRS("intestineBiopsied")="Yes" Then
								note = note &"was"
						Else
								note = note &"was not"
				End If
				note = note &" performed."
				If objRS("intestineBiopsied")="Yes" Then
						note = note &"<br>The results were as follows: Fat content "&objRS("Fat")&"%"
						 If objRS("Fibrosis")="Yes" Then note = note &", Fibrosis present"
						 If objRS("Lymphocyte")="Yes" Then note = note &", Lymphocytic infiltrate"
				End If
				note = note &"<br>Blood type: "&objRS("IABO")&" "&objRS("IRh")
				note = note &"<br>CMV Status: "&objRS("ICMV")
				note = note &"<br>EBV: "&objRS("IEBV")
				note = note &"<br>Hep C: "&objRS("IHCV")
				note = note &"<br>Hep B Surface Antigen: "&objRS("IHBsAgV")

				note = note &"<br>"

				note = note &"<br><b>DONOR ANATOMY</b>"
				
										note = note &"<br>Arterial anatomy: "
										 If objRS("WholeHAAConventional")="True" Then note = note &"conventional, "
										 If objRS("WholeHAAHepOff")="True" Then note = note &"left hepatic off left gastric, "
										 If objRS("WholeHAAAberrant")="True" Then note = note &"aberrant right hepatic, "
										 If objRS("WholeHAACeliom")="True" Then note = note &"celiomesenteric, "
										note = note &objRS("OtherHAA")
										If objRS("IOnCarrelPatch")="No" Then note = note &" not on a carrel patch "
										If objRS("IOnCarrelPatch")="Yes" Then note = note &" on a carrel patch"
							
				note = note &"<br>"
				note = note &"<br><b>PRESERVATION INFORMATION</b>"
						note = note &"<br>Organ Transplanted: Intestine"
						note = note &"<br>Cold ischemia time: "&objRS("ITotalColdIschemia")
						note = note &"<br>Warm ischemia time: "&objRS("IWarmIschemiaTime")&"min"
						note = note &"<br>Anastomotic time: "&objRS("IAnastomoticTime")&"min"
						note = note &"<br>Total ischemia time: "&objRS("ITotalIschemiaTime")
						note = note &"<br>Preservation solution: "&objRS("IPreservSolution")&" "& objRS("IOtherSolution")

				

				note = note &"<br><br><b>DONOR SURGICAL INFORMATION</b>"
				note = note &"<br>The intestine was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities."
				If objRS("BacktableNormalFindings")="Yes" then note = note &"<br>No damage or abnormality was identified."	
				If objRS("BacktableNormalFindings")="No" then  note = note &"<br>Damage or abnormality was identified."
				note = note &objRS("BacktableFindings")	
				note = note &"<br />The excess "&objRS("BacktableFatExcess")&" fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis."
				note = note &objRS("BacktableFatExcessComment") 
				If objRS("BacktableInvestingPeriHep") then note = note &"<br>The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks."	
				note = note &objRS("BacktableInvestingPeriHepComment")
				If objRS("BacktableReconstVessel")="Yes" then note = note &"<br>Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the "&objRS("BacktableSewingHepArtery")&"."  
				note = note &objRS("BacktableWhatReconstructed")   
				If objRS("BacktableDissectingHepArtery") then note = note &"<br>A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact."
				note = note &objRS("BacktableDissectingHepArteryComment")
				
				
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
				note = note &"<br>"


				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>"&objRS("MDtitle")&"<br>Box 356174<br>Seattle, WA"
				note = note & "</html>"

				if Len(objRS("CutDate"))>0 then
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),"","","","","",""
				End If
				'response.Write note
			Else%>
			<form target="report" action="../reports/OpNoteBackMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
					<%If objRS("BacktableReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>
					<%end If%>
					<br>
					<br>Operative Report Authenticated
					<br>Service Date: <%=objRS("BacktableDate")%>
					<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
					<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>

							<br><br><b>RECIPIENT INFORMATION</b>
							<br><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PrimDx"))>0 then response.Write Mid(objRS("PrimDx"),7, Len(objRS("PrimDx")))%>
						<%If Len(objRS("OtherDx"))>0  Then%>
							<br><%=objRS("OtherDx")%>
						<%End If%>
						<%If Len(objRS("SecDx"))>0 Then%>
							<br><%if len(objRS("SecDx"))>0 then response.Write Mid(objRS("SecDx"),7,Len(objRS("SecDx")))%>
						<%End If%>
						<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PostPrimDx"))>0 then response.Write Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))%>
						<%If Len(objRS("PostOtherDx"))>0  Then%>
							<br><%=objRS("PostOtherDx")%>
						<%End If%>
						<%If Len(objRS("PostSecDx"))>0  Then%>
							<br><%If Len(objRS("PostSecDx"))>0 then response.Write Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))%>
						<%End If%>
							<br><br><b>PROCEDURE(s) PERFORMED</b>
							<br><%=Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)%>
							<%If Len(objRS("BacktableProc2"))>0 then%>
								<br><%=Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc3"))>0 then%>
								<br><%=Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc4"))>0 then%>
								<br><%=Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProcOther"))>0 then%>
								<br><%=objRS("BacktableProcOther")%>
							<%End If%>
							<br>Organ: liver
							<br>
							<br><b>SURGICAL TEAM</b>
							<br><%=objRS("MDtitle")&": Dr. "&objRS("Surgeon1")%>,<%If objRS("BacktableAttendingPresent") Then response.Write " I was present for the entire procedure."%>
																			<%If objRS("BacktableAttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("BacktableScrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("BacktableScrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("BacktableScrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
						<br><b>DONOR DATA</b>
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

							<br>Blood type: <%=objRS("IABO")&" "&objRS("IRh")%>
									<br>CMV Status: <%=objRS("ICMV")%>
									<br>EBV: <%=objRS("IEBV")%>
									<br>Hep C: <%=objRS("IHCV")%>
									<br>Hep B Surface Antigen: <%=objRS("IHBsAgV")%>
							<br>
							<br><b>DONOR ANATOMY</b>
							
										<br>Arterial anatomy:
										<% If objRS("WholeHAAConventional")="True" Then response.write"conventional, "%>
										<% If objRS("WholeHAAHepOff")="True" Then response.write"left hepatic off left gastric, "%>
										<% If objRS("WholeHAAAberrant")="True" Then response.write"aberrant right hepatic, "%>
										<% If objRS("WholeHAACeliom")="True" Then response.write"celiomesenteric, "%>
										<%=objRS("OtherHAA")%>
										<%If objRS("IOnCarrelPatch")="No" Then response.write"not on a carrel patch "%>
										<%If objRS("IOnCarrelPatch")="Yes" Then response.write" on a carrel patch"%>
						

						<br><br><b>PRESERVATION INFORMATION</b>
							<br>Organ Transplanted: Intestine
							<br>Cold ischemia time: <%=objRS("ITotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("IWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("IAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("ITotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("IPreservSolution")&" "& objRS("IOtherSolution")%>

						

						<br><br><b>DONOR SURGICAL INFORMATION</b>
						<br />The intestine was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities.
						<% If objRS("BacktableNormalFindings")="Yes" then Response.Write "<br>No damage or abnormality was identified."%>	
						<% If objRS("BacktableNormalFindings")="No" then  Response.Write "<br>Damage or abnormality was identified."%>	
						<%=objRS("BacktableFindings")%>	
						<br />The excess <%=objRS("BacktableFatExcess") %> fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis.
						<%=objRS("BacktableFatExcessComment") %>	
						<% If objRS("BacktableInvestingPeriHep") then Response.Write "<br>The portal vein was freed of its investing connective tissue. Side branches were carefully ligated. It was checked for leaks. The hepatic artery was carefully cleared of its investing tissue while leaving the peri-arterial and adventitial tissue intact. The investing connective tissue of the vena cava was carefully removed.  The cava was prepared for transplantation. Side branches were ligated and it was checked for leaks."%>	
						<%=objRS("BacktableInvestingPeriHepComment")%>
						<% If objRS("BacktableReconstVessel")="Yes" then Response.Write "<br>Reconstruction of a replaced right hepatic artery was performed. After careful dissection, the right hepatic artery was sewn to the common hepatic artery at the "&objRS("BacktableSewingHepArtery")&"."%>  
						<%=objRS("BacktableWhatReconstructed")%>    
						<% If objRS("BacktableDissectingHepArtery") then Response.Write "<br>A replaced left hepatic artery was carefully dissected free. Its side branches were carefully dissected and ligated. The adventitial tissue was left intact."%>
					    <%=objRS("BacktableDissectingHepArteryComment")%>
					    
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br><%=objRS("MDtitle") %>
						<br>Box 356174
						<br>Seattle, WA

					<%'Close and dereference database objects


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
					objCmd3.CommandText = "reportKPBack"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", BacktableAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", BacktableAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("BacktableAuthenticatedDate"))>0 then
					strSQL = strSQL & ", BacktableReAuthent = 1 "
					End If
					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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

			

				objRS.requery
			'Create the Mindscape note
				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				If objRS("BacktableReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Service date: "&objRS("BacktableDate")
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><b>RECIPIENT INFORMATION</b>"
				note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
				note = note &"<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>"
				note = note &"<br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("KPrimDx"))>0 then note = note & Mid(objRS("KPrimDx"),7,Len(objRS("KPrimDx")))
				
				If Len(objRS("OtherDx"))>0  Then
							note = note &"<br>"&objRS("OtherDx")
				End If
				If Len(objRS("PPrimDx"))>0 Then
						note = note &"<br>"
						If Len(objRS("PPrimDx"))>0 then note = note & Mid(objRS("PPrimDx"),7,Len(objRS("PPrimDx")))
						
				End If

				note = note &"<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b><br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("PostPrimDx"))>0 then note = note &Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))
				
				If Len(objRS("PostOtherDx"))>0 Then
					note = note &"<br>"&objRS("PostOtherDx")
				End If
				If Len(objRS("PostSecDx"))>0  Then
				note = note &"<br>"
				If Len(objRS("PostSecDx"))>0 then note = note &Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))
				
				End If
				note = note &"<br><br><b>PROCEDURE(s) PERFORMED</b>"
				note = note &"<br>"&Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)
				If Len(objRS("BacktableProc2"))>0 then note = note &"<br>"&Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)
				If Len(objRS("BacktableProc3"))>0 then note = note &"<br>"&Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)
                If Len(objRS("BacktableProc4"))>0 then note = note &"<br>"&Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)
                If Len(objRS("BacktableProcOther"))>0 then note = note &"<br>"&objRS("BacktableProcOther")

				
				note = note &"<br>Organ: "
				If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
							note = note &"Kidney/Pancreas"
				ElseIf Len(objRS("KidneyType"))>0 Then
							note = note &objRS("KidneyType")
				ElseIf Len(objRS("PancreasType"))>0 Then
							note = note &"Pancreas"
				End If
				note = note &"<br>"
				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>"&objRS("MDtitle")&": "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&", "
				If objRS("BacktableAttendingPresent") Then note = note & "I was present for the entire procedure."
				If objRS("BacktableAttendingPresent")=False Then note = note & "I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("BacktableScrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("BacktableScrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("BacktableScrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If

				note = note &"<br><br><b>DONOR DATA</b>"
				If Len(objRS("KidneyType"))>0 then
						note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("KCheck1")&" and "&objRS("KCheck2")&"."
						
						If objRS("BrainDeath") Then note = note & " Brain Death."
						If objRS("Asystole") Then note = note & " DCD."
						If objRS("ExpandedDonor") Then note = note & "Expanded Donor."
						If objRS("KHighRiskDonorViral")="Yes" then note = note & " PHS increased risk donor: Yes."
				        If objRS("KHighRiskDonorViral")="No" then note = note & " PHS increased risk donor: No."
						

				Else
					note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("PCheck1")&" and "&objRS("PCheck2")&"."
					note = note &"<br>UNOS Donor ID# is  "&objRS("PCadaverUNOSID")&". "
					If objRS("PBrainDeath") Then note = note & " Brain Death."
					If objRS("PAsystole") Then note = note & " DCD."
					If objRS("PExpandedDonor") Then note = note & "Expanded Donor."
					
				End IF
				If Len(objRS("KidneyType"))>0 Then
									note = note &"<br>Kidney Donor"
									note = note &"<br>Blood type: "&objRS("KABO")&" "&objRS("KRh")
									note = note &"<br>CMV Status: "&objRS("KCMV")
									note = note &"<br>EBV: "&objRS("KEBV")
									note = note &"<br>Hep C: "&objRS("KHCV")
									note = note &"<br>Hep B Surface Antigen: "&objRS("KHBsAgV")

								End If
								If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then
									note = note &"<br><br>Pancreas Donor"
									note = note &"<br>Blood type: "&objRS("PABO")&" "&objRS("PRh")
									note = note &"<br>CMV Status: "&objRS("PCMV")
									note = note &"<br>EBV: "&objRS("PEBV")
									note = note &"<br>Hep C: "&objRS("PHCV")
									note = note &"<br>Hep B Surface Antigen: "&objRS("PHBsAgV")
								End If
				note = note &"<br>"

				note = note &"<br><b>DONOR ANATOMY</b>"
				If Len(objRS("KidneyType"))>0 Then
						If objRS("KidneyType")="Right&Left Cadaveric" Then
						note = note &"<br>Right Kidney: "
						Else
						note = note &"<br>"&objRS("KidneyType")&":"
						End IF
						note = note &objRS("ArteryAnatomy")&" renal arterie(s) "
						If objRS("OnCarrelPatch")="No" Then note = note &"not on a carrel patch "
						If objRS("OnCarrelPatch")="No" and not objRS("ArteryReconstruct")="Other" Then
										note = note &"and  "&objRS("ArteryReconstruct")
						End If
						If objRS("OnCarrelPatch")="Yes" Then note = note &" on a carrel patch"
						note = note &"<br>"&objRS("VeinAnatomy")&" renal vein(s) "
						If objRS("VeinAnatomy")>1 and not objRS("VeinReconstruct")="Other" Then
										 note = note &objRS("VeinReconstruct")
						End If
						note = note &"<br>"&objRS("Ureter")&" ureter(s) "
						If objRS("Ureter")>1 and not objRS("UreterReconstruct")="Other" Then
										 note = note &objRS("UreterReconstruct")
						End If
				End If

				If objRS("KidneyType")="Right&Left Cadaveric" Then
						note = note &"<br>"
						note = note &"<br>Left Kidney: "&objRS("2ndLArteryAnatomy")&" renal arterie(s) "
						If objRS("2ndLOnCarrelPatch")="No" Then note = note &"not on a carrel patch "
						If objRS("2ndLOnCarrelPatch")="No" and not objRS("2ndLArteryReconstruct")="Other" Then
											note = note &"and  "&objRS("2ndLArteryReconstruct")
						End If
						If objRS("2ndLOnCarrelPatch")="Yes" Then note = note &" on a carrel patch"
						note = note &"<br>"&objRS("2ndLVeinAnatomy")&" renal vein(s) "
						If objRS("2ndLVeinAnatomy")>1 and not objRS("2ndLVeinReconstruct")="Other" Then
										 	note = note &objRS("2ndLVeinReconstruct")
						End If
						note = note &"<br>"&objRS("2ndLUreter")&" ureter(s) "
						If objRS("2ndLUreter")>1 and not objRS("2ndLUreterReconstruct")="Other" Then
										note = note &objRS("2ndLUreterReconstruct")
						End If
				End If

				If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then
						note = note &"<br><br>Pancreas: "
						If objRS("SplenicArtery")="Yes" Then note = note &"Splenic artery, "
						If objRS("GDA")="Yes" Then note = note &"SMA, "
						If objRS("GDA")="No" and not objRS("GDAReconstruct")="Other" Then
										note = note &"SMA "&objRS("GDAReconstruct")
						End If
						note = note &"<br>"
						If objRS("PortalVein")="Yes" Then note = note &"Portal vein " else note = note &"No portal vein "
						If objRS("VeinExtension")="Yes" Then note = note &"with extension graft " else note = note &"without extension graft "
						If Len(objRS("OtherVein"))>0 Then
										note = note &", "&objRS("OtherVein")
						End If
						note = note &"<br>"&objRS("DuctDrainage")
						If Len(objRS("OtherDuctDrainage"))>0 Then
												note = note &", "&objRS("OtherDuctDrainage")
						End If
						note = note &" drainage"
				End If

				note = note &"<br>"
				note = note &"<br><b>PRESERVATION INFORMATION</b>"
				If Len(objRS("KidneyType"))>0 Then
						note = note &"<br>Organ Transplanted: "
						If objRS("KidneyType")="Right&Left Cadaveric" Then
										note = note &"Right Kidney"
						Else
										note = note &objRS("KidneyType")
						End IF
						if len(objRS("KDCDWarmIschemiaTime"))>0 then note = note &"<br>DCD Warm ischemia time: "&objRS("KDCDWarmIschemiaTime")&"min"
						note = note &"<br>Cold ischemia time: "&objRS("KTotalColdIschemia")
						note = note &"<br>Warm ischemia time: "&objRS("KWarmIschemiaTime")&"min"
						note = note &"<br>Anastomotic time: "&objRS("KAnastomoticTime")&"min"
						note = note &"<br>Total ischemia time: "&objRS("KTotalIschemiaTime")
						note = note &"<br>Preservation type: "&objRS("Preservation")
						note = note &"<br>Preservation solution: "&objRS("KPreservSolution")&" "& objRS("KOtherSolution")

				End If
				If objRS("KidneyType")="Right&Left Cadaveric" Then
								note = note &"<br><br>Organ Transplanted: Left Kidney"
								note = note &"<br>Cold ischemia time: "&objRS("2ndLKTotalColdIschemia")
								note = note &"<br>Warm ischemia time: "&objRS("2ndLKWarmIschemiaTime")&"min"
								note = note &"<br>Anastomotic time: "&objRS("2ndLKAnastomoticTime")&"min"
								note = note &"<br>Total ischemia time: "&objRS("2ndLKTotalIschemiaTime")
								note = note &"<br>Preservation type: "&objRS("Preservation")
								note = note &"<br>Preservation solution: "&objRS("KPreservSolution")&" "& objRS("KOtherSolution")

				End If
				If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then
							note = note &"<br><br>Organ Transplanted: Pancreas"
							if len(objRS("PDCDWarmIschemiaTime"))>0 then note = note &"<br>DCD Warm ischemia time: "&objRS("PDCDWarmIschemiaTime")&"min"
							note = note &"<br>Cold ischemia time: "&objRS("PTotalColdIschemia")
							note = note &"<br>Warm ischemia time: "&objRS("PWarmIschemiaTime")&"min"
							note = note &"<br>Anastomotic time: "&objRS("PAnastomoticTime")&"min"
							note = note &"<br>Total ischemia time: "&objRS("PTotalIschemiaTime")
							note = note &"<br>Preservation type: "&objRS("Preservation")
							note = note &"<br>Preservation solution: "&objRS("PPreservSolution")&" "& objRS("POtherSolution")

				End If

				
				note = note &"<br><br><b>DONOR SURGICAL INFORMATION</b>"
				note = note &"<br>The "
				If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
							note = note &"kidney/pancreas"
				ElseIf Len(objRS("KidneyType"))>0 Then
							note = note &"kidney"
				ElseIf Len(objRS("PancreasType"))>0 Then
							note = note &"pancreas"
				End If
				note = note &" was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities."
				If objRS("BacktableNormalFindings")="Yes" then note = note &"<br>No damage or abnormality was identified."	
				If objRS("BacktableNormalFindings")="No" then  note = note &"<br>Damage or abnormality was identified."
				note = note &objRS("BacktableFindings")	
				note = note &"<br />The excess "&objRS("BacktableFatExcess")&" fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis."
				note = note &objRS("BacktableFatExcessComment") 
				If objRS("BacktableInvestingPeriRenal") then note = note &"<br>The renal vein and artery were carefully cleared of their investing connective tissue. The side branches of the artery and vein were carefully ligated after it was assured that they were not important branches to the kidney. The kidney was cleared of investing connective tissue, including Gerota's fascia. The ureter was prepared for transplantation. "
				note = note &objRS("BacktableInvestingPeriRenalComment")
				If objRS("BacktableExtendingRenalVein") then note = note &"<br>The right renal vein was extended using the vena cava in continuity. The ends of the cava which required closure were stapled or sutured closed. "
				note = note &objRS("BacktableExtendingRenalVeinComment")              
				If objRS("BacktableReconstVessel")="Yes" Then note = note &"<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."
				If objRS("BacktableRemovingSpleen") then note = note &"<br>The spleen was removed from the pancreas by carefully ligating the splenic arterial and venous branches.  The duodenal pouch was prepared for transplantation by preparing its ends.  The portal vein was prepared for transplantation, any side branches were ligated, and it was checked for leaks.   The donor iliac Y graft was prepared by clearing it of its extraneous investing connective tissue and ligating side branches.  The Y graft was carefully sewn onto the SMA and splenic arteries.   The pancreas was carefully inspected for unligated arterial and vein branches such as the GDA and the IMV.  The mesentery was oversewn ligating the superior mesenteric vessels and their branch."
                note = note &objRS("BacktableRemovingSpleenComment")
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
				note = note &"<br>"


				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>"&objRS("MDtitle")&"<br>Box 356174<br>Seattle, WA"
				note = note & "</html>"
                if Len(objRS("CutDate"))>0 then
                saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),"","","","","",""
				Else
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),"","","","","",""
				End If
				
				'response.Write note
			Else%>
			<form target="report" action="../reports/OpNoteBackMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> ID="Hidden1">
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
					<%If objRS("BacktableReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>
					<%end If%>
					<br>
					<br>Operative Report Authenticated
					<br>Service Date: <%=objRS("BacktableDate")%>
					<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
					<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>

							<br><br><b>RECIPIENT INFORMATION</b>
							<br><%=objRS("FirstName")&" "& objRS("LastName")%>
							<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("KPrimDx"))>0 then response.Write Mid(objRS("KPrimDx"),7,Len(objRS("KPrimDx")))%>
						<%If Len(objRS("OtherDx"))>0  Then%>
							<br><%=objRS("OtherDx")%>
						<%End If%>
						<%If Len(objRS("PPrimDx"))>0  Then%>
							<br><%If Len(objRS("PPrimDx"))>0 then response.Write Mid(objRS("PPrimDx"),7,Len(objRS("PPrimDx")))%>
							<%End If%>
						<br><br><b>POST-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PostPrimDx"))>0 then response.Write Mid(objRS("PostPrimDx"),7,Len(objRS("PostPrimDx")))%>
						<%If Len(objRS("PostOtherDx"))>0  Then%>
							<br><%=objRS("PostOtherDx")%>
						<%End If%>
						<%If Len(objRS("PostSecDx"))>0 Then%>
							<br><%If Len(objRS("PostSecDx"))>0 then response.Write Mid(objRS("PostSecDx"),7,Len(objRS("PostSecDx")))%>
						<%End If%>
							<br><br>Procedure(s) Performed: <%=Right(objRS("BacktableProc1"),Len(objRS("BacktableProc1"))-6)%>
							<%If Len(objRS("BacktableProc2"))>0 then%>
								<br><%=Right(objRS("BacktableProc2"),Len(objRS("BacktableProc2"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc3"))>0 then%>
								<br><%=Right(objRS("BacktableProc3"),Len(objRS("BacktableProc3"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProc4"))>0 then%>
								<br><%=Right(objRS("BacktableProc4"),Len(objRS("BacktableProc4"))-6)%>
							<%End If%>
							<%If Len(objRS("BacktableProcOther"))>0 then%>
								<br><%=objRS("BacktableProcOther")%>
							<%End If%>
							<br>Organ: <%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
										Kidney/Pancreas
										<%ElseIf Len(objRS("KidneyType"))>0 Then %>
										<%=objRS("KidneyType") %>
										<%ElseIf Len(objRS("PancreasType"))>0 Then %>
										Pancreas
										<%End If%>
							<br>
							<br><b>SURGICAL TEAM</b>
							<br><%=objRS("MDtitle")&": Dr. "&objRS("Surgeon1")%>,<%If objRS("BacktableAttendingPresent") Then response.Write " I was present for the entire procedure."%>
														<%If objRS("BacktableAttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available fro the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("BacktableScrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("BacktableScrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("BacktableScrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
						<br><b>DONOR DATA</b>
						<%If Len(objRS("KidneyType"))>0 then%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("KCheck1")%> and <%=objRS("KCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("KCadaverUNOSID")&objRS("KLivingUNOSID")%>. 
						 <% If objRS("BrainDeath") Then response.Write " Brain Death."%><% If objRS("Asystole") Then response.Write " DCD."%><% If objRS("ExpandedDonor") Then response.Write "Expanded Donor."%>
						<%If objRS("KHighRiskDonorViral")="Yes" then response.Write " PHS increased risk donor: Yes."%>
						 <%If objRS("KHighRiskDonorViral")="No" then response.Write " PHS increased risk donor: No."%>
						

						<%Else%>
						<br>All Donor data included blood type and serologies were checked by <%=objRS("PCheck1")%> and <%=objRS("PCheck2")%>.
						<br>UNOS Donor ID# is  <%=objRS("PCadaverUNOSID")%>. 
						 <% If objRS("PBrainDeath") Then response.Write " Brain Death."%><% If objRS("PAsystole") Then response.Write " DCD"%><% If objRS("PExpandedDonor") Then response.Write "Expanded Donor."%>
					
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
							<br>
							<br><b>DONOR ANATOMY</b>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br>Right Kidney:
								<%Else%>
								<br><%=objRS("KidneyType") %>:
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
						<br><br><b>PRESERVATION INFORMATION</b>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<br>Organ Transplanted: <%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
														Right Kidney
														<%Else%>
														<%=objRS("KidneyType") %>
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
								<%if len(objRS("PDCDWarmIschemiaTime"))>0 then %>
								<br>DCD Warm ischemia time: <%=objRS("PDCDWarmIschemiaTime")%>min
								<%end if %>
								<br>Cold ischemia time: <%=objRS("PTotalColdIschemia")%>
								<br>Warm ischemia time: <%=objRS("PWarmIschemiaTime")%>min
								<br>Anastomotic time: <%=objRS("PAnastomoticTime")%>min
								<br>Total ischemia time: <%=objRS("PTotalIschemiaTime")%>
								<br>Preservation type: <%=objRS("Preservation")%>
								<br>Preservation solution: <%=objRS("PPreservSolution")&" "& objRS("POtherSolution")%>

							<%End If%>

						
						<br><br><b>DONOR SURGICAL INFORMATION</b>
						<br />The 
						 <%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
										kidney/pancreas
										<%ElseIf Len(objRS("KidneyType"))>0 Then %>
										kidney
										<%ElseIf Len(objRS("PancreasType"))>0 Then %>
										pancreas
										<%End If%>
						 was received and placed in an ice bath. It was inspected for injury incurred at procurement and anatomical abnormalities.
						<% If objRS("BacktableNormalFindings")="Yes" then Response.Write "<br>No damage or abnormality was identified."%>	
						<% If objRS("BacktableNormalFindings")="No" then  Response.Write "<br>Damage or abnormality was identified."%>	
						<%=objRS("BacktableFindings")%>	
						<br />The excess <%=objRS("BacktableFatExcess") %> fat and connective tissues were removed from the organ. The peri-vascular neural tissue was removed to allow for vascular anastomosis.
						<%=objRS("BacktableFatExcessComment") %>	
						<% If objRS("BacktableInvestingPeriRenal") then Response.Write "<br>The renal vein and artery were carefully cleared of their investing connective tissue. The side branches of the artery and vein were carefully ligated after it was assured that they were not important branches to the kidney. The kidney was cleared of investing connective tissue, including Gerota's fascia. The ureter was prepared for transplantation. "%>
						<%=objRS("BacktableInvestingPeriRenalComment")%>
						<% If objRS("BacktableExtendingRenalVein") then Response.Write "<br>The right renal vein was extended using the vena cava in continuity. The ends of the cava which required closure were stapled or sutured closed. "%>
						<%=objRS("BacktableExtendingRenalVeinComment")%>               
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If objRS("BacktableRemovingSpleen") then Response.Write "<br>The spleen was removed from the pancreas by carefully ligating the splenic arterial and venous branches.  The duodenal pouch was prepared for transplantation by preparing its ends.  The portal vein was prepared for transplantation, any side branches were ligated, and it was checked for leaks.   The donor iliac Y graft was prepared by clearing it of its extraneous investing connective tissue and ligating side branches.  The Y graft was carefully sewn onto the SMA and splenic arteries.   The pancreas was carefully inspected for unligated arterial and vein branches such as the GDA and the IMV.  The mesentery was oversewn ligating the superior mesenteric vessels and their branch."%>
                        <%=objRS("BacktableRemovingSpleenComment")%>        
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br><%=objRS("MDtitle") %>
						<br>Box 356174
						<br>Seattle, WA

					<%'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing

					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If
					objRS4.Close
					Set objRS4 = Nothing

					UserRS.Close
					Set UserRS=Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>