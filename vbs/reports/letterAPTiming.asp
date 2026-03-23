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
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim objRS2
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim objParm
					Dim note
					Dim UserRS
					Dim objRS4
					Dim patno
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

                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&Session("user_id")&"' ", Oconn, 1, 3
	                
	                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring='1' ", Oconn, 1, 3
		
                    
                    adCmdText = 1
' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
				
	<%		                note = "<html>"
	                        note = note &FormatDateTime(Date,1)
						    note = note &"<br>"
							note = note &"<br>"
							note = note &"<br>"
						    note = note &"<br>"
							note = note &"<br>"&objRS2("FName")&" "&objRS2("LName")&", "&objRS2("Prefixe")
							if Len(objRS2("Address1"))>0 then 
							note = note &"<br>"&objRS2("Address1")
							End If
							if Len(objRS2("Address2"))>0 then 
							note = note &"<br>"&objRS2("Address2")
							End If
							note = note &"<br>"&objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")
							note = note &"<br>"
							
							
                           
						
																	
					    note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						
						note = note &"<br>Re: "&objRS("FirstName")&" "& objRS("LastName")&", DOB: "&objRS("DOB")
						note = note &"<br>U"&objRS("HospitalNum")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "&objRS2("FName")&" "& objRS2("LName")&", " 
						if Len(objRS2("Prefixe"))>0 then 
						note = note &objRS2("Prefixe") 
						else 
						note = note &"MD"
						End If
						note = note &"<br>"
					
						note = note &"<br>"
						
						
						note = note &"<br>This letter is to inform you that our mutual patient has completed the evaluation process for liver transplantation and "
						
						If objRS("Gender")="M" then 
						note = note &"his "
						else 
						note = note &"her "
						End If
						note = note &"candidacy has been approved. Due to "
						If objRS("Gender")="M" then 
						note = note &"his "
						else 
						note = note &"her "
						End If
						  
						note = note &"low MELD score we will continue following the patient until the appropriate time to actively list."
						note = note &"<br>"
						note = note &"<br>If you have any questions please do not hesitate to call or write."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Stephanie Hager RN, CCTN"
						note = note &"<br>UWMC Liver Transplant"
						note = note &"<br>1959 NE Pacific Street"
						note = note &"<br>Seattle, WA 98195"
						note = note &"<br>Phone 206-598-0554"
						note = note &"<br>Fax 206-598-5334"
										       
						
						
				
	    If Request.Form("btnSubmit") = "SEND" Then 
	
	            response.write request.Form("txtNote")
	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""		
		      
		                
	    Else			%>
				<form action="letterAPTiming.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		        <input type=submit name=btnSubmit value="SEND" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>						
				
				<%response.write note
	    End If	
	        
	    		
	
   
				'Close and dereference database objects
					UserRS.Close
					Set UserRS=Nothing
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
