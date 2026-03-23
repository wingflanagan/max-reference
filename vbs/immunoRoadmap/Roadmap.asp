<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
		
		
	
	</head>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim adParamInput
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					
				    Dim sql
				    
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Dim UserRS
                    Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					
					Dim LTransplantDate
					Dim LTxWeight
					LTransplantDate=""
					LTxWeight=""
				
				    Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select  TxDate from PreviousTx where (PatientID =" & Request.QueryString("ID")&" and Organ='Liver') order by TxDate desc", oConn, 1, 3
				    If not objRS.EOF then
				    LTransplantDate = objRS("TxDate")
				    End If
				    
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select TxWeight, TxDate from Transplants where (PatientID =" & Request.QueryString("ID")&" and Len(LiverType)>0) order by TxDate desc", oConn, 1, 3
				    If not objRS1.EOF then
				    LTransplantDate = objRS1("TxDate")
				    LTxWeight = objRS1("TxWeight")
				    End If
				    
				    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select organ from Workup where (PatientID =" & Request.QueryString("ID")&" and organ = 'Liver') ", oConn, 1, 3
				    
				    
				%>
			<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<br>
					
					
	<%if objRS3.EOF then %>	
	
	<font color=red>NOT AVAILABLE FOR OTHER THAN LIVER TRANSPLANT PATIENTS</font>	
	
	<% 'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		objRS1.Close
		Set objRS1 = Nothing%>
	
	<%else %>		
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >

						<tr align="right">
						<td align="left" width="25%">
							<Font color="#191995"  size=3>
								<%if Len(LTransplantDate)>0 then %>
								<b>Tx date: <%=LTransplantDate %></b>
								<%end If %>
								</Font></td>
							<td align="left" width="25%">
							<Font color="#191995"  size=3>
								<b>Weight: <%=LTxWeight%>kg</b></Font></td>
							<td align="left" width="25%">
							<Font color="#191995"  size=3>
								<b>Gender: <%=objRS2("Gender")%></b></Font></td>
							<td align="left" width="25%">
							<Font color="#191995"  size=3>
								<b>Age: <%=objRS2("PatientAge")%></b></Font></td>
							</tr>
					</table>
					<%if objRS2("PreemtiveWeekCMV") then %>
					
					   <center><font color="red" ><b>On Post Liver CMV Preemptive Therapy D+/R-</b></font> </center>
					
					<%end if %>
					  <hr color="#191995">	
			<%
                'Close and dereference database objects
				objRS.Close
		        Set objRS = Nothing				
		        objRS1.Close
		        Set objRS1 = Nothing

