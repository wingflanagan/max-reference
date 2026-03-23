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
					Dim objRS4
					Dim objRS1
					Dim objRS2
					Dim objCmd3
					Dim varPAnast
					Dim COD
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim conn_tatyana
					Dim varPump
					Dim objParm
					Dim icounter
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


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select TxDate, TxID, KidneyType, LiverType, PancreasType from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the TRR report of a Liver Recipient
' *******************************************************************************************************
		If Len(objRS4("LiverType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>

						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td>TRR Record Key</td>
							
							<%for iCounter=1 to 39%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							<td>PaymentSecondary</td>
							<%for iCounter=41 to 46%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>BMI</td>
							<td>BMIile</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<%for iCounter=47 to 93%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>DischargeLabDate</td>
							<td>TotalBili</td>
							<td>BiliST</td>
							<td>SGPT</td>
							<td>SGPTST</td>
							<td>SerumAlb</td>
							<td>SerumAlbST</td>
							<td>SerumCr</td>
							<td>SerumCrST</td>
							<td>INR</td>
							<td>INRST</td>
							<%for iCounter=94 to 115%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							
							<%for iCounter=1 to 39%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>	
							<%for iCounter=41 to 46%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							<td>BMI</td>
							<td>BMIile</td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<%Else%>
							<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
							<td><%=objRS1("TxDate")%>&nbsp;</td>
							<td><%=objRS1("GfailureDate")%>&nbsp;</td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
								<td><%=objRS1("TxDate")%>&nbsp;</td>
								<td><%=objRS1("GfailureDate")%>&nbsp;</td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<%Else%>
									<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
									<td><%=objRS1("TxDate")%>&nbsp;</td>
									<td><%=objRS1("GfailureDate")%>&nbsp;</td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<%for iCounter=47 to 51%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')) order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("PreTxLabDate")%>&nbsp;</td>
								<td><%=objRS("SGPT")%>&nbsp;</td>
								<td>
								 <% If objRS("SGPTST")="Missing" Then Response.Write "M"%>
								 <% If objRS("SGPTST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("SGPTST")="N/A" Then Response.Write "A"%>
								 <% If objRS("SGPTST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabDate")%>&nbsp;</td>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
							%>
							
							<%for iCounter=55 to 93%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL','ALT','ALB','CRE','PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3
								If objRS1.EOF then %>
								<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("LabDate")%></td>
								<%end IF
								objRS1.Close
								Set objRS1 = Nothing%>
								
							<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing		
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								
							<%for iCounter=94 to 115%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
						</tr>	
						<tr><td></td>
							
							<%for iCounter=1 to 20%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td><%If Len(objRS("DeathDate"))>0 then %>
								D							
								<%else%>
								<%If objRS("UnosPatientStatus")="Living" Then Response.Write "A"%>
								<% If objRS("UnosPatientStatus")="Dead" Then Response.Write "D"%>
								 <% If objRS("UnosPatientStatus")="Lost" Then Response.Write "L"%>
								 <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "R"%>
								 <%if objRS("UnosPatientStatus")="Unknown" Then Response.Write "U"%>
								<%end If%>	 
							</td>
							<td><%=Left(objRS("CauseDeath"),4)%></td>
							<%for iCounter=23 to 30%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							<td>
								<%if objRS("LifeSupport")="Yes" then response.write "Y"%>
								<%if objRS("LifeSupport")="No" then response.write "N"%>
							</td>
							<td>
								<%if objRS("OnVentilator")="Yes" then response.write "TRUE"%>
								<%if objRS("OnVentilator")="No" then response.write "FALSE"%>
							</td>
							<td>
								<%if objRS("ArtificialLiver")="Yes" then response.write "TRUE"%>
								<%if objRS("ArtificialLiver")="No" then response.write "FALSE"%>
							</td>
							<td>
								<%if Len(objRS("OtherMechanism"))>0 then response.write "TRUE" else response.Write "FALSE"%>
							</td>
							<td>
								<%=objRS("OtherMechanism")%></td>
							<td>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "2100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "2090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "2080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "2070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "2060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "2050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "2040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "2030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "2020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "2010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								<% If objRS("PhyCapacity")="No Limitations" Then Response.Write "1"%>
								<% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "2"%>
								<% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "3"%>
								<% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "996"%>
								<% If objRS("PhyCapacity")="Unknown" Then Response.Write "998"%>
											
							</td>
							<td>
								<%if objRS("Working")="Yes" then response.write "Y"%>
								<%if objRS("Working")="Unk" then response.write "U"%>
								<%if objRS("Working")="No" then response.write "N"%>
							</td>
							<td>
								<%if objRS("Working")="No" then%>
									<%if objRS("EmploymentStatus")="Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Inability to Find Work" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Not Working by Choice" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Not Working due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Not Working Unable to find Employment" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Homemaker" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Other" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Disability" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Not Working Reason Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td>
								<%if objRS("Working")="Yes" then %>
									<%if objRS("EmploymentStatus")="Working Full Time" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Working Part Time by Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disability" then response.write "3"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Patient Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time Reason Unknown" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td></td>
							<td></td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "10"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "7"%>
									<%if objRS1("Type")="Foreign Government" then response.Write "12"%>
									<%if objRS1("Type")="Self" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Department of VA" then response.Write "6"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "14"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Pending" then response.Write "11"%>
									<%if objRS1("Type")="Medicare" then response.Write "13"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Dept Veterans Affairs" then response.Write "6"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
								<td><%=objRS1("ForeignGvt")%></td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "6"%>
									<%if objRS1("Type")="Self" then response.Write "7"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "12"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare" then response.Write "11"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
							<%for iCounter=41 to 46%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>	
							<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							<td></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<%Else%>
							<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
							</td>
							<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
							<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								<%Else%>
								<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
								</td>
								<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
								<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td></td>
									<td></td>
									<td></td>
									<%Else%>
									<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
									<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
									<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
									<%if objRS1("Organ")="Liver" then response.Write "LI"%>
									<%if objRS1("Organ")="Heart" then response.Write "HR"%>
									<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
									<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
									<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
									</td>
									<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
									<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<td>
										<% If objRS("CMVIgG")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgG")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" or objRS("CMVIgG")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgG")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("CMVIgM")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgM")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" or objRS("CMVIgM")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgM")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBcAb")="Positive" Then Response.Write "P"%>
										<% If objRS("HBcAb")="Negative" Then Response.Write "N"%>
										<% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" or objRS("HBcAb")="Pending" Then Response.Write "U"%>
										<% If objRS("HBcAb")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBsAg")="Positive" Then Response.Write "P"%>
										<% If objRS("HBsAg")="Negative" Then Response.Write "N"%>
										<% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" or objRS("HBsAg")="Pending" Then Response.Write "U"%>
										<% If objRS("HBsAg")="Not Done" Then Response.Write "ND"%>
							</td>
							<td><%=objRS("ToleranceIndUsed")%></td>	
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')) order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%If Len(objRS("PreTxLabDate"))>0 then response.write right("00"&Month(objRS("PreTxLabDate")), 2)&right("00"&Day(objRS("PreTxLabDate")), 2)&Year(objRS("PreTxLabDate"))%></td>
								<td><%=objRS("SGPT")%></td>
								<td>
								 <% If objRS("SGPTST")="Missing" Then Response.Write "M"%>
								 <% If objRS("SGPTST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("SGPTST")="N/A" Then Response.Write "A"%>
								 <% If objRS("SGPTST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%If Len(objRS1("LabDate"))>0 then response.Write right("00"&Month(objRS1("LabDate")), 2)&right("00"&Day(objRS1("LabDate")), 2)&Year(objRS1("LabDate"))%></td>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
							%>
							<td><%=Left(objRS("MalignancyListTx"),1)%></td>	
							<td>
								 <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("MalignancyType")="Liver" Then Response.Write "2048"%>
								 <% If objRS("MalignancyType")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("MalignancyType")="Other" Then Response.Write "1024"%>
								 <%if objRS("MalignancyType")="Breast" Then Response.Write "16"%>
								 <%If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("MalignancyType")="Lung" Then Response.Write "128"%>
								 <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								</td>	
								<td><%=objRS("MalignancySpecify")%></td>	
							<td><% If objRS("RecipientCat")="Simultaneous Kidney Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td><% If objRS("RecipientCat")="Simultaneous Pancreas Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td><% If objRS("RecipientCat")="Simultaneous Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Liver" or objRS("RecipientCat")="Simultaneous Pancreas Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td><% If objRS("RecipientCat")="Simultaneous Islet Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td>0</td>
							<td><% If objRS("LiverType")="Heterotopic Cadaveric Whole" or objRS("LiverType")="Heterotopic Cadaveric Partial" Then Response.Write "2" else response.Write "1"%></td>	
							<td><% If objRS("LiverType")="Orthotopic Cadaveric Partial" or objRS("LiverType")="Heterotopic Cadaveric Partial" Then Response.Write "702" else response.Write "701"%></td>	
							<td><% If objRS("LiverPartialType")="Right Lobe" Then Response.Write "1"%>
								<% If objRS("LiverPartialType")="Left Lobe" Then Response.Write "3"%>
								<% If objRS("LiverPartialType")="Right Lateral Lobe" or objRS("LiverPartialType")="Left Lateral Lobe" Then Response.Write "4"%>
							</td>	
								 	
							<%for iCounter=69 to 70%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td><%=Left(objRS("LTotalColdIschemia"),InStr(objRS("LTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("LTotalColdIschemia"),InStr(objRS("LTotalColdIschemia"),"h")+2,2),"m","")/6,0)%></td>
							<%for iCounter=72 to 78%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td><% If objRS("TumorFoundType")="Hepatocellular Adenoma" Then Response.Write "1"%>
								<% If objRS("TumorFoundType")="Hemangioma" Then Response.Write "2"%>
								<% If objRS("TumorFoundType")="Hemangioendothelioma" Then Response.Write "3"%>
								<% If objRS("TumorFoundType")="Angiomyolipoma" Then Response.Write "4"%>
								<% If objRS("TumorFoundType")="Bile Duct Cystadenocarcinoma" Then Response.Write "5"%>
								<% If objRS("TumorFoundType")="Cholangiocarcinoma" Then Response.Write "6"%>
								<% If objRS("TumorFoundType")="Hepatocellular Carcinoma" Then Response.Write "7"%>
								<% If objRS("TumorFoundType")="Hepatoblastoma" Then Response.Write "8"%>
								<% If objRS("TumorFoundType")="Angiosarcoma" Then Response.Write "9"%>
								<% If objRS("TumorFoundType")="Other Primary Liver Tumor" Then Response.Write "999"%>
											</td>
							<td></td>
							<td><%=Left(objRS("PostPrimDx"),4)%></td>				
							<td><%=objRS("PostPrimDxSpecify")%></td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and EventDate>='"&objRS("TxDate")&"' " , oConn, 1, 3%>
							<%If objRS1.EOF then
								COD=Left(objRS("CauseDeath"),4)%>
									<td><% if COD="4600" or COD="4601" or COD="4602" or COD="4603" or COD="4604" or COD="4605" or COD="4606" or COD="4610" then response.Write "N" Else response.Write "Y"%></td>
									<td></td>
									<td><% if Left(objRS("CauseDeath"),4)="4600" then response.Write "Y"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4601" then response.Write "Y"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4602" then response.Write "Y"%></td>				
									<td></td>				
									<td></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4604" then response.Write "Y"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4605" then response.Write "Y"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4606" then response.Write "Y"%></td>				
									<td></td>	
							<%ELse%>
									<td>N</td>
									<td><%=right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
									<td><% if Left(objRS("CauseDeath"),4)="4600" or objRS1("Treatment")="Primary non function" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4601" or objRS1("Treatment")="Vascular thrombosis" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4602" or objRS1("Treatment")="Biliary tract complications" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if objRS1("Treatment")="Hepatitis DeNovo" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if objRS1("Treatment")="Hepatitis recurrent" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4604" or objRS1("Treatment")="Recurrent disease" then response.Write "Y" else response.Write "N" %></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4605" or objRS1("Treatment")="Acute rejection" then response.Write "Y" else response.Write "N"%></td>				
									<td><% if Left(objRS("CauseDeath"),4)="4606" or objRS1("Treatment")="Infection" then response.Write "Y" else response.Write "N"%></td>				
									<td><%=objRS1("OtherTreatment")%></td>	
							<%end If%>
							

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>
							<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL','ALT','ALB','CRE','PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3
								If objRS1.EOF then %>
								<td></td>
								<%Else%>
								<td><%=right("00"&Month(objRS1("LabDate")), 2)&right("00"&Day(objRS1("LabDate")), 2)&Year(objRS1("LabDate"))%></td>
								<%end IF
								objRS1.Close
								Set objRS1 = Nothing%>
								
							<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing					
								
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>	
							
							<td>
								 <% If objRS("RejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("RejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("RejectionEpisode")="No"  Then Response.Write "3"%>
							</td>
							<td><% If objRS("LBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("LBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("LBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							</td>
							<td><%=Left(objRS("BioAntiViral"),1)%></td>
							<td><% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "1"%>
								<% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "2"%>
								<% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "4"%>
								<% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "8"%>
								<% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "16"%>
								<% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "32"%>
								<% If objRS("BioAntiViralType")="HBIG" Then Response.Write "64"%>
								<% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "256"%>
								<% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "1024"%>
								<% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "512"%>
								<% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "128"%>
							</td>
							<td><%=objRS("OtherBioVaccine")%></td>
							<td></td>
							<td><%if objRS("Photopheresis")=1 or objRS("Plasmapheresis")=1 or objRS("TLI")=1 Then Response.Write "Y" Else Response.Write "N"%></td>
							<td><%if objRS("Photopheresis")=1 Then Response.Write "1" else if objRS("Plasmapheresis")=1 Then Response.Write "2" else if objRS("TLI")=1 Then Response.Write "4" %></td>
							<td><%=Left(objRS("AntiRejMed"),1)%></td>
							<td><%=Left(objRS("Immunosuppres"),1)%></td>
							
							<td></td>
							
							<%for iCounter=105 to 113%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("HCAb")="Positive" Then Response.Write "P"%>
								 <% If objRS("HCAb")="Negative" Then Response.Write "N"%>
								 <% If objRS("HCAb")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("HCAb")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
							<td>
								 <% If objRS("EBVIgG")="Positive" Then Response.Write "P"%>
								 <% If objRS("EBVIgG")="Negative" Then Response.Write "N"%>
								 <% If objRS("EBVIgG")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("EBVIgG")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
						</tr>	
						</table>


						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step2: Display the TRR report of a selected Kidney and Pancreas Recipient
' *******************************************************************************************************
		ElseIf Len(objRS4("KidneyType"))>0  and Len(objRS4("PancreasType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney-Pancreas Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td>TRR Record Key</td>
							
							<%for iCounter=1 to 37%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>KPaymentPrimary</td>
							<td>KForeignGvt</td>
							<td>KPaymentSecondary</td>
							<td>PPaymentPrimary</td>
							<td>PForeignGvt</td>
							<td>PPaymentSecondary</td>
							<%for iCounter=39 to 44%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>BMI</td>
							<td>BMIile</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<%for iCounter=45 to 49%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>SerumCr</td>
							<td>SerumCrST</td>
							
							<%for iCounter=50 to 100%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>ResumedMaintDialysis</td>
							<td>DateResumed</td>
							<td>DialysisProvider</td>
							<td>DialysisCenter</td>
							
							<%For iCounter=101 to 112%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>SerumCrAtDischarge</td>
							<td>SerumCrSTAtDischarge</td>
							
							<%For iCounter=113 to 160%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							
							<%for iCounter=1 to 37%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>	
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
							<%for iCounter=39 to 44%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							<td>BMI</td>
							<td>BMIile</td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<%Else%>
							<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
							<td><%=objRS1("TxDate")%>&nbsp;</td>
							<td><%=objRS1("GfailureDate")%>&nbsp;</td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
								<td><%=objRS1("TxDate")%>&nbsp;</td>
								<td><%=objRS1("GfailureDate")%>&nbsp;</td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<%Else%>
									<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
									<td><%=objRS1("TxDate")%>&nbsp;</td>
									<td><%=objRS1("GfailureDate")%>&nbsp;</td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<%for iCounter=45 to 49%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
									
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
								
							<%for iCounter=50 to 79%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							<%varPump=0%>
							<%if Len(objRS("PumpHr"))>0 then varPump=objRS("PumpHr")%>
							<%if Len(objRS("PumpMin"))>0 then varPump=varPump + objRS("PumpMin")/60 %>
							<td><%=FormatNumber(Left(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<td></td>
							<td><%=objRS("KWarmIschemiaTime")+objRS("KAnastomoticTime")%></td>	
							<td></td>
							
							<% if Len(objRS("2ndLKTotalColdIschemia"))>0 then%>
							<td><%=FormatNumber(Left(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<%Else%>
							<td></td>
							<%end If%>
							<td></td>
							<td><%=objRS("2ndLKWarmIschemiaTime")+objRS("2ndLKAnastomoticTime")%></td>	
							<td></td>
							<%varPAnast=0%>
							<%if Len(objRS("PAnastomoticTime"))>0 then varPAnast=objRS("PAnastomoticTime")/60%>
							<td><%=FormatNumber(Left(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")+2,2),"m","")/6,0)) + varPAnast%></td>
							<%for iCounter=89 to 100%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
							<td>No</td>
							<td></td>
							<td></td>
							<td></td>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

							<td>Yes</td>
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS2("Provider#")%></td>
							<td><%=objRS2("Center")%></td>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
						<%Else%>
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS1("Treatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
							
							<%for iCounter=103 to 112%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing		
						for iCounter=113 to 160%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							
								
							
						</tr>	
						<tr><td></td>
							
							<%for iCounter=1 to 22%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td><%If Len(objRS("DeathDate"))>0 then %>
								D							
								<%else%>
								<%If objRS("UnosPatientStatus")="Living" Then Response.Write "A"%>
								<% If objRS("UnosPatientStatus")="Dead" Then Response.Write "D"%>
								 <% If objRS("UnosPatientStatus")="Lost" Then Response.Write "L"%>
								 <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "R"%>
								 <%if objRS("UnosPatientStatus")="Unknown" Then Response.Write "U"%>
								<%end If%>	 
							</td>
							<td><%=Left(objRS("CauseDeath"),4)%></td>
							<%for iCounter=25 to 33%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "2100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "2090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "2080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "2070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "2060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "2050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "2040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "2030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "2020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "2010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								<% If objRS("PhyCapacity")="No Limitations" Then Response.Write "1"%>
								<% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "2"%>
								<% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "3"%>
								<% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "996"%>
								<% If objRS("PhyCapacity")="Unknown" Then Response.Write "998"%>
											
							</td>
							<td>
								<%if objRS("Working")="Yes" then response.write "Y"%>
								<%if objRS("Working")="Unk" then response.write "U"%>
								<%if objRS("Working")="No" then response.write "N"%>
							</td>
							<td>
								<%if objRS("Working")="No" then%>
									<%if objRS("EmploymentStatus")="Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Inability to Find Work" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Not Working by Choice" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Not Working due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Not Working Unable to find Employment" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Homemaker" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Other" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Disability" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Not Working Reason Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td>
								<%if objRS("Working")="Yes" then %>
									<%if objRS("EmploymentStatus")="Working Full Time" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Working Part Time by Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disability" then response.write "3"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Patient Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time Reason Unknown" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td></td>
							<td></td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "10"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "7"%>
									<%if objRS1("Type")="Foreign Government" then response.Write "12"%>
									<%if objRS1("Type")="Self" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Department of VA" then response.Write "6"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "14"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Pending" then response.Write "11"%>
									<%if objRS1("Type")="Medicare" then response.Write "13"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Dept Veterans Affairs" then response.Write "6"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
								<td><%=objRS1("ForeignGvt")%></td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "6"%>
									<%if objRS1("Type")="Self" then response.Write "7"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "12"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare" then response.Write "11"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "10"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "7"%>
									<%if objRS1("Type")="Foreign Government" then response.Write "12"%>
									<%if objRS1("Type")="Self" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Department of VA" then response.Write "6"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "14"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Pending" then response.Write "11"%>
									<%if objRS1("Type")="Medicare" then response.Write "13"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Dept Veterans Affairs" then response.Write "6"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
								<td><%=objRS1("ForeignGvt")%></td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "6"%>
									<%if objRS1("Type")="Self" then response.Write "7"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "12"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare" then response.Write "11"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
								
							<%for iCounter=39 to 44%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>	
							<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							<td></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<%Else%>
							<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
							</td>
							<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
							<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								<%Else%>
								<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
								</td>
								<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
								<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td></td>
									<td></td>
									<td></td>
									<%Else%>
									<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
									<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
									<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
									<%if objRS1("Organ")="Liver" then response.Write "LI"%>
									<%if objRS1("Organ")="Heart" then response.Write "HR"%>
									<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
									<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
									<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
									</td>
									<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
									<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "U"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "N"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="" Then Response.Write "U"%>
										
							</td>
							<td><%=objRS("FirstDialysis")%></td>
							<td><%=objRS("FirstDialysisST")%></td>
							<td><%=objRS("Insulin")%></td>
							<td><%=objRS("InsulinST")%></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
							<td>
										<% If objRS("CMVIgG")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgG")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" or objRS("CMVIgG")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgG")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("CMVIgM")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgM")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" or objRS("CMVIgM")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgM")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBcAb")="Positive" Then Response.Write "P"%>
										<% If objRS("HBcAb")="Negative" Then Response.Write "N"%>
										<% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" or objRS("HBcAb")="Pending" Then Response.Write "U"%>
										<% If objRS("HBcAb")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBsAg")="Positive" Then Response.Write "P"%>
										<% If objRS("HBsAg")="Negative" Then Response.Write "N"%>
										<% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" or objRS("HBsAg")="Pending" Then Response.Write "U"%>
										<% If objRS("HBsAg")="Not Done" Then Response.Write "ND"%>
							</td>
							<td><% If objRS("CadaverBx")="No Biospy Done" Then Response.Write "N" Else if Len(objRS("CadaverBx"))>0 then Response.Write "Y" %>
							</td>	
							<td><%=Left(objRS("Transfusions"),1)%></td>	
							
							<td><%=Left(objRS("ToleranceIndUsed"),1)%></td>	
							<td><% If objRS("Pregnancies")="" Then Response.Write "998"%>
								<% If objRS("Pregnancies")="No Pregnancy" Then Response.Write "0"%>
								<% If objRS("Pregnancies")="1" Then Response.Write "1"%>
								 <% If objRS("Pregnancies")="2" Then Response.Write "2"%>
								 <% If objRS("Pregnancies")="3" Then Response.Write "3"%>
								<% If objRS("Pregnancies")="4" Then Response.Write "4"%>
								<% If objRS("Pregnancies")="5" Then Response.Write "5"%>
								<% If objRS("Pregnancies")="More than 5" Then Response.Write "6"%>
								<% If objRS("Pregnancies")="Unknown" Then Response.Write "998"%>
							</td>	
							
							<td><%=Left(objRS("MalignancyListTx"),1)%></td>	
							<td>
								 <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("MalignancyType")="Liver" Then Response.Write "2048"%>
								 <% If objRS("MalignancyType")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("MalignancyType")="Other" Then Response.Write "1024"%>
								 <%if objRS("MalignancyType")="Breast" Then Response.Write "16"%>
								 <%If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("MalignancyType")="Lung" Then Response.Write "128"%>
								 <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								</td>	
								<td><%=objRS("MalignancySpecify")%></td>	
								
							<td>1</td>
							<td>1</td>
							<td><% If objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td><% If objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric" Then Response.Write "318" %>
								<% If objRS("KidneyType")="Right Cadaveric" Then Response.Write "316" %>
								<% If objRS("KidneyType")="Left Cadaveric" Then Response.Write "317" %>
							</td>	
							<td><% If objRS("RevascularType")="After" Then Response.Write "3" %>
								<% If objRS("RevascularType")="Before" Then Response.Write "1" %>
								<% If objRS("RevascularType")="N/A" Then Response.Write "996" %>
								<% If objRS("RevascularType")="Simultaneous" Then Response.Write "2" %>
							</td>
							<td>
								<% If objRS("KGraftLocation")="Midline" Then Response.Write "1"%>
								<% if objRS("KGraftLocation")="Iliac fossa PA right/KI left" Then Response.Write "2"%>
								<% If objRS("KGraftLocation")="Iliac fossa PA left/KI right" Then Response.Write "3"%>
								<% If objRS("KGraftLocation")="Right" Then Response.Write "4"%>
								<% If objRS("KGraftLocation")="Left" Then Response.Write "5"%>
							</td>	
							<td><% If objRS("KGraftPlacement")="Intra-peritoneal" Then Response.Write "1" %>
								<% If objRS("KGraftPlacement")="Retro-peritoneal" Then Response.Write "2" %>
								<% If objRS("KGraftPlacement")="Partial intra/retro-peritoneal" Then Response.Write "3" %>
							</td>
							<td><% If objRS("POpTechnique")="Simultaneous kidney-pancreas" Then Response.Write "1" %>
								<% If objRS("POpTechnique")="Cluster" Then Response.Write "2" %>
								<% If objRS("POpTechnique")="Multi-organ non-cluster" Then Response.Write "3" %>
							</td>	
							<td><% If objRS("DuctManagt")="Enteric w/roux-en-Y" Then Response.Write "1"%>
								<% If objRS("DuctManagt")="Enteric w/o roux-en-Y" Then Response.Write "2"%>
								<% If objRS("DuctManagt")="Cystostomy" Then Response.Write "3"%>
								<% If objRS("DuctManagt")="Duct injection immediate" Then Response.Write "4"%>
								<% If objRS("DuctManagt")="Duct injection delayed" Then Response.Write "5"%>
								<% If objRS("DuctManagt")="Other specify" Then Response.Write "999"%>
							</td>
							<td><%=objRS("OtherDuctManagt")%></td>	
							<td><% If objRS("PVenousManagt")="Right external iliacs" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Left external iliacs" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Right common iliac" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Left common iliac" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="IVC" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Portal system" Then Response.Write "2"%>
								<% If objRS("PVenousManagt")="NA/Multi-organ cluster" Then Response.Write "3"%>
							</td>
							<td><% If objRS("Reconstruction")="Celiac with pancreas" Then Response.Write "1"%>
								<% If objRS("Reconstruction")="Y-graft to SPA & SMA" Then Response.Write "2"%>
								<% If objRS("Reconstruction")="SPA to SMA direct" Then Response.Write "3"%>
								<% If objRS("Reconstruction")="SPA to SMA with interposition" Then Response.Write "4"%>
								<% If objRS("Reconstruction")="SPA alone" Then Response.Write "5"%>
								<% If objRS("Reconstruction")="Other specify" or objRS("Reconstruction")="Other" Then Response.Write "999"%>
							</td>
							<td><%=objRS("ReconstructionSpecify")%></td>	
							<td><%=Left(objRS("PVenousExtensionGraft"),1)%></td>	
							<%varPump=0%>
							<%if Len(objRS("PumpHr"))>0 then varPump=objRS("PumpHr")%>
							<%if Len(objRS("PumpMin"))>0 then varPump=varPump + objRS("PumpMin")/60 %>
							<td><%=FormatNumber(Left(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<td></td>
							<td><%=objRS("KWarmIschemiaTime")+objRS("KAnastomoticTime")%></td>	
							<td></td>
							<% if Len(objRS("2ndLKTotalColdIschemia"))>0 then%>
							<td><%=FormatNumber(Left(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<%Else%>
							<td></td>
							<%end If%>
							<td></td>
							<td><%=objRS("2ndLKWarmIschemiaTime")+objRS("2ndLKAnastomoticTime")%></td>	
							<td></td>
							<%varPAnast=0%>
							<%if Len(objRS("PAnastomoticTime"))>0 then varPAnast=objRS("PAnastomoticTime")/60%>
							<td><%=FormatNumber(Left(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")+2,2),"m","")/6,0)) + varPAnast%></td>
							<td></td>
							<td><% If objRS("Preservation")="Cold storage" or objRS("Preservation")="Ice" or objRS("Preservation")="Cold storage and pumped" Then Response.Write "1"%>
								<% If objRS("Preservation")="Pumped"  or objRS("Preservation")="Pump" Then Response.Write "2"%>
								<% If objRS("Preservation")="N/A" Then Response.Write "3"%>
							</td>
							<td><% If objRS("ReceivedOnIce")="Stayed on ice" Then Response.Write "1"%>
								<% If objRS("ReceivedOnIce")="Put on pump" Then Response.Write "2"%>
							</td>	
							<td><% If objRS("ReceivedOnPump")="Stayed on pump" Then Response.Write "1"%>
								<% If objRS("ReceivedOnPump")="Put on ice" Then Response.Write "2"%>
							</td>
							<%for iCounter=93 to 96%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td><%=Left(objRS("IncidentTumorFound"),1)%></td>
							<td><% If objRS("TumorFoundType")="Oncocytoma" Then Response.Write "1"%>
								<% If objRS("TumorFoundType")="Renal Cell Carcinoma" Then Response.Write "2"%>
								<% If objRS("TumorFoundType")="Carcinoid" Then Response.Write "3"%>
								<% If objRS("TumorFoundType")="Adenoma" Then Response.Write "4"%>
								<% If objRS("TumorFoundType")="Transitional Cell Carcinoma" Then Response.Write "5"%>
								<% If objRS("TumorFoundType")="Other Primary Kidney Tumor" Then Response.Write "999"%>
											</td>
							<td></td>
							<td><% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "N" else response.Write "Y"%></td>
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
							<td>N</td>
							<td></td>
							<td></td>
							<td></td>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

							<td>Y</td>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
							<td><%=objRS2("Provider#")%></td>
							<td><%=objRS2("Center")%></td>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
								<td></td>
								<td></td>
						<%Else%>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
							<td><%if objRS1("Treatment")="Hyperacute rejection" then response.Write "1" %>
							    <%if objRS1("Treatment")="Acute rejection" then response.Write "2" %>
							    <%if objRS1("Treatment")="Primary failure" then response.Write "3" %>
							    <%if objRS1("Treatment")="Graft thrombosis" then response.Write "4" %>
							    <%if objRS1("Treatment")="Infection" then response.Write "5" %>
							    <%if objRS1("Treatment")="Surgical complications" then response.Write "6" %>
							    <%if objRS1("Treatment")="Urological complications" then response.Write "7" %>
							    <%if objRS1("Treatment")="Recurrent disease" then response.Write "8" %>
							    <%if objRS1("Treatment")="Other" then response.Write "999" %>
							</td>
							<td><%=objRS1("OtherTreatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney Rejection acute' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Renal artery thrombosis','Renal vein thrombosis') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Area='Infection' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
						
						<td></td>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Recurrent disease','Recurrent disease treatment') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
							<td>
								 <% If objRS("KTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("KTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("KTreatedRej")="No"  Then Response.Write "3"%>
							</td>
							<td><% If objRS("KBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("KBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("KBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							</td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing		
							
								
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>	
							<td><%=Left(objRS("KProduced>40ml Urine"),1)%></td>
							<td><%=Left(objRS("NeedDialysisWithinWeek"),1)%></td>
							<td><%=Left(objRS("CrDecline"),1)%></td>
							<td><% If objRS("PGraftStatus")="Functionning" Then Response.Write "Y"%>
								<% If objRS("PGraftStatus")="Partial Function" Then Response.Write "P"%>
								<% If objRS("PGraftStatus")="Failed" Then Response.Write "N"%>
							</td>
							<td><% If objRS("MethodInsulin")="Yes" Then Response.Write "1"%>
								<% If objRS("MedSugar")="Yes" Then Response.Write "2"%>
								<% If objRS("MethodDiet")="Yes" Then Response.Write "8"%> 
								<% If objRS("MethodNoTreat")="Yes" Then Response.Write "16"%>
							</td>
							<td><%If Len(objRS("DateInsulinMedResumed"))>0 then response.write right("00"&Month(objRS("DateInsulinMedResumed")), 2)&right("00"&Day(objRS("DateInsulinMedResumed")), 2)&Year(objRS("DateInsulinMedResumed"))%></td>
								
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
						<%Else%>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
													
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
						<td><%=Left(objRS("PRemoved"),1)%></td>
						<td><%If Len(objRS("DatePRemoved"))>0 then response.write right("00"&Month(objRS("DatePRemoved")), 2)&right("00"&Day(objRS("DatePRemoved")), 2)&Year(objRS("DatePRemoved"))%></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
								<td></td>
						<%Else%>
							<td><%if objRS1("Treatment")="Graft/Vascular thrombosis" then response.Write "1" %>
							    <%if objRS1("Treatment")="Acute rejection" then response.Write "6" %>
							    <%if objRS1("Treatment")="Anastomotic leak" then response.Write "4" %>
							    <%if objRS1("Treatment")="Bleeding" then response.Write "3" %>
							    <%if objRS1("Treatment")="Infection" then response.Write "2" %>
							    <%if objRS1("Treatment")="Primary non-function" then response.Write "5" %>
							    <%if objRS1("Treatment")="Chronic rejection" then response.Write "7" %>
							    <%if objRS1("Treatment")="Hyperacute rejection" then response.Write "8" %>
							    <%if objRS1("Treatment")="Biopsy proven isletitis" then response.Write "9" %>
							    <%if objRS1("Treatment")="Pancreatitis" then response.Write "10" %>
							    <%if objRS1("Treatment")="Other" then response.Write "999" %>
							</td>
							<td><%=objRS1("OtherTreatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>		
						<td></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Area='Infection' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Bleeding of pancreas' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Anastomosis bladder leak','Anastomosis bowel leak') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						
						<td></td>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas Rejection acute' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						<td></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
							<td>
								 <% If objRS("PTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("PTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("PTreatedRej")="No"  Then Response.Write "3"%>
							</td>
							<td><% If objRS("PBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("PBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("PBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							</td>	
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Anastomosis bladder leak','Anastomosis bowel leak') and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
							<%for iCounter=137 to 140%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>	
								
								
								
							<td><%=Left(objRS("BioAntiViral"),1)%></td>
							<td><% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "1"%>
								<% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "2"%>
								<% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "4"%>
								<% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "8"%>
								<% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "16"%>
								<% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "32"%>
								<% If objRS("BioAntiViralType")="HBIG" Then Response.Write "64"%>
								<% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "256"%>
								<% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "1024"%>
								<% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "512"%>
								<% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "128"%>
							</td>
							<td><%=objRS("OtherBioVaccine")%></td>
							<td></td>
							<td><%if objRS("Photopheresis")=1 or objRS("Plasmapheresis")=1 or objRS("TLI")=1 Then Response.Write "Y" Else Response.Write "N"%></td>
							<td><%if objRS("Photopheresis")=1 Then Response.Write "1" else if objRS("Plasmapheresis")=1 Then Response.Write "2" else if objRS("TLI")=1 Then Response.Write "4" %></td>
							<td><%=Left(objRS("AntiRejMed"),1)%></td>
							<td><%=Left(objRS("Immunosuppres"),1)%></td>
							
							<td></td>
							
							<%for iCounter=150 to 158%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("HCAb")="Positive" Then Response.Write "P"%>
								 <% If objRS("HCAb")="Negative" Then Response.Write "N"%>
								 <% If objRS("HCAb")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("HCAb")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
							<td>
								 <% If objRS("EBVIgG")="Positive" Then Response.Write "P"%>
								 <% If objRS("EBVIgG")="Negative" Then Response.Write "N"%>
								 <% If objRS("EBVIgG")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("EBVIgG")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
						</tr>	
						</table>
					
						
						
						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


' *******************************************************************************************************
' * Step3: Display the TRR report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf Len(objRS4("KidneyType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td>TRR Record Key</td>
							
							<%for iCounter=1 to 34%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>KPaymentPrimary</td>
							<td>KForeignGvt</td>
							<td>KPaymentSecondary</td>
						
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<%for iCounter=36 to 38%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>SerumCr</td>
							<td>SerumCrST</td>
							
							<%for iCounter=39 to 77%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>ResumedMaintDialysis</td>
							<td>DateResumed</td>
							<td>DialysisProvider</td>
							<td>DialysisCenter</td>
							
							<%For iCounter=78 to 87%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>SerumCrAtDischarge</td>
							<td>SerumCrSTAtDischarge</td>
							
							<%For iCounter=88 to 120%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							
							<%for iCounter=1 to 34%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>	
								
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<%Else%>
							<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
							<td><%=objRS1("TxDate")%>&nbsp;</td>
							<td><%=objRS1("GfailureDate")%>&nbsp;</td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
								<td><%=objRS1("TxDate")%>&nbsp;</td>
								<td><%=objRS1("GfailureDate")%>&nbsp;</td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<%Else%>
									<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
									<td><%=objRS1("TxDate")%>&nbsp;</td>
									<td><%=objRS1("GfailureDate")%>&nbsp;</td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<%for iCounter=36 to 38%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
									
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
								
							<%for iCounter=39 to 58%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							<%varPump=0%>
							<%if Len(objRS("PumpHr"))>0 then varPump=objRS("PumpHr")%>
							<%if Len(objRS("PumpMin"))>0 then varPump=varPump + objRS("PumpMin")/60 %>
							<td><%=FormatNumber(Left(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<td></td>
							<td><%=objRS("KWarmIschemiaTime")+objRS("KAnastomoticTime")%></td>	
							<td></td>
							
							<% if Len(objRS("2ndLKTotalColdIschemia"))>0 then%>
							<td><%=FormatNumber(Left(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<%Else%>
							<td></td>
							<%end If%>
							<td></td>
							<td><%=objRS("2ndLKWarmIschemiaTime")+objRS("2ndLKAnastomoticTime")%></td>	
							<td></td>
							<%for iCounter=67 to 77%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
							<td>No</td>
							<td></td>
							<td></td>
							<td></td>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

							<td>Yes</td>
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS2("Provider#")%></td>
							<td><%=objRS2("Center")%></td>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
						<%Else%>
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS1("Treatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
							
							<%for iCounter=80 to 87%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing		
						for iCounter=88 to 120%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							
								
							
						</tr>	
						<tr><td></td>
							
							<%for iCounter=1 to 20%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td><%If Len(objRS("DeathDate"))>0 then %>
								D							
								<%else%>
								<%If objRS("UnosPatientStatus")="Living" Then Response.Write "A"%>
								<% If objRS("UnosPatientStatus")="Dead" Then Response.Write "D"%>
								 <% If objRS("UnosPatientStatus")="Lost" Then Response.Write "L"%>
								 <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "R"%>
								 <%if objRS("UnosPatientStatus")="Unknown" Then Response.Write "U"%>
								<%end If%>	 
							</td>
							<td><%=Left(objRS("CauseDeath"),4)%></td>
							<%for iCounter=23 to 30%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "2100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "2090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "2080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "2070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "2060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "2050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "2040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "2030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "2020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "2010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								<% If objRS("PhyCapacity")="No Limitations" Then Response.Write "1"%>
								<% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "2"%>
								<% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "3"%>
								<% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "996"%>
								<% If objRS("PhyCapacity")="Unknown" Then Response.Write "998"%>
											
							</td>
							<td>
								<%if objRS("Working")="Yes" then response.write "Y"%>
								<%if objRS("Working")="Unk" then response.write "U"%>
								<%if objRS("Working")="No" then response.write "N"%>
							</td>
							<td>
								<%if objRS("Working")="No" then%>
									<%if objRS("EmploymentStatus")="Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Inability to Find Work" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Not Working by Choice" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Not Working due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Not Working Unable to find Employment" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Homemaker" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Other" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Disability" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Not Working Reason Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td>
								<%if objRS("Working")="Yes" then %>
									<%if objRS("EmploymentStatus")="Working Full Time" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Working Part Time by Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disability" then response.write "3"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Patient Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time Reason Unknown" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td></td>
							<td></td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "10"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "7"%>
									<%if objRS1("Type")="Foreign Government" then response.Write "12"%>
									<%if objRS1("Type")="Self" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Department of VA" then response.Write "6"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "14"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Pending" then response.Write "11"%>
									<%if objRS1("Type")="Medicare" then response.Write "13"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Dept Veterans Affairs" then response.Write "6"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
								<td><%=objRS1("ForeignGvt")%></td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "6"%>
									<%if objRS1("Type")="Self" then response.Write "7"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "12"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare" then response.Write "11"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
							
								
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<%Else%>
							<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
							</td>
							<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
							<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								<%Else%>
								<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
								</td>
								<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
								<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td></td>
									<td></td>
									<td></td>
									<%Else%>
									<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
									<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
									<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
									<%if objRS1("Organ")="Liver" then response.Write "LI"%>
									<%if objRS1("Organ")="Heart" then response.Write "HR"%>
									<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
									<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
									<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
									</td>
									<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
									<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "U"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "N"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="" Then Response.Write "U"%>
										
							</td>
							<td><%=objRS("FirstDialysis")%></td>
							<td><%=objRS("FirstDialysisST")%></td>
						
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
							<td>
										<% If objRS("CMVIgG")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgG")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" or objRS("CMVIgG")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgG")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("CMVIgM")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgM")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" or objRS("CMVIgM")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgM")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBcAb")="Positive" Then Response.Write "P"%>
										<% If objRS("HBcAb")="Negative" Then Response.Write "N"%>
										<% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" or objRS("HBcAb")="Pending" Then Response.Write "U"%>
										<% If objRS("HBcAb")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBsAg")="Positive" Then Response.Write "P"%>
										<% If objRS("HBsAg")="Negative" Then Response.Write "N"%>
										<% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" or objRS("HBsAg")="Pending" Then Response.Write "U"%>
										<% If objRS("HBsAg")="Not Done" Then Response.Write "ND"%>
							</td>
							<td><% If objRS("CadaverBx")="No Biospy Done" Then Response.Write "N" Else if Len(objRS("CadaverBx"))>0 then Response.Write "Y" %>
							</td>	
							<td><%=Left(objRS("Transfusions"),1)%></td>	
							
							<td><%=Left(objRS("ToleranceIndUsed"),1)%></td>	
							<td><% If objRS("Pregnancies")="" Then Response.Write "998"%>
								<% If objRS("Pregnancies")="No Pregnancy" Then Response.Write "0"%>
								<% If objRS("Pregnancies")="1" Then Response.Write "1"%>
								 <% If objRS("Pregnancies")="2" Then Response.Write "2"%>
								 <% If objRS("Pregnancies")="3" Then Response.Write "3"%>
								<% If objRS("Pregnancies")="4" Then Response.Write "4"%>
								<% If objRS("Pregnancies")="5" Then Response.Write "5"%>
								<% If objRS("Pregnancies")="More than 5" Then Response.Write "6"%>
								<% If objRS("Pregnancies")="Unknown" Then Response.Write "998"%>
							</td>	
							
							<td><%=Left(objRS("MalignancyListTx"),1)%></td>	
							<td>
								 <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("MalignancyType")="Liver" Then Response.Write "2048"%>
								 <% If objRS("MalignancyType")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("MalignancyType")="Other" Then Response.Write "1024"%>
								 <%if objRS("MalignancyType")="Breast" Then Response.Write "16"%>
								 <%If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("MalignancyType")="Lung" Then Response.Write "128"%>
								 <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								</td>	
								<td><%=objRS("MalignancySpecify")%></td>	
								
							<td>1</td>
							<td>0</td>
							<td><% If objRS("RecipientCat")="Simultaneous Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td><% If objRS("KidneyType")="Cadaveric" or objRS("KidneyType")="Right&Left Cadaveric" Then Response.Write "318" %>
								<% If objRS("KidneyType")="Right Cadaveric" Then Response.Write "316" %>
								<% If objRS("KidneyType")="Left Cadaveric" Then Response.Write "317" %>
							</td>	
							
							<%varPump=0%>
							<%if Len(objRS("PumpHr"))>0 then varPump=objRS("PumpHr")%>
							<%if Len(objRS("PumpMin"))>0 then varPump=varPump + objRS("PumpMin")/60 %>
							<td><%=FormatNumber(Left(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("KTotalColdIschemia"),InStr(objRS("KTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<td></td>
							<td><%=objRS("KWarmIschemiaTime")+objRS("KAnastomoticTime")%></td>	
							<td></td>
							
							<% if Len(objRS("2ndLKTotalColdIschemia"))>0 then%>
							<td><%=FormatNumber(Left(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("2ndLKTotalColdIschemia"),InStr(objRS("2ndLKTotalColdIschemia"),"h")+2,2),"m","")/6,0)) + varPump%></td>
							<%Else%>
							<td></td>
							<%end If%>
							<td></td>
							<td><%=objRS("2ndLKWarmIschemiaTime")+objRS("2ndLKAnastomoticTime")%></td>	
							<td></td>
							<td><% If objRS("Preservation")="Cold storage" or objRS("Preservation")="Ice" or objRS("Preservation")="Cold storage and pumped" Then Response.Write "1"%>
								<% If objRS("Preservation")="Pumped"  or objRS("Preservation")="Pump" Then Response.Write "2"%>
								<% If objRS("Preservation")="N/A" Then Response.Write "3"%>
							</td>
							<td><% If objRS("ReceivedOnIce")="Stayed on ice" Then Response.Write "1"%>
								<% If objRS("ReceivedOnIce")="Put on pump" Then Response.Write "2"%>
							</td>	
							<td><% If objRS("ReceivedOnPump")="Stayed on pump" Then Response.Write "1"%>
								<% If objRS("ReceivedOnPump")="Put on ice" Then Response.Write "2"%>
							</td>
							<%for iCounter=70 to 73%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td><%=Left(objRS("IncidentTumorFound"),1)%></td>
							<td><% If objRS("TumorFoundType")="Oncocytoma" Then Response.Write "1"%>
								<% If objRS("TumorFoundType")="Renal Cell Carcinoma" Then Response.Write "2"%>
								<% If objRS("TumorFoundType")="Carcinoid" Then Response.Write "3"%>
								<% If objRS("TumorFoundType")="Adenoma" Then Response.Write "4"%>
								<% If objRS("TumorFoundType")="Transitional Cell Carcinoma" Then Response.Write "5"%>
								<% If objRS("TumorFoundType")="Other Primary Kidney Tumor" Then Response.Write "999"%>
											</td>
							<td></td>
							<td><% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "N" else response.Write "Y"%></td>
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
							<td>N</td>
							<td></td>
							<td></td>
							<td></td>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

							<td>Y</td>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
							<td><%=objRS2("Provider#")%></td>
							<td><%=objRS2("Center")%></td>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
								<td></td>
								<td></td>
						<%Else%>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
							<td><%if objRS1("Treatment")="Hyperacute rejection" then response.Write "1" %>
							    <%if objRS1("Treatment")="Acute rejection" then response.Write "2" %>
							    <%if objRS1("Treatment")="Primary failure" then response.Write "3" %>
							    <%if objRS1("Treatment")="Graft thrombosis" then response.Write "4" %>
							    <%if objRS1("Treatment")="Infection" then response.Write "5" %>
							    <%if objRS1("Treatment")="Surgical complications" then response.Write "6" %>
							    <%if objRS1("Treatment")="Urological complications" then response.Write "7" %>
							    <%if objRS1("Treatment")="Recurrent disease" then response.Write "8" %>
							    <%if objRS1("Treatment")="Other" then response.Write "999" %>
							</td>
							<td><%=objRS1("OtherTreatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney Rejection acute' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Renal artery thrombosis','Renal vein thrombosis') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Area='Infection' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
						
						<td></td>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Recurrent disease','Recurrent disease treatment') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
							
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing		
							
								
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>	
							<td><%=Left(objRS("KProduced>40ml Urine"),1)%></td>
							<td><%=Left(objRS("NeedDialysisWithinWeek"),1)%></td>
							<td><%=Left(objRS("CrDecline"),1)%></td>
							
							<td>
								 <% If objRS("KTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("KTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("KTreatedRej")="No"  Then Response.Write "3"%>
							</td>
							<td><% If objRS("KBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("KBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("KBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							</td>
							
													
							<%for iCounter=93 to 98%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>	
							<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							<td></td>	
								
								
							<td><%=Left(objRS("BioAntiViral"),1)%></td>
							<td><% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "1"%>
								<% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "2"%>
								<% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "4"%>
								<% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "8"%>
								<% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "16"%>
								<% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "32"%>
								<% If objRS("BioAntiViralType")="HBIG" Then Response.Write "64"%>
								<% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "256"%>
								<% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "1024"%>
								<% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "512"%>
								<% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "128"%>
							</td>
							<td><%=objRS("OtherBioVaccine")%></td>
							<td></td>
							<td><%if objRS("Photopheresis")=1 or objRS("Plasmapheresis")=1 or objRS("TLI")=1 Then Response.Write "Y" Else Response.Write "N"%></td>
							<td><%if objRS("Photopheresis")=1 Then Response.Write "1" else if objRS("Plasmapheresis")=1 Then Response.Write "2" else if objRS("TLI")=1 Then Response.Write "4" %></td>
							<td><%=Left(objRS("AntiRejMed"),1)%></td>
							<td><%=Left(objRS("Immunosuppres"),1)%></td>
							
							<td></td>
							
							<%for iCounter=110 to 118%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("HCAb")="Positive" Then Response.Write "P"%>
								 <% If objRS("HCAb")="Negative" Then Response.Write "N"%>
								 <% If objRS("HCAb")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("HCAb")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
							<td>
								 <% If objRS("EBVIgG")="Positive" Then Response.Write "P"%>
								 <% If objRS("EBVIgG")="Negative" Then Response.Write "N"%>
								 <% If objRS("EBVIgG")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("EBVIgG")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
						</tr>	
						</table>
						
						
						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



' *******************************************************************************************************
' * Step4: Display the TRR report of a selected Pancreas Recipient
' *******************************************************************************************************
			ELseIf Len(objRS4("PancreasType"))>0 Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTRR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Recipient Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td>TRR Record Key</td>
							
							<%for iCounter=1 to 35%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
						
							<td>PPaymentPrimary</td>
							<td>PForeignGvt</td>
							<td>PPaymentSecondary</td>
							<%for iCounter=37 to 42%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>BMI</td>
							<td>BMIile</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<%for iCounter=43 to 47%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>SerumCr</td>
							<td>SerumCrST</td>
							
							<%for iCounter=48 to 118%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							
							<%for iCounter=1 to 35%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("Type")%>&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>	
							
							<%for iCounter=37 to 42%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							<td>BMI</td>
							<td>BMIile</td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<%Else%>
							<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
							<td><%=objRS1("TxDate")%>&nbsp;</td>
							<td><%=objRS1("GfailureDate")%>&nbsp;</td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
								<td><%=objRS1("TxDate")%>&nbsp;</td>
								<td><%=objRS1("GfailureDate")%>&nbsp;</td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<%Else%>
									<td><%=objRS1("Organ")&" "&objRS1("Comments")%>&nbsp;</td>
									<td><%=objRS1("TxDate")%>&nbsp;</td>
									<td><%=objRS1("GfailureDate")%>&nbsp;</td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<%for iCounter=43 to 47%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
									
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
								
							<%for iCounter=48 to 73%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
							
							<%varPAnast=0%>
							<%if Len(objRS("PAnastomoticTime"))>0 then varPAnast=objRS("PAnastomoticTime")/60%>
							<td><%=FormatNumber(Left(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")+2,2),"m","")/6,0)) + varPAnast%></td>
							<td></td>
							<%for iCounter=76 to 118%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							
												
						</tr>	
						<tr><td></td>
							
							<%for iCounter=1 to 20%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td><%If Len(objRS("DeathDate"))>0 then %>
								D							
								<%else%>
								<%If objRS("UnosPatientStatus")="Living" Then Response.Write "A"%>
								<% If objRS("UnosPatientStatus")="Dead" Then Response.Write "D"%>
								 <% If objRS("UnosPatientStatus")="Lost" Then Response.Write "L"%>
								 <% If objRS("UnosPatientStatus")="Retransplanted" Then Response.Write "R"%>
								 <%if objRS("UnosPatientStatus")="Unknown" Then Response.Write "U"%>
								<%end If%>	 
							</td>
							<td><%=Left(objRS("CauseDeath"),4)%></td>
							<%for iCounter=23 to 31%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "2100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "2090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "2080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "2070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "2060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "2050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "2040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "2030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "2020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "2010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								<% If objRS("PhyCapacity")="No Limitations" Then Response.Write "1"%>
								<% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "2"%>
								<% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "3"%>
								<% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "996"%>
								<% If objRS("PhyCapacity")="Unknown" Then Response.Write "998"%>
											
							</td>
							<td>
								<%if objRS("Working")="Yes" then response.write "Y"%>
								<%if objRS("Working")="Unk" then response.write "U"%>
								<%if objRS("Working")="No" then response.write "N"%>
							</td>
							<td>
								<%if objRS("Working")="No" then%>
									<%if objRS("EmploymentStatus")="Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Inability to Find Work" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Not Working by Choice" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Not Working due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Not Working Unable to find Employment" then response.write "4"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Homemaker" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Other" then response.write "8"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Patient Choice - Student Full Time/Part Time" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Retired" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Disability" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Not Working Reason Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td>
								<%if objRS("Working")="Yes" then %>
									<%if objRS("EmploymentStatus")="Working Full Time" then response.write "1"%>
									<%if objRS("EmploymentStatus")="Working Part Time by Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disability" then response.write "3"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Demands of Treatment" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Disease" then response.write "2"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Inability to Find Full Time Work" then response.write "5"%>
									<%if objRS("EmploymentStatus")="Working Part Time due to Patient Choice" then response.write "6"%>
									<%if objRS("EmploymentStatus")="Working Part Time Reason Unknown" then response.write "7"%>
									<%if objRS("EmploymentStatus")="Working, Part Time vs. Full Time Unknown" then response.write "998"%>
									<%if objRS("EmploymentStatus")="Unknown" then response.write "998"%>
								
								<%End If%>
							</td>
							<td></td>
							<td></td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "10"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "7"%>
									<%if objRS1("Type")="Foreign Government" then response.Write "12"%>
									<%if objRS1("Type")="Self" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Department of VA" then response.Write "6"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "14"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Pending" then response.Write "11"%>
									<%if objRS1("Type")="Medicare" then response.Write "13"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Dept Veterans Affairs" then response.Write "6"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
								<td><%=objRS1("ForeignGvt")%></td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td></td>
							<%Else%>
								<td><%if objRS1("Type")="Public Insurance - Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare Fee For Service" then response.Write "3"%>
									<%if objRS1("Type")="Free Care" then response.Write "9"%>
									<%if objRS1("Type")="Public Insurance - Other Government" then response.Write "6"%>
									<%if objRS1("Type")="Self" then response.Write "7"%>
									<%if objRS1("Type")="US/State Govt Agency" then response.Write "12"%>
									<%if objRS1("Type")="Private Insurance" then response.Write "1"%>
									<%if objRS1("Type")="Medicare & Choice" then response.Write "4"%>
									<%if objRS1("Type")="Medicare" then response.Write "11"%>
									<%if objRS1("Type")="HMO/PPO" then response.Write "1"%>
									<%if objRS1("Type")="Donation" then response.Write "8"%>
									<%if objRS1("Type")="Public Insurance - Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Medicaid" then response.Write "2"%>
									<%if objRS1("Type")="Public Insurance - Medicare FFS" then response.Write "3"%>
									</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
								
								
							<%for iCounter=37 to 42%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>	
							<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%></td>
							<td></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From PreviousTx Where PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<%Else%>
							<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
							</td>
							<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
							<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
									<td></td>
								<%Else%>
								<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
								</td>
								<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
								<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td></td>
									<td></td>
									<td></td>
									<%Else%>
									<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
									<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
									<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
									<%if objRS1("Organ")="Liver" then response.Write "LI"%>
									<%if objRS1("Organ")="Heart" then response.Write "HR"%>
									<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
									<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
									<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
									</td>
									<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%></td>
									<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%></td>
									<%End IF%>
								<%End IF%>
								
							<%End If%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "U"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "N"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Y"%>
								<% If objRS("DialysisType")="" Then Response.Write "U"%>
										
							</td>
							<td><%=objRS("FirstDialysis")%></td>
							<td><%=objRS("FirstDialysisST")%></td>
							<td><%=objRS("Insulin")%></td>
							<td><%=objRS("InsulinST")%></td>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm>= (date('"&objRS("TxDate")&"')-date('100 days')) and collect_dttm< (date('"&objRS("TxDate")&"'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td></td>
								<td></td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing	
								
								%>
							<td>
										<% If objRS("CMVIgG")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgG")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" or objRS("CMVIgG")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgG")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("CMVIgM")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgM")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" or objRS("CMVIgM")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgM")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBcAb")="Positive" Then Response.Write "P"%>
										<% If objRS("HBcAb")="Negative" Then Response.Write "N"%>
										<% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" or objRS("HBcAb")="Pending" Then Response.Write "U"%>
										<% If objRS("HBcAb")="Not Done" Then Response.Write "ND"%>
							</td>
							<td>
										<% If objRS("HBsAg")="Positive" Then Response.Write "P"%>
										<% If objRS("HBsAg")="Negative" Then Response.Write "N"%>
										<% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" or objRS("HBsAg")="Pending" Then Response.Write "U"%>
										<% If objRS("HBsAg")="Not Done" Then Response.Write "ND"%>
							</td>
							
							
							<td><%=Left(objRS("MalignancyListTx"),1)%></td>	
							<td>
								 <% If objRS("MalignancyType")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("MalignancyType")="Liver" Then Response.Write "2048"%>
								 <% If objRS("MalignancyType")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("MalignancyType")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("MalignancyType")="Other" Then Response.Write "1024"%>
								 <%if objRS("MalignancyType")="Breast" Then Response.Write "16"%>
								 <%If objRS("MalignancyType")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("MalignancyType")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("MalignancyType")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("MalignancyType")="Lung" Then Response.Write "128"%>
								 <% If objRS("MalignancyType")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								</td>	
								<td><%=objRS("MalignancySpecify")%></td>	
								
							<td>0</td>
							<td>1</td>
							<td><% If objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "1" else response.Write "0"%></td>	
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td><% If objRS("PancreasType")="Cadaveric" then response.Write "204" %>
								
							</td>	
							<td><% If objRS("RevascularType")="After" Then Response.Write "3" %>
								<% If objRS("RevascularType")="Before" Then Response.Write "1" %>
								<% If objRS("RevascularType")="N/A" Then Response.Write "996" %>
								<% If objRS("RevascularType")="Simultaneous" Then Response.Write "2" %>
							</td>
							<td>
								<% If objRS("PGraftLocation")="Midline" Then Response.Write "1"%>
								<% If objRS("PGraftLocation")="Right" Then Response.Write "4"%>
								<% If objRS("PGraftLocation")="Left" Then Response.Write "5"%>
							</td>	
							<td><% If objRS("PGraftPlacement")="Intra-peritoneal" Then Response.Write "1" %>
								<% If objRS("PGraftPlacement")="Retro-peritoneal" Then Response.Write "2" %>
								<% If objRS("PGraftPlacement")="Partial intra/retro-peritoneal" Then Response.Write "3" %>
							</td>
							<td><% If objRS("POpTechnique")="Simultaneous kidney-pancreas" Then Response.Write "1" %>
								<% If objRS("POpTechnique")="Cluster" Then Response.Write "2" %>
								<% If objRS("POpTechnique")="Multi-organ non-cluster" Then Response.Write "3" %>
							</td>	
							<td><% If objRS("DuctManagt")="Enteric w/roux-en-Y" Then Response.Write "1"%>
								<% If objRS("DuctManagt")="Enteric w/o roux-en-Y" Then Response.Write "2"%>
								<% If objRS("DuctManagt")="Cystostomy" Then Response.Write "3"%>
								<% If objRS("DuctManagt")="Duct injection immediate" Then Response.Write "4"%>
								<% If objRS("DuctManagt")="Duct injection delayed" Then Response.Write "5"%>
								<% If objRS("DuctManagt")="Other specify" Then Response.Write "999"%>
							</td>
							<td><%=objRS("OtherDuctManagt")%></td>	
							<td><% If objRS("PVenousManagt")="Right external iliacs" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Left external iliacs" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Right common iliac" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Left common iliac" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="IVC" Then Response.Write "1"%>
								<% If objRS("PVenousManagt")="Portal system" Then Response.Write "2"%>
								<% If objRS("PVenousManagt")="NA/Multi-organ cluster" Then Response.Write "3"%>
							</td>
							<td><% If objRS("Reconstruction")="Celiac with pancreas" Then Response.Write "1"%>
								<% If objRS("Reconstruction")="Y-graft to SPA & SMA" Then Response.Write "2"%>
								<% If objRS("Reconstruction")="SPA to SMA direct" Then Response.Write "3"%>
								<% If objRS("Reconstruction")="SPA to SMA with interposition" Then Response.Write "4"%>
								<% If objRS("Reconstruction")="SPA alone" Then Response.Write "5"%>
								<% If objRS("Reconstruction")="Other specify" or objRS("Reconstruction")="Other" Then Response.Write "999"%>
							</td>
							<td><%=objRS("ReconstructionSpecify")%></td>	
							<td><%=Left(objRS("PVenousExtensionGraft"),1)%></td>	
							
							<%varPAnast=0%>
							<%if Len(objRS("PAnastomoticTime"))>0 then varPAnast=objRS("PAnastomoticTime")/60%>
							<td><%=FormatNumber(Left(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("PTotalIschemiaTime"),InStr(objRS("PTotalIschemiaTime"),"h")+2,2),"m","")/6,0)) + varPAnast%></td>
							<td></td>
							<td><% If objRS("PGraftStatus")="Functionning" Then Response.Write "Y"%>
								<% If objRS("PGraftStatus")="Partial Function" Then Response.Write "P"%>
								<% If objRS("PGraftStatus")="Failed" Then Response.Write "N"%>
							</td>
							
							<td><% If objRS("MethodInsulin")="Yes" Then Response.Write "1"%>
								<% If objRS("MedSugar")="Yes" Then Response.Write "2"%>
								<% If objRS("MethodDiet")="Yes" Then Response.Write "8"%> 
								<% If objRS("MethodNoTreat")="Yes" Then Response.Write "16"%>
							</td>
							<td><%If Len(objRS("DateInsulinMedResumed"))>0 then response.write right("00"&Month(objRS("DateInsulinMedResumed")), 2)&right("00"&Day(objRS("DateInsulinMedResumed")), 2)&Year(objRS("DateInsulinMedResumed"))%></td>
								
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
						<%Else%>
							<td><%If Len(objRS1("EventDate"))>0 then response.write right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
													
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
						<td><%=Left(objRS("PRemoved"),1)%></td>
						<td><%If Len(objRS("DatePRemoved"))>0 then response.write right("00"&Month(objRS("DatePRemoved")), 2)&right("00"&Day(objRS("DatePRemoved")), 2)&Year(objRS("DatePRemoved"))%></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS4("TxDate")&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>
								<td></td>
								<td></td>
						<%Else%>
							<td><%if objRS1("Treatment")="Graft/Vascular thrombosis" then response.Write "1" %>
							    <%if objRS1("Treatment")="Acute rejection" then response.Write "6" %>
							    <%if objRS1("Treatment")="Anastomotic leak" then response.Write "4" %>
							    <%if objRS1("Treatment")="Bleeding" then response.Write "3" %>
							    <%if objRS1("Treatment")="Infection" then response.Write "2" %>
							    <%if objRS1("Treatment")="Primary non-function" then response.Write "5" %>
							    <%if objRS1("Treatment")="Chronic rejection" then response.Write "7" %>
							    <%if objRS1("Treatment")="Hyperacute rejection" then response.Write "8" %>
							    <%if objRS1("Treatment")="Biopsy proven isletitis" then response.Write "9" %>
							    <%if objRS1("Treatment")="Pancreatitis" then response.Write "10" %>
							    <%if objRS1("Treatment")="Other" then response.Write "999" %>
							</td>
							<td><%=objRS1("OtherTreatment")%></td>
							
						<%End IF
						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>		
						<td></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Area='Infection' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Bleeding of pancreas' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Anastomosis bladder leak','Anastomosis bowel leak') and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						
						
						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas Rejection acute' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						<td></td>
						<td></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=1 and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
						
						<td></td>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type in ('Anastomosis bladder leak','Anastomosis bowel leak') and EventDate>='"&objRS4("TxDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then response.Write "<td></td>" else response.Write "<td>Y</td>"%>
						<%	objRS1.Close
						Set objRS1 = Nothing	%>	
						
						<td></td>
						<td><%=objRS("Complications")%></td>
							<td>
								 <% If objRS("PTreatedRej")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("PTreatedRej")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("PTreatedRej")="No"  Then Response.Write "3"%>
							</td>
							<td><% If objRS("PBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("PBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("PBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							</td>	
							
							<td><%=Left(objRS("BioAntiViral"),1)%></td>
							<td><% If objRS("BioAntiViralType")="Acyclovir" Then Response.Write "1"%>
								<% If objRS("BioAntiViralType")="Cytogam" Then Response.Write "2"%>
								<% If objRS("BioAntiViralType")="Gamimune" Then Response.Write "4"%>
								<% If objRS("BioAntiViralType")="Gammagard" Then Response.Write "8"%>
								<% If objRS("BioAntiViralType")="Ganciclovir" Then Response.Write "16"%>
								<% If objRS("BioAntiViralType")="Valgancyclovir" Then Response.Write "32"%>
								<% If objRS("BioAntiViralType")="HBIG" Then Response.Write "64"%>
								<% If objRS("BioAntiViralType")="Lamivudine" Then Response.Write "256"%>
								<% If objRS("BioAntiViralType")="Valacyclovir" Then Response.Write "1024"%>
								<% If objRS("BioAntiViralType")="Other, Specify" Then Response.Write "512"%>
								<% If objRS("BioAntiViralType")="Flu Vaccine" Then Response.Write "128"%>
							</td>
							<td><%=objRS("OtherBioVaccine")%></td>
							<td></td>
							<td><%if objRS("Photopheresis")=1 or objRS("Plasmapheresis")=1 or objRS("TLI")=1 Then Response.Write "Y" Else Response.Write "N"%></td>
							<td><%if objRS("Photopheresis")=1 Then Response.Write "1" else if objRS("Plasmapheresis")=1 Then Response.Write "2" else if objRS("TLI")=1 Then Response.Write "4" %></td>
							<td><%=Left(objRS("AntiRejMed"),1)%></td>
							<td><%=Left(objRS("Immunosuppres"),1)%></td>
							
							<td></td>
							
							<%for iCounter=108 to 116%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("HCAb")="Positive" Then Response.Write "P"%>
								 <% If objRS("HCAb")="Negative" Then Response.Write "N"%>
								 <% If objRS("HCAb")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("HCAb")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
							<td>
								 <% If objRS("EBVIgG")="Positive" Then Response.Write "P"%>
								 <% If objRS("EBVIgG")="Negative" Then Response.Write "N"%>
								 <% If objRS("EBVIgG")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("EBVIgG")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										</td>
						</tr>	
						</table>
						
						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Note NO ISLET CELLS INFO SHOWN YET
' *******************************************************************************************************

		End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
