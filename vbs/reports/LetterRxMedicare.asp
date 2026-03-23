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
					Dim objCmd1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objCmd3
					Dim objUser
					Dim oConn
					Dim strValues
					Dim objRS2Liver
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim patno
					Dim note
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set objUser =  Server.CreateObject("ADODB.Recordset")
	                objUser.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3		
	

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
			If Len(Request.Form("txtTxID"))>0 then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LettertxPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtTxID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select MedicareNum From Insurance Where PatientID="&Request.QueryString("ID")&" and Inactive=0  and Len(MedicareNum)>0 " , oConn, 1, 3
					
					
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select DischargeDate From InPatients Where PatientID="&Request.QueryString("ID")&" and Reason='Transplant'  and Program='Kidney/Pancreas' order by dischargeDate desc" , oConn, 1, 3
					
					Set objRS2Liver = Server.CreateObject("ADODB.Recordset")
					objRS2Liver.Open "Select DischargeDate From InPatients Where PatientID="&Request.QueryString("ID")&" and Reason='Transplant'  and Program='Liver' order by dischargeDate desc" , oConn, 1, 3
					
                    
					If not objRS.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
					<%If objRS("Organ")="Liver" then%>
					
					
	<%If Request.Form("Action") = "Update" Then
				    
				        note = "<html>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Re: Medicare request for Transplant documentation and need for immunosuppressive therapy"
						note = note &"<br />"
						note = note &"<br /><b>Patient Name: </b>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br /><b>DOB: </b>"&objRS("DOB")
						note = note &"<br /><b>Medicare #: </b>"
						if not objRS1.EOF then note = note &objRS1("MedicareNum")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>To Whom It May Concern:"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>I am writing to provide confirmation for the need for life-long treatment with the immunosuppressant drug required for the prevention of liver graft rejection."
						note = note &"<br />"
						
						note = note &"<ul>"
						note = note &"<li><b>Transplant Organ: </b>"&objRS("Organ")&"</li>"
						note = note &"<li><b>Transplant Facility: </b>University of Washington Medical Center</li>"
						note = note &"<li><b>Transplant Date: </b>"&objRS("TxDate")&"</li>"
						note = note &"<li><b>Discharge Date: </b>"&objRS2Liver("DischargeDate")&"</li>"
						note = note &"<li><b>Patient Diagnosis: </b>"&objRS("PrimDx")&" "&objRS("SecDx")
						note = note &"<br />Liver Transplant ICD Code Z94.4</li>"
						note = note &"<li><b>Medication Prescribed: </b>"
						
						
						If Len(Request.Form("txtPostMeds"))>0 then note = note &Replace(Request.Form("txtPostMeds"),vbCrLf,"<BR>")&"<br>"
						
						
						note = note &"</li>"
						note = note &"<li><b>Duration of condition: </b>Indefinite</li>"
						note = note &"<li><b>Prognosis: </b>Fair</li>"
						note = note &"<li><b>Patient's last UW Liver Transplant clinic visit: </b>"
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
					    objRS3.Open "Select VisitDate From FUVisits Where PatientID="&Request.QueryString("ID")&" and Program='Liver' order by VisitDate desc" , oConn, 1, 3
					    If not objRS3.EOF then
						    note = note &objRS3("VisitDate")
						End IF
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing 
						note = note &"<li><b>Patient's last labs: </b>"
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						    conn_mind.Open Session("conn_mind")
					

						Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')   order by LabDate desc")
                        Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select LabDate, LabFrom From LabValues Where PatientID="&Request.QueryString("ID")&"  order by LabDate desc" , oConn, 1, 3
					    
                        If not objRS3.EOF  and not objRS4.EOF then
                            If objRS3("LabDate")>objRS4("LabDate") then
						    note = note &objRS3("LabDate")&" at UWMC"
						    Else
						    note = note &objRS4("LabDate")&" at "&objRS4("LabFrom")
						    End If
						Elseif not objRS3.EOF then
						      note = note &objRS3("LabDate")&" at UWMC"
						Elseif not objRS4.EOF then    
						      note = note &objRS4("LabDate")&" at "&objRS4("LabFrom")
						End IF    
						
						'Close and dereference database objects
						
						objRS3.Close
						Set objRS3 = Nothing
						objRS4.Close
						Set objRS4 = Nothing
						conn_mind.Close
					    Set conn_mind = Nothing
						note = note &"</li>"
						
						
						note = note &"</ul>"
						note = note &"<br />"
						
						note = note &"<p>"
						note = note &"<br />Sincerely,"
						note = note &"<br />"
						
						note = note &"<br />Renuka Bhattacharya, M.D."
					    note = note &"<br />University of Washington Medical Center"
						note = note &"<br />Box 356175"
						note = note &"<br />Seattle, WA 98195"
						note = note &"<br />Phone: 206-598-4838"
						note = note &"<br />"
						note = note &"<br />"
						note = note &"<br />CC: UWMC Medical Records (U"&objRS("HospitalNum")&")"
						
						
					If Request.Form("btnSubmit") = "SEND" Then
	    	         patno = "U" & Replace(objRS("HospitalNum"),"-","")
		            saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""    
				    
				        	response.write request.form("txtNote")
				        	
				        	'Set required variables
					        adCmdText = 1
				        	'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "
        					
					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objUser("EmployeeID")) & "' "
        				
					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Action' "
        					
					       
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Post liver transplant Medicare audit processed.' "
					       
        					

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
				        	
				        	
	                 Else			%>
				<form action="letterRxMedicare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
			    <input type="hidden" name="Action" value="Update" ID="Hidden3">
			    <input type=submit name=btnSubmit value="SEND" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>

				<%response.write note%>


	   <% End If


	Else%>
				        	
				        	
					    <%=Date%>
						<form action="LetterRxMedicare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" ID="Hidden2">
							<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
						<br>
						<br>Re: Medicare request for Transplant documentation and need for immunosuppressive therapy
						<br />
						<br /><b>Patient Name: </b><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br /><b>DOB: </b><%=objRS("DOB")%>
						<br /><b>Medicare #: </b><%if not objRS1.EOF then response.write objRS1("MedicareNum")%>
						<br>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>
						<br>I am writing to provide confirmation for the need for life-long treatment with the immunosuppressant drug required for the prevention of liver graft rejection.
						<br />
						
						<ul>
						<li><b>Transplant Organ: </b><%=objRS("Organ")%></li>
						<li><b>Transplant Facility: </b>University of Washington Medical Center</li>
						<li><b>Transplant Date: </b><%=objRS("TxDate")%></li>
						<li><b>Discharge Date: </b><%=objRS2Liver("DischargeDate")%></li>
						<li><b>Patient Diagnosis: </b><%=objRS("PrimDx")&" "&objRS("SecDx")%>
						<br />Liver Transplant ICD Code Z94.4</li>
						<li><b>Medication Prescribed: </b>
						
						
						    <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null )  order by StartDate" , oConn, 1, 3%>
						  <br /> <textarea rows=6 cols=50 name="txtPostMeds" wrap="soft">
						  <%Do While Not objRS3.EOF%>
						start on <%=objRS3("StartDate")&": "&objRS3("Immuno")&" at "&objRS3("Dose")&" "&objRS3("Frequency")%>
						<%objRS3.MoveNext
							
						Loop%>
						</textarea>

						<%'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
						
						
						<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit2"></form>
						
						</li>
						<li><b>Duration of condition: </b>Indefinite</li>
						<li><b>Prognosis: </b>Fair</li>
						<li><b>Patient's last UW Liver Transplant clinic visit: </b>
						<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					    objRS3.Open "Select VisitDate From FUVisits Where PatientID="&Request.QueryString("ID")&" and Program='Liver' order by VisitDate desc" , oConn, 1, 3
					    If not objRS3.EOF then
						    response.write objRS3("VisitDate")
						End IF
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing %>
						<li><b>Patient's last labs: </b>
						<%Set conn_mind = Server.CreateObject("ADODB.Connection")
						    conn_mind.Open Session("conn_mind")
					   

						Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')   order by LabDate desc")
                        Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select LabDate, LabFrom From LabValues Where PatientID="&Request.QueryString("ID")&"  order by LabDate desc" , oConn, 1, 3
					    
                        If not objRS3.EOF  and not objRS4.EOF then
                            If objRS3("LabDate")>objRS4("LabDate") then
						    response.write objRS3("LabDate")&" at UWMC"
						    Else
						    response.write objRS4("LabDate")&" at "&objRS4("LabFrom")
						    End If
						Elseif not objRS3.EOF then
						      response.write objRS3("LabDate")&" at UWMC"
						Elseif not objRS4.EOF then    
						      response.write objRS4("LabDate")&" at "&objRS4("LabFrom")
						End IF    
						
						'Close and dereference database objects
						
						objRS3.Close
						Set objRS3 = Nothing
						objRS4.Close
						Set objRS4 = Nothing
						conn_mind.Close
					    Set conn_mind = Nothing%>
						</li>
						</ul>
						<br />
						
						<p>
						<br />Sincerely,
						<br />
						
						<br />Renuka Bhattacharya, M.D.
					    <br />University of Washington Medical Center
						<br />Box 356175
						<br />Seattle, WA 98195
						<br />Phone: 206-598-4838
						<br />
						<br />
						<br />CC: UWMC Medical Records (U<%=objRS("HospitalNum") %>)

		<%end If %>		
				
				<%elseIf objRS("Organ")="Intestine" then%>
				
			<%else %>
			
			<%If Request.Form("Action") = "Update" Then
				    
				        note = "<html>"
				        note = note &"<br><font size=+1>"
						
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Re: Medicare request for Transplant documentation and need for immunosuppressive therapy"
						note = note &"<br />"
						note = note &"<br /><b>Patient Name: </b>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br /><b>DOB: </b>"&objRS("DOB")
						note = note &"<br /><b>Medicare #: </b>"
						if not objRS1.EOF then note = note &objRS1("MedicareNum")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>To Whom It May Concern:"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>I am writing to provide confirmation for the need for life-long treatment with the following immunosuppressant drugs required for the prevention of kidney or pancreas graft rejection."
						note = note &"<br />"
						
						note = note &"<ul>"
						note = note &"<li><font size=+1><b>Transplant Organ: </b>"&objRS("Organ")&"</li>"
						note = note &"<li><font size=+1><b>Transplant Facility: </b>University of Washington Medical Center</li>"
						note = note &"<li><font size=+1><b>Transplant Date: </b>"&objRS("TxDate")&"</li>"
						note = note &"<li><font size=+1><b>Discharge Date: </b>"&objRS2("DischargeDate")&"</li>"
						note = note &"<li><font size=+1><b>Patient Diagnosis: </b>"&objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")&" "&objRS("OtherDx")&" "&objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")
						                       note = note &"<br />"
						                       if objRS("Organ")="Kidney" then note = note &"Kindey Transplant Z94.0" 
						                       if objRS("Organ")="Kidney&Pancreas" then note = note &"Kindey Transplant Z94.0 and Pancreas Transplant Z94.83" 
						                       if objRS("Organ")="Pancreas" then note = note &"Pancreas Transplant Z94.83" 
						                        note = note &"</li>"
						                        
						note = note &"<li><font size=+1><b>Medication Prescribed: </b>"
						
						If Len(Request.Form("txtPostMeds"))>0 then note = note &Replace(Request.Form("txtPostMeds"),vbCrLf,"<BR>")&"<br>"
						
						note = note &"</li>"
						note = note &"<li><font size=+1><b>Duration of condition: </b>Indefinite</li>"
						note = note &"<li><font size=+1><b>Prognosis: </b>Fair</li>"
						note = note &"<li><font size=+1><b>Patient's visit: </b>"
						Set conn_mind = Server.CreateObject("ADODB.Connection")
						    conn_mind.Open Session("conn_mind")
					    

						Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')   order by LabDate desc")
                        If not objRS3.EOF then
						    note = note &objRS3("LabDate")
						End IF    
						
						'Close and dereference database objects
											
						objRS3.Close
						Set objRS3 = Nothing
						conn_mind.Close
					    Set conn_mind = Nothing
						note = note &"</li>"
						note = note &"</ul>"
						note = note &"<br />"
						
						note = note &"<p><font size=+1>"
						note = note &"<br />Sincerely,"
						note = note &"<br />"
						Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select FullName, NPI From qSummary Where ReferralID="&objRS("ReferralID")&" " , oConn, 1, 3
					
						note = note &"<br />"&objRS4("FullName")&", M.D."
					    note = note &"<br />NPI# "&objRS4("NPI")
					    note = note &"<br />University of Washington Medical Center"
						note = note &"<br />Box 356174"
						note = note &"<br />Seattle, WA 98195"
						note = note &"<br />Phone: 206-598-8881"
						
						note = note &"<br />"
						note = note &"<br />"
						note = note &"<br />CC: UWMC Medical Records (U"&objRS("HospitalNum")&")"

				objRS4.Close
				Set objRS4 = Nothing
						
						
					If Request.Form("btnSubmit") = "SEND" Then
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""    
				    
				        	response.write request.form("txtNote")
				        	
				        	'Set required variables
					        adCmdText = 1
				        	'Start building the SQL string
					        strInsert = "Insert into Communication (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					        'Add the value if present
					        strInsert = strInsert & ", ComDate"
					        strValues = strValues &", '"&Date() & "' "
        					
					        strInsert = strInsert & ", EmployeeID"
					        strValues = strValues &", '"& Cstr(objUser("EmployeeID")) & "' "
        				
					        strInsert = strInsert & ", Type"
					        strValues = strValues &", 'Action' "
        					
					       
					        strInsert = strInsert & ", Message"
					        strValues = strValues &", 'Post kidney transplant Medicare audit processed.' "
					       
        					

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
				        	
	                 Else			%>
				<form action="letterRxMedicare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
			    <input type="hidden" name="Action" value="Update" ID="Hidden4">
			    <input type=submit name=btnSubmit value="SEND" >
		        <input type=hidden name="txtNote" value="<%=note%>" ></form>
                <br><br>

				<%response.write note%>


	             <% End If


	Else%>
						<font size=+1><%=Date%>
						<form action="LetterRxMedicare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<input type="hidden" name="txtTxID" value=<%=Request.Form("txtTxID")%> >
						<br><font size=+1>
						<br>Re: Medicare request for Transplant documentation and need for immunosuppressive therapy
						<br />
						<br /><b>Patient Name: </b><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br /><b>DOB: </b><%=objRS("DOB")%>
						<br /><b>Medicare #: </b><%if not objRS1.EOF then response.write objRS1("MedicareNum")%>
						<br>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>
						<br>I am writing to provide confirmation for the need for life-long treatment with the following immunosuppressant drugs required for the prevention of kidney or pancreas graft rejection.
						<br />
						
						<ul>
						<li><font size=+1><b>Transplant Organ: </b><%=objRS("Organ")%></li>
						<li><font size=+1><b>Transplant Facility: </b>University of Washington Medical Center</li>
						<li><font size=+1><b>Transplant Date: </b><%=objRS("TxDate")%></li>
						<li><font size=+1><b>Discharge Date: </b><%=objRS2("DischargeDate")%></li>
						<li><font size=+1><b>Patient Diagnosis: </b><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")&" "&objRS("OtherDx")&" "&objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%>
						                        <br /><%if objRS("Organ")="Kidney" then response.write "Kindey Transplant Z94.0" %>
						                        <%if objRS("Organ")="Kidney&Pancreas" then response.write "Kindey Transplant Z94.0 and Pancreas Transplant Z94.83" %>
						                        <%if objRS("Organ")="Pancreas" then response.write "Pancreas Transplant Z94.83" %>
						                        </li>
						                        
						<li><font size=+1><b>Medication Prescribed: </b>
						
						
						    <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null )  order by StartDate" , oConn, 1, 3%>
						  <br /> <textarea rows=6 cols=50 name="txtPostMeds" wrap="soft">
						  <%Do While Not objRS3.EOF%>
						start on <%=objRS3("StartDate")&": "&objRS3("Immuno")&" at "&objRS3("Dose")&" "&objRS3("Frequency")%>
						<%objRS3.MoveNext
							
						Loop%>
						</textarea>

						<%'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
						
						
						<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						
						</li>
						<li><font size=+1><b>Duration of condition: </b>Indefinite</li>
						<li><font size=+1><b>Prognosis: </b>Fair</li>
						<li><font size=+1><b>Patient's visit: </b>
						<%Set conn_mind = Server.CreateObject("ADODB.Connection")
						    conn_mind.Open Session("conn_mind")
					  

						Set objRS3 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm  FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"')   order by LabDate desc")
                        If not objRS3.EOF then
						    response.write objRS3("LabDate")
						End IF    
						
						'Close and dereference database objects
						
					
						objRS3.Close
						Set objRS3 = Nothing
						conn_mind.Close
					    Set conn_mind = Nothing%>
						</li>
						</ul>
						<br />
						
						<p><font size=+1>
						<br />Sincerely,
						<br />
						<%Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select FullName, NPI From qSummary Where ReferralID="&objRS("ReferralID")&" " , oConn, 1, 3%>
					
						<br /><%=objRS4("FullName")%>, M.D.
					    <br />NPI# <%=objRS4("NPI")%>
					    <br />University of Washington Medical Center
						<br />Box 356174
						<br />Seattle, WA 98195
						<br />Phone: 206-598-8881
						
						<br />
						<br />
						<br />CC: UWMC Medical Records (U<%=objRS("HospitalNum") %>)

				<%objRS4.Close
				Set objRS4 = Nothing
		End If	
				
				End If%>
				<%	End If

				'Close and dereference database objects
                    objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS2Liver.Close
					Set objRS2Liver = Nothing
					
					

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					
				End If
				
				    objUser.Close
					Set objUser = Nothing
					    
					oConn.Close
					Set oConn = Nothing	
			%>
					</p>

	</body>

</html>
