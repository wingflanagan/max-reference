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
					Dim strSQL2
					Dim objRS3
					Dim objCmd3
					Dim objCmd2
					Dim thisOrgan
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim objRS5
					Dim patno
					Dim note
					Dim myMail
					Dim myMail2
					Dim ProviderSection
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim objCmd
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
					dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
							dim npi5
							npi5 = 0
					Dim missingNPI
					missingNPI=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adCmdText = 1


	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  TxID, LiverType, KidneyType, IntestineType, PancreasType  from Transplants where TxID=" &Request.QueryString("Tx")&" ", Oconn, 1, 3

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
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					
		

					Set objCmd1 = Server.CreateObject("ADODB.command")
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


			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TxAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("TxAuthenticatedDate"))>0 then
					strSQL = strSQL & ", TxReAuthent = 1 "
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
					
					
			'Add patient to EBV Monitoring list if EBVIgG is negative in ID screen
			                    If 	objRS("EBVIgG")="Negative" then 
                    		   
		                            'Check if this labsDate is already added in IDReviewEBVProtocol table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select * from IDReviewEBVProtocol where TxID = '"&CStr(Request.QueryString("Tx"))&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into IDReviewEBVProtocol (PatientID, TxID,  Organ, TxDate,Week2DueDate,Week4DueDate,Week6DueDate,Week8DueDate,Week10DueDate,Month3DueDate,Month4DueDate,Month5DueDate,Month6DueDate,Month9DueDate,Month12DueDate "
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(Request.QueryString("Tx"))&"', 'Liver', '" &CStr(objRS("TxDate"))&"', '" & objRS("TxDate")+14& "','" &DateAdd("d",28,objRS("TxDate"))&"','" &DateAdd("d",42,objRS("TxDate"))&"','" &DateAdd("d",56,objRS("TxDate"))&"','" &DateAdd("d",70,objRS("TxDate"))&"','" &DateAdd("m",3,objRS("TxDate"))&"','" &DateAdd("m",4,objRS("TxDate"))&"','" &DateAdd("m",5,objRS("TxDate"))&"','" &DateAdd("m",6,objRS("TxDate"))&"','" &DateAdd("m",9,objRS("TxDate"))&"','" &DateAdd("m",12,objRS("TxDate"))&"' "
                               
                                    strInsert = strInsert & ", Done"
                                    strValues = strValues &", '0' "
                    				
                    		        
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                     End If
                                    objRS2.Close
			                        Set objRS2 = Nothing

		                    End If		
			'if Donor CMVAb positive/Recipient CMVAb negative and liver tx then add patient to CMV Preemptive therapy
		
		     If objRS("LCMV")="POS" then 
		     
		                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Select   CMVAb, PatientID from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3
                       if not objRS2.EOF then
                       
                        If objRS2("CMVAb")="Negative" then
                            strSQL = "UPDATE PatientDemographic SET PreemtiveWeekCMV=1 Where (PatientID =" & Request.QueryString("ID")&") "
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
                        End If
                        
                        End If
						objRS2.Close
					    Set objRS2 = Nothing		
					
				End If	
					
			'Add patient to HBIG list 
			                    If 	objRS("LHBcAbV")="POS" then 
                    		   
		                            'Check if this labsDate is already added in LTFUHBV table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select* from LTFUHBV where LabsDueDate = '"&CStr(objRS("TxDate")+90)&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into LTFUHBV (PatientID, LabsDueDate,HBIGDiscontinued"
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" &CStr(objRS("TxDate")+90)&"','1' "
                               
                                    strInsert = strInsert & ", Removed"
                                    strValues = strValues &", '0' "
                    				
                    		        
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                     End If
                                    objRS2.Close
			                        Set objRS2 = Nothing

		                    End If
                    			
		                    If 	objRS("HBsAg")="Positive" then 
                    		
		                            'Check if this labsDate is already added in LTFUHBV table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select* from LTFUHBV where LabsDueDate = '"&CStr(objRS("TxDate")+30)&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		         
		                             'Insert next due labs record
                                    strInsert = "Insert into LTFUHBV (PatientID, LabsDueDate,HBIGDiscontinued"
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" &CStr(objRS("TxDate")+30)&"','0' "
                               
                                    strInsert = strInsert & ", Removed"
                                    strValues = strValues &", '0' "
                    				
                    		        
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                    End If
                                    objRS2.Close
			                        Set objRS2 = Nothing
                    		
		                    End If	
		                    
		         'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							If objRS1.EOF then
								ProviderSection="None"
							Else
								ProviderSection=""
								Do While Not objRS1.EOF

								ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								objRS1.MoveNext
								Loop


							End IF
                            
                            If objRS("LHCVNAT")="POS" then
                                myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a liver transplant on "&objRS("TxDate")&" from a Hepatitis C NAT POS Donor "&_
							    vbCrlf&vbCrlf&"Notify their referring physicians:"&_
							    vbCrlf&vbCrlf&ProviderSection
    							
							    myMail.To=Session("user_id")&"@u.washington.edu; renukab@medicine.washington.edu; sthager2@u.washington.edu; nenright@u.washington.edu"
							    
							    myMail.Send
                            
                            Else
                           
							    myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a liver transplant on "&objRS("TxDate")&_
							    vbCrlf&"Notify their referring physicians:"&_
							    vbCrlf&ProviderSection
    							
							    myMail.To=Session("user_id")&"@u.washington.edu"
							    myMail.Send
							
							End If

							
							set myMail=nothing     
							
							
				'Separate Email for HCV NAT POS Donor only 	
				
				 If objRS("LHCVNAT")="POS" then		
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant from HCV NAT POS Donor"
							myMail.From=Session("user_id")&"@u.washington.edu"
							

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

						                            
                                myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a liver transplant on "&objRS("TxDate")&" from a Hepatitis C NAT POS Donor. "
						   							
							    myMail.To=Session("user_id")&"@u.washington.edu; renukab@medicine.washington.edu; sthager2@u.washington.edu; nenright@u.washington.edu"
							    
							    myMail.Send
                                                       							
							set myMail=nothing     	
                End If
			
				objRS.requery

			'Create the Mindscape note

				patno = "U" & Replace(objRS("HospitalNum"),"-","")
				
				note = "<html>"
				
				If objRS("TxReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")
				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Date of Service/Initial Cut Time: "
				if Len(objRS("CutDate"))>0 then
				note = note &objRS("CutDate")
				else
				note = note &objRS("TxDate")
				End If
				note = note &" "&objRS("CutTime")
				note = note &"<br>Date of Transplant/1st Anastomosis: "&objRS("LStartAnastomDateTime")
				note = note &"<br>Location: University of Washington Medical Center"
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><br><b>OPERATIVE REPORT</b><br>"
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
				note = note &"<br><br>WITH THE FOLLOWING RISK FACTORS:"
				If objRS("Hosp90DaysPrior")="Yes"  Then note = note & "This patient was hospitalized in the last 90 days prior to transplantation. "
									If objRS("Transferred")="Yes"  Then note = note & "The patient was transferred from another hospital for this transplant. "
										If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1-2" or objRS("Encephalopathy")="3-4" Then note = note &"Encephalopathy. "
										If objRS("Creatinine")="Yes"  Then note = note &"Creatinine => 2.0 mg/dl. "
										If objRS("UncontrolVB")="Yes"  Then note = note &"Uncontrollable Variceal Bleeding. "
										If objRS("MarkMusWasting")="Yes"  Then note = note &"Marked muscle wasting."
										If objRS("Ascites")="Yes" or objRS("Ascites")="Light"  Then note = note &"Ascites. "
										If objRS("Obesity")="Yes"  Then note = note &"Obesity. "
										If objRS("Ventilator")="Yes"  Then note = note &"On Ventilator,"
										If objRS("TumorFound")="Yes"  Then note = note &"Incidental Tumor found at time of Tx. "
										If objRS("PrevAbdSurg")="Yes"  Then note = note &"Previous Upper Abdominal Surgery. "
										If objRS("BactPeritonitis")="Yes"  Then note = note &"Spontaneous Bacterial Peritonitis. "
										If objRS("Inotropes")="Yes"  Then note = note &"Inotropes for Blood Pressure Support. "
										If objRS("Prothrombin")="Yes"  Then note = note &"Prothrombin Time => 25 seconds. "
										If objRS("Dialysis")="Yes"  Then note = note &"Dialysis. "
										If objRS("PrevNonFunct")="Yes"  Then note = note &" Previous Primary Non-function post-tx. "
										If objRS("PortalVein")="Yes"  Then note = note &"Portal Vein Thrombosis. "
										If objRS("TIPSS")="Yes"  Then note = note &"TIPSS. "
				note = note &"<br>"
				note = note &"<br><b>PROCEDURES</b> "
				note = note &"<br>"&objRS("LiverType")&" liver transplant."

				if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
						note = note &"<br>"&objRS("BacktableProc1")
						If Len(objRS("BacktableProc2"))>0 then
							note = note &"<br>"&objRS("BacktableProc2")
						End If
				End If

				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
                                   	objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc2Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc2Description")
								
								
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc3Description")
								
								
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")

									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc4Description")
								
								
								If Len(objRS5("Other"))>0 Then note = note &"<br>"&objRS5("Other")
								if len(objRS5("ProcOtherDescription"))>0 then note = note &"<br>Procedure details: "&objRS5("ProcOtherDescription")
								

							End If
							objRS5.Close
							Set objRS5 = Nothing
				note = note &"<br>"
				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&", "
				If objRS("AttendingPresent") Then note = note & " I was present for the entire procedure."
				If objRS("AttendingPresent")=False Then note = note & " I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("Scrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("Scrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("Scrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If
				note = note &"<br>"
				note = note &"<br><b>ANESTHESIA</b><br>"
				note = note &objRS("Anesthesia")&" "& objRS("OtherAnesthesia")&","
				If objRS("CentralLines")="Yes" Then
					note = note &" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")
				End If
				note = note &"<br><br><b>DONOR INFORMATION</b>"
				note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("LCheck1")&" and "&objRS("LCheck2")&"."
				If objRS4("LiverType")="Orthotopic Living Partial" then 
				note = note &"<br>UNOS Donor ID# is "&objRS("LLivingUNOSID")&". "
				
				Else
				note = note &"<br>UNOS Donor ID# is "&objRS("LCadaverUNOSID")&". "
				If objRS("BrainDeath") Then note = note & " Brain Death."
				If objRS("Asystole") Then note = note & " DCD."
				If objRS("ExpandedDonor") Then note = note & "Expanded Donor."
				End If
				If objRS("LHighRiskDonorViral")="Yes" then note = note & " PHS increased risk donor: Yes."
				If objRS("LHighRiskDonorViral")="No" then note = note & " PHS increased risk donor: No."
				note = note &"<br>A liver biopsy "
				If objRS("LiverBiopsied")="Yes" Then
							note = note &"was"
				Else
					note = note &"was not"
				End If
				note = note &" performed"
				If objRS("LiverBiopsied")="Yes" Then
						note = note &"<br>The results were as follows: Fat content "&objRS("Fat")&"%"
						If objRS("Fibrosis")="Yes" Then note = note &", Fibrosis present"
						If objRS("Lymphocyte")="Yes" Then note = note &", Lymphocytic infiltrate"
				End If
				note = note &"<br>"
				note = note &"<br><b>ORGAN DONOR RISK FACTORS</b>"
				note = note &"<br>Organ donor risk factors were discussed with the patient prior to transplant."
				note = note &"<br>"
				note = note &"<br><b>PRESERVATION INFORMATION</b>"
				note = note &"<br>Organ Transplanted: Liver"
				        if len(objRS("LDCDWarmIschemiaTime"))>0 then note = note &"<br>DCD Warm ischemia time: "&objRS("LDCDWarmIschemiaTime")&"min"
						note = note &"<br>Cold ischemia time: "&objRS("LTotalColdIschemia")
						note = note &"<br>Warm ischemia time: "&objRS("LWarmIschemiaTime")&"min"
						note = note &"<br>Anastomotic time: "&objRS("LAnastomoticTime")&"min"
						note = note &"<br>Total ischemia time: "&objRS("LTotalIschemiaTime")
						note = note &"<br>Preservation solution: "&objRS("LPreservSolution")&" "& objRS("LOtherSolution")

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
				If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
				note = note &"<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>"
				If objRS("BacktableNormalFindings")="Yes" Then note = note & "<br>Normal findings for donor organ/s."
				If objRS("BacktableNormalFindings")="No" Then note = note & "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."
				If objRS("BacktableReconstVessel")="No" Then note = note & "<br>No reconstruction of donor vessels required."
				If objRS("BacktableReconstVessel")="Yes" Then note = note & "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
                End If
				strSQL2 = "Select * from VesselStorage Where  (UsedByTxID =" & Request.Form("txtTxID")&") "
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open strSQL2, Oconn, 1, 3

				If not objRS2.EOF then
					note = note &"<br><br><b>DONOR VESSEL USED</b>"

				Do While not objRS2.EOF
					note = note &"<br>On "&objRS2("UsedDate")&", "&objRS2("Vessel")&" "&objRS2("OtherVessel")&" from UNOS Donor ID# "&objRS2("UNOSID")&" was used during the transplant procedure."
                    note = note &"<br />I have verified that the vessels being used for this transplant recipient are from Donor ID "&objRS2("UNOSID")&"." 
					note = note &"<br />The donor's blood type and the recipient's blood type are blood type compatible."
					note = note &"<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate."
					note = note &"<br />Vessel recovery date was "&objRS2("StorageDate")&". Vessels used in this procedure are within 14 days of recovery." 
				objRS2.MoveNext
						Loop
				End If
				objRS2.Close
				Set objRS2 = Nothing

				
				note = note &"<br>"
				note = note &"<br><b>SURGICAL INFORMATION</b>"
				note = note &"<br>Surgical incision: "&objRS("LIncision")&" "& objRS("LOtherIncision")
						if len(objRS("LVeinManagt"))>0 then note = note &"<br>Hepatic vein management: "&objRS("LVeinManagt")
						if len(objRS("LArterialManagt"))>0 then note = note &"<br>Arterial management: "&objRS("LArterialManagt")
						If objRS("LArterialExtensionGraft")="Yes" Then note = note &" with extension graft " else If objRS("LArterialExtensionGraft")="No" Then note = note &" without extension graft "
						if len(objRS("LVenousManagt"))>0 then note = note &"<br>Portal vein management: "&objRS("LVenousManagt")
						If objRS("LVenousExtensionGraft")="Yes" Then note = note &" with extension graft " else If objRS("LVenousExtensionGraft")="No" Then note = note &" without extension graft "
						if len(objRS("BileManagt"))>0 then note = note &"<br>Bile Duct: "&objRS("BileManagt")
						If objRS("StentBileManagt")<>"None" Then note = note &" with "&objRS("StentBileManagt")
						If len(objRS("IOpDialysis"))>0  then note = note &"<br>Intra-operative dialysis: "&objRS("IOpDialysis")&" "& objRS("IOpDialysisDetail")
							
						note = note &"<br>Graft reperfusion: "&objRS("LSpeedReperfusion")&" "& objRS("LLocationReperfusion")
						note = note &"<br>Liver function at closing:"
						if objRS("MakingBile")="Yes" Then note = note &"making bile" else if objRS("MakingBile")="No" then note = note &"Not making bile "

						note = note &"<br>Findings: "
						if len(objRS("ArteryFlow"))>0 then note = note &"Hepatic artery flow: "&objRS("ArteryFlow")&"ml/min, "
						if Len(objRS("VeinFlow"))>0 then note = note &"Portal vein flow: "&objRS("VeinFlow")&"l/min"
						note = note &"<br>Abdominal: "
						if Len(objRS("AscitesFinding"))>0 then note = note &objRS("AscitesFinding")&" liter(s) of ascites"

				note = note &"<br>Other findings: "
				If objRS("NormalFindings")="Yes" Then
							note = note &"Normal"
				else
						note = note &objRS("Findings")
				end If
				note = note &"<br>Complications: "
				If objRS("YesComplications")="No" Then
						note = note &"None"
				else
						note = note &objRS("Complications")
				end If
				note = note &"<br>Fluids Given: Crystalloid "&objRS("Crystalloid")&"ccs, Colloid "&objRS("Colloid")&"ccs, Mannitol "&objRS("Mannitol")&"g"
				if Len(objRS("EBL"))>0 then note = note & "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"

				note = note &"<br>Blood Products Given: PRBC "&objRS("PRBC")&"ccs, Whole Blood "&objRS("WholeBlood")&"ccs, FFP "&objRS("FFP")&"ccs, Plts "&objRS("Plts")&"ccs, Cell-Saver Blood "&objRS("CellSaver")&"ccs, Cryoprecipitate "&objRS("Cryoprecipit")&"ccs"


				If objRS("Drains")="Yes" Then
						note = note &"<br>Number of drains: "&objRS("NumberDrains")&" drain(s), type: "&objRS("TypeDrains")
				end If
				If Len(objRS("Abdomen"))>0 Then
					note = note &"<br>The abdomen was "&objRS("Abdomen")&". "
				End If
				If objRS("PacksInAbd")="Yes" Then
						note = note &objRS("NumberPacks")&" pack(s) left in abdomen."
				end If
				If objRS("SpongeNeedleCount")="Yes" Then note = note & "<br>The sponge and needle count was correct."
				If objRS("SpongeNeedleCount")="No" Then note = note & "<br>The sponge and needle count was not correct."
				If Len(objRS("Specimen"))>0 Then note = note & "<br>The following specimens were collected: "&objRS("Specimen")&"."
				note = note &"<br>Condition Leaving OR: "&objRS("ConditionOR")&", Disposition: "&objRS("Disposition")
				note = note &"<br>"
				note = note &"<br><b>PROTOCOLS</b>"
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3
				If objRS2.EOF then note = note &"<br>None"
				Do While Not objRS2.EOF
						note = note &"<br>start on "&objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")

				objRS2.MoveNext
				Loop

				'Close and dereference database objects
				objRS2.Close
				Set objRS2 = Nothing
				note = note &"<br>"
				note = note &"<br><b>DONOR AND RECIPIENT DATA</b>"
				note = note &"<br>Liver Donor: "
				note = note &"<br>Blood type: "&objRS("LABO")&" "&objRS("LRh")
				note = note &"<br>CMV Status: "&objRS("LCMV")
				note = note &"<br>Height: "&objRS("LHeight")&"cm and Weight: "&objRS("LWeight")&"kg"
				note = note &"<br><br>Recipient:"
				note = note &"<br>Blood type: "&objRS("ABO")&" "&objRS("Rh")
				note = note &"<br>CMV Status: "
				If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then
														note = note &"POSITIVE"
				ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then
														note = note &"NEGATIVE"
							End If
				note = note &"<br>Height: "&objRS("TxHeight")&"cm and Weight: "&objRS("TxWeight")&"kg"

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then
					note = note &"<br><b>PLAN OF CARE</b>"
					End IF

					Do While not objRS2.EOF

					If objRS2("RequestType")="Consultation" Then note = note & "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Transfer of Care" Then note = note & "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then note = note & "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")
						If Len(objRS2("Concern2"))>0 then note = note & ", "&objRS2("Concern2")
						If Len(objRS2("Concern3"))>0 then note = note & ", "&objRS2("Concern3")
						If Len(objRS2("Concern4"))>0 then note = note & ", "&objRS2("Concern4")
						If Len(objRS2("Concern5"))>0 then note = note & ", "&objRS2("Concern5")
						If Len(objRS2("Concern6"))>0 then note = note & ", "&objRS2("Concern6")
						If Len(objRS2("ConcernOther"))>0 then note = note & ", "&objRS2("ConcernOther")

							objRS2.MoveNext
							Loop

						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
				If Len(objRS("SurgeonNote"))>0 Then
					note = note &"<br><br><b>SURGEON NOTE</b>"
					note = note &"<br>"&objRS("SurgeonNote")
				End If

				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS1.Requery
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")


							objRS1.MoveNext
							Loop

				note = note & "</html>"

				objRS1.Requery


							if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If

				
				if Len(objRS("CutDate"))>0 then
                saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),npi1,npi2,npi3,npi4,"",""
                Else
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),npi1,npi2,npi3,npi4,"",""
                End If
				'Response.Write note

			Else%>
			<form target="report" action="../reports/OpNoteMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
					<%If objRS("TxReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>
					<br>
					<%end If%>
					<br>
						<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")%>
						<br>Operative Report Authenticated
						<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
						<br>Date of Transplant/1st Anastomosis: <%=objRS("LStartAnastomDateTime")%>
						<br >Location: University of Washington Medical Center
						<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
						<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>
						<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>
						<br><%if Len(objRS("PostBillingDx"))>0 then response.Write objRS("PostBillingDx")&"<br>"%>
						<%If Len(objRS("PrimDx"))>0 then response.Write Mid(objRS("PrimDx"),7, Len(objRS("PrimDx")))%>
						<%If Len(objRS("OtherDx"))>0  Then%>
							<br><%=objRS("OtherDx")%>
						<%End If%>
						<%If Len(objRS("SecDx"))>0  Then%>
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

							<br><br>WITH THE FOLLOWING RISK FACTORS:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
										<%If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1-2" or objRS("Encephalopathy")="3-4" Then response.write"Encephalopathy. "%>
										<%If objRS("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl. "%>
										<%If objRS("UncontrolVB")="Yes"  Then response.write"Uncontrollable Variceal Bleeding. "%>
										<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting."%>
										<%If objRS("Ascites")="Yes" or objRS("Ascites")="Light" Then response.write"Ascites. "%>
										<%If objRS("Obesity")="Yes"  Then response.write"Obesity. "%>
										<%If objRS("Ventilator")="Yes"  Then response.write"On Ventilator,"%>
										<%If objRS("TumorFound")="Yes"  Then response.write"Incidental Tumor found at time of Tx. "%>
										<%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery. "%>
										<%If objRS("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis. "%>
										<%If objRS("Inotropes")="Yes"  Then response.write"Inotropes for Blood Pressure Support. "%>
										<%If objRS("Prothrombin")="Yes"  Then response.write"Prothrombin Time => 25 seconds. "%>
										<%If objRS("Dialysis")="Yes"  Then response.write"Dialysis. "%>
										<%If objRS("PrevNonFunct")="Yes"  Then response.write" Previous Primary Non-function post-tx. "%>
										<%If objRS("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis. "%>
										<%If objRS("TIPSS")="Yes"  Then response.write"TIPSS. "%>
							<br>
							<br><b>PROCEDURES</b>
							<br><%=objRS("LiverType")&" liver transplant."%>

							<%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
							<%End If%>
							<%Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
							    if len(objRS5("Proc2Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc2Description")
								
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc3Description")
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc4Description")
								
								If Len(objRS5("Other"))>0 Then response.Write "<br>"&objRS5("Other")
								if len(objRS5("ProcOtherDescription"))>0 then response.write "<br>Procedure details: "&objRS5("ProcOtherDescription")
								

							End If
							objRS5.Close
							Set objRS5 = Nothing%>
							<br>
							<br><b>SURGICAL TEAM </b>
							<br><%="Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																				<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<br><b>ANESTHESIA</b>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>

						<br>
						<br><b>DONOR INFORMATION</b>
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
						<br>
						<br><b>ORGAN DONOR RISK FACTORS</b>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<br>
						<br><b>PRESERVATION INFORMATION</b>
							<br>Organ Transplanted: Liver
							<%if len(objRS("LDCDWarmIschemiaTime"))>0 then %>
							<br>DCD Warm ischemia time: <%=objRS("LDCDWarmIschemiaTime")%>min.
							<%end if %>
							<br>Cold ischemia time: <%=objRS("LTotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("LWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("LAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("LTotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("LPreservSolution")&" "& objRS("LOtherSolution")%>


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

							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
						<%End If%>
						
						<%strSQL2 = "Select * from VesselStorage Where  (UsedByTxID =" & Request.Form("txtTxID")&") "
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open strSQL2, Oconn, 1, 3

						If not objRS2.EOF then%>
					<br><br><b>DONOR VESSEL USED</b>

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
						
						<br>
						<br><b>SURGICAL INFORMATION</b>
							<br>Surgical incision: <%=objRS("LIncision")&" "& objRS("LOtherIncision")%>

							<%if len(objRS("LVeinManagt"))>0 then response.Write "<br>Hepatic vein management: "&objRS("LVeinManagt")%>
							<%if len(objRS("LArterialManagt"))>0 then response.Write "<br>Arterial management: "&objRS("LArterialManagt")%> <%If objRS("LArterialExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("LArterialExtensionGraft")="No" Then response.write" without extension graft "%>
							<%if len(objRS("LVenousManagt"))>0 then response.Write "<br>Portal vein management: "&objRS("LVenousManagt")%> <%If objRS("LVenousExtensionGraft")="Yes" Then response.write" with extension graft " else If objRS("LVenousExtensionGraft")="No" Then response.write" without extension graft "%>
							<%if len(objRS("BileManagt"))>0 then response.Write "<br>Bile Duct: "&objRS("BileManagt")%> <%If objRS("StentBileManagt")="Yes" Then response.write" with stent " else If objRS("StentBileManagt")="No" Then  response.write" without stent"%>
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


						<br>
						<br><b>PROTOCOLS</b>
							<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS2.EOF then response.write"<br>None"%>
						<%Do While Not objRS2.EOF%>
						<br>start on <%=objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")%>

						<%objRS2.MoveNext

						Loop

						'Close and dereference database objects
						objRS2.Close
						Set objRS2 = Nothing%>
						<br>
						<br><b>DONOR AND RECIPIENT DATA</b>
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
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><b>PLAN OF CARE</b>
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
						<br><br><b>SURGEON NOTE</b>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br>Attending Surgeon
						<br>Box 356174
						<br>Seattle, WA

						<br>
						<br><br>CC:

						<%
							objRS1.Requery
							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<br><br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
							<%if len(objRS1("Address1"))>0 then response.write"<br>"&objRS1("Address1")%>
							<%if len(objRS1("Address2"))>0 then response.write"<br>"&objRS1("Address2")%>
							<br><%=objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")%>


							<%objRS1.MoveNext


							Loop


							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing


					'Close and dereference database objects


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
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set objCmd1 = Server.CreateObject("ADODB.command")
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


			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TxAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("TxAuthenticatedDate"))>0 then
					strSQL = strSQL & ", TxReAuthent = 1 "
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
					
					
					'Add patient to EBV Monitoring list if EBVIgG is negative in ID screen
			                    If 	objRS("EBVIgG")="Negative" then 
                    		   
		                            'Check if this labsDate is already added in IDReviewEBVProtocol table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select * from IDReviewEBVProtocol where TxID = '"&CStr(Request.QueryString("Tx"))&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into IDReviewEBVProtocol (PatientID, TxID,  Organ, TxDate,Week2DueDate,Week4DueDate,Week6DueDate,Week8DueDate,Week10DueDate,Month3DueDate,Month4DueDate,Month5DueDate,Month6DueDate,Month9DueDate,Month12DueDate "
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(Request.QueryString("Tx"))&"', 'Intestine', '" &CStr(objRS("TxDate"))&"', '" & objRS("TxDate")+14& "','" &DateAdd("d",28,objRS("TxDate"))&"','" &DateAdd("d",42,objRS("TxDate"))&"','" &DateAdd("d",56,objRS("TxDate"))&"','" &DateAdd("d",70,objRS("TxDate"))&"','" &DateAdd("m",3,objRS("TxDate"))&"','" &DateAdd("m",4,objRS("TxDate"))&"','" &DateAdd("m",5,objRS("TxDate"))&"','" &DateAdd("m",6,objRS("TxDate"))&"','" &DateAdd("m",9,objRS("TxDate"))&"','" &DateAdd("m",12,objRS("TxDate"))&"' "
                               
                                    strInsert = strInsert & ", Done"
                                    strValues = strValues &", '0' "
                    				
                    		        
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                     End If
                                    objRS2.Close
			                        Set objRS2 = Nothing

		                    End If	
        
        'Sent notification email

						Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant"
							myMail.From=Session("user_id")&"@u.washington.edu"
						

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							If objRS1.EOF then
								ProviderSection="None"
							Else
								ProviderSection=""
								Do While Not objRS1.EOF

								ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								objRS1.MoveNext
								Loop


							End IF


							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received an intestine transplant on "&objRS("TxDate")&_
							vbCrlf&"Notify their referring physicians:"&_
							vbCrlf&ProviderSection

							
                            myMail.To=Session("user_id")&"@u.washington.edu"
							myMail.Send

						

							
							set myMail=nothing


				objRS.requery

			'Create the Mindscape note

				patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"
				
				If objRS("TxReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")
				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Date of Service/Initial Cut Time: "
				if Len(objRS("CutDate"))>0 then
				note = note &objRS("CutDate")
				else
				note = note &objRS("TxDate")
				End If
				note = note &" "&objRS("CutTime")
				note = note &"<br>Date of Transplant/1st Anastomosis: "&objRS("IStartAnastomDateTime")
				note = note &"<br>Location: University of Washington Medical Center"
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><br><b>OPERATIVE REPORT</b><br>"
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
				note = note &"<br><br>WITH THE FOLLOWING RISK FACTORS:"
				If objRS("Hosp90DaysPrior")="Yes"  Then note = note & "This patient was hospitalized in the last 90 days prior to transplantation. "
									If objRS("Transferred")="Yes"  Then note = note & "The patient was transferred from another hospital for this transplant. "
										If objRS("Septicemia")="Yes"  Then note = note &"Septicemia, "
										If objRS("ExhaustedVA")="Yes"  Then note = note &"Exhausted Vascular Access, "
										If objRS("NoFunctBowelSeg")="Yes"  Then note = note &"Dilated/Non-functional Bowel Segments,"
										If objRS("MarkMusWasting")="Yes"  Then note = note &"Marked muscle wasting,"
										If objRS("Ascites")="Yes" or objRS("Ascites")="Light" Then note = note &"Ascites. "
										
										If objRS("PrevAbdSurg")="Yes"  Then note = note &"Previous Upper Abdominal Surgery. "
										
				note = note &"<br>"
				note = note &"<br><b>PROCEDURES</b> "
				note = note &"<br>"&objRS("IntestineType")&" intestine transplant."

				if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
						note = note &"<br>"&objRS("BacktableProc1")
						If Len(objRS("BacktableProc2"))>0 then
							note = note &"<br>"&objRS("BacktableProc2")
						End If
				End If

				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")

									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc2Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc2Description")
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc3Description")
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")

									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc4Description")
								If Len(objRS5("Other"))>0 Then note = note &"<br>"&objRS5("Other")
                                if len(objRS5("ProcOtherDescription"))>0 then note = note &"<br>Procedure details: "&objRS5("ProcOtherDescription")
								
							End If
							objRS5.Close
							Set objRS5 = Nothing
				note = note &"<br>"
				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&", "
				If objRS("AttendingPresent") Then note = note & " I was present for the entire procedure."
				If objRS("AttendingPresent")=False Then note = note & " I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("Scrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("Scrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("Scrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If
				note = note &"<br>"
				note = note &"<br><b>ANESTHESIA</b><br>"
				note = note &objRS("Anesthesia")&" "& objRS("OtherAnesthesia")&","
				If objRS("CentralLines")="Yes" Then
					note = note &" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")
				End If
				note = note &"<br><br><b>DONOR INFORMATION</b>"
				note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("ICheck1")&" and "&objRS("ICheck2")&"."
				note = note &"<br>UNOS Donor ID# is "&objRS("ICadaverUNOSID")&"." 
				If objRS("BrainDeath") Then note = note & " Brain Death."
				If objRS("Asystole") Then note = note & " DCD."
				If objRS("ExpandedDonor") Then note = note & "Expanded Donor."
				If objRS("IHighRiskDonorViral")="Yes" then note = note & " PHS increased risk donor: Yes."
				If objRS("IHighRiskDonorViral")="No" then note = note & " PHS increased risk donor: No."
				note = note &"<br>A liver biopsy "
				If objRS("IntestineBiopsied")="Yes" Then
							note = note &"was"
				Else
					note = note &"was not"
				End If
				note = note &" performed"
				If objRS("IntestineBiopsied")="Yes" Then
						note = note &"<br>The results were as follows: Fat content "&objRS("Fat")&"%"
						If objRS("Fibrosis")="Yes" Then note = note &", Fibrosis present"
						If objRS("Lymphocyte")="Yes" Then note = note &", Lymphocytic infiltrate"
				End If
				note = note &"<br>"
				note = note &"<br><b>ORGAN DONOR RISK FACTORS</b>"
				note = note &"<br>Organ donor risk factors were discussed with the patient prior to transplant."
				note = note &"<br>"
				note = note &"<br><b>PRESERVATION INFORMATION</b>"
				note = note &"<br>Organ Transplanted: Intestine"
						note = note &"<br>Cold ischemia time: "&objRS("ITotalColdIschemia")
						note = note &"<br>Warm ischemia time: "&objRS("IWarmIschemiaTime")&"min"
						note = note &"<br>Anastomotic time: "&objRS("IAnastomoticTime")&"min"
						note = note &"<br>Total ischemia time: "&objRS("ITotalIschemiaTime")
						note = note &"<br>Preservation solution: "&objRS("IPreservSolution")&" "& objRS("IOtherSolution")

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
							
				If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
				note = note &"<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>"
				If objRS("BacktableNormalFindings")="Yes" Then note = note & "<br>Normal findings for donor organ/s."
				If objRS("BacktableNormalFindings")="No" Then note = note & "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."
				If objRS("BacktableReconstVessel")="No" Then note = note & "<br>No reconstruction of donor vessels required."
				If objRS("BacktableReconstVessel")="Yes" Then note = note & "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
                	End If
                	
				strSQL2 = "Select * from VesselStorage Where  (UsedByTxID =" & Request.Form("txtTxID")&") "
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open strSQL2, Oconn, 1, 3

				If not objRS2.EOF then
					note = note &"<br><br><b>DONOR VESSEL USED</b>"

				Do While not objRS2.EOF
					note = note &"<br>On "&objRS2("UsedDate")&", "&objRS2("Vessel")&" "&objRS2("OtherVessel")&" from UNOS Donor ID# "&objRS2("UNOSID")&" was used during the transplant procedure."
                    note = note &"<br />I have verified that the vessels being used for this transplant recipient are from Donor ID "&objRS2("UNOSID")&"." 
					note = note &"<br />The donor's blood type and the recipient's blood type are blood type compatible."
					note = note &"<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate."
					note = note &"<br />Vessel recovery date was "&objRS2("StorageDate")&". Vessels used in this procedure are within 14 days of recovery." 
				objRS2.MoveNext
						Loop
				End If
				objRS2.Close
				Set objRS2 = Nothing

			
				note = note &"<br>"
				note = note &"<br><b>SURGICAL INFORMATION</b>"
				note = note &"<br>Surgical incision: "&objRS("IIncision")&" "& objRS("IOtherIncision")
						
						note = note &"<br>Intestine Venous Drainage: "&objRS("IVenousDrainage")
						note = note &"<br>Native Viscera Venous Drainage: "&objRS("VisceraVenousDrainage")
						note = note &"<br>Graft reperfusion: "&objRS("ISpeedReperfusion")&" "& objRS("ILocationReperfusion")
						
					    if Len(objRS("AscitesFinding"))>0 then note = note &"<br>"&objRS("AscitesFinding")&" liter(s) of ascites"

				note = note &"<br>Other findings: "
				If objRS("NormalFindings")="Yes" Then
							note = note &"Normal"
				else
						note = note &objRS("Findings")
				end If
				note = note &"<br>Complications: "
				If objRS("YesComplications")="No" Then
						note = note &"None"
				else
						note = note &objRS("Complications")
				end If
				note = note &"<br>Fluids Given: Crystalloid "&objRS("Crystalloid")&"ccs, Colloid "&objRS("Colloid")&"ccs, Mannitol "&objRS("Mannitol")&"g"
				if Len(objRS("EBL"))>0 then note = note & "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"

				note = note &"<br>Blood Products Given: PRBC "&objRS("PRBC")&"ccs, Whole Blood "&objRS("WholeBlood")&"ccs, FFP "&objRS("FFP")&"ccs, Plts "&objRS("Plts")&"ccs, Cell-Saver Blood "&objRS("CellSaver")&"ccs, Cryoprecipitate "&objRS("Cryoprecipit")&"ccs"


				If objRS("Drains")="Yes" Then
						note = note &"<br>Number of drains: "&objRS("NumberDrains")&" drain(s), type: "&objRS("TypeDrains")
				end If
				If Len(objRS("Abdomen"))>0 Then
					note = note &"<br>The abdomen was "&objRS("Abdomen")&". "
				End If
				If objRS("PacksInAbd")="Yes" Then
						note = note &objRS("NumberPacks")&" pack(s) left in abdomen."
				end If
				If objRS("SpongeNeedleCount")="Yes" Then note = note & "<br>The sponge and needle count was correct."
				If objRS("SpongeNeedleCount")="No" Then note = note & "<br>The sponge and needle count was not correct."
				If Len(objRS("Specimen"))>0 Then note = note & "<br>The following specimens were collected: "&objRS("Specimen")&"."
				note = note &"<br>Condition Leaving OR: "&objRS("ConditionOR")&", Disposition: "&objRS("Disposition")
				note = note &"<br>"
				note = note &"<br><b>PROTOCOLS</b>"
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3
				If objRS2.EOF then note = note &"<br>None"
				Do While Not objRS2.EOF
						note = note &"<br>start on "&objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")

				objRS2.MoveNext
				Loop

				'Close and dereference database objects
				objRS2.Close
				Set objRS2 = Nothing
				note = note &"<br>"
				note = note &"<br><b>DONOR AND RECIPIENT DATA</b>"
				note = note &"<br>Intestine Donor: "
				note = note &"<br>Blood type: "&objRS("IABO")&" "&objRS("IRh")
				note = note &"<br>CMV Status: "&objRS("ICMV")
				note = note &"<br>Height: "&objRS("IHeight")&"cm and Weight: "&objRS("IWeight")&"kg"
				note = note &"<br><br>Recipient:"
				note = note &"<br>Blood type: "&objRS("ABO")&" "&objRS("Rh")
				note = note &"<br>CMV Status: "
				If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then
														note = note &"POSITIVE"
				ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then
														note = note &"NEGATIVE"
							End If
				note = note &"<br>Height: "&objRS("TxHeight")&"cm and Weight: "&objRS("TxWeight")&"kg"

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then
					note = note &"<br><b>PLAN OF CARE</b>"
					End IF

					Do While not objRS2.EOF

					If objRS2("RequestType")="Consultation" Then note = note & "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Transfer of Care" Then note = note & "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then note = note & "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")
						If Len(objRS2("Concern2"))>0 then note = note & ", "&objRS2("Concern2")
						If Len(objRS2("Concern3"))>0 then note = note & ", "&objRS2("Concern3")
						If Len(objRS2("Concern4"))>0 then note = note & ", "&objRS2("Concern4")
						If Len(objRS2("Concern5"))>0 then note = note & ", "&objRS2("Concern5")
						If Len(objRS2("Concern6"))>0 then note = note & ", "&objRS2("Concern6")
						If Len(objRS2("ConcernOther"))>0 then note = note & ", "&objRS2("ConcernOther")

							objRS2.MoveNext
							Loop

						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
				If Len(objRS("SurgeonNote"))>0 Then
					note = note &"<br><br><b>SURGEON NOTE</b>"
					note = note &"<br>"&objRS("SurgeonNote")
				End If

				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS1.Requery
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")


							objRS1.MoveNext
							Loop

				note = note & "</html>"

				objRS1.Requery


							if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If

				if Len(objRS("CutDate"))>0 then
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),npi1,npi2,npi3,npi4,"",""
                Else
                saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),npi1,npi2,npi3,npi4,"",""
                End If
				'Response.Write note

			Else%>
			<form target="report" action="../reports/OpNoteMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay >
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
					<%If objRS("TxReAuthent") then%>
					<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>
					<br>
					<%end If%>
					<br>
						<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")%>
						<br>Operative Report Authenticated
						<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
						<br>Date of Transplant/1st Anastomosis: <%=objRS("IStartAnastomDateTime")%>
						<br >Location: University of Washington Medical Center
						<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
						<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>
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

							<br><br>WITH THE FOLLOWING RISK FACTORS:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
										<%If objRS("Septicemia")="Yes"  Then response.write"Recent Septicemia, "%>
										<%If objRS("ExhaustedVA")="Yes"  Then response.write"Exhausted Vascular Access, "%>
										<%If objRS("NoFunctBowelSeg")="Yes"  Then response.write"Dilated/Non-functional Bowel Segments,"%>
										<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
										<%If objRS("Ascites")="Yes" or objRS("Ascites")="Light" Then response.write"Ascites,"%>
									    <%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
							<br>
							<br><b>PROCEDURES</b>
							<br><%=objRS("IntestineType")&" transplant."%>

							<%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
							<%End If%>
							<%Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc2Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc2Description")
								
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc3Description")
								
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc4Description")
								
								If Len(objRS5("Other"))>0 Then response.Write "<br>"&objRS5("Other")
								if len(objRS5("ProcOtherDescription"))>0 then response.write "<br>Procedure details: "&objRS5("ProcOtherDescription")
								

							End If
							objRS5.Close
							Set objRS5 = Nothing%>
							<br>
							<br><b>SURGICAL TEAM </b>
							<br><%="Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																				<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<br><b>ANESTHESIA</b>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>

						<br>
						<br><b>DONOR INFORMATION</b>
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
						<br>
						<br><b>ORGAN DONOR RISK FACTORS</b>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<br>
						<br><b>PRESERVATION INFORMATION</b>
							<br>Organ Transplanted: Intestine
							<br>Cold ischemia time: <%=objRS("ITotalColdIschemia")%>
							<br>Warm ischemia time: <%=objRS("IWarmIschemiaTime")%>min.
							<br>Anastomotic time: <%=objRS("IAnastomoticTime")%>min.
							<br>Total ischemia time: <%=objRS("ITotalIschemiaTime")%>
							<br>Preservation solution: <%=objRS("IPreservSolution")&" "& objRS("IOtherSolution")%>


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
							

							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
							<%End If%>
						
						<%strSQL2 = "Select * from VesselStorage Where  (UsedByTxID =" & Request.Form("txtTxID")&") "
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open strSQL2, Oconn, 1, 3

						If not objRS2.EOF then%>
					<br><br><b>DONOR VESSEL USED</b>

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
					
						<br>
						<br><b>SURGICAL INFORMATION</b>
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


						<br>
						<br><b>PROTOCOLS</b>
							<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS2.EOF then response.write"<br>None"%>
						<%Do While Not objRS2.EOF%>
						<br>start on <%=objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")%>

						<%objRS2.MoveNext

						Loop

						'Close and dereference database objects
						objRS2.Close
						Set objRS2 = Nothing%>
						<br>
						<br><b>DONOR AND RECIPIENT DATA</b>
							<br>Liver Donor:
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
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><b>PLAN OF CARE</b>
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
						<br><br><b>SURGEON NOTE</b>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br>Attending Surgeon
						<br>Box 356174
						<br>Seattle, WA

						<br>
						<br><br>CC:

						<%
							objRS1.Requery
							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<br><br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
							<%if len(objRS1("Address1"))>0 then response.write"<br>"&objRS1("Address1")%>
							<%if len(objRS1("Address2"))>0 then response.write"<br>"&objRS1("Address2")%>
							<br><%=objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")%>


							<%objRS1.MoveNext


							Loop


							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing


					'Close and dereference database objects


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
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set objCmd1 = Server.CreateObject("ADODB.command")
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


	If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Transplants SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TxAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", TxAuthenticatedDate = '"&Date &" "&Time&"'"
					If Len(objRS("TxAuthenticatedDate"))>0 then
					strSQL = strSQL & ", TxReAuthent = 1 "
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


'Sent notification email

					Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Transplant"
							myMail.From=Session("user_id")&"@u.washington.edu"
							
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							If objRS1.EOF then
								ProviderSection="None"
							Else
								ProviderSection=""
								Do While Not objRS1.EOF

								ProviderSection=ProviderSection & objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if len(objRS1("Address1"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address1")
								if len(objRS1("Address2"))>0 then ProviderSection=ProviderSection & vbCrlf & objRS1("Address2")
								ProviderSection=ProviderSection & vbCrlf & objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")
								ProviderSection=ProviderSection & vbCrlf & "Phone: "&objRS1("Phone")
								ProviderSection=ProviderSection & vbCrlf & "Email: "&objRS1("Email")
								ProviderSection=ProviderSection & vbCrlf & " "&objRS1("Comments")& vbCrlf & vbCrlf

								objRS1.MoveNext
								Loop
                                
                          	End IF
                          	
                          	                          	
							
							If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
								thisOrgan="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")
							ElseIf Len(objRS("KidneyType"))>0 Then
								thisOrgan="Kidney "&objRS("KidneyType")
							ElseIf Len(objRS("PancreasType"))>0 Then
								thisOrgan="Pancreas "& objRS("PancreasType")
							End If

							
							myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" received a "&thisOrgan&" transplant on "&objRS("TxDate")&_
							vbCrlf&". Notify their referring physicians:"&_
							vbCrlf&ProviderSection
							
							

							
							myMail.To=Session("user_id")&"@u.washington.edu"
							

							myMail.Send

						
							set myMail = Nothing
			
			objRS.requery
			
			'Add patient to EBV Monitoring list if EBVIgG is negative in ID screen
			                    If 	objRS("EBVIgG")="Negative" then 
                    		   
		                            'Check if this labsDate is already added in IDReviewEBVProtocol table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select * from IDReviewEBVProtocol where TxID = '"&CStr(Request.QueryString("Tx"))&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into IDReviewEBVProtocol (PatientID, TxID,  Organ, TxDate,Week2DueDate,Week4DueDate,Week6DueDate,Week8DueDate,Week10DueDate,Month3DueDate,Month4DueDate,Month5DueDate,Month6DueDate,Month9DueDate,Month12DueDate "
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(Request.QueryString("Tx"))&"', '"&thisOrgan&"', '" &CStr(objRS("TxDate"))&"', '" & objRS("TxDate")+14& "','" &DateAdd("d",28,objRS("TxDate"))&"','" &DateAdd("d",42,objRS("TxDate"))&"','" &DateAdd("d",56,objRS("TxDate"))&"','" &DateAdd("d",70,objRS("TxDate"))&"','" &DateAdd("m",3,objRS("TxDate"))&"','" &DateAdd("m",4,objRS("TxDate"))&"','" &DateAdd("m",5,objRS("TxDate"))&"','" &DateAdd("m",6,objRS("TxDate"))&"','" &DateAdd("m",9,objRS("TxDate"))&"','" &DateAdd("m",12,objRS("TxDate"))&"' "
                               
                                    strInsert = strInsert & ", Done"
                                    strValues = strValues &", '0' "
                    				
                    		        
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                     End If
                                    objRS2.Close
			                        Set objRS2 = Nothing

		                    End If	
		                   
		              'Add patient to Short term check list
		                                 		   
		                            'Check if this txID is already added in STFUCheck table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select * from STFUCheck where TxID = '"&CStr(Request.QueryString("Tx"))&"'   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into STFUCheck (PatientID, TxID"
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(Request.QueryString("Tx"))&"' "
                               
                                    
                                    'Create the command object
                                    Set objCmd = Server.CreateObject("ADODB.Command")

                                    'Set the command object properties
                                    Set objCmd.ActiveConnection = oConn
                                    objCmd.CommandText = strInsert &") "& strValues &")"
                                    objCmd.CommandType = adCmdText

                                    'Execute the command
                                    objCmd.Execute
                                    'Close and dereference database objects
                                    Set objCmd = Nothing
                                    
                                     End If
                                    objRS2.Close
			                        Set objRS2 = Nothing

		                     
		                    

			'Create the Mindscape note

				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				 note = "<html>"
				If objRS("TxReAuthent") then note = note &"<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")
				note = note &"<br>Operative Report Authenticated"
				note = note &"<br>Date of Service/Initial Cut Time: "
				if Len(objRS("CutDate"))>0 then
				note = note &objRS("CutDate")
				else
				note = note &objRS("TxDate")
				End If
				note = note &" "&objRS("CutTime")

				note = note &"<br>Date of Transplant/1st Anastomosis: "&objRS("KStartAnastomDateTime")&" "&objRS("PStartAnastomDateTime")
				note = note &"<br>Location: University of Washington Medical Center"
				note = note &"<br>MAX Operative Note authenticated by "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&" on "&Date&" "&Time
				note = note &"<br><br><br><b>OPERATIVE REPORT</b><br>"
				note = note &"<br><br><b>PRE-OPERARIVE DIAGNOSIS(ES)</b>"
				note = note &"<br>"
				If Len(objRS("PostBillingDx"))>0 then note = note &objRS("PostBillingDx")&"<br>"
				If Len(objRS("KPrimDx"))>0 then note = note & Mid(objRS("KPrimDx"),7,Len(objRS("KPrimDx")))
				
				If Len(objRS("OtherDx"))>0  Then
							note = note &"<br>"&objRS("OtherDx")
				End If
				If Len(objRS("PPrimDx"))>0  Then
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
				if objRS("Hosp90DaysPrior")="Yes" or objRS("Transferred")="Yes"  then
							note = note &"<br><br>WITH THE FOLLOWING RISK FACTORS: "
							If objRS("Hosp90DaysPrior")="Yes"  Then note = note & "This patient was hospitalized in the last 90 days prior to transplantation. "
							If objRS("Transferred")="Yes"  Then note = note & "The patient was transferred from another hospital for this transplant. "
				end If
				note = note &"<br>"
				note = note &"<br><b>PROCEDURES</b><br> "

				If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
						note = note &"Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")&" transplant"
				ElseIf Len(objRS("KidneyType"))>0 Then
						note = note &"Kidney "&objRS("KidneyType")&" transplant (V42.0)"
				ElseIf Len(objRS("PancreasType"))>0 Then
						note = note &"Pancreas "& objRS("PancreasType")&" transplant (V42.83)"
				End If
				if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
						note = note &"<br>"&objRS("BacktableProc1")
						If Len(objRS("BacktableProc2"))>0 then
							note = note &"<br>"&objRS("BacktableProc2")
						End If
				End If
				Set objRS5 =  Server.CreateObject("ADODB.Recordset")
				objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")

									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc2Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc2Description")
								
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc3Description")
								
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3
									note = note &"<br>"&objRS3("CPTText")

									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then note = note &"<br>Procedure details: "&objRS5("Proc4Description")
								
								If Len(objRS5("Other"))>0 Then note = note &"<br>"&objRS5("Other")
								if len(objRS5("ProcOtherDescription"))>0 then note = note &"<br>Procedure details: "&objRS5("ProcOtherDescription")
								
							End If
							objRS5.Close
							Set objRS5 = Nothing
				note = note &"<br>"
				note = note &"<br><b>SURGICAL TEAM </b>"
				note = note &"<br>Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")&","
				If objRS("AttendingPresent") Then note = note & " I was present for the entire procedure."
				If objRS("AttendingPresent")=False Then note = note & " I was present for the key and critical portions and immediately available for the rest."
				note = note &"<br>Assistant Surgeon: "
				If Len(objRS("Surgeon2"))>0 Then note = note & "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")
				If objRS("Scrubbed1") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon3"))>0 Then note = note & "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")
				If objRS("Scrubbed2") Then note = note & " assisted on this operation due to lack of a qualified resident."
				If Len(objRS("Surgeon4"))>0 Then note = note & "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")
				If objRS("Scrubbed3") Then note = note & " assisted on this operation due to lack of a qualified resident."
				if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then
						note = note &"<br>Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")
				end If
				note = note &"<br>"
				note = note &"<br><b>ANESTHESIA</b><br>"
				note = note &objRS("Anesthesia")&" "& objRS("OtherAnesthesia")&","
				If objRS("CentralLines")="Yes" Then
					note = note &" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")
				End If
				note = note &"<br><br><b>DONOR INFORMATION</b>"
				If Len(objRS("KidneyType"))>0 then
						note = note &"<br>All Donor data included blood type and serologies were checked by "&objRS("KCheck1")&" and "&objRS("KCheck2")&"."
						note = note &"<br>UNOS Donor ID# is  "&objRS("KCadaverUNOSID")&objRS("KLivingUNOSID")&"."
												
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

				note = note &"<br>"
				note = note &"<br><b>ORGAN DONOR RISK FACTORS</b>"
				note = note &"<br>Organ donor risk factors were discussed with the patient prior to transplant."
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
							note = note &"<br>Cold ischemia time: "&objRS("PTotalColdIschemia")
							note = note &"<br>Warm ischemia time: "&objRS("PWarmIschemiaTime")&"min"
							note = note &"<br>Anastomotic time: "&objRS("PAnastomoticTime")&"min"
							note = note &"<br>Total ischemia time: "&objRS("PTotalIschemiaTime")
							note = note &"<br>Preservation type: "&objRS("Preservation")
							note = note &"<br>Preservation solution: "&objRS("PPreservSolution")&" "& objRS("POtherSolution")

				End If


				note = note &"<br>"
				note = note &"<br><b>DONOR ANATOMY</b>"
				If Len(objRS("KidneyType"))>0 Then
							If objRS("KidneyType")="Right&Left Cadaveric" Then
								note = note &"<br>Right Kidney:"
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
							If Len(objRS("Ureter"))>0 then
							note = note &"<br>"&objRS("Ureter")&" ureter(s) "
							End If
							If objRS("Ureter")>1 and not objRS("UreterReconstruct")="Other" Then
										 	note = note &objRS("UreterReconstruct")
							End If

				End If
				If objRS("KidneyType")="Right&Left Cadaveric" Then
							note = note &"<br><br>Left Kidney: "&objRS("2ndLArteryAnatomy")&" renal arterie(s) "
							If objRS("2ndLOnCarrelPatch")="No" Then note = note &"not on a carrel patch "
							If objRS("2ndLOnCarrelPatch")="No" and not objRS("2ndLArteryReconstruct")="Other" Then
											note = note &"and  "&objRS("2ndLArteryReconstruct")
							End If
							If objRS("2ndLOnCarrelPatch")="Yes" Then note = note &" on a carrel patch"
							note = note &"<br>"&objRS("2ndLVeinAnatomy")&" renal vein(s) "
							If objRS("2ndLVeinAnatomy")>1 and not objRS("2ndLVeinReconstruct")="Other" Then
										 	note = note &objRS("2ndLVeinReconstruct")
							End If
							If Len(objRS("2ndLUreter"))>0 then
							note = note &"<br>"&objRS("2ndLUreter")&" ureter(s) "
							End If
							If objRS("2ndLUreter")>1 and not objRS("2ndLUreterReconstruct")="Other" Then
										 note = note &objRS("2ndLUreterReconstruct")
							End If
				End If

				If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then
				note = note &"<br><br>Pancreas: "
				If objRS("SplenicArtery")="Yes" Then note = note &"Splenic artery, "
				If objRS("GDA")="Yes" Then note = note &"SMA, "
				If objRS("GDA")="No" and not objRS("GDAReconstruct")="Other" Then
									note = note&"SMA "&objRS("GDAReconstruct")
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
				note = note &"drainage"
				End If
				If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then
				note = note &"<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>"
				If objRS("BacktableNormalFindings")="Yes" Then note = note & "<br>Normal findings for donor organ/s."
				If objRS("BacktableNormalFindings")="No" Then note = note & "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."
				If objRS("BacktableReconstVessel")="No" Then note = note & "<br>No reconstruction of donor vessels required."
				If objRS("BacktableReconstVessel")="Yes" Then note = note & "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."
				If Len(objRS("BacktableFlushml"))>0 Then note = note &"<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."
				If Len(objRS("BacktableInfo"))>0 Then note = note & "<br>Other information: "&objRS("BacktableInfo")
						End If
				
				strSQL2 = "Select * from VesselStorage Where  (UsedByTxID =" & Request.Form("txtTxID")&") "
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open strSQL2, Oconn, 1, 3

				If not objRS2.EOF then
					note = note &"<br><br><b>DONOR VESSEL USED</b>"

				Do While not objRS2.EOF
					note = note &"<br>On "&objRS2("UsedDate")&", "&objRS2("Vessel")&" "&objRS2("OtherVessel")&" from UNOS Donor ID# "&objRS2("UNOSID")&" was used during the transplant procedure."
                    note = note &"<br />I have verified that the vessels being used for this transplant recipient are from Donor ID "&objRS2("UNOSID")&"." 
					note = note &"<br />The donor's blood type and the recipient's blood type are blood type compatible."
					note = note &"<br />I have reviewed infectious disease testing of donor and recipient, they are compatible and appropriate."
					note = note &"<br />Vessel recovery date was "&objRS2("StorageDate")&". Vessels used in this procedure are within 14 days of recovery." 
				objRS2.MoveNext
						Loop
				End If
				objRS2.Close
				Set objRS2 = Nothing
		
				note = note &"<br>"
				note = note &"<br><b>SURGICAL INFORMATION</b>"
				note = note &"<br>Surgical incision: "&objRS("KIncision")&" "& objRS("KOtherIncision")
						If Len(objRS("KidneyType"))>0 Then
								note = note &"<br>Organ Transplanted: "
											If objRS("KidneyType")="Right&Left Cadaveric" Then
														note = note &"Right Kidney"
														Else
														note = note &objRS("KidneyType")
														End IF
								If len(objRS("KGraftPlacement"))>0 then note = note &"<br>Graft placement: "&objRS("KGraftPlacement")
								if len(objRS("KOpTechnique"))>0 then note = note &"<br>Operative technique: "&objRS("KOpTechnique")
								if len(objRS("KArterialManagt"))>0 then note = note &"<br>Arterial management: "&objRS("KArterialManagt")
								If objRS("KArterialExtensionGraft")="Yes" Then note = note &" with extension graft " else if objRS("KArterialExtensionGraft")="No" then note = note &" without extension graft "
								if Len(objRS("KVenousManagt"))>0 then note = note &"<br>Venous management: "&objRS("KVenousManagt")
								If objRS("KVenousExtensionGraft")="Yes" Then note = note &" with extension graft " else if objRS("KVenousExtensionGraft")="No" then note = note &" without extension graft "
								note = note &"<br>Ureter/Duct: "&objRS("UreterManagt")&" "&objRS("OtherUreterManagt")
								note = note &"<br>Graft reperfusion: "&objRS("KSpeedReperfusion")&" "& objRS("KLocationReperfusion")
								note = note &"<br>Kidney function at closing: "
								If objRS("MakingUrine")="Yes" Then note = note &"making urine " else If objRS("MakingUrine")="No" Then  note = note &"not making urine "
								End If
								If objRS("KidneyType")="Right&Left Cadaveric" Then
								note = note &"<br><br>Organ Transplanted: Left Kidney"
								If len(objRS("KGraftPlacement"))>0 then note = note &"<br>Graft placement: "&objRS("KGraftPlacement")
								if len(objRS("KOpTechnique"))>0 then note = note &"<br>Operative technique: "&objRS("KOpTechnique")
								if len(objRS("2ndLKArterialManagt"))>0 then note = note &"<br>Arterial management: "&objRS("2ndLKArterialManagt")
								If objRS("2ndLKArterialExtensionGraft")="Yes" Then note = note &" with extension graft " else If objRS("2ndLKArterialExtensionGraft")="No" Then note = note &" without extension graft "
								if Len(objRS("2ndLKVenousManagt"))>0 then note = note &"<br>Venous management: "&objRS("2ndLKVenousManagt")
								If objRS("2ndLKVenousExtensionGraft")="Yes" Then note = note &" with extension graft " else If objRS("2ndLKVenousExtensionGraft")="No" Then note = note &" without extension graft "
								note = note &"<br>Ureter/Duct: "&objRS("2ndLUreterManagt")&" "&objRS("2ndLOtherUreterManagt")
								note = note &"<br>Graft reperfusion: "&objRS("2ndLKSpeedReperfusion")&" "& objRS("2ndLKLocationReperfusion")
								note = note &"<br>Left kidney function at closing: "
								If objRS("2ndLMakingUrine")="Yes" Then note = note &"making urine " else If objRS("2ndLMakingUrine")="No" Then note = note &"not making urine "
								End If
								If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then

								note = note &"<br><br>Organ Transplanted: Pancreas"
								If len(objRS("PGraftPlacement"))>0 then note = note &"<br>Graft placement: "&objRS("PGraftPlacement")
								if len(objRS("POpTechnique"))>0 then note = note &"<br>Operative technique: "&objRS("POpTechnique")
								if len(objRS("PArterialManagt"))>0 then note = note &"<br>Arterial management: "&objRS("PArterialManagt")
								If objRS("PArterialExtensionGraft")="Yes" Then note = note &" with extension graft " else if objRS("PArterialExtensionGraft")="No" then note = note &" without extension graft "
								if Len(objRS("PVenousManagt"))>0 then note = note &"<br>Venous management: "&objRS("PVenousManagt")
								If objRS("PVenousExtensionGraft")="Yes" Then note = note &" with extension graft " else if objRS("PVenousExtensionGraft")="No" then note = note &" without extension graft "
								note = note &"<br>Ureter/Duct: "&objRS("UreterManagt")&" "&objRS("OtherUreterManagt")
								note = note &"<br>Graft reperfusion: "&objRS("PSpeedReperfusion")&" "& objRS("PLocationReperfusion")
								note = note &"<br>Pancreas function at closing: "
								If objRS("LessInsulinReq")="Yes" Then note = note &"less insulin requirements" else If objRS("LessInsulinReq")="No" Then note = note &"no less insulin requirements"

								End If
						note = note &"<br>Findings: "
						If objRS("NormalFindings")="Yes" Then
									note = note &"Normal"
						else
									note = note &objRS("Findings")
						end If
						note = note &"<br>Complications: "
						If objRS("YesComplications")="No" Then
								note = note &"None"
						else
								note = note &objRS("Complications")
						end If
						note = note &"<br>"
						If Len(objRS("JStent"))>0 then
						note = note &"<br>Number of J-stents: "
						note = note &objRS("JStent")

						End If
						If objRS("StentToFoley")="Yes" then 
						note = note &" sutured to Foley" 
						End IF
						
						
						
						If Len(objRS("2ndJStent"))>0 then
						note = note &" + "&objRS("2ndJStent")
						End If
						If objRS("2ndStentToFoley")="Yes" then 
						note = note &" sutured to Foley" 
						End IF
						If Len(objRS("FoleyRemovalDays"))>0 then 
						note = note &",  Foley removal plan in "&objRS("FoleyRemovalDays")&" post-op days." 
						End If
						
						note = note &"<br>"
						note = note &"<br>Fluids Given: Crystalloid "&objRS("Crystalloid")&"ccs, Colloid "&objRS("Colloid")&"ccs, Mannitol "&objRS("Mannitol")&"g"
						if Len(objRS("EBL"))>0 then note = note & "<br>Estimated Blood Loss: "&objRS("EBL")&"ccs,"

							note = note &"<br>Blood Products Given: PRBC "&objRS("PRBC")&"ccs, Whole Blood "&objRS("WholeBlood")&"ccs, FFP "&objRS("FFP")&"ccs, Plts "&objRS("Plts")&"ccs, Cell-Saver Blood "&objRS("CellSaver")&"ccs, Cryoprecipitate "&objRS("Cryoprecipit")&"ccs"


						If objRS("Drains")="Yes" Then
							note = note &"<br>Number of drains: "&objRS("NumberDrains")&" drain(s), type: "&objRS("TypeDrains")
						end If
						If Len(objRS("Abdomen"))>0 Then
						note = note &"<br>The abdomen was "&objRS("Abdomen")&". "
						End If
						If objRS("PacksInAbd")="Yes" Then
						note = note &objRS("NumberPacks")&" pack(s) left in abdomen."
						end If
				If objRS("SpongeNeedleCount")="Yes" Then note = note & "<br>The sponge and needle count was correct."
				If objRS("SpongeNeedleCount")="No" Then note = note & "<br>The sponge and needle count was not correct."
				If Len(objRS("Specimen"))>0 Then note = note & "<br>The following specimens were collected: "&objRS("Specimen")&"."
				note = note &"<br>Condition Leaving OR: "&objRS("ConditionOR")&", Disposition: "&objRS("Disposition")
				note = note &"<br>"
				note = note &"<br><b>PROTOCOLS</b>"
				Set objRS2 = Server.CreateObject("ADODB.Recordset")
				objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3
				If objRS2.EOF then note = note &"<br>None"
				Do While Not objRS2.EOF
						note = note &"<br>start on "&objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")

				objRS2.MoveNext
				Loop

				'Close and dereference database objects
				objRS2.Close
				Set objRS2 = Nothing
				note = note &"<br>"
				note = note &"<br><b>DONOR AND RECIPIENT DATA</b>"
				If Len(objRS("KidneyType"))>0 Then
				note = note &"<br>Kidney Donor: "
				note = note &"<br>Blood type: "&objRS("KABO")&" "&objRS("KRh")
				note = note &"<br>CMV Status: "&objRS("KCMV")
				note = note &"<br>HLA: A"&objRS("KHLAA1")&" A"&objRS("KHLAA2")&" B"&objRS("KHLAB1")&" B"&objRS("KHLAB2")&" DR"&objRS("KHLADR1")&" DR"&objRS("KHLADR2")
				note = note &"<br>Height: "&objRS("KHeight")&"cm and Weight: "&objRS("KWeight")&"kg"
				End IF
				If Len(objRS("PancreasType"))>0 and objRS("PancreasType")<>"Islet Cells" Then
				note = note &"<br>Pancreas Donor: "
				note = note &"<br>Blood type: "&objRS("PABO")&" "&objRS("PRh")
				note = note &"<br>CMV Status: "&objRS("PCMV")
				note = note &"<br>HLA: A"&objRS("PHLAA1")&" A"&objRS("PHLAA2")&" B"&objRS("PHLAB1")&" B"&objRS("PHLAB2")&" DR"&objRS("PHLADR1")&" DR"&objRS("PHLADR2")
				note = note &"<br>Height: "&objRS("PHeight")&"cm and Weight: "&objRS("PWeight")&"kg"

				End IF
				note = note &"<br><br>Recipient:"
				note = note &"<br>Blood type: "&objRS("ABO")&" "&objRS("Rh")
				note = note &"<br>CMV Status: "
				If objRS("CMVAb")="Positive" or objRS("CMVIgG")="Positive" or objRS("CMVIgM")="Positive" or objRS("CMVDNA")="Positive" Then
														note = note &"POSITIVE"
				ElseIf objRS("CMVAb")="Negative" or objRS("CMVIgG")="Negative" or objRS("CMVIgM")="Negative" or objRS("CMVDNA")="Negative" Then
														note = note &"NEGATIVE"
							End If
				note = note &"<br>HLA: A"&objRS("HLAA1")&" A"&objRS("HLAA2")&" B"&objRS("HLAB1")&" B"&objRS("HLAB2")&" DR"&objRS("HLADR1")&" DR"&objRS("HLADR2")
				note = note &"<br>Height: "&objRS("TxHeight")&"cm and Weight: "&objRS("TxWeight")&"kg"


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qTxCarePlan"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDTx"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then
					note = note &"<br><b>PLAN OF CARE</b>"
					End IF

					Do While not objRS2.EOF

					If objRS2("RequestType")="Consultation" Then note = note & "<br>I request a "&objRS2("Service")&" consultation to render an opinion and/or advice on our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Transfer of Care" Then note = note & "<br>I am initiating a transfer of care to "&objRS2("Service")&" for management of our transplant patient with the following concerns: "&objRS2("Concern1")
					If objRS2("RequestType")="Concurrent Care for Critical Care Physician Services" Then note = note & "<br>I am requesting concurrent care by the Critical Care Physician Services for treatment of our transplant patient with the following concerns: "&objRS2("Concern1")
						If Len(objRS2("Concern2"))>0 then note = note & ", "&objRS2("Concern2")
						If Len(objRS2("Concern3"))>0 then note = note & ", "&objRS2("Concern3")
						If Len(objRS2("Concern4"))>0 then note = note & ", "&objRS2("Concern4")
						If Len(objRS2("Concern5"))>0 then note = note & ", "&objRS2("Concern5")
						If Len(objRS2("Concern6"))>0 then note = note & ", "&objRS2("Concern6")
						If Len(objRS2("ConcernOther"))>0 then note = note & ", "&objRS2("ConcernOther")

							objRS2.MoveNext
							Loop

						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
				If Len(objRS("SurgeonNote"))>0 Then
					note = note &"<br><br><b>SURGEON NOTE</b>"
					note = note &"<br>"&objRS("SurgeonNote")
				End If

				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br><br>________________________________________________"
				note = note &"<br>By: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")
				note = note &"<br>Attending Surgeon<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS1.Requery
							If objRS1.EOF then note = note &"<br>None"

							Do While Not objRS1.EOF

							note = note &"<br><br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
							if len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")


							objRS1.MoveNext
							Loop

				note = note & "</html>"

				objRS1.Requery


							if not objRS1.EOF then
								if Len(objRS1("npi"))>0 then npi1=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
								objRS1.MoveNext
								if not objRS1.EOF then
									if Len(objRS1("npi"))>0 then npi2=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
									objRS1.MoveNext
									if not objRS1.EOF then
										if Len(objRS1("npi"))>0 then npi3=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"
										objRS1.MoveNext
										if not objRS1.EOF then
											if Len(objRS1("npi"))>0 then npi4=objRS1("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS1("PhysicianID")&" NPI is missing"

										End If
									End If
								End If
							End If

				
                if Len(objRS("CutDate"))>0 then
                saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("CutDate"),npi1,npi2,npi3,npi4,"",""
				Else
				saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),npi1,npi2,npi3,npi4,"",""
				End If
				'response.Write note

			Else%>
			<form target="report" action="../reports/OpNoteMind.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString("ID")%>&Tx=<%=Request.QueryString("Tx")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>
						<%If objRS("TxReAuthent") then%>
						<br><font color="red"><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></Font>
						<br>
						<%end If%>
						<br>

						<%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")&" DOB: "&objRS("DOB")%>
						<br>Operative Report Authenticated
						<br>Date of Service/Initial Cut Time: <%if Len(objRS("CutDate"))>0 then response.write objRS("CutDate") else response.write objRS("TxDate")%> <%=" "&objRS("CutTime")%>
						<br>Date of Transplant/1st Anastomosis: <%=objRS("KStartAnastomDateTime")&" "&objRS("PStartAnastomDateTime")%>
						<br >Location: University of Washington Medical Center
						<br>MAX Operative Note authenticated by <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%> on <%=Date&" "&Time%>
						<br>
						<br><br><b>OPERATIVE REPORT</b>
						<br>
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

							<%if objRS("Hosp90DaysPrior")="Yes" or objRS("Transferred")="Yes"  then%>
							<br><br>WITH THE FOLLOWING RISK FACTORS:
									<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
									<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
							<%end If%>
							<br>
							<br><b>PROCEDURES</b><br>
							 <%If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then%>
										<%="Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")&" transplant"%>
										<%ElseIf Len(objRS("KidneyType"))>0 Then %>
										<%="Kidney "&objRS("KidneyType")&" transplant (V42.0)"%>
										<%ElseIf Len(objRS("PancreasType"))>0 Then %>
										<%="Pancreas "& objRS("PancreasType")&" transplant (V42.83)"%>
										<%End If%>

										<%if objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then %>
										 <br><%=objRS("BacktableProc1")%>
											<%If Len(objRS("BacktableProc2"))>0 then%>
											<br><%=objRS("BacktableProc2")%>
											<%End If%>
										 <%End If%>

							<%Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Proc1, Proc2, Proc3, Proc4, Other, Proc2Description, Proc3Description, Proc4Description, ProcOtherDescription from OtherProc where PatientID="&Request.QueryString("ID")&" and ServiceDate='"&objRS("TxDate")&"'", Oconn, 1, 3
							If not objRS5.EOF then
								If len(objRS5("Proc1"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc1")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								If len(objRS5("Proc2"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc2")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc2Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc2Description")
								
								If len(objRS5("Proc3"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText, Code from CPTCodes where Code="&objRS5("Proc3")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End IF
								if len(objRS5("Proc3Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc3Description")
								
								If len(objRS5("Proc4"))>0 then
									Set objRS3 =  Server.CreateObject("ADODB.Recordset")
									objRS3.Open "Select CPTText from CPTCodes where Code="&objRS5("Proc4")&" ", Oconn, 1, 3 %>
									<br><%=objRS3("CPTText")%>

									<%'Close and dereference database objects
									objRS3.Close
									Set objRS3 = Nothing
								End If
								if len(objRS5("Proc4Description"))>0 then response.write "<br>Procedure details: "&objRS5("Proc4Description")
								
								If Len(objRS5("Other"))>0 Then response.Write "<br>"&objRS5("Other")
								if len(objRS5("ProcOtherDescription"))>0 then response.write "<br>Procedure details: "&objRS5("ProcOtherDescription")
								

							End If
							objRS5.Close
							Set objRS5 = Nothing%>
							<br>
							<br><b>SURGICAL TEAM </b>
							<br><%="Attending Surgeon: "&objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>,<%If objRS("AttendingPresent") Then response.Write " I was present for the entire procedure."%>
																				<%If objRS("AttendingPresent")=False Then response.Write " I was present for the key and critical portions and immediately available for the rest."%>
							<br>Assistant Surgeon: <%If Len(objRS("Surgeon2"))>0 Then response.Write "<br>"&objRS("Surgeon2")&", "&objRS("Surgeon2Title")%><%If objRS("Scrubbed1") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon3"))>0 Then response.Write "<br>"&objRS("Surgeon3")&", "&objRS("Surgeon3Title")%><%If objRS("Scrubbed2") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%If Len(objRS("Surgeon4"))>0 Then response.Write "<br>"&objRS("Surgeon4")&", "&objRS("Surgeon4Title")%><%If objRS("Scrubbed3") Then response.Write " assisted on this operation due to lack of a qualified resident."%>
												<%if Len(objRS("ResidentName"))>0 or Len(objRS("OtherSurgeon"))>0 then%>
												<br><%="Other Surgeon(s): "&objRS("ResidentName")&" "&objRS("OtherSurgeon")%>
												<%end If%>
							<br>
							<br><b>ANESTHESIA</b>
							<br><%=objRS("Anesthesia")&" "& objRS("OtherAnesthesia")%>,
							<% If objRS("CentralLines")="Yes" Then %>
												<%=" Central lines: "&objRS("LineLocation")&" "& objRS("OtherLocation")%>
												<% End If	%>
						<br>
						<br><b>DONOR INFORMATION</b>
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
						<br>
						<br><b>ORGAN DONOR RISK FACTORS</b>
						<br>Organ donor risk factors were discussed with the patient prior to transplant.
						<br>
						<br><b>PRESERVATION INFORMATION</b>
							<%If Len(objRS("KidneyType"))>0 Then%>
								<br>Organ Transplanted: <%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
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

						<br>
						<br><b>DONOR ANATOMY</b>
								<%If Len(objRS("KidneyType"))>0 Then%>
								<%If objRS("KidneyType")="Right&Left Cadaveric" Then%>
								<br>Right Kidney:
								<%Else%>
								<br><%=objRS("KidneyType")%>:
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
										<%if len(objRS("Ureter"))>0 then%>
										<br><%=objRS("Ureter")%> ureter(s)
										<%end If%>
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
										<%if Len(objRS("2ndLUreter"))>0 then %>
										<br><%=objRS("2ndLUreter")%> ureter(s)
										<%end If%>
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

							<%If objRS("Surgeon1ID")=objRS("BacktableSurgeon1ID") then%>
						<br><br><b>BACKTABLE DONOR ORGAN SURGICAL INFORMATION</b>
						<% If objRS("BacktableNormalFindings")="Yes" Then Response.Write "<br>Normal findings for donor organ/s."%>
						<% If objRS("BacktableNormalFindings")="No" Then Response.Write "<br>Abnormal findings for donor organ/s: "&objRS("BacktableFindings")&"."%>
						<% If objRS("BacktableReconstVessel")="No" Then Response.Write "<br>No reconstruction of donor vessels required."%>
						<% If objRS("BacktableReconstVessel")="Yes" Then Response.Write "<br>Reconstruction of donor vessels required: "&objRS("BacktableWhatReconstructed")&"."%>
						<% If Len(objRS("BacktableFlushml"))>0 Then Response.Write "<br>Organ/s were flushed with "&objRS("BacktableFlushml")&" ml of "&objRS("BacktableFlush")&"."%>
						<% If Len(objRS("BacktableInfo"))>0 Then Response.Write "<br>Other information: "&objRS("BacktableInfo")%>
							<%End If%>
						
						<%strSQL2 = "Select * from VesselStorage Where (UsedByTxID =" & Request.Form("txtTxID")&") "
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open strSQL2, Oconn, 1, 3

						If not objRS2.EOF then%>
					<br><br><b>DONOR VESSEL USED</b>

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
					

						<br>
						<br><b>SURGICAL INFORMATION</b>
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


						<br>
						<br><b>PROTOCOLS</b>
							<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("TxDate")&"') and StartDate<='"&objRS("TxDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS2.EOF then response.write"<br>None"%>
						<%Do While Not objRS2.EOF%>
						<br>start on <%=objRS2("StartDate")&" "& objRS2("Type")&" "&objRS2("OtherType")&": "&objRS2("Med1")&" "&objRS2("Med2")&" "&objRS2("Med3")&" "&objRS2("OtherMed")%>

						<%
						objRS2.MoveNext

						Loop

						'Close and dereference database objects
						objRS2.Close
						Set objRS2 = Nothing%>
						<br>
						<br><b>DONOR AND RECIPIENT DATA</b>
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
					objParm2.Value = Request.QueryString("Tx")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					If not objRS2.EOF then %>
					<br><b>PLAN OF CARE</b>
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
						<br><br><b>SURGEON NOTE</b>
						<br><%=objRS("SurgeonNote")%>
						<%End If%>
						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>
						<br>________________________________________________
						<br>By: <%=objRS("Surgeon1")&", "&objRS("Surgeon1Title")%>
						<br>Attending Surgeon
						<br>Box 356174
						<br>Seattle, WA

						<br>
						<br><br>CC:
						<%objRS1.Requery

							If objRS1.EOF then response.write"<br>None"%>

							<%Do While Not objRS1.EOF%>

							<br><br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
							<%if len(objRS1("Address1"))>0 then response.write"<br>"&objRS1("Address1")%>
							<%if len(objRS1("Address2"))>0 then response.write"<br>"&objRS1("Address2")%>
							<br><%=objRS1("City")&", "&objRS1("State")&" "&objRS1("Zip")%>

							<%objRS1.MoveNext


							Loop


							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>


				<%	'Close and dereference database objects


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