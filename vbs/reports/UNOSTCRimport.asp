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
					Dim objCmd3
					Dim objRS1
					Dim objCmd1
					Dim objParm1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim conn_tatyana
					Dim objRS4
					Dim strSQL1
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
	objRS4.Open "Select  ReferralID, Organ  from Workup where ReferralID=" &Request.Form("txtRefID")&" ", Oconn, 1, 3

' *******************************************************************************************************
' * Step1: Display the TCR report of a Liver Recipient
' *******************************************************************************************************
		If objRS4("Organ")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSLTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Liver Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
					<table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><td>Record Key</td>
							<td>PX ID-Record Key</td>
							<%for iCounter=1 to 15%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>Ethnicity/Race</td>
							<td>Citizenship</td>
							<td>YearToUS</td>
							<td>Education</td>
							<td>Med Condition</td>
							<td>LifeSupport</td>
							<td>Ventilator</td>
							<td>ArtificalLiver</td>
							<td>OtherMechanism</td>
							<td>Mechanism</td>
							
							<%for iCounter=25 to 27%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td><%=objRS.Fields(29).name%>&nbsp;</td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							<td>PaymentSecondary</td>
							<%for iCounter=30 to 69%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td>
								<%if Len(objRS("OtherMechanism"))>0 then response.write "TRUE"%>&nbsp;
							</td>
							<%for iCounter=24 to 27%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							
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
							<td><%=objRS.Fields(29).value%>&nbsp;</td>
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
							<%for iCounter=30 to 54%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%>&nbsp;</td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=57 to 65%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
						</tr>					
						<tr><td></td>
							<td></td>
							<%for iCounter=1 to 15%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<%if Len(objRS("Ethnicity"))>0 then %>
										<% If objRS("Ethnicity")="African American" Then Response.Write "16384"%>
										<% If objRS("Ethnicity")="African (Continental)" Then Response.Write "32768"%>
										<% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "8"%>
										<% If objRS("Ethnicity")="Aleutian" Then Response.Write "4"%>
										<% If objRS("Ethnicity")="American Indian" Then Response.Write "1"%>
										<% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "4294967296"%>
										<% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "64"%>
										<% If objRS("Ethnicity")="Chinese" Then Response.Write "128"%>
										<% If objRS("Ethnicity")="Cuban" Then Response.Write "8388608"%>
										<% If objRS("Ethnicity")="Eskimo" Then Response.Write "2"%>
										<% If objRS("Ethnicity")="European Descent" Then Response.Write "2147483648"%>
										<% If objRS("Ethnicity")="Filipino" Then Response.Write "256"%>
										<% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "134217728"%>
										<% If objRS("Ethnicity")="Haitian" Then Response.Write "131072"%>
										<% If objRS("Ethnicity")="Japanese" Then Response.Write "512"%>
										<% If objRS("Ethnicity")="Korean" Then Response.Write "1024"%>
										<% If objRS("Ethnicity")="Mexican" Then Response.Write "1048576"%>
										<% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "8589934592"%>
										<% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "4194304"%>
										<% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "2097152"%>
										<% If objRS("Ethnicity")="Samoan" Then Response.Write "268435456"%>
										<% If objRS("Ethnicity")="Vietnamese" Then Response.Write "2048"%>
										<% If objRS("Ethnicity")="West Indian" Then Response.Write "65536"%>
										<% If objRS("Ethnicity")="Other" Then %>
												<%if objRS("Race")="Asian" then response.write "4096"%>
												<%if objRS("Race")="American Indian/Alaska Native" then response.write "16"%>
												<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "536870912"%>
												<%if objRS("Race")="Hispanic/Latino" then response.write "16777216"%>
												<%if objRS("Race")="Black or African American" then response.write "262144"%>
										<%End IF%>
								<%Else%>
								<%if objRS("Race")="White" then response.write "17179869184"%>						
								<%if objRS("Race")="Asian" then response.write "8192"%>
								<%if objRS("Race")="American Indian/Alaska Native" then response.write "32"%>
								<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "1073741824"%>
								<%if objRS("Race")="Hispanic/Latino" then response.write "33554432"%>
								<%if objRS("Race")="Black or African American" then response.write "524288"%>
								<%ENd IF%>
							</td>
							<td>
								<%if objRS("Citizenship")="U.S. Citizen" then response.write "1"%>
								<%if objRS("Citizenship")="Non-Resident Alien" then response.write "3"%>
								<%if objRS("Citizenship")="Resident Alien" then response.write "2"%>
							</td>
							<td><%=objRS.Fields(18).value%></td>
							
							<td>
								<%if objRS("Education")="Attended College/Technical School" then response.write "4"%>
								<%if objRS("Education")="Associate/Bachelor Degree" then response.write "5"%>
								<%if objRS("Education")="None" then response.write "1"%>
								<%if objRS("Education")="Grade School (0-8)" then response.write "2"%>
								<%if objRS("Education")="Unknown" then response.write "998"%>
								<%if objRS("Education")="Post-College Graduate Degree" then response.write "6"%>
								<%if objRS("Education")="High School (9-12)" then response.write "3"%>
							</td>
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
								<%if objRS("OnVentilator")="Yes" then response.write "TRUE" else response.write "FALSE"%>
							</td>
							<td>
								<%if objRS("ArtificialLiver")="Yes" then response.write "TRUE" else response.write "FALSE"%>
								
							</td>
							<td>
								<%if Len(objRS("OtherMechanism"))>0 then response.write "TRUE" else response.Write "FALSE"%>
							</td>
							<td>
								<%=objRS("OtherMechanism")%></td>
							<td>
							<%If objRS("RecipientAge")>=18 then %>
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
							<%ELse%>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "4100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "4090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "4080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "4070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "4060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "4050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "4040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "4030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "4020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "4010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							<%End IF%>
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
								<%if objRS("PreviousPIInfusion")="Yes" then response.write "Y" Else if objRS("PreviousPIInfusion")="No" then response.write "N" ELse response.write "U"%>
							</td>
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
							<%for iCounter=30 to 39%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
												
							<td><% If objRS("PrimaryDx")="4100" or objRS("PrimaryDx")="4110" or objRS("PrimaryDx")="4200" or objRS("PrimaryDx")="4235" or objRS("PrimaryDx")="4245" or objRS("PrimaryDx")="4255" or objRS("PrimaryDx")="4260" or objRS("PrimaryDx")="4265" or objRS("PrimaryDx")="4275" or objRS("PrimaryDx")="4315" or objRS("PrimaryDx")="4410" or objRS("PrimaryDx")="4430" or objRS("PrimaryDx")="4455" or objRS("PrimaryDx")="4520" or objRS("PrimaryDx")="999 " Then Response.Write objRS("PrimDxSpecify") %></td>
							<td><%=objRS("SecondaryDx")%></td>
							<td><% If objRS("SecondaryDx")="4100" or objRS("SecondaryDx")="4110" or objRS("SecondaryDx")="4200" or objRS("SecondaryDx")="4235" or objRS("SecondaryDx")="4245" or objRS("SecondaryDx")="4255" or objRS("SecondaryDx")="4260" or objRS("SecondaryDx")="4265" or objRS("SecondaryDx")="4275" or objRS("SecondaryDx")="4315" or objRS("SecondaryDx")="4410" or objRS("SecondaryDx")="4430" or objRS("SecondaryDx")="4455" or objRS("SecondaryDx")="4520" or objRS("SecondaryDx")="999 " Then Response.Write objRS("SecDxSpecify") %></td>
							<td>
								<% If objRS("Diabetes")="Diabetes Status Unknown" Then Response.Write "998"%>
								<% If objRS("Diabetes")="Type II" Then Response.Write "3"%>
								<% If objRS("Diabetes")="Type Unknown" Then Response.Write "5"%>
								<% If objRS("Diabetes")="No" Then Response.Write "1"%>
								<% If objRS("Diabetes")="Type I" Then Response.Write "2"%>
								<% If objRS("Diabetes")="Type Other" Then Response.Write "4"%>			
							</td>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "998"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "3"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "1"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "999"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "2"%>
								<% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "4"%>
								<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "5"%>
										
							</td>
							<td>
								<%If objRS("PepticUlcer")="No" Then Response.Write "1"%>
								<% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "2"%>
								 <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "3"%>
								 <% If objRS("PepticUlcer")="Yes, Drug Treated" Then Response.Write "2"%>
								 <%if objRS("PepticUlcer")="Yes, Not Drug Treated" Then Response.Write "3"%>
								 <%If  objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "4"%>
								 <%If objRS("PepticUlcer")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								 <% If objRS("AnginaCAD")="No" Then Response.Write "1"%>
								 <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "2"%>
								 <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "3"%>
								 <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "4"%>
								 <%If  objRS("AnginaCAD")="Angina, Unstable" Then Response.Write "4"%>
								 <%if objRS("AnginaCAD")="Angina, Stable" Then Response.Write "4"%>
								 <%If objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "4"%>
								 <% If objRS("AnginaCAD")="Status Unknown" Then Response.Write "998"%>
								 <%if objRS("AnginaCAD")="Unknown" Then Response.Write "998"%>
											
							</td>
							<%for iCounter=47 to 52%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							
							<td>
								 <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("TypeMalignancy")="Liver" Then Response.Write "2048"%>
								 <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("TypeMalignancy")="Other" Then Response.Write "1024"%>
								 <%if objRS("TypeMalignancy")="Breast" Then Response.Write "16"%>
								 <%If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("TypeMalignancy")="Lung" Then Response.Write "128"%>
								 <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								 
							</td>
							<td></td>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%></td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=57 to 69%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
						</tr>
					</table>

						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step2: Display the TCR report of a selected Kidney Recipient
