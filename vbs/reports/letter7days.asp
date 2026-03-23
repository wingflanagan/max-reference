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
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objUser
					Dim note
					Dim patno

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					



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
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.Form("txtRefID")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>
					
					</p>
					    <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						

					<%If objRS("Organ")="Liver" then%>
						<p>
						<br>
						<br>
						<br>
						<br>
						<br><br><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
					<p>
						<br>Our clinic has received a referral from Dr. <%=objRS("ReferrerLName")%>. Please call 206-598-2217 to schedule an appointment. We would appreciate a reply within 7 days of receipt of this letter.
						
						<br>
						
						<br>If our services are no longer necessary, or the medical condition has resolved, we would still appreciate a telephone call in order to update our records. If you have already made this appointment, please disregard this reminder.
						<br> 
						<br>
						Your provider feels that this appointment is an important part of your health care. We would be happy to answer any questions or concerns you may have.
						<br>					
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Charles Calhoun
						<br>Program Coordinator
						<br>UWMC Liver Care Services
					
				<%Else
						 note = "<html>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"&objRS("Address")&" "&objRS("Address2")
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")
						note = note &"<br>"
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
						note = note &"<p>"	
						
						note = note &"<br>The Kidney Care Service has received a referral from Dr. "&objRS("ReferrerLName")&", on "&objRS("ReferralDate")&". We have attempted to contact you by phone, however we have not been able to reach you."
						note = note &"<br >"
						note = note &"<br >Please contact "&objUser("EmployFname")&" "&objUser("EmployLname")&", Referral Coordinator, at "&objUser("Phone")&", to schedule your new appointment. We would appreciate a response from you within seven (7) days upon receipt of this letter. If we do not hear from you, we will notify Dr. "&objRS("ReferrerLName")&" that we are unable to schedule you for an appointment at this time."
						note = note &"<br>"
						
						note = note &"<br >"
						note = note &"Your provider feels that this appointment is an important part of your health care. We would be happy to answer any questions or concerns you may have."
						note = note &"<br>"				
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						
						If objRS("NephrologyOnly") then 
						note = note &"<br><i>Kidney Care Team</i>"
						else
						note = note &"<br><i>Kidney Transplant Team</i>"
						end If 
						note = note &"<br><i>University of Washington Medical </i>"
						note = note &"<br />"
						note = note &"<br />"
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
		         	         
	                	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
	                	   
	                	    note = "<br>"&objRS("LastName")&", "& objRS("FirstName")&" "&patno
	                	    note = note &"<br>Letter Authenticated"
	                	    note = note &"<br>Service Date: "&Date
	                	    note = note &"<br>MAX Note Authenticated by "&objUser("EmployFname")&" "&objUser("EmployLname")&" on "&Date
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Update Letter</b>"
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
				        <form action="letter7days.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
		                <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		                <input type=submit name=btnSubmit value="SEND" >
		                  <br /><br />
		                 <input type=submit name=btnSubmit value="Print Preview" >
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

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
