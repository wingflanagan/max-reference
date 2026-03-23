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
					Dim note
					Dim objParm1
					Dim datedisplay
					Dim MRN
					Dim sql
					Dim strSQL
					Dim conn_mind
					Dim strSQL1
					Dim objRS1
					dim UserRS
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					'dim conn_tatyana
					dim objREmploy
						dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
					Dim patno		
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					
					
					'Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					'conn_tatyana.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
                    
                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

                    adCmdText = 1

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
							
					Set objRS = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					objRS.Open strSQL, oConn,1 , 3		
					
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select * From ImmunoReview Where ReviewID="&Request.QueryString("Review")&"  " , oConn, 1, 3
					    
					   Set conn_mind = Server.CreateObject("ADODB.Connection")
							
							If objRS2("Origin") = "HMC" Then
							  conn_mind.Open Session("conn_mindh")
							Else
							  conn_mind.Open Session("conn_mind")
							End If
						
   
                        MRN = "U" & Replace(objRS("HospitalNum"),"-","")
						sql = "SELECT label=l.test_mcode_label,code=trim(l.test_mcode),LabValue=l.result,LabDate=l.collect_dttm" & _
							" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = l.pat_no" & _
							" AND l.collect_dttm between dateadd(hh,-12,'"&objRS2("LabDate")&"') and '"&objRS2("LabDate")&"' "  & _
							" ORDER BY LabDate"
							Set objRS3 = conn_mind.Execute(sql) 
							
						 sql = "SELECT DISTINCT label=r.mcode_label,code=trim(r.mcode),LabValue=t.lab_result_txt,LabDate=b.collect_dttm" & _
							" FROM pat_id i1,pat_id i2,lab_batt b,vw_lab_result_mcode r,lab_result_txt t" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = b.pat_no" & _
							" AND b.collect_dttm between dateadd(hh,-12,'"&objRS2("LabDate")&"') and '"&objRS2("LabDate")&"' " & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.mcode in ('IUAB','HBVQNR','HCQNR','HBVPQR','HBVQR','HBAG','HEAB', 'BILD','HEAG','UBKQNR','BKVQNR','EBVQNR','CSA','CMVQNR','FK506','TACRO','IMMFCN','ATPLVL','SIROL','MPA','RLEFM','LEFLUR','AFPNOT', 'UCLA','USPG','UTPQL','UKET','UOCULT','UCOL','UPH','UGLUQ','UBILQL','UMICCM','UNIT','UWEST','UURBIL','UMACCM','UWBC','URBC','UBACT','USQEP','URTEPI','UHYALC')" & _
							" AND r.pat_no = t.pat_no" & _
							" AND r.lab_result_seq = t.lab_result_seq" & _
							" AND t.note_no = 0" & _
							" ORDER BY LabDate"
							Set objRS6 = conn_mind.Execute(sql)	
							
						 Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate= '"&objRS2("LabDate")&"' " , oConn, 1, 3
  	
						Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and StartDate<='"&Date&"'  and (StopDate >'"&Date&"' or StopDate Is null) order by StartDate" , oConn, 1, 3
	
	                    Set objREmploy =  Server.CreateObject("ADODB.Recordset")
			    	objREmploy.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
					
						
				
	If Request.Form("btnSubmit") = "SEND" Then %>
	
	</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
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
						note = note &"<br>"&newstr(objRS("Address"))&" "&objRS("Address2")
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "
						If objRS("Gender")="M" then 
						note = note &"Mr. "&objRS("LastName")&","
						else 
						note = note &"Ms. "&objRS("LastName")&","
						end if
					    note = note &"<br>"
					    
					
					    
					    
						note = note &"<br>"&objRS2("MDReview")&" has reviewed your laboratory values dated "&objRS2("LabDate")&":"
						note = note &"<br>"
						   
						
                        
   
                        If Not objRS3.EOF then
                             datedisplay=objRS3("labDate")
						     note = note &"<br>On "&datedisplay&": "
                            end If
                            Do While Not objRS3.EOF
							If datedisplay=objRS3("labDate") then
                            Else
                            datedisplay=objRS3("labDate")
                            note = note &"<br>On "&datedisplay&": "
							End If
							If Len(objRS3("LabValue"))>0 then
								note = note &objRS3("label")&": "
								if ISNumeric(objRS3("LabValue")) then
								note = note &Round(objRS3("LabValue"),2)&"; "
								else
								note = note &objRS3("LabValue")&"; "
								End If
							End If
							objRS3.MoveNext
							Loop
							
					    
					    
   
                       If Not objRS6.EOF then
                             datedisplay=objRS6("labDate")
						     note = note &"<br>On "&datedisplay&": "
                            end If
                            Do While Not objRS6.EOF
							If datedisplay=objRS6("labDate") then
                            Else
                            datedisplay=objRS6("labDate")
                            note = note &"<br>On "&datedisplay&": "
							End If
							If Len(objRS6("LabValue"))>0 then
								note = note &objRS6("label")&": "
								if ISNumeric(objRS6("LabValue")) then
								note = note &Round(objRS6("LabValue"),2)&"; "
								else
								note = note &objRS6("LabValue")&"; "
								End If
							End If
							objRS6.MoveNext
							Loop
							
						    
                       
						Do While not objRS4.EOF
							note = note &objRS4("LabType")&": "
							if ISNumeric(objRS4("LabValue")) then
							note = note &Round(objRS4("LabValue"),2)&"; "
							else
							note = note &objRS4("LabValue")&"; "
							End If
							objRS4.MoveNext
							Loop
						
												
						
                        note = note &"<br>"
						note = note &"<br> Based on your most recent blood levels, change in immunosuppression medication dosage is recommended. According to our transplant medication records, your immunosuppression medications prior to lab review are: "
						Do While Not objRS5.EOF
						    if objRS5("Immuno")="Tac" then
						    note = note &"<br>Tacrolimus at "&objRS5("Dose")&" "&objRS5("Frequency")
						    else
						    note = note &"<br>"&objRS5("Immuno")&" at "&objRS5("Dose")&" "&objRS5("Frequency")
						    End If
						    objRS5.MoveNext
						Loop	
						
					
                        note = note &"<br>"
                        
                        note = note &"<br>"&objRS2("MDReview")&" on "&objRS2("ReviewDate")&" ordered ONLY the following change to immunosuppression dose: "
                        If Len(objRS2("SirolOrder"))> 0 then
                            note = note & "<br>Sirolimus change to "&Request.Form("txtSirolOrder")
						    End If
						    If Len(objRS2("CSAOrder"))> 0 then
                            note = note & "<br>CSA change to "&Request.Form("txtCSAOrder")
						    End If
						    If Len(objRS2("TacroOrder"))> 0 then
                            note = note & "<br>Tacrolimus change to "&Request.Form("txtTacroOrder")
						    End If
						    If Len(objRS2("MMFOrder"))> 0 then
                            note = note & "<br>MMF change to "&Request.Form("txtMMFOrder")
						    End If
						    If Len(objRS2("AntibodyOrder"))> 0 then
                            note = note & "<br>Antibody change to "&Request.Form("txtAntibodyOrder")
						    End If
						    If Len(objRS2("SteroidOrder"))> 0 then
                            note = note & "<br>Steroid change to "&Request.Form("txtSteroidOrder")
						    End If
						    If Len(objRS2("CytokineInhibitorOrder"))> 0 then
                            note = note & "<br>Cytokine Inhibitor change to "&Request.Form("txtCytokineInhibitorOrder")
						    End If
						    If Len(objRS2("EverolOrder"))> 0 then
                            note = note & "<br>Everolimus change to "&Request.Form("txtEverolOrder")
						    End If


                            If Len(objRS2("OtherOrder"))> 0 then
                            note = note & "<br>"&Request.Form("txtOtherOrder")
						    End If
                          note = note &"<br>"
						
				
						note = note &"<br>If you have any question, please contact your transplant nurse coordinator "&objREmploy("EmployFName")&" "&objREmploy("EmployLName")&", "&objREmploy("Prefixe")&", at "&objREmploy("Phone")&"."
						
						
						note = note &"<br>"
						note = note &"<br>"
										
						note = note &"<br>Sincerely,"
						note = note &"<br>"
					
						note = note &"<br>"
						note = note &"<br>"&objRS2("MDReview")
						note = note &"<br>University of Washington Liver Transplant Program"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS("HospitalNum")&")"
						
						note = note &"<br><br>Pharm, Medications"
							
							objRS1.requery
							Do While Not objRS1.EOF
								
								note = note &"<br>"
								note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if Len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
								if Len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
								note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
								
								objRS1.MoveNext


							Loop						
						note = note & "</html>"
	 
	 response.write note
	 objRS1.requery
	                    if not objRS1.EOF then
								if  Len(objRS1("npi"))>0 then npi1=objRS1("npi") 
								objRS1.MoveNext
								if not objRS1.EOF then
									if   Len(objRS1("npi"))>0 then npi2=objRS1("npi") 
									objRS1.MoveNext
									if not objRS1.EOF then
										if   Len(objRS1("npi"))>0 then npi3=objRS1("npi") 
										objRS1.MoveNext
										if not objRS1.EOF then
											if   Len(objRS1("npi"))>0 then npi4=objRS1("npi") 

										End If
									End If
								End If
							End If

		patno = "U" & Replace(objRS("HospitalNum"),"-","")
		'saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,npi1,npi2,npi3,npi4,"",""
							
	 

	'Start building the SQL string to update insurance table
						strSQL = "UPDATE ImmunoReview SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
						strSQL = strSQL & ", DatePtNotified = '"& objRS2("DatePtNotified")&" Patient notified by letter on "&Date()&"'"
						strSQL = strSQL & ", PtNotifiedBy = '"& Cstr(UserRS("UserName"))&" "&Now()&"'"
						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" &Request.QueryString("Review")&") "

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
						
