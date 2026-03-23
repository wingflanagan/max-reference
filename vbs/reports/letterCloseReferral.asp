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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<%=FormatDateTime(Date,1)%>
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
						<%if objRS("NotSeenIns") then%>
						<br>The Liver Care Clinic has received a referral from Dr. <%=objRS("ReferrerLName")%>, on <%=objRS("ReferralDate")%>. After verifying your insurance coverage, we have been notified that UWMC is not a contracted facility with your plan and that you would not have medical coverage under your insurance
						for transplant related services we would be providing to you. We have also notified Dr. <%=objRS("ReferrerLName")%>.
						<br />
						<br />Please contact Diana Rodriguez, Transplant Financial Counselor, at 206-598-6083, if you have any questions regarding this matter.
						<%end if %>
						<%If objRS("NotSeenDeclined") then %>
						<br>The Liver Care Clinic has received a referral from Dr. <%=objRS("ReferrerLName")%>, on <%=objRS("ReferralDate")%>. This is to notify you that we closed this referral since you declined to be seen at our clinic. If you wish to be re-referred, please contact Dr. <%=objRS("ReferrerLName")%>, as your doctor has also been notified that your referral is now closed.
						<%end if %>
						<%If objRS("NotSeenUnreached") then %>
						<br>The Liver Care Clinic has received a referral from Dr. <%=objRS("ReferrerLName")%>, on <%=objRS("ReferralDate")%>. This is to notify you that we attempted to contact you by phone several times, but have not heard back from you. Unfortunately, we will need to close
						the referral at this time. If you wish to be re-referred, please contact Dr. <%=objRS("ReferrerLName")%>, as your doctor has also been notified that your referral is now closed.
						<%end If %>
						<br>
						
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><i>Scott W. Biggins, MD</i>
						<br><i>Director, Liver Care Line</i>
						<br><i>Chief, Hepatology</i>
						<br><i>University of Washington Medical Center</i>
						<br />
						<br />
						<br />
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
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
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>		
						
					
				<%Else%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%" ><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
							<td width="30%" ></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
						<%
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
						if objRS("KPNotSeenInsurance") then
						note = note &"<br>The Kidney Care Service has received a referral from Dr. "&objRS("ReferrerLName")&", on "&objRS("ReferralDate")&". After verifying your insurance coverage, we have been notified that UWMC is not a contracted facility with your plan and that you would not have medical coverage under your insurance	for transplant related services we would be providing to you. We have also notified Dr. "&objRS("ReferrerLName")&"."
						end if 
						If objRS("KPNotSeenDeclined") then 
						note = note &"<br>The Kidney Care Service has received a referral from Dr. "&objRS("ReferrerLName")&", on "&objRS("ReferralDate")&". This is to notify you that we closed this referral since you declined to be seen at our clinic. If you wish to be re-referred, please contact Dr. "&objRS("ReferrerLName")&", as your doctor has also been notified that your referral is now closed."
						end if 
						If objRS("KPNotSeenUnreached") then 
						note = note &"<br>The Kidney Care Service has received a referral from Dr. "&objRS("ReferrerLName")&", on "&objRS("ReferralDate")&". This is to notify you that we attempted to contact you by phone several times, but have not heard back from you. Unfortunately, we will need to close the referral at this time. If you wish to be re-referred, please contact Dr. "&objRS("ReferrerLName")&", as your doctor has also been notified that your referral is now closed."
						end If 
						note = note &"<br>"
						note = note &"<br>Please contact "&objUser("EmployFname")&" "&objUser("EmployLname")&", Referral Coordinator, at "&objUser("Phone")&", if you have any questions regarding this matter."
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
						note = note &"<br><i>University of Washington Medical Center</i>"
						note = note &"<br />"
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
							
							Set objRS1 = Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select * From qDialysis Where ReferralID="&Request.QueryString("Referral")&" " , oConn, 1, 3
							
							If Not objRS1.EOF then
							        note = note &"<br>"
								    note = note &"<br>"&objRS1("Center")
								    note = note &"<br>"&objRS1("Address")
									note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
									note = note &"<br>"&objRS1("Comments")
							
							End If
							
							objRS1.Close
							Set objRS1 = Nothing
							
							
							
					    If Request.Form("btnSubmit") = "SEND" Then 
		         	         
	                	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
	                	   
	                	    note = "<br>"&objRS("LastName")&", "& objRS("FirstName")&" "&patno
	                	    note = note &"<br>Letter Authenticated"
	                	    note = note &"<br>Service Date: "&Date
	                	    note = note &"<br>MAX Note Authenticated by "&objUser("EmployFname")&" "&objUser("EmployLname")&" on "&Date
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Unable to Contact Letter</b>"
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
				        <form action="letterCloseReferral.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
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
