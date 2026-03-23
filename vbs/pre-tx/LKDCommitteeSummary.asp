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
					Dim rs1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objCmd4
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim pp1
					Dim pp2
					Dim pp3
					Dim RecCMV
					Dim attendeesIDs
					attendeesIDs = "0"
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "
					Dim pendingNote
					pendingNote = ""
					Dim contraindicationsNote
					contraindicationsNote = ""
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                     Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					
					Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	                objRS4.Open "Select * from Employees Where EmployeeLogin='"&UserRS("UserLogin")&"' ", oConn, 1, 3
	                
	              
		            adCmdText = 1

' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatientCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDConference"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")



					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					If objRS("Gender") = "F" Then
							pp1 = "she"
							pp2 = "her"
							pp3 = "Ms."
						Else
							pp1 = "he"
							pp2 = "his"
							pp3 = "Mr."
						End If
                        
                        
                            if objRS("ReasonTreatInf") then note = note &"<br>- Acute infection that is curable and requires finite period of treatment"
					        if objRS("ReasonMildPb") then note = note &"<br>- Detection of a mild medical problem that can be adequately medically managed and is well-controlled prior to and after organ donation, and that is not associated with increased morbidity for the donor (example: hypothyroidism)"
					        if objRS("ReasonTreatMental") then note = note &"<br>- Presence of active, treatable mental illness. Mental illness must be well controlled and there must be a treatment plan that includes routine psychology or psychiatry follow-up.  Patients with mental health issues must have a good social support system"
					        if objRS("ReasonWeight") then note = note &"<br>- BMI >/= 30 with no associated metabolic or other comorbidities. Must be able to lose weight to achieve BMI < 30 to be considered as a potential live donor"
					        if objRS("ReasonInadequateSupport") then note = note &"<br>- Limited care support.  Potential donors will need to continue to identify appropriate caregivers"
					        if objRS("ReasonAbdSurgery") then note = note &"<br>- Significant complications from prior surgery"
					        if objRS("ReasonFin") then note = note &"<br>- No insurance coverage"
					        if objRS("ReasonLabs") then note = note &"<br>- Laboratory or histologic abnormalities that make live kidney donation unsuitable for the donor and/or recipient"
					        if objRS("ReasonAnatomie") then note = note &"<br>- Imaging abnormalities or variations in anatomy that make live kidney donation unsuitable for the donor and/or recipient"
					        if objRS("ReasonInfection") then note = note &"<br>- Chronic, untreatable infection"
					        if objRS("ReasonKStones") then note = note &"<br>- Stones in both kidneys and/or H/O multiple kidney stones"
					        if objRS("ReasonMedical") then note = note &"<br>- Severe pulmonary and/or cardiovascular disease; or other significant medical diagnosis or comorbidity that makes live kidney donation unsuitable for the potential donor"
					        if objRS("ReasonNutrition") then note = note &"<br>- Severe malnutrition including a BMI less than 18kg/m2"
					        if objRS("ReasonRefuseBlood") then note = note &"<br>- Refusal of blood products in altruistic donation"
					        if objRS("ReasonHIV") then note = note &"<br>- HIV infection / Hepatitis B infection"
					        if objRS("ReasonCancer") then note = note &"<br>- Malignancy or history of malignancy"
					        if objRS("ReasonPsychSo") then note = note &"<br>- Mental illness that is refractory to treatment/medication, or with a pervasive history of non-compliance with mental health treatment"
					        if objRS("ReasonDrug") then note = note &"<br>- Active, or recent within the past 5 years, use of illegal drugs and/or any history of previous treatment for chemical dependency"
					        if objRS("ReasonMedsCompl") then note = note &"<br>- Inability to personally understand, actively engage in, and manage the medical evaluation and testing involved in the kidney donor evaluation"
					        if objRS("ReasonNonCompl") then note = note &"<br>- Inability or unwillingness to follow directions outlined by health care providers and caregivers.  This includes the inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed"
					        if objRS("ReasonHomeSupport") then note = note &"<br>- Lack of reliable, consistent caregivers.  This means not having people available during and after live kidney donation surgery to provide care"
					        if objRS("ReasonCoercion") then note = note &"<br>- Concerns for coercion of the donor candidate"
					       
					        
					        if Len(objRS("OtherReason"))>0 then note = note &"<br>- "&objRS("OtherReason") 
					        
					        
                             contraindicationsNote = note
                                
                                note= ""

				
												
						note = "<html>"
						note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
						note = note & "<br>DOB: "&objRS("DOB")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
						note = note & "<br>Living Kidney Donor Selection Committee Summary"
						note = note & "<br>Selection Committee Date: "&objRS("Committee")
						note = note & "<br>MAX Clinic Note authenticated by "&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&" on "&Date&" "&Time
					
					
						
						note = note & "<br><br><br><b><font size=+1>Living Kidney Donor Selection Committee Summary</font></b>"
						note = note &"<br>"
						note = note &"<br>This summary reflects the unanimous decision of all members of the UWMC Living Kidney Donor Selection Committee, based on utilization of the UWMC Living Kidney Donor Selection Criteria."
						note = note &"<br>"
						note = note &"<br><b>Selection committee date: </b>"&objRS("Committee")
						note = note &"<br><br><b>Attendees:</b>"
						
						If not isNull(objRS("MD1ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD1ID")
						If not isNull(objRS("MD2ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD2ID")
						If not isNull(objRS("MD3ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD3ID")
						If not isNull(objRS("MD4ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD4ID")
						If not isNull(objRS("MD5ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD5ID")
						If not isNull(objRS("MD6ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD6ID")
						If not isNull(objRS("MD7ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD7ID")
						If not isNull(objRS("MD8ID")) then attendeesIDs = attendeesIDs&", "&objRS("MD8ID")
						
						
												
						Set rs1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeID in ("&attendeesIDs&") order by EmployLName")
						Do While Not rs1.EOF
							note = note & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then note = note & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						
						If Len(objRS("OtherMD1")) > 0 Then note = note & "<br>"&objRS("OtherMD1")
						If Len(objRS("OtherMD2")) > 0 Then note = note & "<br>"&objRS("OtherMD2")
						If Len(objRS("OtherMD3")) > 0 Then note = note & "<br>"&objRS("OtherMD3")
						If Len(objRS("OtherMD4")) > 0 Then note = note & "<br>"&objRS("OtherMD4")
						
						attendeesIDs = "0"
						If not isNull(objRS("SW1ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW1ID")
						If not isNull(objRS("SW2ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW2ID")
						If not isNull(objRS("SW3ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW3ID")
						If not isNull(objRS("SW4ID")) then attendeesIDs = attendeesIDs&", "&objRS("SW4ID")
						If not isNull(objRS("Diet1ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet1ID")
						If not isNull(objRS("Diet2ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet2ID")
						If not isNull(objRS("Diet3ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet3ID")
						If not isNull(objRS("Diet4ID")) then attendeesIDs = attendeesIDs&", "&objRS("Diet4ID")
						If not isNull(objRS("TxCoord1ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord1ID")
						If not isNull(objRS("TxCoord2ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord2ID")
						If not isNull(objRS("TxCoord3ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord3ID")
						If not isNull(objRS("TxCoord4ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxCoord4ID")
						If not isNull(objRS("TxTeam1ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam1ID")
						If not isNull(objRS("TxTeam2ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam2ID")
						If not isNull(objRS("TxTeam3ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam3ID")
						If not isNull(objRS("TxTeam4ID")) then attendeesIDs = attendeesIDs&", "&objRS("TxTeam4ID")
						
						Set rs1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeID in ("&attendeesIDs&") order by EmployLName")
						Do While Not rs1.EOF
							note = note & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then note = note & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						
						note = note &"<br>"
						note = note &"<br><b>Diagnosis:</b> Consideration for live kidney donation"
						
						
						note = note &"<br><br><b>Selection Committee Decision:</b>"
						
						
						If Len(objRS("Decision"))=0 or IsNull(objRS("Decision")) then
						   note = note &"<br>"&objRS("ItemsPending") 
					     
					        
						
						elseIf objRS("Decision")="Denied"  then
					    	note = note &"<br>Patient is not a candidate for kidney donation at UWMC as "&pp1&" does not meet the selection criteria, due to the presence of the following absolute and/or relative contraindications as outlined below. "
					        note = note &"<br><br><b>Contraindications for live kidney Donation:</b>"
					        note = note &contraindicationsNote
					        
					       					         
					      					    
					    ElseIf objRS("Decision")="Deferred" then
					    
					        note = note &"<br>Patient's candidacy is deferred at this time." 
					         note = note &"<br><br><b>Contraindications for Living Kidney Donation:</b>"
					        note = note &"<br>The following relative contraindications were identified during the evaluation and will require additional review, diagnostic studies and/or completion prior to re-consideration for kidney donation:"
					        note = note &contraindicationsNote
					         
					        If len(objRS("ItemsPending"))>0 then
					        note = note &"<br><br>The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for kidney donation.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding "&pp2&" donation process: " 
					        note = note &"<br>"&objRS("ItemsPending") 
					        end if
					        
					     
					   
					    Else
					    
					        note = note &"<br>Patient meets selection criteria set forth by the UWMC Living Kidney Donor Selection Committee for kidney donation including:"   
					        note = note &"<br> - At least 18 years old and under 70"
					        note = note &"<br> - In good physical and mental health with adequate kidney functional reserve for donation"
					        note = note &"<br> - Free from diabetes, cancer, HIV, hepatitis, or kidney diseases"
					        note = note &"<br> - Free from risk factors with potential for future kidney damage "
					        note = note &"<br> - Be willing to donate of their own free will"
					        note = note &"<br> - Be well informed of the risks, benefits, and potential outcomes, both good and bad, for both the donor and recipient"
					        note = note &"<br> - Have good family support of the decision"
					        note = note &"<br> - Have no alcohol or substance abuse problems"
					        note = note &"<br> - Free of psychiatric illness or psychiatric diagnoses well controlled over an extended period of time"
					        note = note &"<br> - Commitment to continue the healthy life style and regular preventive health care"
					        note = note &"<br> - Not currently incarcerated"
					        
					        
					        If len(objRS("ItemsPending"))>0 then
					        note = note &"<br><br>The following items are required to be completed:"
					        note = note &"<br>"&objRS("ItemsPending") 
					        end if
					         
					    End If
					    
					    note = note & "<p><br><br><b>Signature Line</b>"
						note = note & "<br>Electronically Reviewed/Signed On: "&Date
                        note = note & "<br>______________________________________________________"
						note = note & "<br><br>The Living Donor Program "
						note = note & "<br>University of Washington Medical Center "
						note = note & "<br>Box 356174 "
						note = note & "<br></html>"
						
						
	    If Request.Form("btnSubmit") = "SEND" Then 
	
	         	         
	    	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
		        saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",objRS("Committee"),"","","","","",""		
		        
		                'Start building the SQL string to update insurance table
					    strSQL = "UPDATE CommitteeConf SET "

					    'Add the value to the SQL string
					    strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					
						strSQL = strSQL & ", MinutesAuthDate = '"& Cstr(Date) & "'"
						
						strSQL = strSQL & ", MinutesAuthBy = '"&Cstr(userRS("userName")) & ", "&objRS4("Prefixe")&"'"
					

					    'Set the Where clause
					    strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					    'Create the command object
					    Set objCmd4 = Server.CreateObject("ADODB.Command")

					    'Set the command object properties
					    Set objCmd4.ActiveConnection = oConn
					    objCmd4.CommandText = strSQL
					    objCmd4.CommandType = adCmdText

					    'Execute the command
					    objCmd4.Execute

					    'Close and dereference database objects
					    Set objCmd4 = Nothing	
					    
					    'Start building the SQL string to insert regulation of form signed
					    strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Committee summary to EMR','"&Date&"', '"& Cstr(UserRS("UserName"))&"'  "
                        'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert &") "& strValues &")"
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference
						Set objCmd4 = Nothing
    	    
    	    
	  
	    
	    Else			%>
				<form action="LKDcommitteeSummary.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		    	<input type=submit name=btnSubmit value="SEND" >
		        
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
