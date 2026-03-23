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



					<p>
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
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim RecCMV
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					 adCmdText = 1

                   
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
	                
	                
	                  'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Letter sent' "
					
					strInsert = strInsert & ", Message"
					 strValues = strValues &", 'Reminder letter to patient for overdue FU labs.' "
					 
					 'Create the command object
					Set objCmd1 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd1.ActiveConnection = oConn
					objCmd1.CommandText = strInsert &") "& strValues &")"
					objCmd1.CommandType = adCmdText

					'Execute the command
					objCmd1.Execute

					'Close and dereference database objects
					Set objCmd1 = Nothing   
	                
		           

' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterTxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from Attendings Where UPIN='"&objRS("SurgeonUPIN")&"' ", Oconn, 1, 3
		    
			
				%>
				<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
	<%		
						
						note = "<html>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")&", "
						note = note &"<br>"&objRS("Address")
					    note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "
						If objRS("Gender")="M" then 
						note = note &"Mr. " 
						else 
						note = note &"Ms. "
						End If
						
						note = note &objRS("LastName")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>In reviewing your medical record, it has come to our attention you are past due for your lab testing. Your transplant team needs to have your blood test results in order to continue monitoring how well your graft is working, and make appropriate recommendations for medications and lab frequency. Please have your lab draw completed within the next week."
						note = note &"<br>"
						note = note &"<br>We have enclosed a new standing lab order. The following lab tests need to be performed: complete blood count (CBC), complete metabolic panel (CMP), magnesium, phosphate, and your rejection medication level. The rejection medication level must be drawn 12 hours after your night-time dose and before your morning dose (12 hour trough level)."
						note = note &"<br>"
						note = note &"<br>Your nurse coordinator will contact you with any recommended changes to your medication dosages once the results are reviewed by your transplant physician."
						note = note &"<br>"
						note = note &"<br>If you have had recent laboratory testing which has not been received by our center, please let us know at "&objRS("Phone")&", so that we can work together to obtain these results. "
						note = note &"<br>"
						note = note &"<br>Please contact us if you have any questions or concerns."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						
						note = note &"<br>Dr. "&objRS2("FullName")
						note = note &"<br>Transplant Nephrologist"
						note = note &"<br>University of Washington Medical Center"
						note = note &"<br>"
						note = note &"<br>"
						
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS("HospitalNum")&")"
						note = note &"<br>"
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
						
							

							note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if Len(objRS1("Address1"))>0 then 
							note = note &"<br>"&objRS1("Address1")
							End If
							if Len(objRS1("Address2"))>0 then 
							note = note &"<br>"&objRS1("Address2")
							End If
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
							note = note &"<br>"
							
							
							objRS1.MoveNext
							Loop
                            'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
						
	    
	        
	    		response.write note%>					
						
						
				

				 <%
				'Close and dereference database objects
					
					objRS4.Close
		            Set objRS4 = Nothing
		            
		            objRS2.Close
		            Set objRS2 = Nothing
		            
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			        %>
					</p>

	</body>

</html>
