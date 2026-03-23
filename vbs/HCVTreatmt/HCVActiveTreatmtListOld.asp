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

			<tr>



				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
                    Dim apptDt
                    Dim sql
                    Dim MindRS
                    Dim conn_mind
                    Dim NextDueDate
                    NextDueDate = ""
                    Dim NextFor
                    NextFor = ""

				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")
				
				

					%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td ><font color="#191995" size=3><b>HCV Treatment Active List</b></font></td>
					</tr>
					
					</table><br>
					<%	Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						 if Request.QueryString("ORD")="PA" then
						 strSQL = "Select * from max_adm.qHCVTreatmtList where  TerminatedDate IS NULL and InitialDate Is NOT NULL and (TreatmtStatus='On treatment' or TreatmtStatus='On hold' ) order by Lastname, Firstname "
						 Elseif Request.QueryString("ORD")="SOT" then
						 strSQL = "Select * from max_adm.qHCVTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL and (TreatmtStatus='On treatment' or TreatmtStatus='On hold' ) order by SOTDate , Lastname, Firstname "
						 Elseif Request.QueryString("ORD")="PROV" then
						 strSQL = "Select * from max_adm.qHCVTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL and (TreatmtStatus='On treatment' or TreatmtStatus='On hold' ) order by ProviderName, SOTDate desc, Lastname "
						 Else
						 strSQL = "Select * from max_adm.qHCVTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL and (TreatmtStatus='On treatment' or TreatmtStatus='On hold' ) order by SOTDate desc, Lastname "
						 End If
						
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVActiveTreatmtList.asp_ORD=PA><font size="-1">Patient Name</font></a></TD>
						<TD bgcolor="#dbdbdb" align="center"><font size="-1"><b>UHostipal Number</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Referral Date</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Auth. Submitted</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Approved</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVActiveTreatmtList.asp_ORD=SOT><font size="-1">Start of Treatment</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Completed Weeks</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Tx NC</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Type</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVActiveTreatmtList.asp_ORD=PROV><font size="-1">Treating Provider</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Referral/Rx</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Protocol</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><i><b>Next Due Week</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Next Appoint Scheduled</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Patient Communication</TD>
						<%Do While not objRS.EOF
						NextDueDate = ""
						NextFor = ""
						
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL1 = "Select EmployFName, EmployLName from qNurseEmail Where PatientID =" &objRS("PatientID") &" and Organ ='Liver' and Status<>'Inactive'  order by ReferralDate desc  "
						objRS1.Open strSQL1, oConn,1 , 3
						
						 ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('032','046','111','538','545','544','537')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing
						
						
						 If Len(objRS("SVRDate"))>0 then 
						NextDueDate = ""
						NextFor = ""
						ElseIf Len(objRS("SVR12Date"))>0 then 
						    If Len(objRS("SVRVisitWith"))>0 or Len(objRS("SVRLabs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("EOTDate") )
						        NextFor = "for SVR-24 ("&objRS("SVRVisitWith")&")"
						    End If     
						ElseIf Len(objRS("EOTDate"))>0 then 
						    If Len(objRS("SVR12VisitWith"))>0 or Len(objRS("SVR12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS("EOTDate") )
						        NextFor = "for SVR-12 ("&objRS("SVR12VisitWith")&")"
						    Elseif Len(objRS("SVRVisitWith"))>0 or Len(objRS("SVRLabs"))>0 then 
						        NextDueDate = DateAdd("ww",24, objRS("EOTDate") )
						        NextFor = "for SVR-24 ("&objRS("SVRVisitWith")&")"
						    End If       
						elseif Len(objRS("Week48"))>0 then 
						    NextDueDate = ""
						    NextFor = ""
						elseif Len(objRS("Week36"))>0 then 
						    If Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						    End If
						elseif Len(objRS("Week32"))>0 then 
						    If Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If   
						
						elseif Len(objRS("Week28"))>0 then 
						     If Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If    
						elseif Len(objRS("Week24"))>0 then 
						    If Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If    
						elseif Len(objRS("Week20"))>0 then 
						    If Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If
						elseif Len(objRS("Week18"))>0 then 
						    If Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If  
						elseif Len(objRS("Week16"))>0 then 
						    If Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If    
						elseif Len(objRS("Week12"))>0 then 
						    If Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If       
						elseif Len(objRS("Week10"))>0 then 
						    If Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If    
						elseif Len(objRS("Week8"))>0 then 
						    If Len(objRS("Week10VisitWith"))>0 or Len(objRS("Week10Labs"))>0 then 
						        NextDueDate = DateAdd("ww",10, objRS("SOTDate") )
						        NextFor = "for Week 10 ("&objRS("Week10VisitWith")&")"
						    ElseIf Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If     
						elseif Len(objRS("Week6"))>0 then 
						    If Len(objRS("Week8VisitWith"))>0 or Len(objRS("Week8Labs"))>0 then 
						        NextDueDate = DateAdd("ww",8, objRS("SOTDate") )
						        NextFor = "for Week 8 ("&objRS("Week8VisitWith")&")"
						    ElseIf Len(objRS("Week10VisitWith"))>0 or Len(objRS("Week10Labs"))>0 then 
						        NextDueDate = DateAdd("ww",10, objRS("SOTDate") )
						        NextFor = "for Week 10 ("&objRS("Week10VisitWith")&")"
						    ElseIf Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If        
						elseif Len(objRS("Week4"))>0 then
						    If Len(objRS("Week6VisitWith"))>0 or Len(objRS("Week6Labs"))>0 then 
						        NextDueDate = DateAdd("ww",6, objRS("SOTDate") )
						        NextFor = "for Week 6 ("&objRS("Week6VisitWith")&")"
						    ElseIf Len(objRS("Week8VisitWith"))>0 or Len(objRS("Week8Labs"))>0 then 
						        NextDueDate = DateAdd("ww",8, objRS("SOTDate") )
						        NextFor = "for Week 8 ("&objRS("Week8VisitWith")&")"
						    ElseIf Len(objRS("Week10VisitWith"))>0 or Len(objRS("Week10Labs"))>0 then 
						        NextDueDate = DateAdd("ww",10, objRS("SOTDate") )
						        NextFor = "for Week 10 ("&objRS("Week10VisitWith")&")"
						    ElseIf Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If          
						elseif Len(objRS("Week2"))>0  then 
						    If Len(objRS("Week4VisitWith"))>0 or Len(objRS("Week4Labs"))>0 then 
						        NextDueDate = DateAdd("ww",4, objRS("SOTDate") )
						        NextFor = "for Week 4 ("&objRS("Week4VisitWith")&")"
						    ElseIf Len(objRS("Week6VisitWith"))>0 or Len(objRS("Week6Labs"))>0 then 
						        NextDueDate = DateAdd("ww",6, objRS("SOTDate") )
						        NextFor = "for Week 6 ("&objRS("Week6VisitWith")&")"
						    ElseIf Len(objRS("Week8VisitWith"))>0 or Len(objRS("Week8Labs"))>0 then 
						        NextDueDate = DateAdd("ww",8, objRS("SOTDate") )
						        NextFor = "for Week 8 ("&objRS("Week8VisitWith")&")"
						    ElseIf Len(objRS("Week10VisitWith"))>0 or Len(objRS("Week10Labs"))>0 then 
						        NextDueDate = DateAdd("ww",10, objRS("SOTDate") )
						        NextFor = "for Week 10 ("&objRS("Week10VisitWith")&")"
						    ElseIf Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If      
						elseif Len(objRS("SOTDate"))>0  then 
						    If Len(objRS("Week2VisitWith"))>0 or Len(objRS("Week2Labs"))>0 then 
						        NextDueDate = DateAdd("ww",2, objRS("SOTDate") )
						        NextFor = "for Week 2 ("&objRS("Week2VisitWith")&")"
						    ElseIf Len(objRS("Week4VisitWith"))>0 or Len(objRS("Week4Labs"))>0 then 
						        NextDueDate = DateAdd("ww",4, objRS("SOTDate") )
						        NextFor = "for Week 4 ("&objRS("Week4VisitWith")&")"
						    ElseIf Len(objRS("Week6VisitWith"))>0 or Len(objRS("Week6Labs"))>0 then 
						        NextDueDate = DateAdd("ww",6, objRS("SOTDate") )
						        NextFor = "for Week 6 ("&objRS("Week6VisitWith")&")"
						    ElseIf Len(objRS("Week8VisitWith"))>0 or Len(objRS("Week8Labs"))>0 then 
						        NextDueDate = DateAdd("ww",8, objRS("SOTDate") )
						        NextFor = "for Week 8 ("&objRS("Week8VisitWith")&")"
						    ElseIf Len(objRS("Week10VisitWith"))>0 or Len(objRS("Week10Labs"))>0 then 
						        NextDueDate = DateAdd("ww",10, objRS("SOTDate") )
						        NextFor = "for Week 10 ("&objRS("Week10VisitWith")&")"
						    ElseIf Len(objRS("Week12VisitWith"))>0 or Len(objRS("Week12Labs"))>0 then 
						        NextDueDate = DateAdd("ww",12, objRS("SOTDate") )
						        NextFor = "for Week 12 ("&objRS("Week12VisitWith")&")"
						    ElseIf Len(objRS("Week16VisitWith"))>0 or Len(objRS("Week16Labs"))>0 then  
						        NextDueDate = DateAdd("ww",16, objRS("SOTDate") )
						        NextFor = "for Week 16 ("&objRS("Week16VisitWith")&")"
						    ElseIf Len(objRS("Week18VisitWith"))>0 or Len(objRS("Week18Labs"))>0 then  
						        NextDueDate = DateAdd("ww",18, objRS("SOTDate") )
						        NextFor = "for Week 18 ("&objRS("Week18VisitWith")&")"
						    ElseIf Len(objRS("Week20VisitWith"))>0 or Len(objRS("Week20Labs"))>0 then    
						        NextDueDate = DateAdd("ww",20, objRS("SOTDate") )
						        NextFor = "for Week 20 ("&objRS("Week20VisitWith")&")"
						    ElseIf Len(objRS("Week24VisitWith"))>0 or Len(objRS("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS("SOTDate") )
						        NextFor = "for Week 24 ("&objRS("Week24VisitWith")&")"
						    ElseIf Len(objRS("Week28VisitWith"))>0 or Len(objRS("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS("SOTDate") )
						        NextFor = "for Week 28 ("&objRS("Week28VisitWith")&")"
						     ElseIf Len(objRS("Week32VisitWith"))>0 or Len(objRS("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS("SOTDate") )
						        NextFor = "for Week 32 ("&objRS("Week32VisitWith")&")"
						     ElseIf Len(objRS("Week36VisitWith"))>0 or Len(objRS("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS("SOTDate") )
						        NextFor = "for Week 36 ("&objRS("Week36VisitWith")&")"
						     ElseIf Len(objRS("Week48VisitWith"))>0 or Len(objRS("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS("SOTDate") )
						        NextFor = "for Week 48 ("&objRS("Week48VisitWith")&")"
						     End If         
						End if   
						
						%>

						<TR>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/Plan.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><font size="-2"><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size="-2"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("InitialDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("InsSubmitDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("InsApprovedDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("SOTDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If Len(objRS("SVRDate"))>0 then response.write "SVR 24 weeks" Else If Len(objRS("SVR12Date"))>0 then response.write "SVR 12 weeks" Else If Len(objRS("EOTDate"))>0 then response.write "EOT" Else If Len(objRS("Week48"))>0 then response.write "Week 48" else if Len(objRS("Week36"))>0 then response.write "Week 36" else if Len(objRS("Week32"))>0 then response.write "Week 32" else if Len(objRS("Week28"))>0 then response.write "Week 28" else if Len(objRS("Week24"))>0 then response.write "Week 24" else if Len(objRS("Week20"))>0 then response.write "Week 20" else if Len(objRS("Week18"))>0 then response.write "Week 18" else if Len(objRS("Week16"))>0 then response.write "Week 16" else if Len(objRS("Week12"))>0 then response.write "Week 12" else if Len(objRS("Week10"))>0 then response.write "Week 10" else if Len(objRS("Week8"))>0 then response.write "Week 8" else if Len(objRS("Week6"))>0 then response.write "Week 6" else if Len(objRS("Week4"))>0 then response.write "Week 4" %> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtStatus")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%if not objRS1.EOF then response.write Left(objRS1("EmployFName"),1)&Left(objRS1("EmployLName"),1)%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtType")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("ProviderName")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("RxName")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("ProtocolMed1")&" "&objRS("ProtocolMed2")&" "&objRS("ProtocolMed3")&" "&objRS("ProtocolMed4")&" "&objRS("ProtocolMed5")%> &nbsp; </TD>
						<TD align="center"><font size="-2" <%if Len(apptDt)>0 then response.write "color = green" else if NextDueDate<Date() then response.write "color = red" %>><i><%=NextDueDate &" "&NextFor%> &nbsp; </TD>
						<TD align="center"><font size="-2" color="green"><%=apptDt%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("Comments")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("PtCommunication")%> &nbsp; </TD>
						</TR>
							<%
							objRS1.Close
					        Set objRS1 = Nothing
					        
							objRS.MoveNext
							Loop%>

						</table>



					<%objRS.Close
					Set objRS = Nothing
                    
                    conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing
		%>


					</td>
			</tr>
		</table>
	</body>

</html>

