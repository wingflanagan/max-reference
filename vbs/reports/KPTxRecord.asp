<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim objCmd1
					Dim objRS4
					Dim LowestCr
					Dim objRS1
					Dim objRS3
					Dim objRS4bis
					Dim objRS5
					Dim D5Cr
					Dim objRS6
					Dim oRSStent 
					Dim oConn
					Dim oRSEvent
					Dim strValues
					Dim objRSMind
					Dim objRS2
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim adCmdText
					Dim oRSCheckOut
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim conn_mind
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
' * Step1: Display the Tx record report of a Liver Recipient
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

					<p><center><font face="Arial Black" color="#191995" >UWMC Liver Transplant Record</font></center>
						</p>

					<table border="1" cellpadding="0" cellspacing="0" width="100%" >
					<tr>  <td width="33%" ><b>PATIENT:</b> <%=objRS("FirstName")&" "& objRS("LastName")%></td>
						<td width="33%" ><b>Age/Occup:</b> <%=objRS("RecipientAge")%></td>
						<td width="34%" ><b>UW#</b> U<%=objRS("HospitalNum")%></td>
					</tr>
					<tr>  <td><b>Pre Tx Problem List:</b></td>
						<td></td>
						<td><b>PMD:</b></td>
					</tr>
					<tr>  <td><%=objRS("PrimDx")%><%=objRS("PrimDxSpecify")%></td>
						<td><%=objRS("SecDx")%><%=objRS("SecDxSpecify")%></td>
						<td><%=objRS("OtherDx")%></td>
					</tr>
					<tr>  <td></td>
						<td>Immunosuppression</td>
						<td><b>ORGAN:</b></td>
					</tr>
					<tr>  <td></td>
						<td rowspan="5"><%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null) order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							End If%>
							<%Do While Not objRS1.EOF%>
							start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")%><br>
							<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</td>
						<td></td>
					</tr>
					<tr>  <td></td>
						<td></td>
					</tr>

					<tr>  <td>Organ: <%=objRS("RecipientCat")%></td>
						<td></td>
					</tr>
					<tr>  <td>	Liver <%=objRS("LiverType")%></td>
						<td>Brain Death:<%if objRS("BrainDeath") then Response.Write "Yes"%>
							Asystole:<%if objRS("Asystole") then Response.Write "Yes"%></td>
					</tr>
					<tr>  <td>Tx date: <%=objRS("TxDate")%></td>

						<td>Expanded Donor:<%if objRS("ExpandedDonor") then Response.Write "Yes"%></td>

					</tr>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate='"&objRS("AdmitDate")&"' " , oConn, 1, 3%>


					<tr>	<td>DC Date: <%if not objRS1.EOF then response.write objRS1("DischargeDate")%></td>
						<td>DST_______stem_______other_______</td>
						<td>LCIT <%=objRS("LTotalColdIschemia")%> +WIT <%=objRS("LWarmIschemiaTime")%>min =TL <%=objRS("LTotalIschemiaTime")%></td>
					</tr>
					<tr>	<td>LOS <%if not objRS1.EOF then response.write DateDiff("d", objRS1("AdmitDate"), objRS1("DischargeDate"))%> days</td>
						<td>Stent: </td>
						<td></td>
					</tr>
					<%objRS1.Close
					Set objRS1 = Nothing%>

					<tr>	<td></td>
						<td>Removal date:</td>
						<td></td>
					</tr>
					<tr>	<td></td>
						<td></td>
						<td>CMV <b>D</b> <%=objRS("LCMV")%> <b>R</b> <%If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then%>
								POS
								<%ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then%>
								NEG
								<%End If%>
							</td>
					</tr>
					<tr>	<td># Dialysis post tx:</td>
						<td>Lines:</td>
						<td></td>
					</tr>
					<tr>	<td>Cr. @ POD 5:</td>
						<td></td>
						<td></td>
					</tr>
					<tr>	<td>Day Cr. @ lowest:</td>
						<td></td>
						<td></td>
					</tr>
					<tr>	<td>Clinic check out POD:</td>
						<td></td>
						<td></td>
					</tr>

				</table>

					<p><font face="Arial Black">Readmits</font>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>'"&objRS("TxDate")&"' order by AdmitDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>

							<br>Admitted on: <%=objRS1("AdmitDate")&" Discharged on: "& objRS1("DischargeDate")&" For: "&objRS1("Reason")%>
							<br>Complaints/Problems: <%=objRS1("Complaints")%>

						<%objRS1.MoveNext

						Loop


						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<p><font face="Arial Black">Events</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate>'"&objRS("TxDate")&"' or ReportDate>'"&objRS("TxDate")&"')order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Area")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate>'"&objRS("TxDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Procedure(s):"%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing

							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing

							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing

							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing

							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the Tx record report of a selected KP Recipient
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

					Set objRS = objCmd3.Execute
					
					Set oRSStent = Server.CreateObject("ADODB.recordset")
					oRSStent.open "Select * from qJStentRemoved where TxID = " &Request.Form("txtTxID")&" ", oConn, 1, 3
					
					Set oRSCheckOut = Server.CreateObject("ADODB.recordset")
					oRSCheckOut.open "Select * from NursingEducation where PatientID = " &Request.QueryString("ID")&" and EducationType='Post-tx Checkout Education' ", oConn, 1, 3

					Set oRSEvent = Server.CreateObject("ADODB.recordset")
					oRSEvent.open "Select EventID from Events where EventDate > '"&objRS("TxDate")&"' and PatientID = " &Request.QueryString("ID")&" and Type='Acute dialysis' ", oConn, 1, 3
					dim counter
					counter=0
					Do While not oRSEvent.EOF
						counter = counter + 1
						oRSEvent.movenext
					Loop	
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select LabValue, LabDate from LabValues where (PatientID ="&Request.QueryString ("ID")&" and LabNum=7 and LabDate > '"&objRS("TxDate")&"') order by LabValue ", oConn, 1, 3
			
					Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
					     

					Set objRSMind =conn_mind.Execute("SELECT result, collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode ='CRE' and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm> '"&objRS("TxDate")&"' order by result ")
					LowestCr = ""
					If not objRS2.EOF then
					If objRS2("LabValue")< objRSMind("result") then
					LowestCr = objRS2("LabValue")&" on "&objRS2("LabDate")
					else
					LowestCr = objRSMind("result")&" on "&Left(objRSMind("collect_dttm"),9)
					End If
					
					else
					LowestCr = objRSMind("result")&" on "&Left(objRSMind("collect_dttm"),9)
					End If
					
					objRS2.Close
					Set objRS2 = Nothing
					
					objRSMind.Close
					Set objRSMind = Nothing
					
					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select LabValue, LabDate from LabValues where (PatientID ="&Request.QueryString ("ID")&" and LabNum=7 and LabDate = DateAdd(day,5,'"&objRS("TxDate")&"') ) ", oConn, 1, 3
			
					Set objRSMind = conn_mind.Execute("SELECT result, collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode ='CRE' and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm between dateadd(d,5,'"&objRS("Txdate")&"') and dateadd(d,6,'"&objRS("Txdate")&"')  order by collect_dttm desc")
					D5Cr = ""
					If not objRS2.EOF then
					D5Cr = objRS2("LabValue")&" on "&objRS2("LabDate")
					end If
					If not objRSMind.EOF then
					D5Cr = objRSMind("result")&" on "&Left(objRSMind("collect_dttm"),9)
					End If
					
					objRS2.Close
					Set objRS2 = Nothing
					
					objRSMind.Close
					Set objRSMind = Nothing
						
					%>
						
						
						<p><center><font face="Arial Black" color="#191995" >UWMC Kidney/Pancreas Transplant Record</font></center>
						</p>

					<table border="1" cellpadding="0" cellspacing="0" width="100%" >
					<tr>  <td width="33%" ><b>PATIENT:</b> <%=objRS("FirstName")&" "& objRS("LastName")%></td>
						<td width="33%" ><b>Age/Occup:</b> <%=objRS("RecipientAge")%></td>
						<td width="34%" ><b>UW#</b> U<%=objRS("HospitalNum")%></td>
					</tr>
					<tr>  <td><b>Pre Tx Problem List:</b></td>
						<td></td>
						<td><b>PMD:</b></td>
					</tr>
					<tr>  <td><%=objRS("KPrimDx")%><%=objRS("KPrimDxSpecify")%></td>
						<td><%=objRS("PPrimDx")%><%=objRS("PPrimDxSpecify")%></td>
						<td><%=objRS("OtherDx")%></td>
					</tr>
					<tr>  <td></td>
						<td>Immunosuppression</td>
						<td><b>HLA/ORGAN:</b></td>
					</tr>
					<tr>  <td></td>
						<td rowspan="7"><%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null) order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<br>None"
							End If%>
							<%Do While Not objRS1.EOF%>
							start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")%><br>
							<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</td>
						<td>Donor age: <%=objRS("KAge")&" "&objRS("PAge")%></td>
					</tr>
					<tr>  <td></td>
						<td>UNOS #: <%=objRS("KLivingUNOSID")&" "&objRS("KCadaverUNOSID")&" "&objRS("PLivingUNOSID")&" "&objRS("PCadaverUNOSID")%></td>
					</tr>
					<tr>  <td></td>
						<td>#HLA matches:</td>
					</tr>
					<tr>  <td></td>
						<td>Donor: A<%=objRS("KHLAA1")%> A<%=objRS("KHLAA2")%> B<%=objRS("KHLAB1")%> B<%=objRS("KHLAB2")%> DR<%=objRS("KHLADR1")%> DR<%=objRS("KHLADR2")%></td>
					</tr>
					<tr>  <td>Organ: <%=objRS("RecipientCat")%></td>
						<td>Rec: A<%=objRS("HLAA1")%> A<%=objRS("HLAA2")%> B<%=objRS("HLAB1")%> B<%=objRS("HLAB2")%> DR<%=objRS("HLADR1")%> DR<%=objRS("HLADR2")%></td>
					</tr>
					<tr>  <td><%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
							<%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")%>
							<%ElseIf Len(objRS("KidneyType"))>0 Then %>
							<%="Kidney "&objRS("KidneyType")%>
							<%ElseIf Len(objRS("PancreasType"))>0 Then %>
							<%="Pancreas "& objRS("PancreasType")%>
							<%End If%></td>

						<td>Brain Death:<%if objRS("BrainDeath") or objRS("PBrainDeath") then Response.Write "Yes" else response.write "No"%>
							Asystole:<%if objRS("Asystole") or objRS("PAsystole") then Response.Write "Yes" else response.write "No"%></td>
					</tr>
					<tr>  <td>Tx date: <%=objRS("TxDate")%></td>

						<td>Expanded Donor:<%if objRS("ExpandedDonor") or  objRS("PExpandedDonor") then Response.Write "Yes" else response.write "No"%></td>

					</tr>
			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate='"&objRS("AdmitDate")&"' " , oConn, 1, 3%>


					<tr>	<td>DC Date: <%if not objRS1.EOF then response.write objRS1("DischargeDate")%></td>
						<td>DST_______stem_______other_______</td>
						<td>High Risk Donor:<%if objRS("KHighRiskDonorViral")="Yes" or  objRS("PHighRiskDonorViral")="Yes" then Response.Write "Yes" else response.write "No"%></td>
					</tr>
				<tr>	<td>LOS <%if not objRS1.EOF then response.write DateDiff("d", objRS1("AdmitDate"), objRS1("DischargeDate"))%> days</td>
						<td>Stent placed: <%=objRS("JStent")%></td>
						<td>KCIT <%=objRS("KTotalColdIschemia")%> +WIT <%=objRS("KWarmIschemiaTime")%>min =TL <%=objRS("KTotalIschemiaTime")%>
							<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
							Left KCIT <%=objRS("2ndLKTotalColdIschemia")%> +WIT <%=objRS("2ndLKWarmIschemiaTime")%>min =TL <%=objRS("2ndLKTotalIschemiaTime")%>
							<%End If%>
						</td>
					</tr>
			<%objRS1.Close
			Set objRS1 = Nothing%>
					<tr>	<td></td>
						<td>Removal date: <%if not oRSStent.EOF then response.Write oRSStent("EventDate")%></td>
						<td>PCIT <%=objRS("PTotalColdIschemia")%> +WIT <%=objRS("PWarmIschemiaTime")%>min =TL <%=objRS("PTotalIschemiaTime")%></td>
					</tr>
					<tr>	<td></td>
						<td></td>
						<td>CMV <b>Donor</b> <%=objRS("KCMV")%> <b>Rec</b> <%If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then%>
								POS
								<%ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then%>
								NEG
								<%End If%>
						<br>PRA: CPRA=<%=objRS("CPRA")%> Class1=<%=objRS("PRAClass1")&" "%> Class2=<%=objRS("PRAClass2")&" "%> </td>
					</tr>
					<tr><td></td>
						<td></td>
						<td>EBV <b>Donor</b> <%=objRS("KEBV")%> <b>Rec</b> <%If  objRS("EBVIgG")="Positive" or objRS("EBVIgM")="Positive" or objRS("EBVDNA")="Positive" Then%>
								POS
								<%ElseIf  objRS("EBVIgG")="Negative" or objRS("EBVIgM")="Negative" or objRS("EBVDNA")="Negative" Then%>
								NEG
								<%End If%>
							</td>
					</tr>
					<tr>	<td># Dialysis post tx: <%=counter%></td>
						<td>Lines:</td>
						<td></td>
					</tr>
					<tr>	<td>Cr. @ POD 5: <%=D5Cr%></td>
						<td></td>
						<td></td>
					</tr>
					<tr>	<td>Day Cr. @ lowest: <%=LowestCr%></td>
						<td></td>
						<td></td>
					</tr>
					<tr>	<td>Clinic check out POD: <%if not oRSCheckOut.EOF then response.Write oRSCheckOut("EducationDate")%></td>
						<td></td>
						<td></td>
					</tr>

					</table>
					<p><font face="Arial Black">Readmits</font>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate>'"&objRS("TxDate")&"' order by ServiceDate" , oConn, 1, 3%>

						<% If Not objRS1.EOF Then Response.Write"<br>Procedure(s):"
						%>

						<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing

							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing

							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing

							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing

							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<p><font face="Arial Black">Events</font>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (EventDate>'"&objRS("TxDate")&"' or ReportDate>'"&objRS("TxDate")&"')order by EventDate" , oConn, 1, 3%>

						<%Do While Not objRS1.EOF%>
						<br>on <%=objRS1("EventDate")&" for "&objRS1("Area")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


				<%	'Close and dereference database objects
					oRSStent.close
					Set oRSStent = Nothing
					oRSEvent.close
					Set oRSEvent = Nothing
					
					oRSCheckOut.Close
					set oRSCheckOut = Nothing
					
					conn_mind.Close
					Set conn_mind = Nothing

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
