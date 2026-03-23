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
					Dim patno
					Dim adParamInput
					Dim objUser
					Dim objRS3
					Dim note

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

					Set objRS = objCmd3.Execute

				If objRS("Organ")="Liver" then%>
						
					
				<%Else%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<hr>
						<p>
						<%
						
						 Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select FullName, NameTitle  from Attendings where UPIN = '"&objRS("ClinicSurgeonUPIN")&"' ", Oconn, 1, 3
						
						note = "<html>"
						
						note = note &"<center><p>Patient Appointment Reminder<br>University of Washington Medical Center</center>"
						note = note &"<p>"
						note = note &"<br>"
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
						note = note &"<br>"
						note = note &"<table border=1 width='100%' >"
						note = note &"<tr><td>APPOINTMENT INFORMATION</td></tr>"
						note = note &"</table>"
						note = note &"<table>"
						note = note &"<tr><td><b>DATE & TIME: </b></td>"
						note = note &"<td><b>"&FormatDateTime(objRS("ClinicAppointDate"),1)&" at "&objRS("ClinicAppointStart")&"</b></td>"
						note = note &"</tr>"
						note = note &"<tr valign=top ><td><b>Provider & Clinic: </b></td>"
						note = note &"<td><b>"&objRS3("FullName")&", "&objRS3("NameTitle")&"<br>UWMC KIDNEY/PANCREAS TRANSPLANT<br>1959 NE Pacific Street, BOX 356174<br>Seattle, WA 98195<br>UWMC, Main Floor, Medical Specialties Clinic</b></td>"
						note = note &"</tr>"
						note = note &"</table>"
						note = note &"<br>"
						note = note &"<br>Important Information:"	
						note = note &"<ul>"
						note = note &"<li><b>Please arrive 15 minutes early to check in,</b> unless otherwise instructed.</li>"
						note = note &"<li>If you need to <b>cancel or reschedule</b> this appointment, please call Melissa Foo at least 24 hours before your appointment at 206-598-3882.</li>"
						note = note &"<li>If you are going to be <b>late</b>, please call the clinic at 206-598-4615, option 8; Your appointment may need to be rescheduled. </li>"
						note = note &"<li>Call one of our nurses at 206-598-6994 prior to your visit if you have a fever or flu-like illness or respiratory illness.</li>"
						note = note &"<li>Please make childcare arrangements or bring another responsible person to watch young children.</li>"
						note = note &"<li><i>If your insurance information has changed, please call registration at 206-598-4388, option 1.</i></li>"
						note = note &"</ul>"
						note = note &"<table border=1 width='100%' >"
						note = note &"<tr><td>PLEASE BRING THE FOLLOWING TO YOUR APPOINTMENT</td></tr>"
						note = note &"</table>"	
						note = note &"<ul>"
						note = note &"<li>Photo identification.</li>"
						note = note &"<li>Your insurance card, Medicare card and/or DSHS coupon.</li>"
						note = note &"<li>If you have a co-payment with your insurance, please bring your co-payment to your appointment. Checks or credit cards are accepted forms of payment,</li>"
						note = note &"<li>Any forms that you need the clinic to fill out and any forms that the clinic has mailed to you.</li>"
						note = note &"<li>All medications that you are currently taking, in their original bottles, or an accurate list and the dosage. This includes over-the-counter drugs such as herbs, vitamins and pain medications.</li>"
						note = note &"</ul>"
							
							objRS3.Close
					    Set objRS3 = Nothing
							
					    If Request.Form("btnSubmit") = "SEND" Then 
		         	         
	                	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
	                	   
	                	    note = "<br>"&objRS("LastName")&", "& objRS("FirstName")&" "&patno
	                	    note = note &"<br>Letter Authenticated"
	                	    note = note &"<br>Service Date: "&Date
	                	    note = note &"<br>MAX Note Authenticated by "&objUser("EmployFname")&" "&objUser("EmployLname")&" on "&Date
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Reminder Letter</b>"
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
				        <form action="letterClinicReminder.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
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