' *******************************************************************************************************
		ElseIf objRS4("Organ")="Kidney" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td>Record Key</td>
							<td>PX ID-Record Key</td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).name%></td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td><%=objRS.Fields(25).name%></td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							<td>PaymentSecondary</td>
							<%for iCounter=26 to 60%>
							<td><%=objRS.Fields(iCounter).name%></td>
							<%Next%>
							
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).Value%></td>
							<%Next%>
							
							
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%></td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							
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
							<td><%=objRS.Fields(25).value%>&nbsp;</td>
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
							<%for iCounter=26 to 47%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%>&nbsp;</td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%>&nbsp;</td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=52 to 60%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
													</tr>					
						<tr><td></td>
							<td></td>
							<%for iCounter=1 to 15%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<%if Len(objRS("Ethnicity"))>0 then %>
										<% If objRS("Ethnicity")="African American" Then Response.Write "16384"%>
										<% If objRS("Ethnicity")="African (Continental)" Then Response.Write "32768"%>
										<% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "8"%>
										<% If objRS("Ethnicity")="Aleutian" Then Response.Write "4"%>
										<% If objRS("Ethnicity")="American Indian" Then Response.Write "1"%>
										<% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "4294967296"%>
										<% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "64"%>
										<% If objRS("Ethnicity")="Chinese" Then Response.Write "128"%>
										<% If objRS("Ethnicity")="Cuban" Then Response.Write "8388608"%>
										<% If objRS("Ethnicity")="Eskimo" Then Response.Write "2"%>
										<% If objRS("Ethnicity")="European Descent" Then Response.Write "2147483648"%>
										<% If objRS("Ethnicity")="Filipino" Then Response.Write "256"%>
										<% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "134217728"%>
										<% If objRS("Ethnicity")="Haitian" Then Response.Write "131072"%>
										<% If objRS("Ethnicity")="Japanese" Then Response.Write "512"%>
										<% If objRS("Ethnicity")="Korean" Then Response.Write "1024"%>
										<% If objRS("Ethnicity")="Mexican" Then Response.Write "1048576"%>
										<% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "8589934592"%>
										<% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "4194304"%>
										<% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "2097152"%>
										<% If objRS("Ethnicity")="Samoan" Then Response.Write "268435456"%>
										<% If objRS("Ethnicity")="Vietnamese" Then Response.Write "2048"%>
										<% If objRS("Ethnicity")="West Indian" Then Response.Write "65536"%>
										<% If objRS("Ethnicity")="Other" Then %>
												<%if objRS("Race")="Asian" then response.write "4096"%>
												<%if objRS("Race")="American Indian/Alaska Native" then response.write "16"%>
												<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "536870912"%>
												<%if objRS("Race")="Hispanic/Latino" then response.write "16777216"%>
												<%if objRS("Race")="Black or African American" then response.write "262144"%>
										<%End IF%>
								<%Else%>
								<%if objRS("Race")="White" then response.write "17179869184"%>						
								<%if objRS("Race")="Asian" then response.write "8192"%>
								<%if objRS("Race")="American Indian/Alaska Native" then response.write "32"%>
								<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "1073741824"%>
								<%if objRS("Race")="Hispanic/Latino" then response.write "33554432"%>
								<%if objRS("Race")="Black or African American" then response.write "524288"%>
								<%ENd IF%>
							</td>
							<td>
								<%if objRS("Citizenship")="U.S. Citizen" then response.write "1"%>
								<%if objRS("Citizenship")="Non-Resident Alien" then response.write "3"%>
								<%if objRS("Citizenship")="Resident Alien" then response.write "2"%>
							</td>
							<td><%=objRS.Fields(18).value%></td>
							
							<td>
								<%if objRS("Education")="Attended College/Technical School" then response.write "4"%>
								<%if objRS("Education")="Associate/Bachelor Degree" then response.write "5"%>
								<%if objRS("Education")="None" then response.write "1"%>
								<%if objRS("Education")="Grade School (0-8)" then response.write "2"%>
								<%if objRS("Education")="Unknown" then response.write "998"%>
								<%if objRS("Education")="Post-College Graduate Degree" then response.write "6"%>
								<%if objRS("Education")="High School (9-12)" then response.write "3"%>
							</td>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<%If objRS("RecipientAge")>=18 then %>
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
							<%ELse%>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "4100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "4090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "4080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "4070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "4060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "4050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "4040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "4030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "4020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "4010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							<%End IF%>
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
								<%if objRS("PreviousPIInfusion")="Yes" then response.write "Y" Else if objRS("PreviousPIInfusion")="No" then response.write "N" ELse response.write "U"%>
							</td>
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
							
							<%for iCounter=26 to 36%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<% If objRS("Diabetes")="Diabetes Status Unknown" Then Response.Write "998"%>
								<% If objRS("Diabetes")="Type II" Then Response.Write "3"%>
								<% If objRS("Diabetes")="Type Unknown" Then Response.Write "5"%>
								<% If objRS("Diabetes")="No" Then Response.Write "1"%>
								<% If objRS("Diabetes")="Type I" Then Response.Write "2"%>
								<% If objRS("Diabetes")="Type Other" Then Response.Write "4"%>			
							</td>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "998"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "3"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "1"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "999"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "2"%>
								<% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "4"%>
								<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "5"%>
										
							</td>
							<td>
								<%If objRS("PepticUlcer")="No" Then Response.Write "1"%>
								<% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "2"%>
								 <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "3"%>
								 <% If objRS("PepticUlcer")="Yes, Drug Treated" Then Response.Write "2"%>
								 <%if objRS("PepticUlcer")="Yes, Not Drug Treated" Then Response.Write "3"%>
								 <%If  objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "4"%>
								 <%If objRS("PepticUlcer")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								 <% If objRS("AnginaCAD")="No" Then Response.Write "1"%>
								 <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "2"%>
								 <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "3"%>
								 <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "4"%>
								 <%If  objRS("AnginaCAD")="Angina, Unstable" Then Response.Write "4"%>
								 <%if objRS("AnginaCAD")="Angina, Stable" Then Response.Write "4"%>
								 <%If objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "4"%>
								 <% If objRS("AnginaCAD")="Status Unknown" Then Response.Write "998"%>
								 <%if objRS("AnginaCAD")="Unknown" Then Response.Write "998"%>
											
							</td>
							<%for iCounter=41 to 45%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							
							<td>
								 <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("TypeMalignancy")="Liver" Then Response.Write "2048"%>
								 <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("TypeMalignancy")="Other" Then Response.Write "1024"%>
								 <%if objRS("TypeMalignancy")="Breast" Then Response.Write "16"%>
								 <%If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("TypeMalignancy")="Lung" Then Response.Write "128"%>
								 <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								 
							</td>
							<td></td>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%></td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%></td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=52 to 54%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("AgeOnSetST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AgeOnSetST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AgeOnSetST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AgeOnSetST")="Not Done" Then Response.Write "D"%>
										</td>
							<%for iCounter=56 to 60%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
						</tr>
					</table>

						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
						
						
						
						


					
