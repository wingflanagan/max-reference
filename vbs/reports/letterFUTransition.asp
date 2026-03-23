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
					Dim objCmd3
					Dim oConn
					Dim objCmd1
					Dim strValues
					Dim objParm1
					Dim strSQL
					Dim note
					Dim strSQL1
					Dim patno
					Dim objRS1
					Dim objRS4
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objUser

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployeeID, EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
			If Len(Request.Form("txtTxID"))>0 then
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
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeID='"&Request.Form("txtNurseID")&"' ", Oconn, 1, 3
								

					If Len(objRS("LiverType"))>0 then 
					
					Else%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<%note = "<html>"
						note = note &"<p>"
						note = note &"<br>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br><font size=+1>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"&objRS("Address")&" "&objRS("Address2")
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")
						note = note &"<br>"
						note = note &"<br>"
						
							note = note &"<br>Dear "
						If objRS("Gender")="M" then 
						note = note &"Mr. " 
						elseif objRS("Gender")="F" then  
						note = note &"Ms. "
						end If
						note = note &objRS("LastName")&","
						note = note &"<br>"
						
						note = note &"<br /><b>I would like to introduce myself. I am "&objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")&" and I will be your Transplant Coordinator now that you are over a year from transplant.</b>"
						note = note &"<br>"
						note = note &"<br />I will be a partner in your transplant care by communicating with you and your Primary Nephrologist regarding:"
						note = note &"<ul>"
						note = note &"<li><font size=+1>Medicine changes your Transplant Nephrologist may recommend.</li>"
						note = note &"<li><font size=+1>Requesting & Forwarding your current medical records from/to your physician.</li>"
						note = note &"<li><font size=+1>Addressing any acute transplant issues that may arise.</li>"
						note = note &"</ul>"
						note = note &"<p><font size=+1>I will coordinate your return visit(s), at 1 year or 2 years, or as requested by your Transplant Nephrologist. We are a specialty consult service and will focus on keeping your transplant in optimal condition."
						note = note &"<br />"
						note = note &"<br />Our scheduler will contact you for your appointment. Please anticipate receiving a packet of lab orders to be done at your local lab. Current transplant labs will streamline your appointment and allow your Transplant Nephrologist to provide you with complete comprehensive care."
						note = note &"<br />"
						note = note &"<br />We would greatly appreciate if you tell us when your address or contact numbers change. Also, please communicate with us if you change Nephrologist for your kidney care or have other health concerns."
						note = note &"<br />"
						note = note &"<br />We suggest you continue to contact your Primary (or local) Nephrologist for medication refills."
 						note = note &"<br />"
						note = note &"<br />Thank you for allowing me to help you with your transplant experience. I look forward in being a partner in your transplant care."
						 
						note = note &"<br>"
						note = note &"<br>"
						
					
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						
						note = note &"<br>"
						note = note &"<br>"&objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")&", Transplant Coordinator"
						note = note &"<br />Kidney/Pancreas Long Term Follow-up Clinic"
						note = note &"<br />Phone: "&objRS4("Phone")&" Fax: "&objRS4("Fax")
						note = note &"<br>"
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
							objParm1.Value = objRS("PatientID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF
								
								note = note &"<br>"
								note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if Len(objRS1("Address1"))>0 then 
								note = note &"<br>"&objRS1("Address1")
								End If
								if Len(objRS1("Address2"))>0 then 
								note = note &"<br>"&objRS1("Address2")
								End If
								note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
								
								objRS1.MoveNext
							    Loop
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	
							
							If Request.Form("btnSubmit") = "SEND" Then 
							
							'Post Communication note
		        'Set required variables
					adCmdText = 1
					
	                'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(objRS("PatientID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objUser("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "
					
					
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Mailed transplant coordinator transitioning letter to patient.' "
										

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
		         	         
	                	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
	                	   
	                	    note = "<br>"&objRS("LastName")&", "& objRS("FirstName")&" "&patno
	                	    note = note &"<br>Letter Authenticated"
	                	    note = note &"<br>Service Date: "&Date
	                	    note = note &"<br>MAX Note Authenticated by "&objUser("EmployFname")&" "&objUser("EmployLname")&" on "&Date
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Transitioning Care - Letter</b>"
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &request.form("txtNote")
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Signature Line</b>"
	                	    note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
	                	    note = note &"<br><br>________________________________________________"
			            	note = note &"<br>By: "&objUser("EmployLname")&", "&objUser("EmployFname")
	                	    note = note &"</html>"
	                	    
	                	   
	                	    
		                saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",Date,"","","","","",""		
		     			
					    ElseIf Request.Form("btnSubmit") = "Print Preview" Then 
	                             
	                    Else%>
				        <form action="letterFUTransition.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
		                <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		                <input type=submit name=btnSubmit value="SEND" >
		                  <br /><br />
		                 <input type=submit name=btnSubmit value="Print Preview" >
		                 <input type=hidden name="txtNurseID" value="<%=Request.Form("txtNurseID")%>" >
		                 <input type=hidden name="txtTxID" value="<%=Request.Form("txtTxID")%>" >
		                 <input type=hidden name="txtNote" value="<%=note%>" ></form>
                                <br><br>						
				
				            <% 
				            
				            End If	
	        
	    		            response.write note
						
						
					End If

				
				'Close and dereference database objects
                     objUSER.Close
					Set objUSER = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					
					objRS4.Close
					Set objRS4 = Nothing
			End If
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>

