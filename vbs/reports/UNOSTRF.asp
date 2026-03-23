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
					Dim objRS5
					Dim objRS1
					Dim objRS2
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
					Dim adInteger
					Dim adParamInput
					Dim conn_tatyana
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  VisitDate, VisitID, Program from FUVisits where VisitID=" &Request.Form("txtVisitID")&" ", Oconn, 1, 3


' *******************************************************************************************************
' * Step1: Display the TRF report of a Liver Recipient
' *******************************************************************************************************
		If objRS4("Program")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td>TRF Record Key</td>
							
							<%for iCounter=1 to 31%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>Hospitalized</td>
							<td>NumberStay</td>
							<td>NumberStayST</td>
							<%for iCounter=32 to 35%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							
							<%for iCounter=37 to 63%>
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
							<td>LabDate</td>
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
							<%for iCounter=64 to 84%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							<td><%=objRS("OrganType")%>&nbsp;</td>
							<td><%=Request.Form("txtFollowupCode")%>&nbsp;</td>
							<%for iCounter=3 to 23%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if Len(objRS("DeathDate"))>0 then response.Write objRS("DeathDate") else if Len(objRS("Last seen date"))>0 then response.write objRS("Last seen date") else response.write objRS4("VisitDate")%>&nbsp;</td>
							
							<%for iCounter=25 to 31%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS4("VisitDate")-180&"' " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

							<td>No</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						<%Else%>
							<td>Yes</td>
							<td><%=objRS1.RecordCount%></td>
							<td>&nbsp;</td>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
							
							<%for iCounter=32 to 35%>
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
							
							<%for iCounter=37 to 63%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
						
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL','ALT','ALB','CRE','PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3
								If objRS1.EOF then %>
								<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("LabDate")%></td>
								<%end IF
								objRS1.Close
								Set objRS1 = Nothing
								
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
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
								
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL','ALT','ALB','CRE','PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')  order by LabDate desc",conn_tatyana ,1,3
								If objRS1.EOF then %>
								<td>&nbsp;</td>
								<%Else%>
								<td><%=objRS1("LabDate")%></td>
								<%end IF
								objRS1.Close
								Set objRS1 = Nothing
								
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')  order by LabDate desc",conn_tatyana ,1,3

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
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')  order by LabDate desc",conn_tatyana ,1,3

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
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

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
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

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
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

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
								
							<%for iCounter=64 to 84%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
						</tr>	
						<tr><td>&nbsp;</td>
							
							<%for iCounter=1 to 20%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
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
							&nbsp;</td>
							<td><%=Left(objRS("CauseDeath"),4)%>&nbsp;</td>
							<%for iCounter=23 to 30%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							&nbsp;</td>
							<td>
								<%if objRS("LifeSupport")="Yes" then response.write "Y"%>
								<%if objRS("LifeSupport")="No" then response.write "N"%>
							&nbsp;</td>
							<td>
								<%if objRS("OnVentilator")="Yes" then response.write "TRUE"%>
								<%if objRS("OnVentilator")="No" then response.write "FALSE"%>
							&nbsp;</td>
							<td>
								<%if objRS("ArtificialLiver")="Yes" then response.write "TRUE"%>
								<%if objRS("ArtificialLiver")="No" then response.write "FALSE"%>
							&nbsp;</td>
							<td>
								<%if Len(objRS("OtherMechanism"))>0 then response.write "TRUE" else response.Write "FALSE"%>
							&nbsp;</td>
							<td>
								<%=objRS("OtherMechanism")%>&nbsp;</td>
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
							&nbsp;</td>
							<td>
								<% If objRS("PhyCapacity")="No Limitations" Then Response.Write "1"%>
								<% If objRS("PhyCapacity")="Limited Mobility" Then Response.Write "2"%>
								<% If objRS("PhyCapacity")="Wheelchair bound or more limited" Then Response.Write "3"%>
								<% If objRS("PhyCapacity")="Not Applicable (< 1 year old or hospitalized)" Then Response.Write "996"%>
								<% If objRS("PhyCapacity")="Unknown" Then Response.Write "998"%>
											
							&nbsp;</td>
							<td>
								<%if objRS("Working")="Yes" then response.write "Y"%>
								<%if objRS("Working")="Unk" then response.write "U"%>
								<%if objRS("Working")="No" then response.write "N"%>
							&nbsp;</td>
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
							&nbsp;</td>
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
							&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
								<td>&nbsp;</td>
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
									&nbsp;</td>
								<td><%=objRS1("ForeignGvt")%>&nbsp;</td>
							<%end If
							objRS1.Close
							Set objRS1 = Nothing%>
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=2 and Inactive=0 " , oConn, 1, 3%>
							<%If objRS1.EOF then%>
								<td>&nbsp;</td>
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
									&nbsp;</td>
							<%end If%>

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>		
							<%for iCounter=41 to 46%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>	
							<td><%If Len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.Write CDbl(objRS("txWeight")/objRS("txHeight")/objRS("txHeight")*10000)%>&nbsp;</td>
							<td>&nbsp;</td>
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
							<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
							&nbsp;</td>
							<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%>&nbsp;</td>
							<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%>&nbsp;</td>
							<%objRS1.movenext
								If objRS1.EOF then%>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
								<%Else%>
								<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
								<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
								<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
								<%if objRS1("Organ")="Liver" then response.Write "LI"%>
								<%if objRS1("Organ")="Heart" then response.Write "HR"%>
								<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
								<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
								<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
								&nbsp;</td>
								<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%>&nbsp;</td>
								<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%>&nbsp;</td>
								<%objRS1.movenext
									If objRS1.EOF then%>
									
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<td>&nbsp;</td>
									<%Else%>
									<td><%if objRS1("Organ")="Lung" then response.Write "LU"%>
									<%if objRS1("Organ")="Bone Marrow" then response.Write "BM"%>
									<%if objRS1("Organ")="Kidney" then response.Write "KI"%>
									<%if objRS1("Organ")="Liver" then response.Write "LI"%>
									<%if objRS1("Organ")="Heart" then response.Write "HR"%>
									<%if objRS1("Organ")="Pancreas (Whole)" then response.Write "PA"%>
									<%if objRS1("Organ")="Pancreas (Islet)" then response.Write "PI"%>
									<%if objRS1("Organ")="Intestine" then response.Write "IN"%>
									&nbsp;</td>
									<td><%If Len(objRS1("TxDate"))>0 then response.write right("00"&Month(objRS1("TxDate")), 2)&right("00"&Day(objRS1("TxDate")), 2)&Year(objRS1("TxDate"))%>&nbsp;</td>
									<td><%If Len(objRS1("GfailureDate"))>0 then response.write right("00"&Month(objRS1("GfailureDate")), 2)&right("00"&Day(objRS1("GfailureDate")), 2)&Year(objRS1("GfailureDate"))%>&nbsp;</td>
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
							&nbsp;</td>
							<td>
										<% If objRS("CMVIgM")="Positive" Then Response.Write "P"%>
										<% If objRS("CMVIgM")="Negative" Then Response.Write "N"%>
										<% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" or objRS("CMVIgM")="Pending" Then Response.Write "U"%>
										<% If objRS("CMVIgM")="Not Done" Then Response.Write "ND"%>
							&nbsp;</td>
							<td>
										<% If objRS("HBcAb")="Positive" Then Response.Write "P"%>
										<% If objRS("HBcAb")="Negative" Then Response.Write "N"%>
										<% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" or objRS("HBcAb")="Pending" Then Response.Write "U"%>
										<% If objRS("HBcAb")="Not Done" Then Response.Write "ND"%>
							&nbsp;</td>
							<td>
										<% If objRS("HBsAg")="Positive" Then Response.Write "P"%>
										<% If objRS("HBsAg")="Negative" Then Response.Write "N"%>
										<% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" or objRS("HBsAg")="Pending" Then Response.Write "U"%>
										<% If objRS("HBsAg")="Not Done" Then Response.Write "ND"%>
							&nbsp;</td>
							<td><%=objRS("ToleranceIndUsed")%>&nbsp;</td>	
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("TxDate")&"')) order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%If Len(objRS("PreTxLabDate"))>0 then response.write right("00"&Month(objRS("PreTxLabDate")), 2)&right("00"&Day(objRS("PreTxLabDate")), 2)&Year(objRS("PreTxLabDate"))%>&nbsp;</td>
								<td><%=objRS("SGPT")%>&nbsp;</td>
								<td>
								 <% If objRS("SGPTST")="Missing" Then Response.Write "M"%>
								 <% If objRS("SGPTST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("SGPTST")="N/A" Then Response.Write "A"%>
								 <% If objRS("SGPTST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%If Len(objRS1("LabDate"))>0 then response.Write right("00"&Month(objRS1("LabDate")), 2)&right("00"&Day(objRS1("LabDate")), 2)&Year(objRS1("LabDate"))%>&nbsp;</td>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
							%>
							<td><%=objRS("MalignancyListTx")%>&nbsp;</td>	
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
								&nbsp;</td>	
								<td>&nbsp;</td>	
							<td><% If objRS("RecipientCat")="Simultaneous Kidney Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "1" else response.Write "0"%>&nbsp;</td>	
							<td><% If objRS("RecipientCat")="Simultaneous Pancreas Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" Then Response.Write "1" else response.Write "0"%>&nbsp;</td>	
							<td><% If objRS("RecipientCat")="Simultaneous Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Liver" or objRS("RecipientCat")="Simultaneous Pancreas Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Kidney Liver" Then Response.Write "1" else response.Write "0"%>&nbsp;</td>	
							<td>0</td>
							<td>0</td>
							<td>0</td>
							<td><% If objRS("RecipientCat")="Simultaneous Islet Kidney Liver" or objRS("RecipientCat")="Simultaneous Islet Liver" Then Response.Write "1" else response.Write "0"%>&nbsp;</td>	
							<td>0</td>
							<td><% If objRS("LiverType")="Heterotopic Cadaveric Whole" or objRS("LiverType")="Heterotopic Cadaveric Partial" Then Response.Write "2" else response.Write "1"%>&nbsp;</td>	
							<td><% If objRS("LiverType")="Orthotopic Cadaveric Partial" or objRS("LiverType")="Heterotopic Cadaveric Partial" Then Response.Write "702" else response.Write "701"%>&nbsp;</td>	
							<td><% If objRS("LiverPartialType")="Right Lobe" Then Response.Write "1"%>
								<% If objRS("LiverPartialType")="Left Lobe" Then Response.Write "3"%>
								<% If objRS("LiverPartialType")="Right Lateral Lobe" or objRS("LiverPartialType")="Left Lateral Lobe" Then Response.Write "4"%>
							&nbsp;</td>	
								 	
							<%for iCounter=69 to 70%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<td><%=Left(objRS("LTotalColdIschemia"),InStr(objRS("LTotalColdIschemia"),"h")-1)&"."&FormatNumber(Replace(Mid(objRS("LTotalColdIschemia"),InStr(objRS("LTotalColdIschemia"),"h")+2,2),"m","")/6,0)%>&nbsp;</td>
							<%for iCounter=72 to 78%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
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
											&nbsp;</td>
							<td>&nbsp;</td>
							<td><%=Left(objRS("PathDx"),4)%>&nbsp;</td>				
							<td><%=objRS("PathDxSpecify")%>&nbsp;</td>	
							
							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and EventDate>='"&objRS("TxDate")&"' " , oConn, 1, 3%>
							<%If objRS1.EOF then
								COD=Left(objRS("CauseDeath"),4)%>
									<td><% if COD="4600" or COD="4601" or COD="4602" or COD="4603" or COD="4604" or COD="4605" or COD="4606" or COD="4610" then response.Write "N" Else response.Write "Y"%></td>
									<td>&nbsp;</td>
									<td><% if Left(objRS("CauseDeath"),4)="4600" then response.Write "Y"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4601" then response.Write "Y"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4602" then response.Write "Y"%>&nbsp;</td>				
									<td>&nbsp;</td>				
									<td>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4604" then response.Write "Y"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4605" then response.Write "Y"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4606" then response.Write "Y"%>&nbsp;</td>				
									<td>&nbsp;</td>	
							<%ELse%>
									<td>N</td>
									<td><%=right("00"&Month(objRS1("EventDate")), 2)&right("00"&Day(objRS1("EventDate")), 2)&Year(objRS1("EventDate"))%></td>
									<td><% if Left(objRS("CauseDeath"),4)="4600" or objRS1("Treatment")="Primary non function" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4601" or objRS1("Treatment")="Vascular thrombosis" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4602" or objRS1("Treatment")="Biliary tract complications" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if objRS1("Treatment")="Hepatitis DeNovo" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if objRS1("Treatment")="Hepatitis recurrent" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4604" or objRS1("Treatment")="Recurrent disease" then response.Write "Y" else response.Write "N" %>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4605" or objRS1("Treatment")="Acute rejection" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><% if Left(objRS("CauseDeath"),4)="4606" or objRS1("Treatment")="Infection" then response.Write "Y" else response.Write "N"%>&nbsp;</td>				
									<td><%=objRS1("OtherTreatment")%>&nbsp;</td>	
							<%end If%>
							

							<%'Close and dereference database objects
								objRS1.Close
								Set objRS1 = Nothing%>
							<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL','ALT','ALB','CRE','PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3
								If objRS1.EOF then %>
								<td>&nbsp;</td>
								<%Else%>
								<td><%=right("00"&Month(objRS1("LabDate")), 2)&right("00"&Day(objRS1("LabDate")), 2)&Year(objRS1("LabDate"))%></td>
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
							
							<td>
								 <% If objRS("RejectionEpisode")="Yes, at least one episode treated with anti-rejection agent" Then Response.Write "1"%>
								 <% If objRS("RejectionEpisode")="Yes, none treated with additional anti-rejection agent" Then Response.Write "2"%>
								 <% If objRS("RejectionEpisode")="No"  Then Response.Write "3"%>
							&nbsp;</td>
							<td><% If objRS("LBiopsy")="Biopsy not done" Then Response.Write "1"%>
								<% If objRS("LBiopsy")="Yes, rejection confirmed" Then Response.Write "2"%>
								<% If objRS("LBiopsy")="Yes, rejection not confirmed" Then Response.Write "3"%>
							&nbsp;</td>
							<td><%=Left(objRS("BioAntiViral"),1)%>&nbsp;</td>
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
							&nbsp;</td>
							<td><%=objRS("OtherBioVaccine")%></td>
							<td>&nbsp;</td>
							<td><%if objRS("Photopheresis")=1 or objRS("Plasmapheresis")=1 or objRS("TLI")=1 Then Response.Write "Y" Else Response.Write "N"%>&nbsp;</td>
							<td><%if objRS("Photopheresis")=1 Then Response.Write "1" else if objRS("Plasmapheresis")=1 Then Response.Write "2" else if objRS("TLI")=1 Then Response.Write "4" %>&nbsp;</td>
							<td><%=Left(objRS("AntiRejMed"),1)%>&nbsp;</td>
							<td><%=Left(objRS("Immunosuppres"),1)%>&nbsp;</td>
							
							<td></td>
							
							<%for iCounter=105 to 113%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<td>
								 <% If objRS("HCAb")="Positive" Then Response.Write "P"%>
								 <% If objRS("HCAb")="Negative" Then Response.Write "N"%>
								 <% If objRS("HCAb")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("HCAb")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										&nbsp;</td>
							<td>
								 <% If objRS("EBVIgG")="Positive" Then Response.Write "P"%>
								 <% If objRS("EBVIgG")="Negative" Then Response.Write "N"%>
								 <% If objRS("EBVIgG")="Not Done" Then Response.Write "ND"%>
								 <% If objRS("EBVIgG")="Pending" or objRS("HCAb")="UNK/Cannot Disclose" Then Response.Write "U"%>
										&nbsp;</td>
						</tr>	
						</table>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
						

									


						
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Liver graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<%Else%>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						
				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm<= (date('"&objRS("DischargeDate")&"')+date('1 days'))  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>TotalBilirubin : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>TotalBilirubin : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					

						
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Alb : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Alb : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing


						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')  order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>INR : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>INR : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing


					conn_tatyana.Close
					Set conn_tatyana = Nothing
%>


					
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

					

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

				</table>



				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the TRF report of a selected Kidney/Pancreas Recipient
' *******************************************************************************************************
		ElseIf objRS4("Program")="Kidney/Pancreas" Then

				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select TxDate, TxID, KidneyType, PancreasType from Transplants where TxID=" &Request.Form("txtTxID")&" ", Oconn, 1, 3

			If Len(objRS5("KidneyType")) and Len(objRS5("PancreasType")) Then

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney/Pancreas Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
		<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 28%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=29 to 33%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=34 to 42%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>

						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")



						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Cr : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Cr : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=43 to 43%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate<='"&objRS4("VisitDate")&"' order by EventDate desc" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Date Resumed maintenance dialysis  :</td>
							<td></td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Date maintenance dialysis resumed  : </td>
							<td><%=objRS1("EventDate")%></td></tr>
						<tr><td>Provider#  : </td>
							<td><%=objRS2("Provider#")%></td></tr>
						<tr><td>DialysisCenter  : </td>
							<td><%=objRS2("Center")%></td></tr>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%
						for iCounter=44 to 49%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>


						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=50 to 51%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

					<%
						for iCounter=52 to 53%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('AYT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Amylase : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Amylase : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=54 to 95%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=96 to 97%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='BK (Polyoma) Virus' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>BK Virus Treatment:</td><td> No</td></tr>
						<%Else%>
						<tr><td>BK Virus Treatment :</td><td> Yes</td></tr>
						<tr><td>Treatment :</td><td><%= objRS1("Treatment")%></td></tr>
						<tr><td>Other Treatment :</td><td> <%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=98 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

				</table>



				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the TRF report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf Len(objRS5("KidneyType")) Then
				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
		<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 26%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=27 to 32%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=33 to 43%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Kidney graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>


						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing


						for iCounter=44 to 44%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Maintenance dialysis' and EventDate<='"&objRS4("VisitDate")&"' order by EventDate desc" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Date Resumed maintenance dialysis  :</td>
							<td></td></tr>
						<%Else
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From DialysisCenters Where ShortName='"&objRS1("Treatment")&"'  " , oConn, 1, 3%>

						<tr><td>Date maintenance dialysis resumed  : </td>
							<td><%=objRS1("EventDate")%></td></tr>
						<tr><td>Provider#  : </td>
							<td><%=objRS2("Provider#")%></td></tr>
						<tr><td>DialysisCenter  : </td>
							<td><%=objRS2("Center")%></td></tr>


						<%objRS2.Close
						Set objRS2 = Nothing

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

					<%
						for iCounter=45 to 80%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>


					<%
						for iCounter=81 to 86%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='BK (Polyoma) Virus' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>BK Virus Treatment:</td><td> No</td></tr>
						<%Else%>
						<tr><td>BK Virus Treatment :</td><td> Yes</td></tr>
						<tr><td>Treatment :</td><td><%= objRS1("Treatment")%></td></tr>
						<tr><td>Other Treatment :</td><td> <%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=87 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

				</table>



				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the TRR report of a selected Pancreas Recipient
' *******************************************************************************************************
		ElseIf Len(objRS5("PancreasType")) Then
				Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTRF"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDVisit"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtVisitID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Recipient Follow-up UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
		<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<%
						for iCounter=1 to 25%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select AdmitDate From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>='"&objRS("DischargeDate")&"' and AdmitDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Hospitalization  :</td>
							<td> No</td></tr>
						<%Else%>
						<tr><td>Hospitalization  :</td>
							<td> Yes</td></tr>
						<tr><td>Number of Hosp:</td>
							<td><%=objRS1.RecordCount%></td></tr>

						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%
						for iCounter=26 to 30%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Type, ForeignGvt From Insurance Where PatientID="&Request.QueryString("ID")&" and OrderNum=1 and Inactive=0 " , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Primary Insurance: </td>
						<td> &nbsp; </td></tr>
						<%Else%>
						<tr><td>Primary Insurance:</td>
						<td> <%=objRS1("Type")%></td></tr>
						<tr><td>Specify Foreign Government:</td>
						<td> <%=objRS1("ForeignGvt")%>&nbsp;</td><tr>
						<%end If
						objRS1.Close
						Set objRS1 = Nothing%>


						<%
						for iCounter=31 to 40%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
								objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreas graft loss' and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td>&nbsp;</td></tr>
						<tr><td>DateFailure  : </td>
							<td>&nbsp;</td></tr>

						<%Else%>
						<tr><td>DateFailure  : </td>
							<td><%=objRS1("EventDate")%></td></tr>

						<tr><td>PrimaryCauseGraftFailure  : </td>
							<td><%=objRS1("Treatment")%></td></tr>
						<tr><td>Specify  : </td>
							<td><%=objRS1("OtherTreatment")%></td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and LeadsToLoss=1 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>ContributoryCauses  :</td>
								<td>&nbsp;</td></tr>
						<%Else
						Do while Not objRS1.EOF%>
						<tr><td>ContributoryCauses  :</td>
							<td> <%=objRS1("Type")%></td></tr>
						<%objRS1.MoveNext

							Loop

						end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	%>

				<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")
					      conn_tatyana.Execute("SET lockmode session where readlock = nolock")%>



							<%
						for iCounter=41 to 42%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>




					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('AYT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
							<tr><td>Serum Amylase : </td>
								<td>&nbsp;</td></tr>
							<%Else%>
							<tr><td>Serum Amylase : </td>
								<td><%=objRS1("LabValue") %></td></tr>
							<tr><td>LabDate : </td>
								<td><%=objRS1("LabDate") %></td></tr>
						<%End If
						objRS1.Close
					Set objRS1 = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type='Pancreatitis' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Pancreatitis :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Pancreatitis :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type like 'Anastomosis%' and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Anastomotic leak :</td><td> No</td></tr>
						<%Else%>
						<tr><td>Anastomotic leak :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type='Abscess' or Type='Infection of Pancreas') and LeadsToLoss=0 and EventDate>='"&objRS("TxDate")&"' and EventDate<='"&objRS4("VisitDate")&"'" , oConn, 1, 3%>
						<%If objRS1.EOF then%>

						<tr><td>Abscess  or local infection:</td><td> No</td></tr>
						<%Else%>
						<tr><td>Abscess  or local infection :</td><td> Yes</td></tr>
						<%end If%>

					<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>


					<%
						for iCounter=43 to 83%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>


					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antibiotic' and  StopDate is null " , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td>Antibiotic :</td>
						<td> <%=objRS1("Medication")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>




					<%
						for iCounter=84 to objRS.Fields.Count-1%>
						<tr><td width="20%"><%=objRS.Fields(iCounter).name%> :  </td>
							<td width="80%"><%=objRS.Fields(iCounter).value %>&nbsp;</td>
						</tr>

						<%Next%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')" , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Type")%> Protocol :</td>
						<td> <%=objRS1("Med1")&" "&objRS1("Med2")&" "&objRS1("Med3")&" "&objRS1("Med4")&" "&objRS1("OtherMed")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is null or StopDate>'"&objRS4("VisitDate")&"')"  , oConn, 1, 3%>
					<%If not objRS1.EOF then%>
					<%Do While Not objRS1.EOF%>
					<tr><td><%=objRS1("Category")%></td>
						<td> <%=objRS1("Immuno")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Induction</td>
						<td> <%=objRS1("Induction")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Days</td>
						<td> <%=objRS1("NumDays")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> Maint</td>
						<td> <%=objRS1("Maint")%></td></tr>
					<tr><td><%=objRS1("Immuno")%> AR</td>
						<td> <%=objRS1("AR")%></td></tr>
					<%objRS1.MoveNext

						Loop
					end If%>

				<%'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing%>

				</table>



				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



		End If
					objRS5.Close
					Set objRS5 = Nothing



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