' *******************************************************************************************************
' * Step3: Display the TCR report of a selected Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSPTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Pancreas Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td>Record Key</td>
							<td>PX ID-Record Key</td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td><%=objRS.Fields(25).name%>&nbsp;</td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							<td>PaymentSecondary</td>
							<%for iCounter=26 to 58%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							
							
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							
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
							<td><%=objRS.Fields(25).value%>&nbsp;</td>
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
							<%for iCounter=26 to 47%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%>&nbsp;</td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%>&nbsp;</td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=52 to 58%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
													</tr>					
						<tr><td></td>
							<td></td>
							<%for iCounter=1 to 15%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<%if Len(objRS("Ethnicity"))>0 then %>
										<% If objRS("Ethnicity")="African American" Then Response.Write "16384"%>
										<% If objRS("Ethnicity")="African (Continental)" Then Response.Write "32768"%>
										<% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "8"%>
										<% If objRS("Ethnicity")="Aleutian" Then Response.Write "4"%>
										<% If objRS("Ethnicity")="American Indian" Then Response.Write "1"%>
										<% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "4294967296"%>
										<% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "64"%>
										<% If objRS("Ethnicity")="Chinese" Then Response.Write "128"%>
										<% If objRS("Ethnicity")="Cuban" Then Response.Write "8388608"%>
										<% If objRS("Ethnicity")="Eskimo" Then Response.Write "2"%>
										<% If objRS("Ethnicity")="European Descent" Then Response.Write "2147483648"%>
										<% If objRS("Ethnicity")="Filipino" Then Response.Write "256"%>
										<% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "134217728"%>
										<% If objRS("Ethnicity")="Haitian" Then Response.Write "131072"%>
										<% If objRS("Ethnicity")="Japanese" Then Response.Write "512"%>
										<% If objRS("Ethnicity")="Korean" Then Response.Write "1024"%>
										<% If objRS("Ethnicity")="Mexican" Then Response.Write "1048576"%>
										<% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "8589934592"%>
										<% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "4194304"%>
										<% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "2097152"%>
										<% If objRS("Ethnicity")="Samoan" Then Response.Write "268435456"%>
										<% If objRS("Ethnicity")="Vietnamese" Then Response.Write "2048"%>
										<% If objRS("Ethnicity")="West Indian" Then Response.Write "65536"%>
										<% If objRS("Ethnicity")="Other" Then %>
												<%if objRS("Race")="Asian" then response.write "4096"%>
												<%if objRS("Race")="American Indian/Alaska Native" then response.write "16"%>
												<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "536870912"%>
												<%if objRS("Race")="Hispanic/Latino" then response.write "16777216"%>
												<%if objRS("Race")="Black or African American" then response.write "262144"%>
										<%End IF%>
								<%Else%>
								<%if objRS("Race")="White" then response.write "17179869184"%>						
								<%if objRS("Race")="Asian" then response.write "8192"%>
								<%if objRS("Race")="American Indian/Alaska Native" then response.write "32"%>
								<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "1073741824"%>
								<%if objRS("Race")="Hispanic/Latino" then response.write "33554432"%>
								<%if objRS("Race")="Black or African American" then response.write "524288"%>
								<%ENd IF%>
							</td>
							<td>
								<%if objRS("Citizenship")="U.S. Citizen" then response.write "1"%>
								<%if objRS("Citizenship")="Non-Resident Alien" then response.write "3"%>
								<%if objRS("Citizenship")="Resident Alien" then response.write "2"%>
							</td>
							<td><%=objRS.Fields(18).value%></td>
							
							<td>
								<%if objRS("Education")="Attended College/Technical School" then response.write "4"%>
								<%if objRS("Education")="Associate/Bachelor Degree" then response.write "5"%>
								<%if objRS("Education")="None" then response.write "1"%>
								<%if objRS("Education")="Grade School (0-8)" then response.write "2"%>
								<%if objRS("Education")="Unknown" then response.write "998"%>
								<%if objRS("Education")="Post-College Graduate Degree" then response.write "6"%>
								<%if objRS("Education")="High School (9-12)" then response.write "3"%>
							</td>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<%If objRS("RecipientAge")>=18 then %>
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
							<%ELse%>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "4100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "4090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "4080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "4070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "4060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "4050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "4040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "4030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "4020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "4010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							<%End IF%>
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
								<%if objRS("PreviousPIInfusion")="Yes" then response.write "Y" Else if objRS("PreviousPIInfusion")="No" then response.write "N" ELse response.write "U"%>
							</td>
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
							
							<%for iCounter=26 to 36%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<% If objRS("Diabetes")="Diabetes Status Unknown" Then Response.Write "998"%>
								<% If objRS("Diabetes")="Type II" Then Response.Write "3"%>
								<% If objRS("Diabetes")="Type Unknown" Then Response.Write "5"%>
								<% If objRS("Diabetes")="No" Then Response.Write "1"%>
								<% If objRS("Diabetes")="Type I" Then Response.Write "2"%>
								<% If objRS("Diabetes")="Type Other" Then Response.Write "4"%>			
							</td>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "998"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "3"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "1"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "999"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "2"%>
								<% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "4"%>
								<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "5"%>
										
							</td>
							<td>
								<%If objRS("PepticUlcer")="No" Then Response.Write "1"%>
								<% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "2"%>
								 <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "3"%>
								 <% If objRS("PepticUlcer")="Yes, Drug Treated" Then Response.Write "2"%>
								 <%if objRS("PepticUlcer")="Yes, Not Drug Treated" Then Response.Write "3"%>
								 <%If  objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "4"%>
								 <%If objRS("PepticUlcer")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								 <% If objRS("AnginaCAD")="No" Then Response.Write "1"%>
								 <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "2"%>
								 <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "3"%>
								 <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "4"%>
								 <%If  objRS("AnginaCAD")="Angina, Unstable" Then Response.Write "4"%>
								 <%if objRS("AnginaCAD")="Angina, Stable" Then Response.Write "4"%>
								 <%If objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "4"%>
								 <% If objRS("AnginaCAD")="Status Unknown" Then Response.Write "998"%>
								 <%if objRS("AnginaCAD")="Unknown" Then Response.Write "998"%>
											
							</td>
							<%for iCounter=41 to 45%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							
							<td>
								 <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("TypeMalignancy")="Liver" Then Response.Write "2048"%>
								 <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("TypeMalignancy")="Other" Then Response.Write "1024"%>
								 <%if objRS("TypeMalignancy")="Breast" Then Response.Write "16"%>
								 <%If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("TypeMalignancy")="Lung" Then Response.Write "128"%>
								 <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								 
							</td>
							<td></td>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%></td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%></td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=52 to 52%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("AgeOnSetST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AgeOnSetST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AgeOnSetST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AgeOnSetST")="Not Done" Then Response.Write "D"%>
										</td>
							<%for iCounter=54 to 58%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
						</tr>
					</table>
						
						
						
						
				<%End If
				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step3: Display the TCR report of a selected Kidney and Pancreas Recipient
