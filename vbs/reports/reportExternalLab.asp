		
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
					Dim oConn
					Dim objCmd1
					Dim strValues
					Dim patno
					Dim strSQL
					Dim note
					Dim MRN
					Dim objRS2
					Dim objRS4
					dim UserRS
					Dim objParm
					Dim adCmdText
					Dim UserRS1
					
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function	

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					
										
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                    adCmdText = 1
                    
							
					 Set objRS = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					objRS.Open strSQL, oConn,1 , 3

					
				If Request.Form("NewAction") = "SEND Note"  Then
				
				    If Len(Request.Form("txtComment"))>0 then
				    'insert the comment into the Communications
				    'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date() & "' "
					
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(userRS1("EmployeeID")) & "' "
				
					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "
					
					strInsert = strInsert & ", Message"
					strValues = strValues &", 'External labs sent to ORCA/Mind. "&Cstr(newstr(Request.Form("txtComment")))&".' "
				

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
				    End If
				    
				    note = Request.Form("txtSaveNote")
				    note = note & "<br><br>Comments: "&Request.Form("txtComment")
				    note = note &"<br><br><br><b>Signature Line</b>"
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							If objRS("PatientType")="Infectious Disease" then
							note = note &"<br>Division of Allergy and Infectious Diseases<br>Box 356423"	
							ELse
							note = note &"<br>Transplant Services<br>Box 356174"	
							End If			
						note = note & "</html>"
				        
				     patno = "U" & Replace(objRS("HospitalNum"),"-","")&"_"&Request.QueryString("ID")
				    If objRS("PatientType")="Infectious Disease" then
				    saveNote Mid(patno,1,8),note,"IDOUTP^flex","3-Infect Dis",date(),"","","","","",""
				    Else
				    saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",date(),"","","","","",""
				    End If
				    
				    'response.write note
				
		        End if%>
		
					<form action="reportExternalLab.asp?ID=<%=Request.QueryString("ID")%>&&LDate=<%=Request.QueryString("LDate")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO MINDSCAPE</b></font>
							<input type=submit name="NewAction" value="SEND Note" ID="Submit16">
					<br><br>	
					
				<%	
						
						note = "<html>"
						
						note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
						If objRS("PatientType")="Infectious Disease" then 
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Infectious Disease - Outpatient Record"
						Else
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
						End If
						note = note & "<br>Service Date: "&Date()
						note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date

						
						
					    note = note &"<br>"
						note = note &"<br>"
					    
					    
						
						 Set objRS2 = oConn.Execute("Select maxDt=isnull(max(LabDate),'1/1/1900') From LabValues Where LabNum between 1 and 192  and PatientID = "&Request.QueryString("ID"))
		              
						    
                        Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate= '"&Request.QueryString("LDate")&"' " , oConn, 1, 3
  
                    If not objRS4.EOF then
                    note = note &"<br>Outside labs received" 
                    if len(objRS4("LabFrom"))>0 then 
                    note = note &" from "&objRS4("LabFrom")
                    End If
                    note = note &" on "& objRS4("LabDate")&"."
                    End If
						Do While not objRS4.EOF
						
						
							note = note &"<br>"&objRS4("LabType")&": "
							if ISNumeric(objRS4("LabValue")) then
							note = note &Round(objRS4("LabValue"),2)
							else
							note = note &objRS4("LabValue")
							End If
							objRS4.MoveNext
							Loop
						objRS4.Close
					    Set objRS4 = Nothing
						
					 Set objRS4 = Server.CreateObject("ADODB.Recordset")
					 objRS4.Open "Select * From LabValueOther Where PatientID="&Request.QueryString("ID")&" and LabDate= '"&objRS2("maxDt")&"' " , oConn, 1, 3
  	                 Do While not objRS4.EOF
						
						
							note = note &"<br>"&objRS4("Type")&": "
							
							note = note &objRS4("Result")
							
							objRS4.MoveNext
							Loop
  	
  	                  objRS4.Close
					  Set objRS4 = Nothing
												
												
	                    response.write note%>
	                    
	                    <br /><br />
	                    Comments:<br /><textarea rows=3 cols=100 name="txtComment"></textarea>
	                    
	                    <br><br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>
						<br>________________________________________________
						<br>By: <%=userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")%>
						<%If objRS("PatientType")="Infectious Disease" then %>
						<br>Division of Allergy and Infectious Diseases<br>Box 356423	
						<%else %>
						<br>Transplant Services<br>Box 356174
						<%end if %>		
						
	
	    
	
    <input type="hidden" name="txtSaveNote" value="<%=note%>" ID="Hidden1">
				</form>
		
	<%
					
				
				'Close and dereference database objects

                    'Close and dereference database objects
							
					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					
					UserRS.Close
	                Set UserRS = Nothing
	                UserRS1.Close
	                Set UserRS1 = Nothing
					
				
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>

			
			