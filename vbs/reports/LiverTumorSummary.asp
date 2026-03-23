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

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



				
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS2
					Dim objRS4
					Dim UserRS
					Dim note
					Dim patno
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim rs1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objCmd4
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim pp1
					Dim pp2
					Dim pp3
					Dim npi1
					Dim npi2
					Dim npi3
					Dim npi4
					Dim RecCMV
					Dim attendeesIDs
					attendeesIDs = "0"
					RecCMV=" "
					Dim myMail
					Dim DonorCMV
					DonorCMV=" "
					Dim pendingNote
					pendingNote = ""
					Dim contraindicationsNote
					contraindicationsNote = ""
					note= ""
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                     Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&UserRS("UserLogin")&"' ", oConn, 1, 3
	                
	               				
	               
		            adCmdText = 1

' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objRS =  Server.CreateObject("ADODB.Recordset")
				    objRS.Open "Select* from max_adm.qLiverTumorSummary where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3          
									
					If objRS("Gender") = "F" Then
							pp1 = "she"
							pp2 = "her"
							pp3 = "Ms."
						Else
							pp1 = "he"
							pp2 = "his"
							pp3 = "Mr."
						End If
                      					        
					    note= ""

				
												
						note = "<html>"
						note = note & "Patient: "&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Liver Tumor Board - Outpatient Record"
						note = note & "<br>Liver Tumor Board Summary"
						note = note & "<br>Conference Date: "&objRS("ConfDate")
						note = note & "<br>MAX Clinic Note authenticated by "&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&" on "&Date&" "&Time
					
					
						
						note = note & "<br><br><br><b><font size=+1>Liver Tumor Board Summary</font></b>"
						note = note &"<br>"
						note = note &"<br>This summary reflects the recommendations of all members of the University of Washington Medical Center Liver Tumor Board."
						note = note &"<br>"
						note = note &"<br><b>Conference date: </b>"&objRS("ConfDate")
						note = note &"<br><br><b>Attendees:</b>"
						
						If Len(objRS("AttendIR1"))>0 then note = note &"<br>"&objRS("AttendIR1")&", MD"
						If Len(objRS("AttendIR2"))>0 then note = note &"<br>"&objRS("AttendIR2")&", MD"
						If Len(objRS("AttendIR3"))>0 then note = note &"<br>"&objRS("AttendIR3")&", MD"
						If Len(objRS("AttendIR4"))>0 then note = note &"<br>"&objRS("AttendIR4")&", MD"	
						If Len(objRS("AttendIR5"))>0 then note = note &"<br>"&objRS("AttendIR5")&", MD"	
						If Len(objRS("AttendSurgOnc1"))>0 then note = note &"<br>"&objRS("AttendSurgOnc1")&", MD"
						If Len(objRS("AttendSurgOnc2"))>0 then note = note &"<br>"&objRS("AttendSurgOnc2")&", MD"
						If Len(objRS("AttendSurgOnc3"))>0 then note = note &"<br>"&objRS("AttendSurgOnc3")&", MD"
						If Len(objRS("AttendSurgOnc4"))>0 then note = note &"<br>"&objRS("AttendSurgOnc4")&", MD"
						If Len(objRS("AttendSurgOnc5"))>0 then note = note &"<br>"&objRS("AttendSurgOnc5")&", MD"
						If Len(objRS("AttendTxSurg1"))>0 then note = note &"<br>"&objRS("AttendTxSurg1")&", MD"
						If Len(objRS("AttendTxSurg2"))>0 then note = note &"<br>"&objRS("AttendTxSurg2")&", MD"
						If Len(objRS("AttendTxSurg3"))>0 then note = note &"<br>"&objRS("AttendTxSurg3")&", MD"
						If Len(objRS("AttendTxSurg4"))>0 then note = note &"<br>"&objRS("AttendTxSurg4")&", MD"
						If Len(objRS("AttendTxSurg5"))>0 then note = note &"<br>"&objRS("AttendTxSurg5")&", MD"
						If Len(objRS("AttendHep1"))>0 then note = note &"<br>"&objRS("AttendHep1")&", MD"
						If Len(objRS("AttendHep2"))>0 then note = note &"<br>"&objRS("AttendHep2")&", MD"
						If Len(objRS("AttendHep3"))>0 then note = note &"<br>"&objRS("AttendHep3")&", MD"
						If Len(objRS("AttendHep4"))>0 then note = note &"<br>"&objRS("AttendHep4")&", MD"
						If Len(objRS("AttendHep5"))>0 then note = note &"<br>"&objRS("AttendHep5")&", MD"
						If Len(objRS("AttendRadOnc1"))>0 then note = note &"<br>"&objRS("AttendRadOnc1")&", MD"
						If Len(objRS("AttendRadOnc2"))>0 then note = note &"<br>"&objRS("AttendRadOnc2")&", MD"
						If Len(objRS("AttendRadOnc3"))>0 then note = note &"<br>"&objRS("AttendRadOnc3")&", MD"
						If Len(objRS("AttendRadOnc4"))>0 then note = note &"<br>"&objRS("AttendRadOnc4")&", MD"
						If Len(objRS("AttendRadOnc5"))>0 then note = note &"<br>"&objRS("AttendRadOnc5")&", MD"
						If Len(objRS("AttendOnc1"))>0 then note = note &"<br>"&objRS("AttendOnc1")&", MD"
						If Len(objRS("AttendOnc2"))>0 then note = note &"<br>"&objRS("AttendOnc2")&", MD"
						If Len(objRS("AttendOnc3"))>0 then note = note &"<br>"&objRS("AttendOnc3")&", MD"
						If Len(objRS("AttendOnc4"))>0 then note = note &"<br>"&objRS("AttendOnc4")&", MD"					
						If Len(objRS("AttendOnc5"))>0 then note = note &"<br>"&objRS("AttendOnc5")&", MD"	
						If Len(objRS("AttendRadiol1"))>0 then note = note &"<br>"&objRS("AttendRadiol1")&", MD"
						If Len(objRS("AttendRadiol2"))>0 then note = note &"<br>"&objRS("AttendRadiol2")&", MD"
						If Len(objRS("AttendRadiol3"))>0 then note = note &"<br>"&objRS("AttendRadiol3")&", MD"
						If Len(objRS("AttendRadiol4"))>0 then note = note &"<br>"&objRS("AttendRadiol4")&", MD"	
						If Len(objRS("AttendRadiol5"))>0 then note = note &"<br>"&objRS("AttendRadiol5")&", MD"	
						If Len(objRS("AttendPathol1"))>0 then note = note &"<br>"&objRS("AttendPathol1")&", MD"
						If Len(objRS("AttendPathol2"))>0 then note = note &"<br>"&objRS("AttendPathol2")&", MD"
						If Len(objRS("AttendPathol3"))>0 then note = note &"<br>"&objRS("AttendPathol3")&", MD"
						If Len(objRS("AttendPathol4"))>0 then note = note &"<br>"&objRS("AttendPathol4")&", MD"	
						If Len(objRS("AttendPathol5"))>0 then note = note &"<br>"&objRS("AttendPathol5")&", MD"	
						
						
						note = note &"<br>"
						note = note &"<br><b>Question discussed by the board members:</b><br> "&objRS("Question")
						
						
						If Len(objRS("TreatmtHistory"))>0 Then note = note &"<br><br><b>Medical History:</b><br>"&objRS("TreatmtHistory")
						
						note = note &"<br><br><b>Tumor Treatment History:</b>"
						If objRS("PriorTreatmt") = "No" then note = note &"<br>No prior treatment."
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                objRS1.Open "Select * from LiverTumorConfRx where PatientID = '"&Request.QueryString("ID")&"' order by RxDate asc ", oConn, 1, 3 

						Do While Not objRS1.EOF
						
						    note = note &"<br>"&objRS1("RxDate")&": "&objRS1("Modality")
						    If Len(objRS1("RxComments"))>0 then note = note &", "&objRS1("RxComments")
						
						objRS1.MoveNext
					    Loop
					    objRS1.Close
						Set objRS1 = Nothing
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                objRS1.Open "Select * from LiverTumorConfReviews where PatientID = '"&Request.QueryString("ID")&"' order by ScanDate asc ", oConn, 1, 3 
                        If not objRS1.EOF then
						    
						note = note &"<br><br><b>Scans Reviewed and Radiographic Impressions:</b>"
						
						End if
						
						Do While Not objRS1.EOF
						
						    note = note &"<br>"&objRS1("ScanDate")&": "&objRS1("ScanType")
						    If Len(objRS1("Impressions"))>0 then note = note &", "&objRS1("Impressions")
						
						objRS1.MoveNext
					    Loop
					    objRS1.Close
						Set objRS1 = Nothing
						
						If Len(objRS("RadiologyImpressions"))>0 Then note = note &"<br>"&objRS("RadiologyImpressions")
						
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                objRS1.Open "Select * from LiverTumorConfBx where PatientID = '"&Request.QueryString("ID")&"' order by BxDate asc ", oConn, 1, 3 
                        If not objRS1.EOF then
						    
						note = note &"<br><br><b>Biopsy Reviewed and Pathologic Impressions:</b>"
						
						End if
						
						Do While Not objRS1.EOF
						
						    note = note &"<br>"&objRS1("BxDate")&": "&objRS1("BxType")
						    If Len(objRS1("BxImpressions"))>0 then note = note &", "&objRS1("BxImpressions")
						
						objRS1.MoveNext
					    Loop
					    objRS1.Close
						Set objRS1 = Nothing
						
						note = note &"<br><br><b>Treatment Recommendations/Plan:</b>"
						
						note = note &"<br>The following studies, labs, appointments and/or actions are recommended as the next steps in the treatment of "&pp3&" "&objRS("Lastname")&"'s liver disease. " 
					    If objRS("TACE") or objRS("PercMicroAblation") or objRS("Y90") or objRS("PercRFA") or objRS("PercPEI") or objRS("PercIRE") then note = note &"<br><i>With the Interventional Radiology Department:</i>"
					    If objRS("TACE") then  note = note &"<br> - TACE"   
					    If objRS("PercMicroAblation") then  note = note &"<br> - Perc microwave ablation" 
					    If objRS("Y90") then  note = note &"<br> - Y-90"   
					    If objRS("PercRFA") then  note = note &"<br> - Perc RFA"   
					    If objRS("PercPEI") then  note = note &"<br> - Perc PEI"   
					    If objRS("PercIRE") then  note = note &"<br> - Perc IRE"   
					    
					    If objRS("Sorafenib") or objRS("OncTrial") or Len(objRS("OncOtherPlan"))>0 then note = note &"<br><i>With the Oncology Department:</i>"
					    If objRS("OncTrial") then  note = note &"<br> - Clinical Oncology Trial"   
					    If objRS("Sorafenib") then  note = note &"<br> - Sorafenib"   
					    If Len(objRS("OncOtherPlan"))>0 Then note = note &"<br> - "&objRS("OncOtherPlan")   
					    
					    If objRS("ProtonBeam") or objRS("ExtBeamRad") or Len(objRS("RadOncOtherPlan"))>0  then note = note &"<br><i>With the Radiation Oncology Department:</i>"
					    If objRS("ProtonBeam") then  note = note &"<br> - Proton Beam Therapy"   
					    If objRS("ExtBeamRad") then  note = note &"<br> - External Beam Radiation"   
					    If Len(objRS("RadOncOtherPlan"))>0 Then note = note &"<br> - "&objRS("RadOncOtherPlan")  
					    
					    If objRS("LapRFA") or objRS("SurgResection") or objRS("LapPEI") or objRS("LapMicroAblation") or objRS("LapIRE") or Len(objRS("SurgOncOtherPlan"))>0  then note = note &"<br><i>With the Surgical Oncology Department:</i>"
					    If objRS("LapRFA") then  note = note &"<br> - Lap RFA"   
					    If objRS("SurgResection") then  note = note &"<br> - Surgical resection"   
					    If objRS("LapPEI") then  note = note &"<br> - Lap PEI"   
					    If objRS("LapMicroAblation") then  note = note &"<br> - Lap microwave ablation"   
					    If objRS("LapIRE") then  note = note &"<br> - Lap IRE"   
					    If Len(objRS("SurgOncOtherPlan"))>0 Then note = note &"<br> - "&objRS("SurgOncOtherPlan")  
					    
					    If  objRS("HepConsult") or Len(objRS("HepOtherPlan"))>0  then note = note &"<br><i>With the Hepatology Department:</i>"
					    If objRS("HepConsult") then  note = note &"<br> - Haptology Clinic Consult"
					    If Len(objRS("HepOtherPlan"))>0 Then note = note &"<br> - "&objRS("HepOtherPlan") 
					    
					    If  objRS("PreTxConsult") or Len(objRS("PreTxOtherPlan"))>0  then note = note &"<br><i>With the Pre-Liver Transplant Department:</i>"
					    If objRS("PreTxConsult") then  note = note &"<br> - Pre-Liver Trasnplant Consult"   
					    If Len(objRS("PreTxOtherPlan"))>0 Then note = note &"<br> - "&objRS("PreTxOtherPlan") 
					    
					    If Len(objRS("TreatmtPlan"))>0 Then note = note &"<br>"&objRS("TreatmtPlan")
					       
					    note = note &"<br><br>Once the recommended diagnostic studies/tests and/or consultative appointments are completed, "&pp3&" "&objRS("Lastname")&"'s case might be re-presented for further recommendations regarding "&pp2&" liver disease." 
					    
					    note = note & "<p><br><br><b>Signature Line</b>"
						note = note & "<br>Electronically Reviewed/Signed On: "&Date
                        note = note & "<br>______________________________________________________"
						note = note & "<br><br>"&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")
						note = note & "<br>UWMC Hepatology Services"
						note = note & "<br>Box 356175"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS("HospitalNum")&")"
						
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
							
							
							Do While Not objRS1.EOF
								
								note = note &"<br>"
								note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if Len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
								if Len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
								note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
								
								objRS1.MoveNext


							Loop
						note = note & "<br></html>"
						
						
	    If Request.Form("btnSubmit") = "SEND" Then 
	    
	            objRS1.requery
	            if not objRS1.EOF then
								if  Len(objRS1("npi"))>0 then npi1=objRS1("npi") 
								objRS1.MoveNext
								if not objRS1.EOF then
									if   Len(objRS1("npi"))>0 then npi2=objRS1("npi") 
									objRS1.MoveNext
									if not objRS1.EOF then
										if   Len(objRS1("npi"))>0 then npi3=objRS1("npi") 
										objRS1.MoveNext
										if not objRS1.EOF then
											if   Len(objRS1("npi"))>0 then npi4=objRS1("npi") 

										End If
									End If
								End If
							End If
	
	         	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"HEPOUTPT^flex","UWMC Hepatology",objRS("ConfDate"),npi1,npi2,npi3,npi4,"",""	
		        
		      		        
		                'Start building the SQL string to update insurance table
					    strSQL = "UPDATE LiverTumorConf SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
						strSQL = strSQL & ", MinutesAuthDate = '"& Cstr(Date) & "'"
						
						strSQL = strSQL & ", MinutesAuthBy = '"&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&"'"
					

					    'Set the Where clause
					    strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					    'Create the command object
					    Set objCmd4 = Server.CreateObject("ADODB.Command")

					    'Set the command object properties
					    Set objCmd4.ActiveConnection = oConn
					    objCmd4.CommandText = strSQL
					    objCmd4.CommandType = adCmdText

					    'Execute the command
					    objCmd4.Execute

					    'Close and dereference database objects
					    Set objCmd4 = Nothing	
					    
					    'Post Plan/Suggestion into Communication screen
					    
					    'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(objRS("PatientID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"& Cstr(objRS("ConfDate")) & "' "

					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "

					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Medical info' "

					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Patient presented at Liver Tumor Board: "& Cstr(newstr(objRS("TreatmtPlan"))) & "' "


					        'Create the command object
					        Set objCmd3 = Server.CreateObject("ADODB.Command")

					        'Set the command object properties
					        Set objCmd3.ActiveConnection = oConn
					        objCmd3.CommandText = strInsert &") "& strValues &")"
					        objCmd3.CommandType = adCmdText

					        'Execute the command
					        objCmd3.Execute

					        'Close and dereference database objects
					        Set objCmd3 = Nothing

    	            'Post Plan/Suggestion email to NC if any on referral
    	                
    	                    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select  email  from qNurseEmail where PatientID=" &Request.QueryString("ID")&" and Organ= 'Liver' and Status<>'Inactive' order by ReferralDate desc ", Oconn, 1, 3
							
							If not objRS3.EOF then
							    If Len(objRS3("email"))>0 then
							        Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: Liver Tumor Board"
							        myMail.From=objRS4("Email")
							        myMail.Cc=objRS4("Email")

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update


							        myMail.TextBody=objRS("LastName")&", "&objRS("FirstName")&" U"&objRS("HospitalNum")&" presented at Liver Tumor Board on "&objRS("ConfDate")&_
							        vbCrlf&"Note: "&objRS("TreatmtPlan")
    							    
							        myMail.To=objRS3("Email")
							        myMail.Send
					                
							        set myMail=nothing  
							    
							    End If
							End if
							
							objRS3.Close
							Set objRS3 = Nothing
							
    	                    


							
	  
	    
	    Else			%>
				<form action="LiverTumorSummary.asp?ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type=submit name=btnSubmit value="SEND" >
		        
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>						
				
				<%
	    End If	
	        
	    		response.write note%>					
				

				 <%
				'Close and dereference database objects
				
				objRS1.Close
						Set objRS1 = Nothing
					UserRS.Close
					Set UserRS=Nothing
					objRS4.Close
		            Set objRS4 = Nothing
		            
		           	            
					objRS.Close
					Set objRS = Nothing
					
					oConn.Close
					Set oConn = Nothing
			        %>
					</p>

	</body>

</html>
