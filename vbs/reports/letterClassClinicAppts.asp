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
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim strSQL2
					Dim objCmd2
					Dim objCmd1
					Dim objParm1
					Dim objRS
					Dim objCmd
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim objUser
					Dim patno
					Dim note
					Dim adParamInput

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
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
					    <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
				<%If objRS("Organ")="Liver" then%>			
						<%=Date%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
						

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
					
					    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select FullName, NameTitle  from Attendings where UPIN = '"&objRS("ClinicSurgeonUPIN")&"' ", Oconn, 1, 3
					
						note = note &"<br>This is your confirmation letter for your appointment for transplant evaluation. Before your appointment, please read the enclosed transplant manual and complete patient demographic form. Please return the demographic form to us as soon as possible in the self addressed envelope provided and bring all these materials with you to your appointment. In addition, you will need to review the four required program documents and be prepared to sign these when you come to your clinic. You are strongly encouraged to bring your primary support person (spouse/partner/friend and/or other family member) to this appointment. <b>For directions to the UW Medical Center, please see the section of the enclosed brochure labeled 'Maps and Directions'.</b>"
						note = note &"<br>"
						note = note &"<br>TRANSPLANT EDUCATION: You must watch the enclosed kidney/pancreas transplant patient education DVD. Please make sure to have your primary support person watch the DVD as well."
						note = note &"<br>"
						note = note &"<br>CLINIC APPOINTMENT: Your clinic appointment is scheduled for <b><u>"&FormatDateTime(objRS("ClinicAppointDate"),1)&" at "&objRS("ClinicAppointStart")&" with "&objRS3("FullName")&", "&objRS3("NameTitle")&"</b></u> in the Medical Specialties Clinic at the University of Washington Medical Center main hospital. Please arrive 15 minutes early and plan to stay until "&objRS("ClinicAppointEnd")&". You are encouraged to bring any potential living donors with you to this appointment. The Medical Specialties clinic is located on the 3rd floor (main floor) of the medical center next to Pharmacy and Blood Draw."
						
						note = note &"<br>"
						note = note &"<br>Smoking is a contraindication to transplantation. The UWMC is a smoke-free facility."
						note = note &"<br>"
						note = note &"<br>If you have questions about your appointment, call Melissa Foo at 206-598-3882."
						note = note &"<br>"
						note = note &"<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at 206-598-6994. The United Network for Organ Sharing (UNOS) provides a toll-free patient services line to help transplant candidates, recipients, and family members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361."

						note = note &"<br>"
						note = note &"<br>We look forward to meeting you."
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>The Kidney Transplant Team"
						note = note &"<br>UWMC Transplant Services"
						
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
	                	    note = note &"<br><b>Appointment Letter</b>"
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
				        <form action="letterClassClinicAppts.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
		                <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		                <input type=submit name=btnSubmit value="SEND" >
		                  <br /><br />
		                 <input type=submit name=btnSubmit value="Print Preview" >
		                 <input type=hidden name="txtNote" value="<%=note%>" ></form>
                                <br><br>						
				
				            <% 
				            
				            End If	
	        
	    		            response.write note
					    
					End If%>


				<%	End If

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