else 	%>	

    <form action="letterKPImmunoChange.asp?ID=<%=Request.QueryString("ID")%>&Review=<%=Request.QueryString("Review")%>" method=post name=frmDisplay ID="Form2">
		
				
			<font color="red"><b>IN TESTING - IN TESTING - IN TESTING - IN TESTING - IN TESTING - IN TESTING - IN TESTING - </b></font>
		
			
			        </p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br><hr>
						<p>
			
						<%= FormatDateTime(Date,1)%>
						<br />
						<br />
						<br />
						<br /><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br /><%=newstr(objRS("Address"))&" "&objRS("Address2")%>
						<br /><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br />
						<br />
						<br />
						<br>Dear 
						<%If objRS("Gender")="M" then %>
						Mr. <%=objRS("LastName")%>,
						<%else %>
						Ms. <%=objRS("LastName")%>,
						<%end if%>
					    <br />
					    <br /><%=objRS2("MDReview")%> has reviewed your laboratory values dated <%=objRS2("LabDate")%>:
						<br />
						 <%If Not objRS3.EOF then
                             datedisplay=objRS3("labDate")%>
						    <br>On <%=datedisplay%>: 
                            <%end If
                            Do While Not objRS3.EOF
							If datedisplay=objRS3("labDate") then
                            Else
                            datedisplay=objRS3("labDate")%>
                            <br>On <%=datedisplay%>: 
							<%End If
							If Len(objRS3("LabValue"))>0 then%>
								<%=objRS3("label")%>: 
								<%if ISNumeric(objRS3("LabValue")) then%>
								<%=Round(objRS3("LabValue"),2)%>; 
								<%else%>
								<%=objRS3("LabValue")%>; 
								<%End If
							End If
							objRS3.MoveNext
							Loop
							
					   If Not objRS6.EOF then
                             datedisplay=objRS6("labDate")%>
						     <br>On <%=datedisplay%>: 
                            <%end If
                            Do While Not objRS6.EOF
							If datedisplay=objRS6("labDate") then
                            Else
                            datedisplay=objRS6("labDate")%>
                            <br>On <%=datedisplay%>: 
							<%End If
							If Len(objRS6("LabValue"))>0 then%>
								<%=objRS6("label")%>: 
								<%if ISNumeric(objRS6("LabValue")) then%>
								<%=Round(objRS6("LabValue"),2)%>; 
								<%else%>
								<%=objRS6("LabValue")%>; 
								<%End If
							End If
							objRS6.MoveNext
							Loop
						                      
						Do While not objRS4.EOF%>
							<%=objRS4("LabType")%>: 
							<%if ISNumeric(objRS4("LabValue")) then%>
							<%=Round(objRS4("LabValue"),2)%>; 
							<%else%>
							<%=objRS4("LabValue")%>; 
							<%End If
							objRS4.MoveNext
							Loop%>
						
						<br>
						<br> Based on your most recent blood levels, change in immunosuppression medication dosage is recommended. According to our transplant medication records, your immunosuppression medications prior to lab review are:
						<%Do While Not objRS5.EOF
						    if objRS5("Immuno")="Tac" then%>
						    <br>Tacrolimus at <%=objRS5("Dose")&" "&objRS5("Frequency")%>
						    <%else%>
						    <br><%=objRS5("Immuno")&" at "&objRS5("Dose")&" "&objRS5("Frequency")%>
						    <%End If
						    objRS5.MoveNext
						Loop	%>
						
					
                        <br>
                        
                        <br><%=objRS2("MDReview")&" on "&objRS2("ReviewDate")&" ordered ONLY the following change to immunosuppression dose: "%>
                       <%if Len(objRS2("SirolOrder"))> 0 then%>
                            <br>Sirolimus change to <input type=text name=txtSirolOrder value=<%=objRS2("SirolOrder")%> size=40>
						    <%End If
						    If Len(objRS2("CSAOrder"))> 0 then%>
                            <br>CSA change to <input type=text name=txtCSAOrder value=<%=objRS2("CSAOrder")%> size=40>
						    <%End If
						    If Len(objRS2("TacroOrder"))> 0 then%>
                            <br>Tacrolimus change to <input type=text name=txtTacroOrder value=<%=objRS2("TacroOrder")%> size=40>
						    <%End If
						    If Len(objRS2("MMFOrder"))> 0 then%>
                            <br>MMF change to <input type=text name=txtMMFOrder value=<%=objRS2("MMFOrder")%> size=40>
						   <% End If
						    If Len(objRS2("AntibodyOrder"))> 0 then%>
                            <br>Antibody change to <input type=text name=txtAntibodyOrder value=<%=objRS2("AntibodyOrder")%> size=40>
						    <%End If
						    If Len(objRS2("SteroidOrder"))> 0 then%>
                            <br>Steroid change to <input type=text name=txtSteroidOrder value=<%=objRS2("SteroidOrder")%> size=40>
						    <%End If
						    If Len(objRS2("CytokineInhibitorOrder"))> 0 then%>
                            <br>Cytokine Inhibitor change to <input type=text name=txtCytokineInhibitorOrder value=<%=objRS2("CytokineInhibitorOrder")%> size=40>
						    <%End If
						    If Len(objRS2("EverolOrder"))> 0 then%>
                            <br>Everolimus change to <input type=text name=txtEverolOrder value=<%=objRS2("EverolOrder")%> size=40>
						    <%End If

                            If Len(objRS2("OtherOrder"))> 0 then%>
                            <br><input type=text name=txtOtherOrder value=<%=objRS2("OtherOrder")%> size=40>
						    <%End If%>
                            <br>
						
				
						<br>If you have any question, please contact your transplant nurse coordinator <%=objREmploy("EmployFName")&" "&objREmploy("EmployLName")&", "&objREmploy("Prefixe")&", at "&objREmploy("Phone")%>.
						<br>
						<br>
						<br>Sincerely,
						<br>
					    <br>
						<br><%=objRS2("MDReview")%>
						<br>University of Washington Liver Transplant Program
						<br>
						<br>
						<br>
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br><br>Pharm, Medications
							
							<%objRS1.requery
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								
								<%objRS1.MoveNext
							Loop						
						%>
		</form>

		
		
	<%End If						
					
				
				'Close and dereference database objects

                    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	
					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS5.Close
					Set objRS5 = Nothing
					objRS6.Close
					Set objRS6 = Nothing
					objREmploy.Close
					Set objREmploy = Nothing
					
					UserRS.Close
	                Set UserRS = Nothing
					
				   ' conn_tatyana.Close
				   ' Set conn_tatyana = Nothing
				   conn_mind.Close
	                Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>