' *******************************************************************************************************
' * Step1: Display the Roadmap data of a selected patient
' *******************************************************************************************************
		'Set required variables
		    adCmdText = 1
		    
		    
		If Request.Form("btnSubmit") = "Save Clinic Roadmap" Then
		
		    oConn.Execute("UPDATE PatientDemographic SET ClinicRoadmap='"&newstr(Request.Form("txtClinicRoadmap"))&"',ClinicRoadmapBy='"& Cstr(UserRS("UserName"))&" "&Date&"' " & _
			    	         " WHERE (PatientID =" & CStr(Request.QueryString("ID"))&")")
		            
		End If
		    
		    
		If Request.Form("btnSubmit") = "Save New Plan" Then
		            'Start building the SQL string
					strInsert = "Insert into ImmunoPreTxPlan (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

                   
					strInsert = strInsert & ", PrePlanDate"
					strValues = strValues &", '" &FormatDateTime(Now(),2)&"' "

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					
					 strInsert = strInsert & ", PerMD"
					strValues = strValues &", '" & Cstr(Request.Form("txtPerMD"))&"' "
					
					strInsert = strInsert & ", PreTxPlan"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPreTxPlan")))&"' "

                   
					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute  
		End If
		
		    
		If Request.Form("btnSubmit") = "Save Changes" Then
	        If Len(Request.Form("txtStartMaintPlan"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into ImmunoMaintPlan (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

                    strInsert = strInsert & ", StartMaintPlan"
					strValues = strValues &", '" & CDate(Request.Form("txtStartMaintPlan"))&"' "
					
					strInsert = strInsert & ", LastMaintDate"
					strValues = strValues &", '" & Now()&"' "

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", MaintPlanName"
					strValues = strValues &", '"&Request.Form("txtMaintPlanName")&"' "
					

					strInsert = strInsert & ", Med1"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1"))&"' "
					
					strInsert = strInsert & ", Med1Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Goal"))&"' "
					
					strInsert = strInsert & ", Med1Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Dose"))&"' "
					
					strInsert = strInsert & ", Med1Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Freq"))&"' "
					
                    strInsert = strInsert & ", Med2"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2"))&"' "
					
					strInsert = strInsert & ", Med2Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Goal"))&"' "
					
					strInsert = strInsert & ", Med2Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Dose"))&"' "
					
					strInsert = strInsert & ", Med2Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Freq"))&"' "
					
                    strInsert = strInsert & ", Med3"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3"))&"' "
					
					strInsert = strInsert & ", Med3Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Goal"))&"' "
					
                    strInsert = strInsert & ", Med3Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Dose"))&"' "
					
					strInsert = strInsert & ", Med3Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Freq"))&"' "
					
                    strInsert = strInsert & ", PerMD"
					strValues = strValues &", '" & Cstr(Request.Form("txtPerMD"))&"' "
					
					strInsert = strInsert & ", MaintPlanRationale"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtMaintPlanRationale")))&"' "

                    strInsert = strInsert & ", PredTaperPlan"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPredTaperPlan")))&"' "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					Else
			        response.write "<font color=red>PLEASE ENTER MAINTENANCE PLAN CHANGE DATE</font><br>"
			        
			        End If	
		End If	        
		
		If Request.Form("btnSubmit") = "Save All Prophylaxis Changes" Then
			
		    If Len(Request.Form("txtCMVProphyStartDate"))>0 Then
		
		    		
										
					'Start building the SQL string
					strInsert = "Insert into ImmunoCMVProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", CMVProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyStartDate"))&"' "
				    
				   
					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDCMV")&"' "
					

					strInsert = strInsert & ", CMVProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtCMVProphy"))&"' "
					
					If Len(Request.Form("txtCMVProphyDuration"))>0 and Len(Request.Form("txtCMVProphyEndDate"))=0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtCMVProphyDuration"))&"' "
					strInsert = strInsert & ", CMVProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtCMVProphyDuration"),Request.Form("txtCMVProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtCMVProphyEndDate"))>0 and len(Request.Form("txtCMVProphyDuration"))=0 then
				    strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyEndDate"))&"' "
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtCMVProphyStartDate"),Request.Form("txtCMVProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtCMVProphyEndDate"))>0 and  Len(Request.Form("txtCMVProphyDuration"))>0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtCMVProphyDuration"))&"' "
					strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtCMVProphyEndDate"))=0 and  Len(Request.Form("txtCMVProphyDuration"))=0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					strInsert = strInsert & ", CMVComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtCMVComments")))&"' "

                   		    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					

			        
			End If 
			
	
			
		If Len(Request.Form("txtHSVProphyStartDate"))>0 Then
		
		   		
					'Start building the SQL string
					strInsert = "Insert into ImmunoHSVProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", HSVProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyStartDate"))&"' "
				    
				   

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDHSV")&"' "
					

					

                   	strInsert = strInsert & ", HSVProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtHSVProphy"))&"' "
					
					If Len(Request.Form("txtHSVProphyDuration"))>0 and Len(Request.Form("txtHSVProphyEndDate"))=0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtHSVProphyDuration"))&"' "
					strInsert = strInsert & ", HSVProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtHSVProphyDuration"),Request.Form("txtHSVProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtHSVProphyEndDate"))>0 and len(Request.Form("txtHSVProphyDuration"))=0 then
				    strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyEndDate"))&"' "
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtHSVProphyStartDate"),Request.Form("txtHSVProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtHSVProphyEndDate"))>0 and  Len(Request.Form("txtHSVProphyDuration"))>0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtHSVProphyDuration"))&"' "
					strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtHSVProphyEndDate"))=0 and  Len(Request.Form("txtHSVProphyDuration"))=0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					strInsert = strInsert & ", HSVComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtHSVComments")))&"' "

				    
				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			        
			End If 
			
	
			
		If Len(Request.Form("txtFungalProphyStartDate"))>0 Then
		
		    		
					'Start building the SQL string
					strInsert = "Insert into ImmunoFungalProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", FungalProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyStartDate"))&"' "
				    
				    

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDFungal")&"' "
					

					
				    If Len(Request.Form("txtFungalProphyDuration"))>0 and Len(Request.Form("txtFungalProphyEndDate"))=0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtFungalProphyDuration"))&"' "
					strInsert = strInsert & ", FungalProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtFungalProphyDuration"),Request.Form("txtFungalProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtFungalProphyEndDate"))>0 and len(Request.Form("txtFungalProphyDuration"))=0 then
				    strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyEndDate"))&"' "
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtFungalProphyStartDate"),Request.Form("txtFungalProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtFungalProphyEndDate"))>0 and  Len(Request.Form("txtFungalProphyDuration"))>0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtFungalProphyDuration"))&"' "
					strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtFungalProphyEndDate"))=0 and  Len(Request.Form("txtFungalProphyDuration"))=0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					If Len(Request.Form("txtFungalProphyOther"))>0 then
					strInsert = strInsert & ", FungalProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtFungalProphyOther"))&"' "
					Else
					strInsert = strInsert & ", FungalProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtFungalProphy"))&"' "
					End If
					
									    
				    strInsert = strInsert & ", FungalComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtFungalComments")))&"' "
                    
                  
				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			        
			End If 
			
	
			
		If Len(Request.Form("txtPCPProphyStartDate"))>0 Then
		
		   		
					'Start building the SQL string
					strInsert = "Insert into ImmunoPCPProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", PCPProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyStartDate"))&"' "
				    
				    
					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDPCP")&"' "
					

							
                    
                   If Len(Request.Form("txtPCPProphyDuration"))>0 and Len(Request.Form("txtPCPProphyEndDate"))=0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtPCPProphyDuration"))&"' "
					strInsert = strInsert & ", PCPProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtPCPProphyDuration"),Request.Form("txtPCPProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtPCPProphyEndDate"))>0 and len(Request.Form("txtPCPProphyDuration"))=0 then
				    strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyEndDate"))&"' "
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtPCPProphyStartDate"),Request.Form("txtPCPProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtPCPProphyEndDate"))>0 and  Len(Request.Form("txtPCPProphyDuration"))>0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtPCPProphyDuration"))&"' "
					strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtPCPProphyEndDate"))=0 and  Len(Request.Form("txtPCPProphyDuration"))=0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", null "
					End If
                   
                   
                    If Len(Request.Form("txtPCPProphyOther"))>0 then
					strInsert = strInsert & ", PCPProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtPCPProphyOther"))&"' "
					Else
					strInsert = strInsert & ", PCPProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtPCPProphy"))&"' "
					End If
					
					
                    strInsert = strInsert & ", PCPComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPCPComments")))&"' "

				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			
			        
			End If 
			
	End If
				
		If Request.Form("btnSubmit") = "Save CMV" Then
			
		    If Len(Request.Form("txtCMVProphyStartDate"))>0 Then
		
		    		
										
					'Start building the SQL string
					strInsert = "Insert into ImmunoCMVProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", CMVProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyStartDate"))&"' "
				    
				   
					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDCMV")&"' "
					

					strInsert = strInsert & ", CMVProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtCMVProphy"))&"' "
					
					If Len(Request.Form("txtCMVProphyDuration"))>0 and Len(Request.Form("txtCMVProphyEndDate"))=0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtCMVProphyDuration"))&"' "
					strInsert = strInsert & ", CMVProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtCMVProphyDuration"),Request.Form("txtCMVProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtCMVProphyEndDate"))>0 and len(Request.Form("txtCMVProphyDuration"))=0 then
				    strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyEndDate"))&"' "
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtCMVProphyStartDate"),Request.Form("txtCMVProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtCMVProphyEndDate"))>0 and  Len(Request.Form("txtCMVProphyDuration"))>0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtCMVProphyDuration"))&"' "
					strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtCMVProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtCMVProphyEndDate"))=0 and  Len(Request.Form("txtCMVProphyDuration"))=0 then
					strInsert = strInsert & ", CMVProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", CMVProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					strInsert = strInsert & ", CMVComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtCMVComments")))&"' "

                   		    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					

			Else
			        response.write "<font color=red>PLEASE ENTER PROPHYLAXIS START DATE</font><br>"
			        
			End If 
			
	End If
	
	If Request.Form("btnSubmit") = "Save HSV" Then
			
		If Len(Request.Form("txtHSVProphyStartDate"))>0 Then
		
		   		
					'Start building the SQL string
					strInsert = "Insert into ImmunoHSVProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", HSVProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyStartDate"))&"' "
				    
				   

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDHSV")&"' "
					

					

                   	strInsert = strInsert & ", HSVProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtHSVProphy"))&"' "
					
					If Len(Request.Form("txtHSVProphyDuration"))>0 and Len(Request.Form("txtHSVProphyEndDate"))=0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtHSVProphyDuration"))&"' "
					strInsert = strInsert & ", HSVProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtHSVProphyDuration"),Request.Form("txtHSVProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtHSVProphyEndDate"))>0 and len(Request.Form("txtHSVProphyDuration"))=0 then
				    strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyEndDate"))&"' "
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtHSVProphyStartDate"),Request.Form("txtHSVProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtHSVProphyEndDate"))>0 and  Len(Request.Form("txtHSVProphyDuration"))>0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtHSVProphyDuration"))&"' "
					strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtHSVProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtHSVProphyEndDate"))=0 and  Len(Request.Form("txtHSVProphyDuration"))=0 then
					strInsert = strInsert & ", HSVProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", HSVProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					strInsert = strInsert & ", HSVComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtHSVComments")))&"' "

				    
				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			Else
			        response.write "<font color=red>PLEASE ENTER PROPHYLAXIS START DATE</font><br>"
			        
			End If 
			
	End If
	If Request.Form("btnSubmit") = "Save Fungal" Then
			
		If Len(Request.Form("txtFungalProphyStartDate"))>0 Then
		
		    		
					'Start building the SQL string
					strInsert = "Insert into ImmunoFungalProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", FungalProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyStartDate"))&"' "
				    
				    

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDFungal")&"' "
					

					
				    If Len(Request.Form("txtFungalProphyDuration"))>0 and Len(Request.Form("txtFungalProphyEndDate"))=0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtFungalProphyDuration"))&"' "
					strInsert = strInsert & ", FungalProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtFungalProphyDuration"),Request.Form("txtFungalProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtFungalProphyEndDate"))>0 and len(Request.Form("txtFungalProphyDuration"))=0 then
				    strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyEndDate"))&"' "
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtFungalProphyStartDate"),Request.Form("txtFungalProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtFungalProphyEndDate"))>0 and  Len(Request.Form("txtFungalProphyDuration"))>0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtFungalProphyDuration"))&"' "
					strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtFungalProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtFungalProphyEndDate"))=0 and  Len(Request.Form("txtFungalProphyDuration"))=0 then
					strInsert = strInsert & ", FungalProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", FungalProphyEndDate"
				    strValues = strValues &", null "
					End If
					
					If Len(Request.Form("txtFungalProphyOther"))>0 then
					strInsert = strInsert & ", FungalProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtFungalProphyOther"))&"' "
					Else
					strInsert = strInsert & ", FungalProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtFungalProphy"))&"' "
					End If
					
									    
				    strInsert = strInsert & ", FungalComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtFungalComments")))&"' "
                    
                  
				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			Else
			        response.write "<font color=red>PLEASE ENTER PROPHYLAXIS START DATE</font><br>"
			        
			End If 
			
	End If
	If Request.Form("btnSubmit") = "Save PCP" Then
			
		If Len(Request.Form("txtPCPProphyStartDate"))>0 Then
		
		   		
					'Start building the SQL string
					strInsert = "Insert into ImmunoPCPProphylaxis (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastProDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", PCPProphyStartDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyStartDate"))&"' "
				    
				    
					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", PerMD"
					strValues = strValues &", '"&Request.Form("txtPerMDPCP")&"' "
					

					
					
                    
                   If Len(Request.Form("txtPCPProphyDuration"))>0 and Len(Request.Form("txtPCPProphyEndDate"))=0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtPCPProphyDuration"))&"' "
					strInsert = strInsert & ", PCPProphyEndDate"
					strValues = strValues &", '" & FormatDateTime(DateAdd("d",Request.Form("txtPCPProphyDuration"),Request.Form("txtPCPProphyStartDate")),2)&"' "
					End If
				    
				    If Len(Request.Form("txtPCPProphyEndDate"))>0 and len(Request.Form("txtPCPProphyDuration"))=0 then
				    strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyEndDate"))&"' "
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(datediff("d",Request.Form("txtPCPProphyStartDate"),Request.Form("txtPCPProphyEndDate")))&"' "
					End If
					
					If Len(Request.Form("txtPCPProphyEndDate"))>0 and  Len(Request.Form("txtPCPProphyDuration"))>0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", '" & Cint(Request.Form("txtPCPProphyDuration"))&"' "
					strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", '" & CDate(Request.Form("txtPCPProphyEndDate"))&"' "
					End If
					
					If Len(Request.Form("txtPCPProphyEndDate"))=0 and  Len(Request.Form("txtPCPProphyDuration"))=0 then
					strInsert = strInsert & ", PCPProphyDuration"
					strValues = strValues &", null "
					strInsert = strInsert & ", PCPProphyEndDate"
				    strValues = strValues &", null "
					End If
                   
                   
                    If Len(Request.Form("txtPCPProphyOther"))>0 then
					strInsert = strInsert & ", PCPProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtPCPProphyOther"))&"' "
					Else
					strInsert = strInsert & ", PCPProphy"
					strValues = strValues &", '" & Cstr(Request.Form("txtPCPProphy"))&"' "
					End If
					
					
                    strInsert = strInsert & ", PCPComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPCPComments")))&"' "

				    
				    	
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					
					
			Else
			        response.write "<font color=red>PLEASE ENTER PROPHYLAXIS START DATE</font><br>"
			        
			End If 
			
	End If
	
	
	
	
	If Request.Form("btnSubmit") = "Modify" Then
			
		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category in ('Antibody','Steroid')", oConn, 1, 3
			
		Do While not objRS1.EOF
				strSQL = "UPDATE Immunosup SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"

				
				If Len(Request.Form("txtStopDateIm"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDateIm"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				If Len(Request.Form("txtComment"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("ImmunoID"))))&"'"
				strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				
				'Set the Where clause
				strSQL = strSQL & " Where (ImmunoID =" & objRS1("ImmunoID")&") "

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

				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing
				
				If Len(Request.Form("txtNewSteroidStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Steroid' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewSteroidStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidImmuno"))&"' "

					If Len(Request.Form("txtNewSteroidDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDose"))&"' "
					End If

					If Request.Form("chkNewSteroidInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					

					If Len(Request.Form("txtNewSteroidFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidFrequency"))&"' "
					End If

					If Request.Form("chkNewSteroidMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewSteroidAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If
					
					If Len(Request.Form("txtNewSteroidComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSteroidComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtNewAntibodyStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibody' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewAntibodyStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyImmuno"))&"' "

					If Len(Request.Form("txtNewAntibodyDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDose"))&"' "
					End If

					If Request.Form("chkNewAntibodyInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewAntibodyAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntibodyFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyFrequency"))&"' "
					End If

					If Request.Form("chkNewAntibodyMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					
					
					If Len(Request.Form("txtNewAntibodyComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntibodyComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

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
				
				If Len(Request.Form("txtTreatID"))>0 then
				
							    
				    'Start building the SQL string to update  table
					strSQL = "UPDATE ImmunoRejectionPlan SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & "PatientID ='"&CStr(Request.QueryString("ID"))& "' "
					strSQL = strSQL & ", TreatComments ='"&Cstr(newstr(Request.Form("txtTreatComments"))) & "' "
					strSQL = strSQL & ", LastChangeBy ='"&Cstr(UserRS("UserName")) & "' "
					strSQL = strSQL & ", PerMD ='"&Cstr(newstr(Request.Form("txtPerMD"))) & "' "
					strSQL = strSQL & ", LastChange ='"&Now()&"' "
															
					'Set the Where clause
					strSQL = strSQL & " Where (TreatID =" &Request.Form("txtTreatID")&") "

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

			
			
			End if
			         
		
			
	End If	%>	
	
	         <%Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select ClinicRoadmap, ClinicRoadmapBy,PreemtiveWeekCMV  from PatientDemographic Where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3
			  %>
					
					<font face="Arial Black">Clinical Roadmap</font>
					<form action="roadmap.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					 
					 <textarea rows=12 cols=70 name="txtClinicRoadmap" ><%=objRS("ClinicRoadmap") %></textarea>
					<%if len(objRS("ClinicRoadmap"))>0 then response.write "<div style=text-align:right><i>last saved by: "&objRS("ClinicRoadmapBy")&"</i></div>" %>
					<input type=submit name=btnSubmit value="Save Clinic Roadmap" ></form>
					
					
					
				 <%objRS.Close
				 Set objRS = Nothing %>  
				        
				        	
					<hr />
		
               	
               	    <font face="Arial Black">Immunosuppression Roadmap</font><br /><br />
               	    
               	     <table border=0 cellpadding="0" cellspacing="0" width="100%">
               	     
               	     
               	      <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from ImmunoPreTxPlan Where (PatientID =" & Request.QueryString("ID")&") order by PrePlanDate ", oConn, 1, 3
					%>
                      
						        
						        <%Do While not objRS.EOF %>
						       
						                
						                <tr>
						                <td width="25%" bgcolor="#D0A9F5"><font face="Arial Black">Pre-tx Plan</font></td>
						                <td width="25%" bgcolor="#D0A9F5"><%=objRS("PrePlanDate")%></td>
						                <td width="50%" bgcolor="#D0A9F5"><b>Immunosuppression plan:<%if len(objRS("PerMD"))>0 then response.write "<i> by Dr. "&objRS("PerMD")&"</i>" %></b></td>
						                 </tr>
						               
						                <tr>
						                    <td></td>
						                    <td  bgcolor="#D0A9F5">by <%=objRS("LastChangeBy")%></td>
						                    <td bgcolor="#D0A9F5" colspan="2"><i><%=objRS("PreTxPlan")%></i></td>
						                </tr>
						                <tr></tr>
						              
						  <%objRS.MoveNext
						  Loop %>
                         <%objRS.Close
				        Set objRS = Nothing %>            
						    
               	    
               	     <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qImmunoRoadmap Where (PatientID =" & Request.QueryString("ID")&")  and PlanID>0 ", oConn, 1, 3
					
					If objRS1.EOF  then%>
					 
					            <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					              objRS3.Open "Select DISTINCT StartDate FROM Immunosup WHERE PatientID = " & Request.QueryString("ID")&" AND Induction = 1 ORDER BY StartDate ", oConn, 1, 3
                                        
                                             If not objRS3.EOF then%>
                                             
                                                          <tr>
						                                      <td  bgcolor="#A9F5D0"><font face="Arial Black">Induction</font></td>
						                                      <td colspan="2" bgcolor="#A9F5D0">
                                                    
                                                                <table border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>
                                                                <tr><td align=center ><font size=-1>Date</td>
                                                        
                                                                <%Do While not objRS3.EOF %>
                                                        
                                                                <td align=center><font size=-1><%=objRS3("StartDate")%></td>
                                                                 <%objRS3.MoveNext
						                                          Loop %> 
                                                                    </tr>   
                                              
                        				      
				                                   <%Set objRS4 = Server.CreateObject("ADODB.Recordset")                         
                                                   objRS4.Open "Select DISTINCT Immuno FROM Immunosup WHERE PatientID = " & Request.QueryString("ID")&" AND Induction = 1 ORDER BY Immuno", oConn, 1, 3
                                                   Do While not objRS4.EOF %>
                        				     
				                                   <tr><td align=center ><font size=-1><%=objRS4("Immuno")%></td>
                        				            
				                                      <%Set objRS6 = Server.CreateObject("ADODB.Recordset")
					                                 objRS6.Open "Select DISTINCT StartDate FROM Immunosup WHERE PatientID = " & Request.QueryString("ID")&" AND Induction = 1 ORDER BY StartDate ", oConn, 1, 3
                                        
                                                      Do While not objRS6.EOF %>                       
                                                   
                                                          <%Set objRS5 = Server.CreateObject("ADODB.Recordset")  
                                                          objRS5.Open "Select Dose FROM Immunosup  WHERE PatientID = " & Request.QueryString("ID")&" AND Induction = 1  AND Immuno = '"&objRS4("Immuno")&"' AND StartDate = '"&objRS6("StartDate")&"' ", oConn, 1, 3
                                                          If not objRS5.EOF then%>
                                                        <td align=center><font size=-1><%=objRS5("Dose") %></td>
                                                        <%else%>
                                                        <td>&nbsp</td>
                                                        <%end If 
                                                        objRS5.Close
				                                         Set objRS5 = Nothing%>
                                                    
                                                      <%objRS6.MoveNext
						                              Loop %> 
                                                   </tr>
                                                   <%objRS6.Close
				                                   Set objRS6 = Nothing %>
                        				           
                                                   <%objRS4.MoveNext
						                              Loop %>
                                               
                                               <%objRS4.Close
				                               Set objRS4 = Nothing %>
                                            
                                            </table></td></tr>
                                            <%end if 
                                              objRS3.Close
				                              Set objRS3 = Nothing%>  
					 
					 
					                         
					 
					<%End If
					objRS1.Close
					Set objRS1 = Nothing%>
					   
					   
					 <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qImmunoRoadmap Where (PatientID =" & Request.QueryString("ID")&")  order by StartingDate ", oConn, 1, 3
					%>
                      
						        
						        <%Do While not objRS.EOF %>
						       
						        <%if objRS("PlanID")>0 then %>
						                
						                <tr>
						                <td width="25%" bgcolor="#A9F5D0"><font face="Arial Black"><%=objRS("Type")%></font></td>
						                <td width="25%" bgcolor="#A9F5D0"><%=objRS("StartingDate")%></td>
						                <td width="50%" bgcolor="#A9F5D0"><b><%=objRS("EventName")%><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i>"%></b></td>
						                 </tr>
						               
						                <tr>
						                    <td></td>
						                    <td  bgcolor="#A9F5D0">by <%=objRS("LastChangeBy")%></td>
						                    <td bgcolor="#A9F5D0" colspan="2"><i><%=objRS("Comments")%></i></td>
						                </tr>
						              
						              
						       <%end if %>
						        <tr></tr>
						        <%if objRS("MaintID")>0 then 
						                Set objRS1 = Server.CreateObject("ADODB.Recordset")
					                    objRS1.Open "Select * from ImmunoMaintPlan Where (MaintID =" &objRS("MaintID")&") ", oConn, 1, 3
					                    %>
						                 <tr>
						                <td  bgcolor="#A9D0F5"><font face="Arial Black"><%=objRS("Type")%></font></td>
						                <td  bgcolor="#A9D0F5"><%=objRS("StartingDate")%></td>
						                <td  bgcolor="#A9D0F5"><b><%=objRS("EventName")%><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i>"%></b></td>
						                </tr>
						                <tr>
						                    <td></td>
						                    <td  bgcolor="#A9D0F5">by <%=objRS("LastChangeBy")%></td>
						                    <td bgcolor="#A9D0F5" colspan="2">
						                    <i><%if Len(objRS1("Med1"))>0 then response.write objRS1("Med1")%><%if Len(objRS1("Med1Goal"))>0 then response.write ", Goal = "&objRS1("Med1Goal")%></i>
						                    <i><%if Len(objRS1("Med2"))>0 then response.write "<br>"&objRS1("Med2")%><%if Len(objRS1("Med2Goal"))>0 then response.write ", Goal = "&objRS1("Med2Goal")%></i>
						                    <i><%if Len(objRS1("Med3"))>0 then response.write "<br>"&objRS1("Med3")%><%if Len(objRS1("Med3Goal"))>0 then response.write ", Goal = "&objRS1("Med3Goal")%></i>
						                    </td>
						                </tr>
						                <%if len(objRS1("PredTaperPlan"))>0 then %>
						                <tr>
						                    <td></td>
						                    <td></td>
						                    <td bgcolor="#A9D0F5" colspan="2"><i><%=objRS1("PredTaperPlan")%></i></td>
						                </tr>
						                <%end if %>
						                <%if len(objRS("Comments"))>0 then %>
						                <tr>
						                    <td></td>
						                    <td></td>
						                    <td bgcolor="#A9D0F5" colspan="2"><i><%=objRS("Comments")%></i></td>
						                </tr>
						                <%end if %>
						             
						                <%objRS1.Close
					                    Set objRS1 = Nothing %>
						        <%end if %>
						        <tr></tr>
						        <%if objRS("TreatID")>0 then %>
						                <tr>
						                <td bgcolor="#F5A9A9"><font face="Arial Black"><%=objRS("Type")%></font></td>
						                <td  bgcolor="#F5A9A9"><%=objRS("StartingDate")%></td>
						                <td bgcolor="#F5A9A9"><b><%=objRS("EventName")%><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i>"%></b>
						                </td>
						                
						                </tr>
						                
						                <tr>
						                    <td></td>
						                    <td  bgcolor="#F5A9A9">by <%=objRS("LastChangeBy")%></td>
						                    <td bgcolor="#F5A9A9" colspan="2"><i><%=objRS("Comments")%></i></td>
						                </tr>
						              
						                
						        <%end if %>
						        <tr></tr>
						        <%objRS.MoveNext
						            Loop %>
						</table>
					      
					     <%objRS.Close
					        set objRS = Nothing %> 
					      
					 
				
					 <table border=0 cellpadding="0" cellspacing="0" width="100%">
					    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qImmunoRoadmap Where (PatientID =" & Request.QueryString("ID")&")  and TreatID>0 ", oConn, 1, 3
					
					If not objRS1.EOF then%>
					     <tr>
					        <td colspan="3"><form action="treatRejectionPlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					         <input type=submit name=btnSubmit value="Update Rejection Treatment Plan" ></form></td>
					    </tr>
					<%End If
					objRS1.Close
					Set objRS1 = Nothing%>
					
					 <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qImmunoRoadmap Where (PatientID =" & Request.QueryString("ID")&") and (TreatID>0 or MaintID>0 or  PlanID>0) order by StartingDate ", oConn, 1, 3
					
					If objRS.EOF then%>
					         <form action="roadmap.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					       <tr>
						                <td width="25%" bgcolor="#D0A9F5"><font face="Arial Black">New Pre-tx Plan</font></td>
						                <td colspan="2">Per attending orders: 
					            <%					            
					            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMD">
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option >
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
								</td>
						         </tr>
						               
						                <tr>
						                    <td></td>
						                    <td  colspan="2">Plan:<br /><textarea rows=4 cols=50 name="txtPreTxPlan"></textarea></td>
						                </tr> 
						                <tr>
						                    <td></td>
    						                <td><input type=submit name=btnSubmit value="Save New Plan" ></form></td> 
					                    </tr>
						                
					<%End If
					
					objRS.Close
					Set objRS = Nothing%> 
					
		<%if Len(LTransplantDate)>0 then %>
					    <tr>
					         <td width="25%" ><form action="inductionPlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					         <input type=submit name=btnSubmit value="New Induction Plan" ></form></td>
					       
					         <td width="25%" ><form action="maintenancePlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					         <input type=submit name=btnSubmit value="New Maintenance Plan" ></form></td>
					       
					      
					         <td width="50%" ><form action="NewtreatRejectionPlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					         <input type=submit name=btnSubmit value="New Rejection Treatment Plan" ></form></td>
					    					        
					    </tr>
					</table>
					
					
					
					
					<hr />
					
					<font face="Arial Black">Prophylaxis</font>
                    
                     <table border=0 cellpadding="0" cellspacing="0" width="100%"> 
                    
                       <%Set objRS = Server.CreateObject("ADODB.Recordset")
					      objRS.Open "Select  PatientID, MAX(CMVProphyStartDate) AS MaxProDate, CMVProphy, LastChangeBy, CMVProphyDuration,CMVProphyEndDate, CMVProphyStartDate,CMVComments, PerMD from ImmunoCMVProphylaxis GROUP BY PatientID, CMVProphy, CMVProphyDuration,CMVProphyEndDate, LastChangeBy,CMVProphyStartDate,CMVComments, PerMD Having  (PatientID =" & Request.QueryString("ID")&") and len(CMVProphy)>0 order by MaxProDate ", oConn, 1, 3
					    %>       
					    
					    
					    
					    <% If  objRS.EOF then %>  
					        <tr>
					            <td bgcolor="#F3E2A9" width="25%"><font face="Arial Black">CMV Prophylaxis</font></td>
					            <td bgcolor="#F3E2A9" width="25%"></td>
					            <td bgcolor="#F3E2A9" width="50%"><b>None</b></td>
					        </tr>
                             <tr></tr> 
                        <%else %>   
                        
                                 <tr>
						                <td bgcolor="#F3E2A9" width="25%"><font face="Arial Black">CMV Prophylaxis</font></td>
						                <td  bgcolor="#F3E2A9" width="25%"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9" width="50%"><b><%=objRS("CMVProphy")%></b> <%if Len(objRS("CMVProphyDuration"))>0 then response.write objRS("CMVProphyDuration")&" days "%><%if Len(objRS("CMVProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("CMVProphyEndDate")&")"%></td>
						             </tr>
					                
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                     
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("CMVComments")%></i></td>
						                    
						                </tr>
						               
					                  <tr></tr>
						            
						            <%objRS.MoveNext%>
						               
                              <%Do While not objRS.EOF %>   
                         
					                 <tr>
						                <td ></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("CMVProphy")%></b> <%if Len(objRS("CMVProphyDuration"))>0 then response.write objRS("CMVProphyDuration")&" days "%><%if Len(objRS("CMVProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("CMVProphyEndDate")&")"%></td>
						             </tr>
					                 
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("CMVComments")%></i></td>
						                </tr>
						               
					                  <tr></tr>
						            
						            <%objRS.MoveNext
						            Loop %>
                    
					        
					          
					     <%end if%>    
                        
                        <%objRS.Close
					     Set objRS = Nothing%>
					     
					     
					      <%Set objRS = Server.CreateObject("ADODB.Recordset")
					      objRS.Open "Select  PatientID, MAX(HSVProphyStartDate) AS MaxProDate, HSVProphy, LastChangeBy,HSVProphyDuration, HSVProphyEndDate,HSVProphyStartDate,HSVComments,PerMD from ImmunoHSVProphylaxis GROUP BY PatientID, HSVProphy, HSVProphyDuration, HSVProphyEndDate,HSVProphyStartDate, LastChangeBy,HSVComments,PerMD Having  (PatientID =" & Request.QueryString("ID")&") and len(HSVProphy)>0 order by MaxProDate ", oConn, 1, 3
					    %>       
					    
					    
					    
					    <% If  objRS.EOF then %>  
					        <tr>
					            <td bgcolor="#F3E2A9"><font face="Arial Black">HSV Prophylaxis</font></td>
					            <td bgcolor="#F3E2A9"></td>
					            <td bgcolor="#F3E2A9"><b>None</b></td>
					        </tr>
                             <tr></tr> 
                        <%else %>   
                        
                                 <tr>
						                <td bgcolor="#F3E2A9"><font face="Arial Black">HSV Prophylaxis</font></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("HSVProphy")%></b> <%if Len(objRS("HSVProphyDuration"))>0 then response.write objRS("HSVProphyDuration")&" days "%><%if Len(objRS("HSVProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("HSVProphyEndDate")&")"%></td>
						             </tr>
					                
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("HSVComments")%></i></td>
						                </tr>
						               
					                  <tr></tr>
						            
						            <%objRS.MoveNext%>
						               
                              <%Do While not objRS.EOF %>   
                         
					                 <tr>
						                <td ></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("HSVProphy")%></b> <%if Len(objRS("HSVProphyDuration"))>0 then response.write objRS("HSVProphyDuration")&" days "%><%if Len(objRS("HSVProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("HSVProphyEndDate")&")"%></td>
						             </tr>
					                
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("HSVComments")%></i></td>
						                </tr>
						              
					                  <tr></tr>
						            
						            <%objRS.MoveNext
						            Loop %>
                    
					        
					          
					     <%end if%>    
                        
                        <%objRS.Close
					     Set objRS = Nothing%> 
					     
                      
                       <%Set objRS = Server.CreateObject("ADODB.Recordset")
					     objRS.Open "Select  PatientID, MAX(FungalProphyStartDate) AS MaxProDate,LastChangeBy, FungalProphy, FungalProphyDuration,FungalProphyStartDate,FungalProphyEndDate, FungalComments,PerMD from ImmunoFungalProphylaxis GROUP BY PatientID, FungalProphy, FungalProphyDuration, LastChangeBy,FungalProphyEndDate,FungalProphyStartDate,FungalComments,PerMD Having (PatientID =" & Request.QueryString("ID")&") and len(FungalProphy)>0 order by MaxProDate ", oConn, 1, 3
					    %>       
					    
					    
					    
					    <% If  objRS.EOF then %>  
					        <tr>
					            <td bgcolor="#F3E2A9"><font face="Arial Black">Fungal Prophylaxis</font></td>
					            <td bgcolor="#F3E2A9"></td>
					            <td bgcolor="#F3E2A9"><b>None</b></td>
					        </tr>
                             <tr></tr>
                        <%else %>   
                        
                                 <tr>
						                <td bgcolor="#F3E2A9"><font face="Arial Black">Fungal Prophylaxis</font></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("FungalProphy")%></b> <%if Len(objRS("FungalProphyDuration"))>0 then response.write objRS("FungalProphyDuration")&" days "%><%if Len(objRS("FungalProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("FungalProphyEndDate")&")"%></td>
						             </tr>
					               
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("FungalComments")%></i></td>
						                </tr>
						               
					                  <tr></tr>
						            
						            <%objRS.MoveNext%>
						               
                              <%Do While not objRS.EOF %>   
                         
					                 <tr>
						                <td ></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("FungalProphy")%></b> <%if Len(objRS("FungalProphyDuration"))>0 then response.write objRS("FungalProphyDuration")&" days "%><%if Len(objRS("FungalProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("FungalProphyEndDate")&")"%></td>
						             </tr>
					               
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("FungalComments")%></i></td>
						                </tr>
						        
					                  <tr></tr>
						            
						            <%objRS.MoveNext
						            Loop %>
                    
					        
					          
					     <%end if%>    
                        
                        <%objRS.Close
					     Set objRS = Nothing%>
					     
					      <%Set objRS = Server.CreateObject("ADODB.Recordset")
					     objRS.Open "Select  PatientID, MAX(PCPProphyStartDate) AS MaxProDate, PCPProphy, PCPProphyDuration, LastChangeBy,PCPProphyEndDate,PCPProphyStartDate,PCPComments,PerMD from ImmunoPCPProphylaxis GROUP BY PatientID, PCPProphy, PCPProphyDuration, PCPProphyEndDate,LastChangeBy,PCPProphyStartDate, PCPComments,PerMD Having (PatientID =" & Request.QueryString("ID")&") and len(PCPProphy)>0 order by MaxProDate ", oConn, 1, 3
					    %>       
					    
					    
					    
					    <% If  objRS.EOF then %>  
					        <tr>
					            <td bgcolor="#F3E2A9"><font face="Arial Black">PCP Prophylaxis</font></td>
					            <td bgcolor="#F3E2A9"></td>
					            <td bgcolor="#F3E2A9"><b>None</b></td>
					        </tr>
                            <tr></tr>  
                        <%else %>   
                        
                                 <tr>
						                <td bgcolor="#F3E2A9"><font face="Arial Black">PCP Prophylaxis</font></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("PCPProphy")%></b> <%if Len(objRS("PCPProphyDuration"))>0 then response.write objRS("PCPProphyDuration")&" days "%><%if Len(objRS("PCPProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("PCPProphyEndDate")&")"%></td>
						             </tr>
					                
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("PCPComments")%></i></td>
						                </tr>
						              
					                  <tr></tr>
						            
						            <%objRS.MoveNext%>
						               
                              <%Do While not objRS.EOF %>   
                         
					                 <tr>
						                <td ></td>
						                <td  bgcolor="#F3E2A9"><%=FormatDateTime(objRS("MaxProDate"),2)%></td>
						                <td bgcolor="#F3E2A9"><b><%=objRS("PCPProphy")%></b> <%if Len(objRS("PCPProphyDuration"))>0 then response.write objRS("PCPProphyDuration")&" days "%><%if Len(objRS("PCPProphyEndDate"))>0 then response.write "<i> (est. end date "&objRS("PCPProphyEndDate")&")"%></td>
						             </tr>
					              
						                <tr>
						                    <td></td>
						                    <td bgcolor="#F3E2A9">by <%=objRS("LastChangeBy") %></td>
						                    <td bgcolor="#F3E2A9" colspan="2"><%if len(objRS("PerMD"))>0 then response.write " <i>(Per Dr. "&objRS("PerMD") &")</i><br>"%><i><%=objRS("PCPComments")%></i></td>
						                </tr>
						             
					                  <tr></tr>
						            
						            <%objRS.MoveNext
						            Loop %>
                    
					        
					          
					     <%end if%>    
                        
                        <%objRS.Close
					     Set objRS = Nothing%>
					     
					     
					     
					     
					     	</table>
                    
                            <form action="ProphylaxisPlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					         <input type=submit name=btnSubmit value="Prophylaxis Plan" ></form>
					         
					         
					         
					         <%Dim rsCMV, rsHSV, rsFungal, rsPCP, nDex, nMonth, nYear, dtDate
				            ' Get the current date
				            dtDate = Now()

				            ' Set the Month and Year
				            nMonth = Request.QueryString("nMonth")
				            nYear = Request.QueryString("nYear")
				            if nMonth = "" then nMonth = Month(dtDate)
				            if nYear = "" then nYear = Year(dtDate)

				            ' Set the date to the first of the current month
				            dtDate = DateSerial(nYear, nMonth, 1)

				           
				                      %>
				            
				            <form  action="Roadmap.asp?ID=<%=Request.QueryString("ID")%>" method=get name="DateSelect">
				                 <input type="hidden" name="ID" value="<%=Request.QueryString("ID")%>" >
                                  <table border="0" cellpadding="0" cellspacing="0" >
				                            <tr><td colspan=2><select name="nMonth" onChange="DateSelect.submit();"><%
                                  for nDex = 1 to 12
                                     Response.Write "<option value=""" & nDex & """"
                                     if MonthName(nDex) = MonthName(nMonth) then
                                        Response.Write " selected"
                                     end if
                                     Response.Write ">" & MonthName(nDex)
                                  next %></select>&nbsp;
                               <select name="nYear" onChange="DateSelect.submit();"><%
                                 for nDex = nYear-1 to nYear+2
                                     Response.Write "<option value=""" & nDex & """"
                                     if nDex = CInt(nYear) then Response.Write " selected"
                                     Response.Write ">" & nDex
                                  next %></select></td></tr>

                            <tr><td colspan=2>
                               <table border=1 bgcolor="gray" cellpadding=3>
                               <tr bgcolor="Blue"><td width=90><font color="white"><b>Sunday</b></font></td>
                                  <td width=90><font color="white"><b>Monday</b></font></td>
                                  <td width=90><font color="white"><b>Tuesday</b></font></td>
                                  <td width=90><font color="white"><b>Wednesday</b></font></td>
                                  <td width=90><font color="white"><b>Thursday</b></font></td>
                                  <td width=90><font color="white"><b>Friday</b></font></td>
                                  <td width=90><font color="white"><b>Saturday</b></font></td></tr>
                               <tr bgcolor="#ffffc0">
                                  <%
                                  ' Add blank cells until the proper day
                                  for nDex = 1 to Weekday(dtDate) - 1
                                     Response.Write "<td bgcolor=""#c0c0c0"">&nbsp;</td>"
                                  next

                                  do
                                     Response.Write "<td valign=""top""><a href=ProphylaxisPlan.asp?ID="&Request.QueryString("ID")& ">" & Day(dtDate) & "</a>"

                                    Set rsCMV = oConn.Execute ("GetCMVSchedule '"&dtDate&"', " & Request.QueryString("ID"))
				                    Set rsHSV = oConn.Execute ("GetHSVSchedule '"&dtDate&"', " & Request.QueryString("ID"))
				                    Set rsFungal = oConn.Execute ("GetFungalSchedule '"&dtDate&"', " & Request.QueryString("ID"))
				                    Set rsPCP = oConn.Execute ("GetPCPSchedule '"&dtDate&"', " & Request.QueryString("ID"))

                                     if not rsCMV.EOF or not rsHSV.EOF or not rsFungal.EOF or not rsPCP.EOF then
                                        'do
                                           %>
                                           
                                           <table>
                                           <%if not rsCMV.EOF then%>
                                                <%if  rsCMV("nStartDay") <= dtDate and rsCMV("nEndDay") >= dtDate then  %>
                                                 <tr bgcolor="#D8CEF6" style="height:15px;"><td><font size=-2><%=rsCMV("CMVProphy") %>  <%if len(rsCMV("CMVComments"))>0 then response.write "<i> ("&rsCMV("CMVComments")&")</i>" %></font></td></tr>
                                                 <%else %>
                                                 <tr style="height:15px;">&nbsp;</tr>
                                                 <%end if %>
                                           <%else %>
                                           <tr style="height:15px;">&nbsp;</tr>
                                           <%end if %>      
                                           
                                           <%if not rsHSV.EOF then%>
                                                   <%if rsHSV("nStartDay") <= dtDate and rsHSV("nEndDay") >= dtDate then  %>
                                                   <tr bgcolor="#CEF6EC" style="height:15px;"><td><font size=-2><%=rsHSV("HSVProphy") %>  <%if len(rsHSV("HSVComments"))>0 then response.write "<i> ("&rsHSV("HSVComments")&")</i>" %></font></td></tr>
                                                   <%else %>
                                                   <tr style="height:15px;">&nbsp;</tr>
                                                   <%end if %>
                                           <%else %>
                                           <tr style="height:15px;">&nbsp;</tr>
                                           <%end if %>          
                                           
                                           <%if not rsFungal.EOF then%>
                                                   <%if rsFungal("nStartDay") <= dtDate and rsFungal("nEndDay") >= dtDate then  %>
                                                   <tr bgcolor="Yellow" style="height:15px;"><td><font size=-2><%=rsFungal("FungalProphy") %>  <%if len(rsFungal("FungalComments"))>0 then response.write "<i> ("&rsFungal("FungalComments")&")</i>" %></font></td></tr>
                                                   <%else %>
                                                   <tr style="height:15px;">&nbsp;</tr>
                                                   <%end if %>
                                           <%else %>
                                           <tr style="height:15px;">&nbsp;</tr>
                                           <%end if %>        
                                           
                                           <%if not rsPCP.EOF then%>
                                                   <%if rsPCP("nStartDay") <= dtDate and rsPCP("nEndDay") >= dtDate then  %>
                                                   <tr bgcolor="Pink" style="height:15px;"><td><font size=-2><%=rsPCP("PCPProphy") %>  <%if len(rsPCP("PCPComments"))>0 then response.write "<i> ("&rsPCP("PCPComments")&")</i>" %></font></td></tr>
                                                   <%else %>
                                                   <tr style="height:15px;">&nbsp;</tr>
                                                   <%end if %>
                                            <%else %>
                                           <tr style="height:15px;">&nbsp;</tr>
                                           <%end if %>         
                                          
                                           </table>

                                           <%
                                           'rs.MoveNext

                                           'if rs.EOF then exit do
                                        'loop
                                     end if
                                     
                                     rsCMV.Close
	                                Set rsCMV = Nothing
	                                rsHSV.Close
	                                Set rsHSV = Nothing
	                                rsFungal.Close
	                                Set rsFungal = Nothing
	                                rsPCP.Close
	                                Set rsPCP = Nothing

                                        Response.Write "</td>"

                                        if WeekDay(dtDate) = 7 then
                                           Response.Write "</tr>" & vbCrLf & "<tr  bgcolor=""#ffffc0"">"
                                        end if
                                        dtDate = DateAdd("d", 1, dtDate)
                                     loop until (Month(dtDate) <> CInt(nMonth))

                                     ' Add blank cells to fill out the rest of the month if needed
                                     if Weekday(dtDate) <> 1 then
                                        for nDex = Weekday(dtDate) to 7
                                           Response.Write "<td bgcolor=""#C0C0C0"">&nbsp;</td>"
                                        next
                                     end if
                                     %>
                                  </tr>
                               </table></td></tr>

                            <tr><td colspan=2 align="center"><b></td></tr>

                            <tr><td><a href="Roadmap.asp?ID=<%=Request.QueryString("ID")%>&nMonth=<%
                                        if nMonth = 1 then
                                           Response.Write "12&nYear=" & nYear - 1
                                        else
                                           Response.Write nMonth - 1 & "&nYear=" & nYear
                                        end if %>"><b>&lt;- Previous Month</b></a></td>
                                  <td align=right><a href="Roadmap.asp?ID=<%=Request.QueryString("ID")%>&nMonth=<%
                                     if nMonth = 12 then
                                        Response.Write "1&nYear=" & nYear + 1
                                     else
                                        Response.Write nMonth + 1 & "&nYear=" & nYear
                                     end if %>"><b>Next Month - &gt;</b></a>
                                  </td>
                               </tr>
                            </table>

                            </form>
					         
					         
                  
   <%
   
   
   End if %>                          
                    
               
               	<hr />
					
<%End if %>
				    <%			
					
		
		
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		UserRS.Close
		Set UserRS=Nothing
	
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

