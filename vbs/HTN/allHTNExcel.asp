<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>

			<%If Session("user_id")="sahmad"  or Session("user_id")="wautersj" or Session("user_id")="mpeccoud" then

					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS3
					Dim objRS4
					Dim objCmd
					Dim objRS1
					Dim objParm2
					Dim MindRS1
					Dim MindRS
					Dim maxdate
					Dim FromMind
					Dim FromMAX
					Dim adVarChar
					Dim oConn
					Dim conn_tatyana
					Dim strValues
					Dim objParm1
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim adText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim YearCounter
					Dim i
					Dim ivalue(16)
							ivalue(0)=1
							ivalue(1)=7
							ivalue(2)=9
							ivalue(3)=10
							ivalue(4)=16
							ivalue(5)=74
							ivalue(6)=101
							ivalue(7)=102
							ivalue(8)=103
							ivalue(9)=104
							ivalue(10)=107
							ivalue(11)=108
							ivalue(12)=2
							ivalue(13)=4
							ivalue(14)=6
							ivalue(15)=11
							ivalue(16)=82


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1



		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListHTNExcel"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "Start"
		objParm1.Type = adText
		objParm1.Size = 50
		objParm1.Direction = adParamInput
		objParm1.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm1

		objParm2.Name = "End"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm2


		Set objRS = objCmd.Execute%>



					<br><center><font size=+2>UWMC Hypertension Program</font></center>
						<center><font size=+1>HTN Patients Scheduled Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>


					<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th  bgcolor="#dbdbdb" align="center">Name</th>
						<th bgcolor="#dbdbdb" align="center">UW#</th>
						<th bgcolor="#dbdbdb" align="center">DOB</th>
						<th bgcolor="#dbdbdb" align="center">Gender</th>
						<th bgcolor="#dbdbdb" align="center">Race</th>
						<th bgcolor="#dbdbdb" align="center">Consented</th>
						<th bgcolor="#dbdbdb" align="center">DOS</th>
						<th bgcolor="#dbdbdb" align="center">Syst BP</th>
						<th bgcolor="#dbdbdb" align="center">Diast BP</th>
						<th bgcolor="#dbdbdb" align="center">HR</th>
						<th bgcolor="#dbdbdb" align="center">BMI</th>
						<th bgcolor="#dbdbdb" align="center">Hysterectomy</th>
						<th bgcolor="#dbdbdb" align="center">Oophorectomy</th>
						<th bgcolor="#dbdbdb" align="center">Med1</th>
						<th bgcolor="#dbdbdb" align="center">Dose1</th>
						<th bgcolor="#dbdbdb" align="center">Med2</th>
						<th bgcolor="#dbdbdb" align="center">Dose2</th>
						<th bgcolor="#dbdbdb" align="center">Med3</th>
						<th bgcolor="#dbdbdb" align="center">Dose3</th>
						<th bgcolor="#dbdbdb" align="center">Med4</th>
						<th bgcolor="#dbdbdb" align="center">Dose4</th>
						<th bgcolor="#dbdbdb" align="center">Med5</th>
						<th bgcolor="#dbdbdb" align="center">Dose5</th>
						<th bgcolor="#dbdbdb" align="center">Med6</th>
						<th bgcolor="#dbdbdb" align="center">Dose6</th>
						<th bgcolor="#dbdbdb" align="center">Med7</th>
						<th bgcolor="#dbdbdb" align="center">Dose7</th>
						<th bgcolor="#dbdbdb" align="center">Med8</th>
						<th bgcolor="#dbdbdb" align="center">Dose8</th>
						<th bgcolor="#dbdbdb" align="center">Med9</th>
						<th bgcolor="#dbdbdb" align="center">Dose9</th>
						<th bgcolor="#dbdbdb" align="center">Med10</th>
						<th bgcolor="#dbdbdb" align="center">Dose10</th>
						<th bgcolor="#dbdbdb" align="center">Date</th>
						<th bgcolor="#dbdbdb" align="center">K</th>
						<th bgcolor="#dbdbdb" align="center">Creat</th>
						<th bgcolor="#dbdbdb" align="center">Uric Acid</th>
						<th bgcolor="#dbdbdb" align="center">Ca</th>
						<th bgcolor="#dbdbdb" align="center">Hct</th>
						<th bgcolor="#dbdbdb" align="center">PTH</th>
						<th bgcolor="#dbdbdb" align="center">Aldo</th>
						<th bgcolor="#dbdbdb" align="center">Renin</th>
						<th bgcolor="#dbdbdb" align="center">ARR</th>
						<th bgcolor="#dbdbdb" align="center">VitD(25)tot</th>
						<th bgcolor="#dbdbdb" align="center">VitD(1,25-dihy)</th>
						<th bgcolor="#dbdbdb" align="center">Alb:Creat</th>
						<th bgcolor="#dbdbdb" align="center">NA</th>
						<th bgcolor="#dbdbdb" align="center">CO2</th>
						<th bgcolor="#dbdbdb" align="center">BUN</th>
						<th bgcolor="#dbdbdb" align="center">P</th>
						<th bgcolor="#dbdbdb" align="center">TSH</th>
						<th bgcolor="#dbdbdb" align="center">Duplex</th>
						<th bgcolor="#dbdbdb" align="center">CT</th>
						<th bgcolor="#dbdbdb" align="center">MRI</th>
						<th bgcolor="#dbdbdb" align="center">US</th>
						<%Do While not objRS.EOF%>

						<TR>
						<TD align="center"><%=objRS("LastName")%>, <%=objRS("FirstName")%></TD>
						<TD align="center"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><%=objRS("DOB")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Gender")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Race")%> &nbsp; </TD>
						<TD align="center"><%=objRS("ConsentDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("VisitDate")%> &nbsp; </TD>
						<%if Len(objRS("BPLArm1"))>0 then %>
							<TD align="center"><%=Split(objRS("BPLArm1"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPLArm1"),"/")(1)%> &nbsp; </TD>
						<%Elseif Len(objRS("BPRArm1"))>0 then%>
							<TD align="center"><%=Split(objRS("BPRArm1"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPRArm1"),"/")(1)%> &nbsp; </TD>
						<%elseif Len(objRS("BPLArm2"))>0 then %>
							<TD align="center"><%=Split(objRS("BPLArm2"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPLArm2"),"/")(1)%> &nbsp; </TD>
						<%Elseif Len(objRS("BPRArm2"))>0 then%>
							<TD align="center"><%=Split(objRS("BPRArm2"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPRArm2"),"/")(1)%> &nbsp; </TD>
						<%elseif Len(objRS("BPLArm3"))>0 then %>
							<TD align="center"><%=Split(objRS("BPLArm3"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPLArm3"),"/")(1)%> &nbsp; </TD>
						<%Elseif Len(objRS("BPRArm3"))>0 then%>
							<TD align="center"><%=Split(objRS("BPRArm3"),"/")(0)%> &nbsp; </TD>
							<TD align="center"><%=Split(objRS("BPRArm3"),"/")(1)%> &nbsp; </TD>
						<%Else%>
							<TD align="center">&nbsp; </TD>
							<TD align="center">&nbsp; </TD>
						<%end If%>
						<TD align="center"><%=objRS("HR") %>&nbsp; </TD>
						<TD align="center"><%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write Round(CDbl( objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%> &nbsp; </TD>
						<TD align="center"><%=objRS("Hysterectomy")&" "&objRS("HysterDate") %>&nbsp; </TD>
						<TD align="center"><%=objRS("Oophorectomy")&" "&objRS("OophorDate") %>&nbsp; </TD>

						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * From Medication Where PatientID="&objRS("PatientID")&" and Category in ('Diuretic','Central Alpha Agonist','Alpha Blocker','Beta Blocker','Alpha and Beta Blocker','Direct Vasodilator','Calcium Channel Blocker','ACEI','Angiotensin II-Receptor Blocker','Renin Inhibitor','Calcimimetic','Combination drug','OtherHTN','OtherPrescribedHTN')and (StopDate is Null or StopDate>'"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
						If not objRS3.EOF then %>
						<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
						<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
							<%objRS3.movenext
							If not objRS3.EOF then %>
							<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
							<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
								<%objRS3.movenext
								If not objRS3.EOF then %>
								<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
								<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
									<%objRS3.movenext
									If not objRS3.EOF then %>
									<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
									<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
										<%objRS3.movenext
										If not objRS3.EOF then %>
										<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
										<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
										<%objRS3.movenext
											If not objRS3.EOF then %>
											<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
											<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
												<%objRS3.movenext
												If not objRS3.EOF then %>
												<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
												<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
													<%objRS3.movenext
													If not objRS3.EOF then %>
													<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
													<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
														<%objRS3.movenext
														If not objRS3.EOF then %>
														<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
														<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
															<%objRS3.movenext
															If not objRS3.EOF then %>
															<TD align="center"><%=objRS3("Medication")%> &nbsp; </TD>
															<TD align="center"><%=objRS3("Dose")%> &nbsp; </TD>
															<%else%>
															<TD>&nbsp;</TD>
															<TD>&nbsp;</TD>
															<%end If%>
														<%else%>
														<TD>&nbsp;</TD>
														<TD>&nbsp;</TD>
														<TD>&nbsp;</TD>
														<TD>&nbsp;</TD>
														<%end If%>
													<%else%>
													<TD>&nbsp;</TD>
													<TD>&nbsp;</TD>
													<TD>&nbsp;</TD>
													<TD>&nbsp;</TD>
													<TD>&nbsp;</TD>
													<TD>&nbsp;</TD>
													<%end If%>
												<%else%>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<TD>&nbsp;</TD>
												<%end If%>
											<%else%>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<TD>&nbsp;</TD>
											<%end If%>
										<%else%>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<TD>&nbsp;</TD>
										<%end If%>
									<%else%>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<TD>&nbsp;</TD>
									<%end If%>
								<%Else%>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<TD>&nbsp;</TD>
								<%end If%>
							<%Else%>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<tD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<TD>&nbsp;</TD>
							<%end IF%>
						<%Else%>
						<TD>&nbsp;</TD>
						<td>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<%end IF
						objRS3.Close
						Set objRS3 = Nothing

						Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")



						Set objRS4= Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select max(LabDate) as maxlabdate From qLabValues Where PatientID="&objRS("PatientID")&" and LabNum in (1,10,7,16,101,102,103,74,108,9,107,104,2,4,6,11,82) and LabDate<='"&objRS("VisitDate")&"' " , oConn, 1, 3
						Set MindRS1 = Server.CreateObject("ADODB.Recordset")
						MindRS1.open "SELECT max(vw_lab_batt_result_mcode.collect_dttm) as maxcollectdate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','CA','CRE','HCT','DOST','RDOST','RREN','DREN','DSRNR','RDSRNR','IPTH','MALRA','URIC','RVITDO','VITDT', 'NA','CO2','BUN','P','TSH') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm <= date('"&objRS("VisitDate")&"')   ",conn_tatyana ,1,3
						FromMAX=0
						FromMind=0
						If not ISNULL(objRS4("maxlabdate")) and not ISNULL(MindRS1("maxcollectdate") ) then
							If MindRS1("maxcollectdate") > objRS4("maxlabdate") then
							maxdate = MindRS1("maxcollectdate")
							FromMind=1
							Else
							maxdate = objRS4("maxlabdate")
							FromMAX=1
							End IF
						elseif ISNULL(objRS4("maxlabdate")) then
						maxdate =MindRS1("maxcollectdate")
							If Len(MindRS1("maxcollectdate"))>0 then FromMind=1
						Elseif ISNULL(MindRS1("maxcollectdate") ) then
						maxdate = objRS4("maxlabdate")
							If Len(objRS4("maxlabdate"))>0  then FromMAX=1
						End If
						objRS4.close
						Set objRS4 = Nothing

						MindRS1.close
						Set MindRS1 = Nothing%>

						<TD align="center"><%=Left(maxdate,10)%> &nbsp; </TD>
						<%

						If FromMAX=1 then

							Set objRS3= Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * From qLabValues Where PatientID="&objRS("PatientID")&" and LabNum in (1,10,7,16,101,102,103,74,108,9,104,107) and LabDate='"&maxdate&"' order by LabNum" , oConn, 1, 3

							for each i in ivalue
								If objRS3.EOF then%>
									<TD align="center">&nbsp;</TD>
								<%else
										If objRS3("LabNum")=i then%>
										<TD align="center"><%=objRS3("LabValue")%> &nbsp;</TD>
										<%objRS3.movenext
										Else%>
										<TD align="center">&nbsp;</TD>
										<%End If
								End IF


							Next


							objRS3.Close
							Set objRS3 = Nothing

						Elseif FromMind=1 then

							Set MindRS = Server.CreateObject("ADODB.Recordset")
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','CA','CRE','HCT','DOST','RDOST','RREN','DREN','DSRNR','RDSRNR','IPTH','MALRA','URIC','RVITDO','VITDT') and (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm =date('"&maxdate&"') ",conn_tatyana ,1,3
								Set objRS1 = Server.CreateObject("ADODB.Recordset")

								adVarChar = 200

							adInteger = 3


					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum",  adinteger, 15


        				'Open the recordset
					objRS1.Open

					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("result")) >0 Then

						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 1
							objRS1.Update
        				End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 7
							objRS1.Update
        				End If
        				IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 10
							objRS1.Update
        				End If


        				IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 16
							objRS1.Update
        				End If
        				IF MindRS("code")="DOST" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 101
							objRS1.Update
        				End If
        				IF MindRS("code")="RDOST" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 101
							objRS1.Update
        				End If
        				IF MindRS("code")="DREN" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 102
							objRS1.Update
        				End If
        				IF MindRS("code")="RREN" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 102
							objRS1.Update
        				End If
        				IF MindRS("code")="DSRNR" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 103
							objRS1.Update
        				End If
        				IF MindRS("code")="RDSRNR" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 103
							objRS1.Update
        				End If
        				IF MindRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 74
							objRS1.Update
        				End If
        				IF MindRS("code")="MALRA" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 108
							objRS1.Update
        				End If
        				IF MindRS("code")="URIC" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 9
							objRS1.Update
        				End If
        				IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   	objRS1.AddNew
     					  	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 104
							objRS1.Update
        				End If
        				IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 107
							objRS1.Update
						End If
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 2
							objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 4
							objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 6
							objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 11
							objRS1.Update
						End If
						IF MindRS("code")="TSH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 82
							objRS1.Update
						End If

					End If
					MindRS.MoveNext
					Loop

					objRS1.Sort = "LabNum Asc"


							for each i in ivalue
								If objRS1.EOF then%>
									<TD align="center">&nbsp;</TD>
								<%else
										If objRS1("LabNum")=cint(i) then%>
										<TD align="center"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> &nbsp;</TD>
										<%objRS1.movenext
										Else%>
										<TD align="center">&nbsp;</TD>
										<%End If
								End IF


							Next



							MindRS.Close
							Set MindRS = Nothing
							objRS1.Close
							Set objRS1 = Nothing

						Else%>

						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>
						<TD>&nbsp;</TD>


						<%End IF
						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from HTNAdditionalStudies where (PatientID ="&objRS("PatientID")&") and StudyDate<='"&objRS("VisitDate")&"' and Study='Renal Artery Duplex'  order by StudyDate desc", oConn, 1, 3
						%>

						<TD><%if not objRS4.EOF then response.Write objRS4("StudyDate")&" "&objRS4("Findings")%>&nbsp;</TD>

						<%objRS4.Close
						Set objRS4 = Nothing

						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from HTNAdditionalStudies where (PatientID ="&objRS("PatientID")&") and StudyDate<='"&objRS("VisitDate")&"' and Study='Abdominal CT'  order by StudyDate desc", oConn, 1, 3
						%>

						<TD><%if not objRS4.EOF then response.Write objRS4("StudyDate")&" "&objRS4("Findings")%>&nbsp;</TD>

						<%objRS4.Close
						Set objRS4 = Nothing

						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from HTNAdditionalStudies where (PatientID ="&objRS("PatientID")&") and StudyDate<='"&objRS("VisitDate")&"' and Study='MRI'  order by StudyDate desc", oConn, 1, 3
						%>

						<TD><%if not objRS4.EOF then response.Write objRS4("StudyDate")&" "&objRS4("Findings")%>&nbsp;</TD>

						<%objRS4.Close
						Set objRS4 = Nothing

						Set objRS4 =  Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select* from HTNAdditionalStudies where (PatientID ="&objRS("PatientID")&") and StudyDate<='"&objRS("VisitDate")&"' and Study='Ultrasound'  order by StudyDate desc", oConn, 1, 3
						%>

						<TD><%if not objRS4.EOF then response.Write objRS4("StudyDate")&" "&objRS4("Findings")%>&nbsp;</TD>

						<%objRS4.Close
						Set objRS4 = Nothing%>

						</TR>
							<%objRS.MoveNext
							Loop%>

						</table>



					<%objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objParm2 = Nothing
					Set objCmd = Nothing

					oConn.Close
					Set oConn = Nothing
		Else
		response.write " You are not authorized to view this page"
		End If%>
		</p>


	</body>

</html>
