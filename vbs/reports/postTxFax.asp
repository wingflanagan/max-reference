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
					Dim objRS3
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objCmd1
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objRS4
					Dim note
					note = ""
					Dim patno
					Dim dialysisCenter
					dialysisCenter = ""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


                    Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin = '" &Session("user_id")& "' ", Oconn, 1, 3
	                
	                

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

					If not objRS.EOF then
					
					 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	                objRS1.Open "Select * from Physicians Where PhysicianID='"&Request.Form("txtMDID")&"' ", Oconn, 1, 3%>
						</p>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<p>
						<%
						note = "<html>"
						note = note &"<font size=+3>CONFIDENTIAL</font><br><font size=+2>TRANSPLANT SERVICES<br>1959 NE Pacific Street, "
								if objRS("Organ")="Liver" then
								note = note &"Box 356175"
								 else
								note = note &"Box 356174"
								end if 
								note = note &"<br>Seattle, WA 98195</font>"
						
						note = note &"<hr size=5 color=black>"
						note = note &"<center><font face=Arial size=+3><b>Facsimile Cover Sheet</b></font></center>"
						
						note = note &"<br>"
						note = note &"<table border=0 cellpadding=0 cellspacing=0 width=100% >"
						note = note &"<tr><td ><font size=+1>To: "&objRS1("FName")&" "& objRS1("LName")
						if len(objRS1("Prefixe"))>0 then note = note &", "&objRS1("Prefixe") else note = note &", MD"
						note = note &"</td>"
						
						
						note = note &"<td ><font size=+1>From: "&objRS4("EmployFName")&" "& objRS4("EmployLName")&", "&objRS4("Prefixe")&"</td>"
						note = note &"</tr>"
						note = note &"<tr><td ><font size=+1><br>Organization: "&objRS1("Address1")&" "&objRS1("Address2")&"</td>"
						note = note &"<td ><font size=+1><br>Phone: "&objRS4("Phone")&"</td>"
						note = note &"</tr>"
						note = note &"<tr>"
						note = note &"<td><font size=+1><br>Phone: "&objRS1("Phone")&"</td>"
						note = note &"<td><font size=+1><br>Fax: "
						if objRS4.EOF then note = note &objRS("Fax") else note = note &objRS4("Fax")
						note = note &"</td>"
						note = note &"</tr>"
						note = note &"<tr>"
						note = note &"<td><font size=+1><br>Fax: "&objRS1("Fax")&"</td>"
						note = note &"<td><font size=+1><br>Email: "&objRS4("Email")&"</td>"
						note = note &"</tr>"
						note = note &"<tr><td width='50%'><font size=+1><br>Date: "&Date&"</td>"
						note = note &"<td width='50%'><font size=+1><br>Pages: 1</td>"
						note = note &"</tr>"
						
						 Set objRS2 =  Server.CreateObject("ADODB.Recordset")
	                       objRS2.Open "Select * from qDialysis Where ReferralID='"&objRS("ReferralID")&"' ", Oconn, 1, 3
						if not objRS2.EOF then 
						if  Len(objRS2("Center"))>0 then 
						dialysisCenter = objRS2("Center")
						note = note &"<tr><td colspan=2><font size=+1><br />CC: "&objRS2("Center") 
						                                note = note &"<br />FAX:  "&objRS2("Fax")&"</td></tr>"
						
						End If
						end If 
						objRS2.Close
					    Set objRS2 = Nothing
						
						note = note &"<tr><td colspan=2><font size=+1><br>Regarding Patient: "&objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("LastName")&", DOB: "&objRS("DOB")&", U#: "&objRS("HospitalNum")&"</b></td>"
							
						note = note &"</tr>"
						note = note &"</table>"
						
						note = note &"<br><br>"
						note = note &"<center><p><b>Transplant Notification</b></p></center>"
						note = note &"<p>Your patient, "&objRS("FirstName")&" "& objRS("LastName")&", received a "
							If Len(objRS("LiverType"))>0  then
							note = note &"Liver "&objRS("LiverType")
							End If
							If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
							note = note &"Kidney "&objRS("KidneyType")&"/Pancreas "& objRS("PancreasType")
                            ElseIf Len(objRS("KidneyType"))>0 Then 
							note = note &"Kidney "&objRS("KidneyType")
							ElseIf Len(objRS("PancreasType"))>0 Then 
							note = note &"Pancreas "& objRS("PancreasType")
							End If
              

						note = note &" transplant on "&objRS("TxDate")&". The total ischemic time for "
						If Len(objRS("LiverType"))>0  then
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select LTotalIschemiaTime From TxLClinical Where TxID="&Request.Form("txtTxID")&" " , oConn, 1, 3
						note = note &"the liver was "&objRS3("LTotalIschemiaTime")
						objRS3.Close
						Set objRS3 = Nothing
						End If
						If Len(objRS("KidneyType"))>0  And Len(objRS("PancreasType"))>0 Then
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select PTotalIschemiaTime From TxPClinical Where TxID="&Request.Form("txtTxID")&" " , oConn, 1, 3
						note = note &"the pancreas was "&objRS3("PTotalIschemiaTime")
							Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select KTotalIschemiaTime From TxKClinical Where TxID="&Request.Form("txtTxID")&" " , oConn, 1, 3
						note = note &"and the kidney was "&objRS2("KTotalIschemiaTime")
						objRS3.Close
						Set objRS3 = Nothing
						objRS2.Close
						Set objRS2 = Nothing

							ElseIf Len(objRS("KidneyType"))>0 Then
							Set objRS2 = Server.CreateObject("ADODB.Recordset")
							objRS2.Open "Select KTotalIschemiaTime From TxKClinical Where TxID="&Request.Form("txtTxID")&" " , oConn, 1, 3
						note = note &"the kidney was "&objRS2("KTotalIschemiaTime")
							objRS2.Close
						    Set objRS2 = Nothing

							ElseIf Len(objRS("PancreasType"))>0 Then
							Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select PTotalIschemiaTime From TxPClinical Where TxID="&Request.Form("txtTxID")&" " , oConn, 1, 3
						note = note &"the pancreas was "&objRS3("PTotalIschemiaTime")
							objRS3.Close
						Set objRS3 = Nothing
						End If

						note = note &"."
						note = note &"<br>"
						note = note &"<br>If you have immediate questions or concerns, please do not hesitate to contact us."
						note = note &"<br>"
						note = note &"<br>Thank you again for referring "&objRS("FirstName")&" "& objRS("LastName")&" to our transplant program. We are pleased to have been able to contribute to their care."
					note = note &"<br>"
					note = note &"<hr>"
					
					note = note &"<br>"
					note = note &"<br>"
					note = note &"<table border=1 >"
					note = note &"<tr><td>"
					note = note &"<font size=-2>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not	the intended recipient you are hereby notified that any disclosure, copying or distribution od this information is STRICTLY prohibited. If you have received this facsimile commuication in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile. <br><br><b>To the extent that</b>Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.	In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except aith specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose."
					note = note &"</td></tr>"
								
					note = note &"</table>	"
	
	
	
					
				%>
			
			<%If Request.Form("btnSubmit") = "SEND" Then
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""	
		        
		        'response.write request.form("txtNote")
		        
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
					strValues = strValues &", '"& Cstr(objRS4("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "
					
					If Len(dialysisCenter)>0 then
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Faxed transplant notification letter to outside provider: "&objRS1("FName")&" "& objRS1("LName")&" and to "&dialysisCenter&".' "
					Else
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Faxed transplant notification letter to outside provider: "&objRS1("FName")&" "& objRS1("LName")&".' "
					End If					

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
					
					'Check if this txID is already added in STFUCheck table
			                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
			                        objRS2.Open "Select * from STFUCheck where TxID = '"&Request.Form("txtTxID")&"'   ", oConn, 1, 3
                                                
                                    If objRS2.EOF then
                    		   
		                            'Insert next due labs record
                                    strInsert = "Insert into STFUCheck (PatientID, TxID"
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(Request.Form("txtTxID"))&"' "
                               
                                    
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

					
					'Start building the SQL string to update STFUCheck table
					strSQL = "UPDATE STFUCheck SET "

					'Add the value to the SQL string
					strSQL = strSQL & " MDNotified = 1 "
				
					'Set the Where clause
					strSQL = strSQL & " Where (TxID ='" &Request.Form("txtTxID")&"') "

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
					    
		        
		     Else%>   
				
				<form action="postTxFax.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
		    	<input type="hidden" name="txtMDID" value=<%=Request.Form("txtMDID")%> >
			    <input type="hidden" name="Action" value="Update" ID="Hidden2">
			   
		        <input type=submit name=btnSubmit value="SEND" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>

				<%response.write note%>

               <%End if
               
               
						
				   objRS1.Close
					Set objRS1 = Nothing
               
               
          End If      
				'Close and dereference database objects
                    objRS4.Close
					Set objRS4 = Nothing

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
