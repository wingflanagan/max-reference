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
					Dim objRS2
					Dim objCmd
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
                    Dim apptDt
                    Dim sql
                    Dim MindRS
                    Dim adDate
                    Dim adVarChar
                    Dim conn_mind
                    Dim NextDueDate
                    NextDueDate = ""
                    Dim NextFor
                    NextFor = ""

				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

				Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


				Set objRS = Server.CreateObject("ADODB.Recordset")
				    adVarChar = 200
					adInteger = 3
					adDate = 7
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Fields.Append "PatientID", adInteger, 20
					objRS.Fields.Append "SVRDate", adDate, 50
					objRS.Fields.Append "HospitalNum", adVarChar, 20
					objRS.Fields.Append "SVR12Date", adDate, 50
					objRS.Fields.Append "SVRVisitWith", adVarChar, 50
					objRS.Fields.Append "SVRLabs", adVarChar, 500
					objRS.Fields.Append "EOTDate", adDate, 50
					objRS.Fields.Append "SVR12VisitWith", adVarChar, 50
					objRS.Fields.Append "SVR12Labs", adVarChar, 500
					objRS.Fields.Append "Week48", adDate, 50
					objRS.Fields.Append "Week36", adDate, 50
					objRS.Fields.Append "Week48VisitWith", adVarChar, 50
					objRS.Fields.Append "Week48Labs", adVarChar, 500
					objRS.Fields.Append "SOTDate", adDate, 50
					objRS.Fields.Append "Week36VisitWith", adVarChar, 50
					objRS.Fields.Append "Week36Labs", adVarChar, 500
					objRS.Fields.Append "Week32", adDate, 50
					objRS.Fields.Append "Week32VisitWith", adVarChar, 50
					objRS.Fields.Append "Week32Labs", adVarChar, 500
					objRS.Fields.Append "Week28", adDate, 50
					objRS.Fields.Append "Week28VisitWith", adVarChar, 50
					objRS.Fields.Append "Week28Labs", adVarChar, 500
					objRS.Fields.Append "Week24", adDate, 50
					objRS.Fields.Append "Week24VisitWith", adVarChar, 50
					objRS.Fields.Append "Week24Labs", adVarChar, 500
					objRS.Fields.Append "Week20", adDate, 50
					objRS.Fields.Append "Week20VisitWith", adVarChar, 50
					objRS.Fields.Append "Week20Labs", adVarChar, 500
					objRS.Fields.Append "Week18", adDate, 50
					objRS.Fields.Append "Week18VisitWith", adVarChar, 50
					objRS.Fields.Append "Week18Labs", adVarChar, 500
					objRS.Fields.Append "Week16", adDate, 50
					objRS.Fields.Append "Week16VisitWith", adVarChar, 50
					objRS.Fields.Append "Week16Labs", adVarChar, 500
					objRS.Fields.Append "Week12", adDate, 50
					objRS.Fields.Append "Week12VisitWith", adVarChar, 50
					objRS.Fields.Append "Week12Labs", adVarChar, 500
					objRS.Fields.Append "Week10", adDate, 50
					objRS.Fields.Append "Week10VisitWith", adVarChar, 50
					objRS.Fields.Append "Week10Labs", adVarChar, 500
					objRS.Fields.Append "Week8", adDate, 50
					objRS.Fields.Append "Week8VisitWith", adVarChar, 50
					objRS.Fields.Append "Week8Labs", adVarChar, 500
					objRS.Fields.Append "Week6", adDate, 50
					objRS.Fields.Append "Week6VisitWith", adVarChar, 50
					objRS.Fields.Append "Week6Labs", adVarChar, 500
					objRS.Fields.Append "Week4", adDate, 50
					objRS.Fields.Append "Week4VisitWith", adVarChar, 50
					objRS.Fields.Append "Week4Labs", adVarChar, 500
					objRS.Fields.Append "Week2", adDate, 50
					objRS.Fields.Append "Week2VisitWith", adVarChar, 50
					objRS.Fields.Append "Week2Labs", adVarChar, 500
					objRS.Fields.Append "Lastname", adVarChar, 50
					objRS.Fields.Append "Firstname", adVarChar, 50
					objRS.Fields.Append "InitialDate", adDate, 50
					objRS.Fields.Append "InsSubmitDate", adDate, 50
					objRS.Fields.Append "InsApprovedDate", adDate, 50
					objRS.Fields.Append "TreatmtStatus", adVarChar, 50
					objRS.Fields.Append "TreatmtType", adVarChar, 50
					objRS.Fields.Append "ProviderName", adVarChar, 50
					objRS.Fields.Append "RxName", adVarChar, 50
					objRS.Fields.Append "ProtocolMed1", adVarChar, 50
					objRS.Fields.Append "ProtocolMed2", adVarChar, 50
					objRS.Fields.Append "ProtocolMed3", adVarChar, 50
					objRS.Fields.Append "ProtocolMed4", adVarChar, 50
					objRS.Fields.Append "ProtocolMed5", adVarChar, 50
					objRS.Fields.Append "Comments", adVarChar, 4000
					objRS.Fields.Append "PtCommunication", adVarChar, 4000
					objRS.Fields.Append "NextDueDate", adDate, 50
					objRS.Fields.Append "NextFor", adVarChar, 50
					objRS.Fields.Append "apptDt", adDate, 50
					objRS.Fields.Append "OverDue", adInteger, 2
					objRS.Open

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strSQL = "Select * from max_adm.qHCVTreatmtList where TerminatedDate IS NULL and InitialDate Is NOT NULL and EOTDate Is NULL and (TreatmtStatus<>'On treatment' and TreatmtStatus<>'On hold' ) order by SOTDate desc, Lastname "
					objRS1.Open strSQL, Oconn, 1, 3

					'Loop through the recordset objRS1 adding each record to the objRS1
					Do While Not objRS1.EOF

					    NextDueDate = ""
						NextFor = ""

						If Len(objRS1("SVRDate"))>0 then
						NextDueDate = ""
						NextFor = ""
						ElseIf Len(objRS1("SVR12Date"))>0 then
						    If Len(objRS1("SVRVisitWith"))>0 or Len(objRS1("SVRLabs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("EOTDate") )
						        NextFor = "for SVR-24 ("&objRS1("SVRVisitWith")&")"
						    End If
						ElseIf Len(objRS1("EOTDate"))>0 then
						    If Len(objRS1("SVR12VisitWith"))>0 or Len(objRS1("SVR12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("EOTDate") )
						        NextFor = "for SVR-12 ("&objRS1("SVR12VisitWith")&")"
						    Elseif Len(objRS1("SVRVisitWith"))>0 or Len(objRS1("SVRLabs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("EOTDate") )
						        NextFor = "for SVR-24 ("&objRS1("SVRVisitWith")&")"
						    End If
						elseif Len(objRS1("Week48"))>0 then
						    NextDueDate = ""
						    NextFor = ""
						elseif Len(objRS1("Week36"))>0 then
						    If Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						    End If
						elseif Len(objRS1("Week32"))>0 then
						    If Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If

						elseif Len(objRS1("Week28"))>0 then
						     If Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week24"))>0 then
						    If Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week20"))>0 then
						    If Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week18"))>0 then
						    If Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week16"))>0 then
						    If Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week12"))>0 then
						    If Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week10"))>0 then
						    If Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week8"))>0 then
						    If Len(objRS1("Week10VisitWith"))>0 or Len(objRS1("Week10Labs"))>0 then
						        NextDueDate = DateAdd("ww",10, objRS1("SOTDate") )
						        NextFor = "for Week 10 ("&objRS1("Week10VisitWith")&")"
						    ElseIf Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week6"))>0 then
						    If Len(objRS1("Week8VisitWith"))>0 or Len(objRS1("Week8Labs"))>0 then
						        NextDueDate = DateAdd("ww",8, objRS1("SOTDate") )
						        NextFor = "for Week 8 ("&objRS1("Week8VisitWith")&")"
						    ElseIf Len(objRS1("Week10VisitWith"))>0 or Len(objRS1("Week10Labs"))>0 then
						        NextDueDate = DateAdd("ww",10, objRS1("SOTDate") )
						        NextFor = "for Week 10 ("&objRS1("Week10VisitWith")&")"
						    ElseIf Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week4"))>0 then
						    If Len(objRS1("Week6VisitWith"))>0 or Len(objRS1("Week6Labs"))>0 then
						        NextDueDate = DateAdd("ww",6, objRS1("SOTDate") )
						        NextFor = "for Week 6 ("&objRS1("Week6VisitWith")&")"
						    ElseIf Len(objRS1("Week8VisitWith"))>0 or Len(objRS1("Week8Labs"))>0 then
						        NextDueDate = DateAdd("ww",8, objRS1("SOTDate") )
						        NextFor = "for Week 8 ("&objRS1("Week8VisitWith")&")"
						    ElseIf Len(objRS1("Week10VisitWith"))>0 or Len(objRS1("Week10Labs"))>0 then
						        NextDueDate = DateAdd("ww",10, objRS1("SOTDate") )
						        NextFor = "for Week 10 ("&objRS1("Week10VisitWith")&")"
						    ElseIf Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("Week2"))>0  then
						    If Len(objRS1("Week4VisitWith"))>0 or Len(objRS1("Week4Labs"))>0 then
						        NextDueDate = DateAdd("ww",4, objRS1("SOTDate") )
						        NextFor = "for Week 4 ("&objRS1("Week4VisitWith")&")"
						    ElseIf Len(objRS1("Week6VisitWith"))>0 or Len(objRS1("Week6Labs"))>0 then
						        NextDueDate = DateAdd("ww",6, objRS1("SOTDate") )
						        NextFor = "for Week 6 ("&objRS1("Week6VisitWith")&")"
						    ElseIf Len(objRS1("Week8VisitWith"))>0 or Len(objRS1("Week8Labs"))>0 then
						        NextDueDate = DateAdd("ww",8, objRS1("SOTDate") )
						        NextFor = "for Week 8 ("&objRS1("Week8VisitWith")&")"
						    ElseIf Len(objRS1("Week10VisitWith"))>0 or Len(objRS1("Week10Labs"))>0 then
						        NextDueDate = DateAdd("ww",10, objRS1("SOTDate") )
						        NextFor = "for Week 10 ("&objRS1("Week10VisitWith")&")"
						    ElseIf Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						elseif Len(objRS1("SOTDate"))>0  then
						    If Len(objRS1("Week2VisitWith"))>0 or Len(objRS1("Week2Labs"))>0 then
						        NextDueDate = DateAdd("ww",2, objRS1("SOTDate") )
						        NextFor = "for Week 2 ("&objRS1("Week2VisitWith")&")"
						    ElseIf Len(objRS1("Week4VisitWith"))>0 or Len(objRS1("Week4Labs"))>0 then
						        NextDueDate = DateAdd("ww",4, objRS1("SOTDate") )
						        NextFor = "for Week 4 ("&objRS1("Week4VisitWith")&")"
						    ElseIf Len(objRS1("Week6VisitWith"))>0 or Len(objRS1("Week6Labs"))>0 then
						        NextDueDate = DateAdd("ww",6, objRS1("SOTDate") )
						        NextFor = "for Week 6 ("&objRS1("Week6VisitWith")&")"
						    ElseIf Len(objRS1("Week8VisitWith"))>0 or Len(objRS1("Week8Labs"))>0 then
						        NextDueDate = DateAdd("ww",8, objRS1("SOTDate") )
						        NextFor = "for Week 8 ("&objRS1("Week8VisitWith")&")"
						    ElseIf Len(objRS1("Week10VisitWith"))>0 or Len(objRS1("Week10Labs"))>0 then
						        NextDueDate = DateAdd("ww",10, objRS1("SOTDate") )
						        NextFor = "for Week 10 ("&objRS1("Week10VisitWith")&")"
						    ElseIf Len(objRS1("Week12VisitWith"))>0 or Len(objRS1("Week12Labs"))>0 then
						        NextDueDate = DateAdd("ww",12, objRS1("SOTDate") )
						        NextFor = "for Week 12 ("&objRS1("Week12VisitWith")&")"
						    ElseIf Len(objRS1("Week16VisitWith"))>0 or Len(objRS1("Week16Labs"))>0 then
						        NextDueDate = DateAdd("ww",16, objRS1("SOTDate") )
						        NextFor = "for Week 16 ("&objRS1("Week16VisitWith")&")"
						    ElseIf Len(objRS1("Week18VisitWith"))>0 or Len(objRS1("Week18Labs"))>0 then
						        NextDueDate = DateAdd("ww",18, objRS1("SOTDate") )
						        NextFor = "for Week 18 ("&objRS1("Week18VisitWith")&")"
						    ElseIf Len(objRS1("Week20VisitWith"))>0 or Len(objRS1("Week20Labs"))>0 then
						        NextDueDate = DateAdd("ww",20, objRS1("SOTDate") )
						        NextFor = "for Week 20 ("&objRS1("Week20VisitWith")&")"
						    ElseIf Len(objRS1("Week24VisitWith"))>0 or Len(objRS1("Week24Labs"))>0 then
						        NextDueDate = DateAdd("ww",24, objRS1("SOTDate") )
						        NextFor = "for Week 24 ("&objRS1("Week24VisitWith")&")"
						    ElseIf Len(objRS1("Week28VisitWith"))>0 or Len(objRS1("Week28Labs"))>0 then
						        NextDueDate = DateAdd("ww",28, objRS1("SOTDate") )
						        NextFor = "for Week 28 ("&objRS1("Week28VisitWith")&")"
						     ElseIf Len(objRS1("Week32VisitWith"))>0 or Len(objRS1("Week32Labs"))>0 then
						        NextDueDate = DateAdd("ww",32, objRS1("SOTDate") )
						        NextFor = "for Week 32 ("&objRS1("Week32VisitWith")&")"
						     ElseIf Len(objRS1("Week36VisitWith"))>0 or Len(objRS1("Week36Labs"))>0 then
						        NextDueDate = DateAdd("ww",36, objRS1("SOTDate") )
						        NextFor = "for Week 36 ("&objRS1("Week36VisitWith")&")"
						     ElseIf Len(objRS1("Week48VisitWith"))>0 or Len(objRS1("Week48Labs"))>0 then
						        NextDueDate = DateAdd("ww",48, objRS1("SOTDate") )
						        NextFor = "for Week 48 ("&objRS1("Week48VisitWith")&")"
						     End If
						End if

						 ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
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



					'Create a new row in our recordset
     					    objRS.AddNew
     					  	objRS("PatientID") = objRS1("PatientID")
        			      	objRS("HospitalNum") = objRS1("HospitalNum")
        			      	If Len(objRS1("SVRDate"))>0 then
						        objRS("SVRDate") = objRS1("SVRDate")
						    Else
						        objRS("SVRDate") = "1/1/1900"
						    End If
        					If Len(objRS1("SVR12Date"))>0 then
        					    objRS("SVR12Date") = objRS1("SVR12Date")
        					Else
        					    objRS("SVR12Date") = "1/1/1900"
        					End If
        					If Len(objRS1("SVRVisitWith"))>0 then
        					    objRS("SVRVisitWith")= objRS1("SVRVisitWith")
        					Else
        					    objRS("SVRVisitWith")= ""
        					End If
        					If Len(objRS1("SVRLabs"))>0 then
					            objRS("SVRLabs")= objRS1("SVRLabs")
					        Else
					            objRS("SVRLabs")= ""
					        End If
					        If len(objRS1("EOTDate"))>0 then
					            objRS("EOTDate")= objRS1("EOTDate")
					        Else
					            objRS("EOTDate")="1/1/1900"
					        End If
					        If Len(objRS1("SVR12VisitWith"))>0 then
					            objRS("SVR12VisitWith")= objRS1("SVR12VisitWith")
					        Else
					            objRS("SVR12VisitWith")= ""
					        End If
					        If Len(objRS1("SVR12VisitWith"))>0 then
					            objRS("SVR12Labs")= objRS1("SVR12VisitWith")
					        Else
					            objRS("SVR12Labs")= ""
					        End If
					        If Len(objRS1("Week48"))>0 then
					            objRS("Week48")= objRS1("Week48")
					        Else
					            objRS("Week48")= "1/1/1900"
					        End If
					        If Len(objRS1("Week36"))>0 then
					            objRS("Week36")= objRS1("Week36")
					        Else
					            objRS("Week36")= "1/1/1900"
					        End If
					        If Len(objRS1("Week48VisitWith"))>0 then
					            objRS("Week48VisitWith")= objRS1("Week48VisitWith")
					        Else
					            objRS("Week48VisitWith")= ""
					        End IF
					        If Len(objRS1("Week48Labs"))>0 then
					            objRS("Week48Labs")= objRS1("Week48Labs")
					        Else
					             objRS("Week48Labs")= ""
					        End If
					        If Len(objRS1("SOTDate"))>0 then
					            objRS("SOTDate")= objRS1("SOTDate")
					        Else
					            objRS("SOTDate")= "1/1/1900"
					        End If
					        If Len(objRS1("Week36VisitWith"))>0 then
					            objRS("Week36VisitWith")= objRS1("Week36VisitWith")
					        Else
					            objRS("Week36VisitWith")= ""
					        End If
					        If Len(objRS1("Week36Labs"))>0 then
					            objRS("Week36Labs")= objRS1("Week36Labs")
					        ELse
					            objRS("Week36Labs")= ""
					        End If
					        If Len(objRS1("Week32"))>0 then
					            objRS("Week32")= objRS1("Week32")
					        Else
					            objRS("Week32")= "1/1/1900"
					        End If
					        If Len(objRS1("Week32VisitWith"))>0 then
					            objRS("Week32VisitWith")= objRS1("Week32VisitWith")
					        Else
					            objRS("Week32VisitWith")= ""
					        End If
					        If Len(objRS1("Week32Labs"))>0 then
					            objRS("Week32Labs")= objRS1("Week32Labs")
					        ELse
					            objRS("Week32Labs")= ""
					        End If
						    If Len(objRS1("Week28"))>0 then
					            objRS("Week28")= objRS1("Week28")
					        Else
					            objRS("Week28")= "1/1/1900"
					        End If
					        If Len(objRS1("Week28VisitWith"))>0 then
					            objRS("Week28VisitWith")= objRS1("Week28VisitWith")
					        Else
					            objRS("Week28VisitWith")= ""
					        End If
					        If Len(objRS1("Week28Labs"))>0 then
					            objRS("Week28Labs")= objRS1("Week28Labs")
					        ELse
					            objRS("Week28Labs")= ""
					        End If
						    If Len(objRS1("Week24"))>0 then
					            objRS("Week24")= objRS1("Week24")
					        Else
					            objRS("Week24")= "1/1/1900"
					        End If
					        If Len(objRS1("Week24VisitWith"))>0 then
					            objRS("Week24VisitWith")= objRS1("Week24VisitWith")
					        Else
					            objRS("Week24VisitWith")= ""
					        End If
					        If Len(objRS1("Week24Labs"))>0 then
					            objRS("Week24Labs")= objRS1("Week24Labs")
					        ELse
					            objRS("Week24Labs")= ""
					        End If
						    If Len(objRS1("Week20"))>0 then
					            objRS("Week20")= objRS1("Week20")
					        Else
					            objRS("Week20")= "1/1/1900"
					        End If
					        If Len(objRS1("Week20VisitWith"))>0 then
					            objRS("Week20VisitWith")= objRS1("Week20VisitWith")
					        Else
					            objRS("Week20VisitWith")= ""
					        End If
					        If Len(objRS1("Week20Labs"))>0 then
					            objRS("Week20Labs")= objRS1("Week20Labs")
					        ELse
					            objRS("Week20Labs")= ""
					        End If
						    If Len(objRS1("Week18"))>0 then
					            objRS("Week18")= objRS1("Week18")
					        Else
					            objRS("Week18")= "1/1/1900"
					        End If
					        if Len(objRS1("Week18VisitWith"))>0 then
					            objRS("Week18VisitWith")= objRS1("Week18VisitWith")
					        Else
					            objRS("Week18VisitWith")= ""
					        End If
					        If Len(objRS1("Week18Labs"))>0 then
					            objRS("Week18Labs")= objRS1("Week18Labs")
					        Else
					            objRS("Week18Labs")= ""
					        End If
						    If Len(objRS1("Week16"))>0 then
					            objRS("Week16")= objRS1("Week16")
					        Else
					            objRS("Week16")= "1/1/1900"
					        End If
					        If Len(objRS1("Week16VisitWith"))>0 then
					            objRS("Week16VisitWith")= objRS1("Week16VisitWith")
					        Else
					            objRS("Week16VisitWith")= ""
					        End If
					        If Len(objRS1("Week16Labs"))>0 then
					            objRS("Week16Labs")= objRS1("Week16Labs")
					        ELse
					            objRS("Week16Labs")= ""
					        End If
						    If Len(objRS1("Week12"))>0 then
					            objRS("Week12")= objRS1("Week12")
					        Else
					            objRS("Week12")= "1/1/1900"
					        End If
					        If Len(objRS1("Week12VisitWith"))>0 then
					            objRS("Week12VisitWith")= objRS1("Week12VisitWith")
					        Else
					            objRS("Week12VisitWith")= ""
					        End If
					        If Len(objRS1("Week12Labs"))>0 then
					            objRS("Week12Labs")= objRS1("Week12Labs")
					        ELse
					            objRS("Week12Labs")= ""
					        End If
						    If Len(objRS1("Week10"))>0 then
					            objRS("Week10")= objRS1("Week10")
					        Else
					            objRS("Week10")= "1/1/1900"
					        End If
					        If Len(objRS1("Week10VisitWith"))>0 then
					            objRS("Week10VisitWith")= objRS1("Week10VisitWith")
					        Else
					            objRS("Week10VisitWith")= ""
					        End If
					        If Len(objRS1("Week10Labs"))>0 then
					            objRS("Week10Labs")= objRS1("Week10Labs")
					        Else
					            objRS("Week10Labs")= ""
					        End If
						    If Len(objRS1("Week8"))>0 then
					            objRS("Week8")= objRS1("Week8")
					        Else
					            objRS("Week8")= "1/1/1900"
					        End If
					        If Len(objRS1("Week8VisitWith"))>0 then
					            objRS("Week8VisitWith")= objRS1("Week8VisitWith")
					        Else
					            objRS("Week8VisitWith")= ""
					        End If
					        If Len(objRS1("Week8Labs"))>0 then
					            objRS("Week8Labs")= objRS1("Week8Labs")
					        ELse
					            objRS("Week8Labs")= ""
					        End If
						    If Len(objRS1("Week6"))>0 then
					            objRS("Week6")= objRS1("Week6")
					        Else
					            objRS("Week6")= "1/1/1900"
					        End If
					        If Len(objRS1("Week6VisitWith"))>0 then
					            objRS("Week6VisitWith")= objRS1("Week6VisitWith")
					        Else
					            objRS("Week6VisitWith")= ""
					        End If
					        If Len(objRS1("Week6Labs"))>0 then
					            objRS("Week6Labs")= objRS1("Week6Labs")
					        ELse
					            objRS("Week6Labs")= ""
					        End If
						    If Len(objRS1("Week4"))>0 then
					            objRS("Week4")= objRS1("Week4")
					        Else
					            objRS("Week4")= "1/1/1900"
					        End If
					        If Len(objRS1("Week4VisitWith"))>0 then
					            objRS("Week4VisitWith")= objRS1("Week4VisitWith")
					        Else
					            objRS("Week4VisitWith")= ""
					        End If
					        If Len(objRS1("Week4Labs"))>0 then
					            objRS("Week4Labs")= objRS1("Week4Labs")
					        ELse
					            objRS("Week4Labs")= ""
					        End If
						    If Len(objRS1("Week2"))>0 then
					            objRS("Week2")= objRS1("Week2")
					        Else
					            objRS("Week2")= "1/1/1900"
					        End If
					        If Len(objRS1("Week2VisitWith"))>0 then
					            objRS("Week2VisitWith")= objRS1("Week2VisitWith")
					        Else
					            objRS("Week2VisitWith")= ""
					        End If
					        If Len(objRS1("Week2Labs"))>0 then
					            objRS("Week2Labs")= objRS1("Week2Labs")
					        ELse
					            objRS("Week2Labs")= ""
					        End If
						    objRS("Lastname")= objRS1("Lastname")
						    objRS("Firstname")= objRS1("Firstname")
						    If Len(objRS1("InitialDate"))>0 then
					            objRS("InitialDate")= objRS1("InitialDate")
					        Else
					            objRS("InitialDate")= "1/1/1900"
					        End If
					        If Len(objRS1("InsSubmitDate"))>0 then
					            objRS("InsSubmitDate")= objRS1("InsSubmitDate")
					        Else
					            objRS("InsSubmitDate")= "1/1/1900"
					        End If
						    If Len(objRS1("InsApprovedDate"))>0 then
					            objRS("InsApprovedDate")= objRS1("InsApprovedDate")
					        Else
					            objRS("InsApprovedDate")= "1/1/1900"
					        End If
						    If Len(objRS1("TreatmtStatus"))>0 then
						        objRS("TreatmtStatus")= objRS1("TreatmtStatus")
						    Else
						        objRS("TreatmtStatus")= ""
						    End If
						    If Len(objRS1("TreatmtType"))>0 then
						        objRS("TreatmtType")= objRS1("TreatmtType")
						    Else
						        objRS("TreatmtType")= ""
						    End If
						    If Len(objRS1("InsApprovedDate"))>0 then
					            objRS("InsApprovedDate")= objRS1("InsApprovedDate")
					        Else
					            objRS("InsApprovedDate")= "1/1/1900"
					        End If


						    If Len(objRS1("ProviderName"))>0 then
						      objRS("ProviderName")= objRS1("ProviderName")
						    Else
						        objRS("ProviderName")= ""
						    End If
						    If Len(objRS1("RxName"))>0 then
						        objRS("RxName")= objRS1("RxName")
						    Else
						        objRS("RxName")= ""
						    End If
						    If Len(objRS1("ProtocolMed1"))>0 then
						        objRS("ProtocolMed1")= objRS1("ProtocolMed1")
						    Else
						        objRS("ProtocolMed1")= ""
						    End If

						    If Len(objRS1("ProtocolMed2"))>0 then
						        objRS("ProtocolMed2")= objRS1("ProtocolMed2")
						    Else
						        objRS("ProtocolMed2")= ""
						    End If
						    If Len(objRS1("ProtocolMed3"))>0 then
						        objRS("ProtocolMed3")= objRS1("ProtocolMed3")
						    Else
						        objRS("ProtocolMed3")= ""
						    End If
						    If Len(objRS1("ProtocolMed4"))>0 then
						        objRS("ProtocolMed4")= objRS1("ProtocolMed4")
						    Else
						        objRS("ProtocolMed4")= ""
						    End If
						    If Len(objRS1("ProtocolMed5"))>0 then
						        objRS("ProtocolMed5")= objRS1("ProtocolMed5")
						    Else
						        objRS("ProtocolMed5")= ""
						    End If
						    If Len(objRS1("Comments"))>0 then
						        objRS("Comments")= objRS1("Comments")
						    Else

						    End If
						    If Len(objRS1("PtCommunication"))>0 then
						        objRS("PtCommunication")= objRS1("PtCommunication")
						    Else
						        objRS("PtCommunication")= ""
						    End If
					        If Len(NextFor)>0 then
					             objRS("NextFor") = NextFor
					        Else
					            objRS("NextFor") = ""
					        End IF
						    If Len(apptDt)>0 then
						        objRS("apptDt") = CDate(apptDt)
						    Else
						        objRS("apptDt") = "1/1/1900"
						    End If

						    If Len(NextDueDate)>0 then
					            objRS("NextDueDate") = CDate(NextDueDate)
					            If NextDueDate<Date() then
						            If Len(apptDt)>0 then
						            objRS("OverDue") = 0
						            Else
						            objRS("OverDue") = 1
						            End IF
						        Else
						        objRS("OverDue") = 0
						        End If
					        Else
					            objRS("NextDueDate") = "1/1/1900"
					            objRS("OverDue") = -1
					        End If

						objRS.Update

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing
					%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td ><font color="#191995" size=3><b>HCV Pre-Treatment List</b></font></td>
					</tr>

					</table><br>
					<%

						 if Request.QueryString("ORD")="PA" then
						 	objRS.Sort = "Lastname Asc, Firstname Asc"
						 Elseif Request.QueryString("ORD")="SOT" then
						    objRS.Sort = "SOTDate Asc, Lastname Asc, Firstname Asc"
						 Elseif Request.QueryString("ORD")="PROV" then
						    objRS.Sort = "ProviderName Asc, SOTDate Asc, Lastname Asc, Firstname Asc"
						 Else
						    objRS.Sort = "OverDue desc, NextDueDate Asc, SOTDate Asc, InsApprovedDate, InitialDate, Lastname Asc, Firstname Asc"
						 End If

					%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVTreatmtList.asp_ORD=PA><font size="-1">Patient Name</font></a></TD>
						<TD bgcolor="#dbdbdb" align="center"><font size="-1"><b>UHostipal Number</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Referral Date</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Auth. Submitted</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Approved</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVTreatmtList.asp_ORD=SOT><font size="-1">Start of Treatment</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Completed Weeks</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Tx NC</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Type</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVTreatmtList.asp_ORD=PROV><font size="-1">Treating Provider</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Referral/Rx</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Protocol</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/HCVTreatmtList.asp><font size="-1">Next Due Week</font></a></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Next Appoint Scheduled</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Patient Communication</TD>
						<%objRS.MoveFirst
						Do While not objRS.EOF


						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL1 = "Select EmployFName, EmployLName from qNurseEmail Where PatientID =" &objRS("PatientID") &" and Organ ='Liver' and Status<>'Inactive'  order by ReferralDate desc  "
						objRS1.Open strSQL1, oConn,1 , 3

						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						strSQL2 = "Select * from max_adm.HCVTreatmt where PatientID = " &objRS("PatientID") &" order by SOTDate desc "
						objRS2.Open strSQL2, oConn,1 , 3
						%>

						<TR>
						<TD align="center"><a target=report href=<%=Session("max2Url")%>default.aspx?tab=hcv&page=vbs/HCVTreatmt/Plan.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><font size="-2"><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></TD>
						<TD align="center"><font size="-2"><%=objRS("HospitalNum")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If objRS("InitialDate")<>"1/1/1900" then response.write objRS("InitialDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If objRS("InsSubmitDate")<>"1/1/1900" then response.write objRS("InsSubmitDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If objRS("InsApprovedDate")<>"1/1/1900" then response.write objRS("InsApprovedDate")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If objRS("SOTDate")<>"1/1/1900" then response.write objRS("SOTDate") %> &nbsp; </TD>
						<TD align="center"><font size="-2"><%If objRS2("SVRDate")<>"1/1/1900" then response.write "SVR 24 weeks" Else If Len(objRS2("SVR12Date"))>0 then response.write "SVR 12 weeks" Else If Len(objRS2("EOTDate"))>0 then response.write "EOT" Else If Len(objRS2("Week48"))>0 then response.write "Week 48" else if Len(objRS2("Week36"))>0 then response.write "Week 36" else if Len(objRS2("Week32"))>0 then response.write "Week 32" else if Len(objRS2("Week28"))>0 then response.write "Week 28" else if Len(objRS2("Week24"))>0 then response.write "Week 24" else if Len(objRS2("Week20"))>0 then response.write "Week 20" else if Len(objRS2("Week18"))>0 then response.write "Week 18" else if Len(objRS2("Week16"))>0 then response.write "Week 16" else if Len(objRS2("Week12"))>0 then response.write "Week 12" else if Len(objRS2("Week10"))>0 then response.write "Week 10" else if Len(objRS2("Week8"))>0 then response.write "Week 8" else if Len(objRS2("Week6"))>0 then response.write "Week 6" else if Len(objRS2("Week4"))>0 then response.write "Week 4" else if Len(objRS2("Week2"))>0 then response.write "Week 2" %> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtStatus")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%if not objRS1.EOF then response.write Left(objRS1("EmployFName"),1)&Left(objRS1("EmployLName"),1)%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("TreatmtType")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("ProviderName")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("RxName")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("ProtocolMed1")&" "&objRS("ProtocolMed2")&" "&objRS("ProtocolMed3")&" "&objRS("ProtocolMed4")&" "&objRS("ProtocolMed5")%> &nbsp; </TD>
						<TD align="center"><font size="-2" <%if objRS("apptDt")<>"1/1/1900" then response.write "color = green" else if objRS("NextDueDate")<Date() then response.write "color = red" %>><i><%If objRS("NextDueDate")<>"1/1/1900" then response.write  objRS("NextDueDate")&" "&objRS("NextFor")%> &nbsp; </TD>
						<TD align="center"><font size="-2" color="green"><%if objRS("apptDt")<>"1/1/1900" then response.write objRS("apptDt")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("Comments")%> &nbsp; </TD>
						<TD align="center"><font size="-2"><%=objRS("PtCommunication")%> &nbsp; </TD>
						</TR>
							<%
							objRS2.Close
					       Set objRS2 = Nothing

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