' *******************************************************************************************************
				ElseIf objRS4("Organ")="Kidney&Pancreas" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "UNOSKPTCR"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					If not objRS.EOF then%>

						<p><font face="Arial Black" color="#191995" >Kidney/Pancreas Transplant Candidate Registration UNOS Data</font></font></p>
						<p><hr color="#191995"></p>
						<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td>Record Key</td>
							<td>PX ID-Record Key</td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
							<td>IfNotWorkingThen</td>
							<td>IfWorkingThen</td>
							<td>AcademicProgress</td>
							<td>AcademicLevel</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td>PreviousTxOrgan</td>
							<td>PreviousTxDate</td>
							<td>PreviousTxFailure</td>
							<td><%=objRS.Fields(25).name%>&nbsp;</td>
							<td>PaymentPrimary</td>
							<td>ForeignGvt</td>
							<td>PaymentSecondary</td>
							<%for iCounter=26 to 62%>
							<td><%=objRS.Fields(iCounter).name%>&nbsp;</td>
							<%Next%>
							
						</tr>
						<tr><td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							<%for iCounter=1 to 23%>
							<td><%=objRS.Fields(iCounter).Value%>&nbsp;</td>
							<%Next%>
							
							
							<td><%if objRS("Working")="No" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><%if objRS("Working")="Yes" then response.Write objRS("EmploymentStatus")%>&nbsp;</td>
							<td><font color="red">Not needed</font></td>
							<td><font color="red">Not needed</font></td>
							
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
							<td><%=objRS.Fields(25).value%>&nbsp;</td>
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
							<%for iCounter=26 to 49%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%>&nbsp;</td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%>&nbsp;</td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										&nbsp;</td>
							<%Else%>
								<td><%=objRS1("LabValue")%>&nbsp;</td>
								<td>&nbsp;</td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=54 to 62%>
							<td><%=objRS.Fields(iCounter).value%>&nbsp;</td>
							<%Next%>
													</tr>					
						<tr><td></td>
							<td></td>
							<%for iCounter=1 to 15%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<%if Len(objRS("Ethnicity"))>0 then %>
										<% If objRS("Ethnicity")="African American" Then Response.Write "16384"%>
										<% If objRS("Ethnicity")="African (Continental)" Then Response.Write "32768"%>
										<% If objRS("Ethnicity")="Alaska Indian" Then Response.Write "8"%>
										<% If objRS("Ethnicity")="Aleutian" Then Response.Write "4"%>
										<% If objRS("Ethnicity")="American Indian" Then Response.Write "1"%>
										<% If objRS("Ethnicity")="Arab or Middle Eastern" Then Response.Write "4294967296"%>
										<% If objRS("Ethnicity")="Asian Indian/Indian Sub-Continent" Then Response.Write "64"%>
										<% If objRS("Ethnicity")="Chinese" Then Response.Write "128"%>
										<% If objRS("Ethnicity")="Cuban" Then Response.Write "8388608"%>
										<% If objRS("Ethnicity")="Eskimo" Then Response.Write "2"%>
										<% If objRS("Ethnicity")="European Descent" Then Response.Write "2147483648"%>
										<% If objRS("Ethnicity")="Filipino" Then Response.Write "256"%>
										<% If objRS("Ethnicity")="Guamanian or Chamorro" Then Response.Write "134217728"%>
										<% If objRS("Ethnicity")="Haitian" Then Response.Write "131072"%>
										<% If objRS("Ethnicity")="Japanese" Then Response.Write "512"%>
										<% If objRS("Ethnicity")="Korean" Then Response.Write "1024"%>
										<% If objRS("Ethnicity")="Mexican" Then Response.Write "1048576"%>
										<% If objRS("Ethnicity")="North African (non-Black)" Then Response.Write "8589934592"%>
										<% If objRS("Ethnicity")="Puerto Rican (Island)" Then Response.Write "4194304"%>
										<% If objRS("Ethnicity")="Puerto Rican (Mainland)" Then Response.Write "2097152"%>
										<% If objRS("Ethnicity")="Samoan" Then Response.Write "268435456"%>
										<% If objRS("Ethnicity")="Vietnamese" Then Response.Write "2048"%>
										<% If objRS("Ethnicity")="West Indian" Then Response.Write "65536"%>
										<% If objRS("Ethnicity")="Other" Then %>
												<%if objRS("Race")="Asian" then response.write "4096"%>
												<%if objRS("Race")="American Indian/Alaska Native" then response.write "16"%>
												<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "536870912"%>
												<%if objRS("Race")="Hispanic/Latino" then response.write "16777216"%>
												<%if objRS("Race")="Black or African American" then response.write "262144"%>
										<%End IF%>
								<%Else%>
								<%if objRS("Race")="White" then response.write "17179869184"%>						
								<%if objRS("Race")="Asian" then response.write "8192"%>
								<%if objRS("Race")="American Indian/Alaska Native" then response.write "32"%>
								<%if objRS("Race")="Native Hawaiian or Other Pacific Islander" then response.write "1073741824"%>
								<%if objRS("Race")="Hispanic/Latino" then response.write "33554432"%>
								<%if objRS("Race")="Black or African American" then response.write "524288"%>
								<%ENd IF%>
							</td>
							<td>
								<%if objRS("Citizenship")="U.S. Citizen" then response.write "1"%>
								<%if objRS("Citizenship")="Non-Resident Alien" then response.write "3"%>
								<%if objRS("Citizenship")="Resident Alien" then response.write "2"%>
							</td>
							<td><%=objRS.Fields(18).value%></td>
							
							<td>
								<%if objRS("Education")="Attended College/Technical School" then response.write "4"%>
								<%if objRS("Education")="Associate/Bachelor Degree" then response.write "5"%>
								<%if objRS("Education")="None" then response.write "1"%>
								<%if objRS("Education")="Grade School (0-8)" then response.write "2"%>
								<%if objRS("Education")="Unknown" then response.write "998"%>
								<%if objRS("Education")="Post-College Graduate Degree" then response.write "6"%>
								<%if objRS("Education")="High School (9-12)" then response.write "3"%>
							</td>
							<td>
								<%if objRS("MedCondition")="Not Hospitalized" then response.write "3"%>
								<%if objRS("MedCondition")="Hospitalized Not in ICU" then response.write "2"%>
								<%if objRS("MedCondition")="In Intensive Care Unit" then response.write "1"%>
							</td>
							
							<td>
								<%If objRS("RecipientAge")>=18 then %>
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
							<%ELse%>
								<% If objRS("FunctionStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "4100"%>
								 <% If objRS("FunctionStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "4090"%>
								<% If objRS("FunctionStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "4080"%>
								<% If objRS("FunctionStatus")="70%-Cares for self: unable to carry on normal activity or active work" then response.Write "4070"%>
								 <% If objRS("FunctionStatus")="60%-Requires occasional assistance but is able to care for needs" then response.Write "4060"%>
								 <% If objRS("FunctionStatus")="50%-Requires considerable assistance and frequent medical care" then response.Write "4050"%>
								 <% If objRS("FunctionStatus")="40%-Disabled: requires special care and assistance" then response.Write "4040"%>
								<% If objRS("FunctionStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" then response.Write "4030"%>
								<% If objRS("FunctionStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" then response.Write "4020"%>
								<% If objRS("FunctionStatus")="10%-Moribund, fatal processes progressing rapidly" then response.Write "4010"%>
								<% If objRS("FunctionStatus")="Unknown" Then Response.Write "998"%>
							<%End IF%>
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
								<%if objRS("PreviousPIInfusion")="Yes" then response.write "Y" Else if objRS("PreviousPIInfusion")="No" then response.write "N" ELse response.write "U"%>
							</td>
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
							
							<%for iCounter=26 to 38%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								<% If objRS("Diabetes")="Diabetes Status Unknown" Then Response.Write "998"%>
								<% If objRS("Diabetes")="Type II" Then Response.Write "3"%>
								<% If objRS("Diabetes")="Type Unknown" Then Response.Write "5"%>
								<% If objRS("Diabetes")="No" Then Response.Write "1"%>
								<% If objRS("Diabetes")="Type I" Then Response.Write "2"%>
								<% If objRS("Diabetes")="Type Other" Then Response.Write "4"%>			
							</td>
							<td>
								<% If objRS("DialysisType")="Dialysis Status Unknown" Then Response.Write "998"%>
								<% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "3"%>
								<% If objRS("DialysisType")="No Dialysis" Then Response.Write "1"%>
								<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "999"%>
								<% If objRS("DialysisType")="Hemodialysis" Then Response.Write "2"%>
								<% If objRS("DialysisType")="CAVH: Continuous ArteriovenoHemofiltrationus" Then Response.Write "4"%>
								<% If objRS("DialysisType")="CV VH: Continuous Venous/Venous Hemofiltration" Then Response.Write "5"%>
										
							</td>
							<td>
								<%If objRS("PepticUlcer")="No" Then Response.Write "1"%>
								<% If objRS("PepticUlcer")="Yes, active within the last year" Then Response.Write "2"%>
								 <% If objRS("PepticUlcer")="Yes, not active within the last year" Then Response.Write "3"%>
								 <% If objRS("PepticUlcer")="Yes, Drug Treated" Then Response.Write "2"%>
								 <%if objRS("PepticUlcer")="Yes, Not Drug Treated" Then Response.Write "3"%>
								 <%If  objRS("PepticUlcer")="Yes, Treatment Unknown" Then Response.Write "4"%>
								 <%If objRS("PepticUlcer")="Unknown" Then Response.Write "998"%>
							</td>
							<td>
								 <% If objRS("AnginaCAD")="No" Then Response.Write "1"%>
								 <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "2"%>
								 <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "3"%>
								 <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" Then Response.Write "4"%>
								 <%If  objRS("AnginaCAD")="Angina, Unstable" Then Response.Write "4"%>
								 <%if objRS("AnginaCAD")="Angina, Stable" Then Response.Write "4"%>
								 <%If objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "4"%>
								 <% If objRS("AnginaCAD")="Status Unknown" Then Response.Write "998"%>
								 <%if objRS("AnginaCAD")="Unknown" Then Response.Write "998"%>
											
							</td>
							<%for iCounter=43 to 47%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							
							<td>
								 <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "8"%>
								 <% If objRS("TypeMalignancy")="Liver" Then Response.Write "2048"%>
								 <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "32"%>
								 <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "256"%>
								 <%If  objRS("TypeMalignancy")="Other" Then Response.Write "1024"%>
								 <%if objRS("TypeMalignancy")="Breast" Then Response.Write "16"%>
								 <%If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "1"%>
								 <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "2"%>
								 <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "4"%>
								 <% If objRS("TypeMalignancy")="Lung" Then Response.Write "128"%>
								 <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "64"%>
								 
							</td>
							<td></td>
							<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Creatinine")%></td>
								<td>
								 <% If objRS("CreatinineST")="Missing" Then Response.Write "M"%>
								 <% If objRS("CreatinineST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("CreatinineST")="N/A" Then Response.Write "A"%>
								 <% If objRS("CreatinineST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
								<%Set conn_tatyana = Server.CreateObject("ADODB.Connection")
								conn_tatyana.Open Session("conn_mind")
								conn_tatyana.Execute("SET lockmode session where readlock = nolock")
								Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.open "SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('ALB') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') order by LabDate desc",conn_tatyana ,1,3

							If objRS1.EOF then %>
								<td><%=objRS("Albumin")%></td>
								<td>
								 <% If objRS("AlbuminST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AlbuminST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AlbuminST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AlbuminST")="Not Done" Then Response.Write "D"%>
										</td>
							<%Else%>
								<td><%=objRS1("LabValue")%></td>
								<td></td>
							<%End If
								objRS1.Close
								Set objRS1 = Nothing
								conn_tatyana.Close
								Set conn_tatyana = Nothing%>
							<%for iCounter=54 to 56%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
							<td>
								 <% If objRS("AgeOnSetST")="Missing" Then Response.Write "M"%>
								 <% If objRS("AgeOnSetST")="Unknown" Then Response.Write "U"%>
								 <% If objRS("AgeOnSetST")="N/A" Then Response.Write "A"%>
								 <% If objRS("AgeOnSetST")="Not Done" Then Response.Write "D"%>
										</td>
							<%for iCounter=58 to 62%>
							<td><%=objRS.Fields(iCounter).value%></td>
							<%Next%>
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

