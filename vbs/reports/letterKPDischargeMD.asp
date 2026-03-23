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

                     Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeID='"&Request.Form("txtNurseID")&"' ", Oconn, 1, 3
	                
	                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                objRS2.Open "Select * from qPhysicians Where PatientID="&Request.QueryString("ID")&" and PhysicianID='"&Request.Form("txtMDID")&"' ", Oconn, 1, 3
		    
		            adCmdText = 1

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
						note = note &FormatDateTime(Request.Form("txtDate"),1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS2("FName")&" "& objRS2("LName")&", "
						if Len(objRS2("Prefixe"))>0 then 
						note = note &objRS2("Prefixe") 
						else 
						note = note &"MD"
						End If
						If Len(objRS2("Address1"))>0 then
						note = note &"<br>"&objRS2("Address1")
						End If
						
						note = note &"<br>"&objRS2("Address2")
						note = note &"<br>"&objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"Re: "&objRS("FirstName")&" "& objRS("LastName")&" DOB: "&objRS("DOB")
						note = note &"<br>U"&objRS("HospitalNum")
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
						note = note &"<br>Thank you for accepting post transplant return of "
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else 
						note = note &"Ms. "
						End If
						note = note &objRS("FirstName")&" "& objRS("LastName")&" . Enclosed, please find our current immunosuppression protocol and UWMC transplant records including a current list of medications and lab results."
						note = note &"<br>"
						note = note &"<br>Please send me ongoing lab and progress notes, so we may be compliant with UNOS requirements. Please fax to "&objRS4("EmployFName")&" "&objRS4("EmployLName")&", "&objRS4("Prefixe")&" at "&objRS4("Fax")&"."
						note = note &"<br>"
						note = note &"<br>Again, please do not hesitate to contact us if you have any questions regarding "
						
						If objRS("Gender")="M" then 
						note = note &"Mr. "
						else 
						note = note &"Ms. "
						End If
						note = note &objRS("LastName")&"'s care or issues regarding transplantation.  I look forward to partnering with you in caring for your patient."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Thank you for allowing us to participate in the care of this patient."
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS4("EmployFName")&" "&objRS4("EmployLName")&", "&objRS4("Prefixe")
						note = note &"<br>Clinical Transplant Coordinator"
						note = note &"<br>Phone "&objRS4("Phone")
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
						
							If objRS1("PhysicianID")<>Cint(Request.Form("txtMDID")) then

							note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if Len(objRS1("Address1"))>0 then 
							note = note &"<br>"&objRS1("Address1")
							End If
							if Len(objRS1("Address2"))>0 then 
							note = note &"<br>"&objRS1("Address2")
							End If
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
							note = note &"<br>"
							
							ENd If
							objRS1.MoveNext
							Loop
                            'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing
						
	    If Request.Form("btnSubmit") = "SEND" Then 
	
	         	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"PANELSMRY^flex","Transplant Services",Request.Form("txtDate"),"","","","","",""		
		        
		                strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Tx Discharge letter','"&Request.Form("txtDate")&"', '"& Cstr(UserRS("UserName"))&"'  "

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
	    
	    ElseIf Request.Form("btnSubmit") = "Print Preview" Then 
	    
	    Else			%>
				<form action="letterKPDischargeMD.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
			     <input type="hidden" name="txtMDID" value=<%=Request.Form("txtMDID")%> >
			     <input type="hidden" name="txtNurseID" value=<%=Request.Form("txtNurseID")%> >
		        <input type=submit name=btnSubmit value="SEND" >
		        <br /><br />
		        <input type=submit name=btnSubmit value="Print Preview" >
		        <input type=hidden name="txtDate" value="<%=Request.Form("txtDate")%>" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>						
				
				<%
	    End If	
	        
	    		response.write note%>					
						
						
				

				 <%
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
