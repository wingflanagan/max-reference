<%Option Explicit%>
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
					Dim objRS3
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd2
					Dim objREmploy
					Dim objParm2
					Dim objCmd1
					Dim objParm1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					
' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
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
					
					Set objREmploy =  Server.CreateObject("ADODB.Recordset")
				    objREmploy.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
					
					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select* from qNurseEmail where (PatientID =" & Request.QueryString("ID")&") and Organ='Liver' order by ReferralDate desc ", oConn, 1, 3
            
                    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from MeldScore where (ReferralID =" & Request.QueryString("Referral")&")  order by ScoreDate desc ", oConn, 1, 3

        if Request.Form("Action") = "Checked" Then 	
                      adCmdText = 1
        
                     If Request.Form("btnSubmit") = "Print Preview and Add Communication" Then
           
					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&DAte()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objREmploy("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Action' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Request for outside workup testing faxed to outside providers.' "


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
               
					End If
						
        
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
							
							Do While Not objRS1.EOF%>
						
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"><font size=+1><i>Liver Transplant Services </i></font></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br>					
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>DATE: <%=Date%></b></td>
					
							<td width="50%">PAGES: <%=Request.Form("txtPages")(1)%> (including this cover)</td>
						
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>TO:</b></td>
							<td width="50%"><b>FROM:</td>
						</tr>
						<tr><td > <font size=+1><%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %></td>
							<td><font size=+1><%if not objRS.EOF then response.write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%></td>
						</tr>
						<tr><td > <font size=+1><br>NPI: <%=objRS1("NPI")%></td>
							<td><font size=+1><br>Pre-Liver Transplant Coordinator</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS1("Phone")%></td>
							<td><font size=+1>Telephone: <%=objREmploy("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>FAX: <%=objRS1("Fax")%></td>
							<td><font size=+1><br>FAX: 206-598-5334</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
																
						
						</table>
						<br>
						<font size="+2">Regarding: <%=objRS2("Lastname")&", "&objRS2("firstname")%>  (DOB: <%=objRS2("DOB")%>)</font>
						<br />
						<%if len(Request.Form("txtComment"&objRS1("PhysicianID")))>0 then %>
						<br /><b>Comment: <%=Request.Form("txtComment"&objRS1("PhysicianID"))%></textarea></b>
						<%end if %>
						<hr>
						<br>
						<br>
						<br>
						<font size=-1>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that</b> Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
						</font>
						<p style="page-break-before: always">
						
						<%objRS1.MoveNext
							Loop
							
							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing%>
						
						
						<br>
						<b>REGARDING PATIENT: </b>
							<br><%=objRS2("FirstName")&" "& objRS2("LastName")&" "%>	<%="  DOB: "&objRS2("DOB")%></td>
						<br><br>
						We want to thank you for referring your patient to the University of Washington Medical Center. We believe your patient is a good candidate for a liver transplant evaluation.
						Before we can present <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%> case to the transplant committee <%if objRS2("Gender")="F" then response.write "she" else if objRS2("Gender")="M" then response.write "he"%> must have <b>all</b> of the following tests completed. Due to the patient's MELD score, we have asked that <%if objRS2("Gender")="F" then response.write "she" else if objRS2("Gender")="M" then response.write "he"%> gets the following tests completed by <%=DateAdd("ww",4, Date)%>.
						<br>
				        <%Dim HisHer
				        if objRS2("Gender")="F" then HisHer = "her" else if objRS2("Gender")="M" then HisHer = "his"%>
						<ul>
						<%if Request.Form("Checkbox1")="on" then response.write "<li><b>Immunizations</b><ul>"%>
						 
							<%if Request.Form("Checkbox2")="on" then response.write "<li><b>Tetanus/Diphtheria/Pertussis vaccine (Tdap)</b> - This vaccine is required if the last vaccine was more than 10 years ago, if the vaccine was received within the last 10 years but did not have the Pertussis portion, or if unknown when the last vaccine was received."%>
							<%if Request.Form("Checkbox3")="on" then response.write "<li><b>Prevnar vaccine</b> - Required if the patient did not have a pneumococcal vaccine within the last year.  If the patient has NEVER had a pneumococcal vaccine, give a Prevnar vaccine followed by a Pneumovax 2 months later.  If the patient has received a Pneumovax in their lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar is given."%>
							<%if Request.Form("Checkbox7")="on" then response.write "<li><b>Shingrix (Shingles vaccine)</b> - This is required for ages 50 or older. Patients on any type of immunosuppression medication cannot receive this vaccine. Shingrix vaccine is a two dose series given at 0 & 2-6 months prior to transplant."%>
						    <%if Request.Form("Checkbox21")="on" then response.write "<li><b>Varivax (VZV vaccine)</b> - Our mutual patient has had "&HisHer&" VZV serology checked at our institution. The VZV results were negative. We recommend the patient to receive Varivax Vaccine as prescribed by the CDC recommendations. Give vaccine now and again in 2 months."%>
						    <%if Request.Form("Checkbox22")="on" then response.write "<li><b>HPV vaccine</b> - This is required for ages 45 and under. Patients should recieve vaccines per CDC guidelines given at 0, 1-2, and 6 months."%>	
							<%if Request.Form("Checkbox19")="on" then response.write "<li><b>Influenza vaccine</b> - Required annually."%>
						    <%if Request.Form("Checkbox1")="on" then response.write "</ul>"%>
						
						<%if Request.Form("Checkbox8")="on" then %>
						<br />
						<li><b>24-hour Creatinine Clearance/24-hour Total Protein urine collection</b> - The testing results that we need to receive are:
							<ul><li>Creatinine Clearance
							<li>Total Protein
							<li>Collection Volume
							<li>Basic Metabolic Panel (Serum; patient will need blood draw when dropping off urine sample)
						    </ul>
						 <%end If %>    	
						<%if Request.Form("Checkbox15")="on" then response.write "<br /><li><b>Urine Toxicology Screens</b> - Please have your patient undergo random urine toxicology screens to include marijuana and alcohol for the next 3 months. Please fax results within 5 business days to our attention for our review."%>
						<%if Request.Form("Checkbox16")="on" then response.write "<br /><li><b>Urine Toxicology Screens</b> - Please have your patient undergo random urine toxicology screens to include marijuana and alcohol for the next 6 months. Please fax results within 5 business days to our attention for our review."%>
						
						<%if Request.Form("Checkbox9")="on" then response.write "<br /><br><li><b>DEXA scan (bone density screening)</b> - These results are valid if performed within the last two years."%>
						 <%if Request.Form("Checkbox10")="on" then response.write "<br /><br /><li><b>EGD/Upper Endoscopy</b> - This is required for all patients. These results are valid if performed within the last 12 months."%>
						 <%if Request.Form("Checkbox11")="on" then response.write "<br /><br /><li><b>Colonoscopy</b> - This is required for all patients age 50 and older. It is also required for all patients with the diagnosis of PSC regardless of age. The results are valid if performed within the last 5 years. We must also receive any pathology reports associated with this procedure."%>
						 <%if Request.Form("Checkbox12")="on" then response.write "<br /><br /><li><b>Dental Clearance</b> - The patient has received the required form. This is required to show that the patient is infection free."%>
						 <%if Request.Form("Checkbox13")="on" then response.write "<br /><br /><li><b>Pap Smear</b> - This is required for all female patients. These results are valid if performed within the last 12 months."%>
						 <%if Request.Form("Checkbox14")="on" then response.write "<br /><br /><li><b>Mammogram</b> - This is required for all female patients age 40 or older. These results are valid if performed within the last 12 months."%>
					  	<%if Request.Form("Checkbox4")="on" then response.write "<br /><br /><li><b>Hepatitis A vaccine series</b> - Please fax all documentation of vaccine administration to the nurse coordinator.<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine."%>
						<%if Request.Form("Checkbox18")="on" then response.write "<br /><br /><li><b>Hepatitis B vaccine series</b> - Please fax all documentation of vaccine administration to the nurse coordinator.<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine."%>
						<%if Request.Form("Checkbox17")="on" then response.write "<br /><br /><li><b>Twinrix series (combination of both Hepatitis A and B vaccines)</b> - Response rate to hepatitis vaccination is much lower in this population. For patients who are not immune to Hepatitis B (e.g. those with anti-HBsurface <10, regardless of anti-HBcore result), we recommend use of Twinrix (combined Hepatitis A/Hepatitis B vaccine) at a double dose (2 ml) given at the usual schedule of 0, 1 month, and 6 months. This vaccine should be used even in patients who are Hepatitis A immune. Patients should have a hepatitis B surface antibody level checked about 1 month after the last vaccine in the series.<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine."%>
						<%if Request.Form("Checkbox6")="on" then response.write "<br /><br /><li><b>MMR (Measles/Mumps/Rubella)</b> - As part of the evaluation we are also testing the patient for immunity to MMR.<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine."%>
						<%if Request.Form("Checkbox20")="on" then response.write "<br /><br /><li><b>Chemical Dependency Evaluation</b> - Your patient has been requested to obtain a chemical dependency evaluation at the state-certified Chemical Dependency Treatment Center in your community."%></ul>
				<%
				
	else 
				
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

							Set objRS1 = objCmd1.Execute%>
							
							
							<form action="LOutPreTestingFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Checked" ID="Hidden1">
							
							<%Do While Not objRS1.EOF%>
							
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"><font size=+1><i>Liver Transplant Services </i></font></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br>					
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>DATE: <%=Date%></b></td>
						
						    <td width="50%">PAGES: <input type=text name=txtPages size=5 value="2"> (including this cover)</td>
					
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
						<tr><td width="50%"><b>TO:</b></td>
							<td width="50%"><b>FROM:</td>
						</tr>
						<tr><td > <font size=+1><%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %></td>
							<td><font size=+1><%if not objRS.EOF then response.write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%></td>
						</tr>
						<tr><td > <font size=+1><br>NPI: <%=objRS1("NPI")%></td>
							<td><font size=+1><br>Pre-Liver Transplant Coordinator</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						
						<tr><td><b>PHONE AND FAX NUMBERS:</td>
							<td><b>SENDERS PHONE AND FAX NUMBERS:</td>
						</tr>
						<tr>
							<td><font size=+1>Telephone: <%=objRS1("Phone")%></td>
							<td><font size=+1>Telephone: <%=objREmploy("Phone")%></td>
						</tr>
						<tr>
							<td><font size=+1><br>FAX: <%=objRS1("Fax")%></td>
							<td><font size=+1><br>FAX: 206-598-5334</td>
						</tr>
						<tr><td ><hr></td>
							<td ><hr></td>
						</tr>
																
						
						</table>
						<br>
						<font size="+2">Regarding: <%=objRS2("Lastname")&", "&objRS2("firstname")%>  (DOB: <%=objRS2("DOB")%>)</font>
						<br>
						<br />Comment: <textarea rows=2 cols=100 name="txtComment<%=objRS1("PhysicianID")%>"></textarea>
						<hr>
						<br>
						<br>
						<br>
						<font size=-1>IMPORTANT WARNING: This facsimile is a confidential communication and is transmitted for the exclusive use of the person or entity to which it is addressed. If you are not
						the intended recipient you are hereby notified that any disclosure, copying or distribution of this information is STRICTLY prohibited. If you have received this facsimile communication 
						in error, please notify us immediately by telephone and mail that communication to us at our address printed on the top of this form or destroy this facsimile.
						<br><br><b>To the extent that</b> Protected Health Information (PHI) is enclosed, please be advised that it is being faxed to you after appropriate authorization from the individual or under circumstances
						that do not require authorization. It has been disclosed to you from a designated record set whose confidentiality is protected by state and federal law. You, the recipient, are expected to maintain this information is a safe, secure and confidential manner.
						In addition, federal regulation (42 CFR part 2) prohibit any further disclosure of drug and alcohol abuse treatment information except with specific written consent of the person to whom the information pertains or the parent or legal guardian of a minor child
						to whom it pertains, unless otherwise permitted by federal law. A general authorization for the release of information is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further disclosure of sexually transmitted disease information, including HIV/AIDS, without specific written consent of the person to whom
						the information pertains, or the parent or legal guardian of a minor child to whom it pertains, unless otherwise permitted by state law. A general authorization to release information is NOT sufficient for this purpose. A general authorization for the release of information is NOT sufficient for this purpose.
						</font>
						<p style="page-break-before: always">
						
						<%objRS1.MoveNext


							Loop%>
						
						
						<br>
						<b>REGARDING PATIENT: </b>
							<br><%=objRS2("FirstName")&" "& objRS2("LastName")&" "%>	<%="  DOB: "&objRS2("DOB")%></td>
						<br><br>
						We want to thank you for referring your patient to the University of Washington Medical Center. We believe your patient is a good candidate for a liver transplant evaluation.
						Before we can present <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%> case to the transplant committee <%if objRS2("Gender")="F" then response.write "she" else if objRS2("Gender")="M" then response.write "he"%> must have <b>all</b> of the following tests completed. Due to the patient's MELD score, we have asked that <%if objRS2("Gender")="F" then response.write "she" else if objRS2("Gender")="M" then response.write "he"%> gets the following tests completed by <%=DateAdd("ww",4, Date)%>.
						<br>
				
										
						<ul>
						 <li><input type=checkbox  NAME="Checkbox1">Immunizations
						 <ul>
							<li><input type=checkbox  NAME="Checkbox2">Tetanus/Diphtheria/Pertussis vaccine (Tdap) - This vaccine is required if the last vaccine was more than 10 years ago, if the vaccine was received within the last 10 years but did not have the Pertussis portion, or if unknown when the last vaccine was received.
							<li><input type=checkbox  NAME="Checkbox3">Prevnar vaccine - Required if the patient did not have a pneumococcal vaccine within the last year.  If the patient has NEVER had a pneumococcal vaccine, give a Prevnar vaccine followed by a Pneumovax 2 months later.  If the patient has received a Pneumovax in their lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar is given.
							<li><input type=checkbox  NAME="Checkbox7">Shingrix (Shingles vaccine) - This is required for ages 50 or older. Patients on any type of immunosuppression medication cannot receive this vaccine. Shingrix vaccine is a two dose series given at 0 & 2-6 months prior to transplant.	
							<li><input type=checkbox  NAME="Checkbox21">Varivax (VZV vaccine) - Our mutual patient has had <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%> VZV serology checked at our institution. The VZV results were negative. We recommend the patient to receive Varivax Vaccine as prescribed by the CDC recommendations. Give vaccine now and again in 2 months.	
						    <li><input type=checkbox  NAME="Checkbox22">HPV vaccine - This is required for ages 45 and under. Patients should recieve vaccines per CDC guidelines given at 0, 1-2, and 6 months.	
							<li><input type=checkbox  NAME="Checkbox19">Influenza vaccine - Required annually.	
							</ul>
						 	
						<li><input type=checkbox  NAME="Checkbox8">24-hour Creatinine Clearance/24-hour Total Protein urine collection - The testing results that we need to receive are:
						    <ul><li>Creatinine Clearance
							<li>Total Protein
							<li>Collection Volume
							<li>Basic Metabolic Panel (Serum; patient will need blood draw when dropping off urine sample)
							</ul>	
						<li><input type=checkbox  NAME="Checkbox15">Urine Toxicology Screens - Please have your patient undergo random urine toxicology screens to include marijuana and alcohol for the next 3 months. Please fax results within 5 business days to our attention for our review.
						<li><input type=checkbox  NAME="Checkbox16">Urine Toxicology Screens - Please have your patient undergo random urine toxicology screens to include marijuana and alcohol for the next 6 months. Please fax results within 5 business days to our attention for our review.
						 
						<li><input type=checkbox  NAME="Checkbox9">DEXA scan (bone density screening) - These results are valid if performed within the last two years.
						<li><input type=checkbox  NAME="Checkbox10">EGD/Upper Endoscopy - This is required for all patients. These results are valid if performed within the last 12 months.
						<li><input type=checkbox  NAME="Checkbox11">Colonoscopy - This is required for all patients age 50 and older. It is also required for all patients with the diagnosis of PSC regardless of age. The results are valid if performed within the last 5 years. We must also receive any pathology reports associated with this procedure.
						<li><input type=checkbox  NAME="Checkbox12">Dental Clearance - The patient has received the required form. This is required to show that the patient is infection free.
						<li><input type=checkbox  NAME="Checkbox13">Pap Smear - This is required for all female patients. These results are valid if performed within the last 12 months.
						<li><input type=checkbox  NAME="Checkbox14">Mammogram - This is required for all female patients age 40 or older. These results are valid if performed within the last 12 months.
						<li><input type=checkbox  NAME="Checkbox4">Hepatitis A vaccine series - Please fax all documentation of vaccine administration to the nurse coordinator. 
						<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine.
						<li><input type=checkbox  NAME="Checkbox18">Hepatitis B vaccine series - Please fax all documentation of vaccine administration to the nurse coordinator. 
						<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine.
						<li><input type=checkbox  NAME="Checkbox17">Twinrix series (combination of both Hepatitis A and B vaccines) - Response rate to hepatitis vaccination is much lower in this population. For patients who are not immune to Hepatitis B (e.g. those with anti-HBsurface <10, regardless of anti-HBcore result), we recommend use of Twinrix (combined Hepatitis A/Hepatitis B vaccine) at a double dose (2 ml) given at the usual schedule of 0, 1 month, and 6 months. This vaccine should be used even in patients who are Hepatitis A immune. Patients should have a hepatitis B surface antibody level checked about 1 month after the last vaccine in the series. 
						<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine.
						<li><input type=checkbox  NAME="Checkbox6">MMR (Measles/Mumps/Rubella) - As part of the evaluation we are also testing the patient for immunity to MMR.
						<br />As results of the patient's lab work are reviewed, the patient may be asked to repeat the vaccine.
						<li><input type=checkbox  NAME="Checkbox20">Chemical Dependency Evaluation - Your patient has been requested to obtain a chemical dependency evaluation at the state-certified Chemical Dependency Treatment Center in your community.
						</ul>
						<input type=submit name=btnSubmit value="Print Preview" ID="Submit1">
						<input type=submit name=btnSubmit value="Print Preview and Add Communication" ID="Submit2"></form>
				<%
				'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
				
				end If %>
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td width="50%">Please have all test results faxed to 206-598-5334 or mailed to:</td>
							<td width="50%" >UWMC Liver Transplant Services
							                            <br />Attn: Liver Transplant Nurse Coordinator
														<br>1959 NE Pacific Street
														<br>Box 356175
														<br>Seattle, WA 98195</td>
						</tr>
						</table>
						
						<br>
						Thank you for helping us complete a thorough evaluation of this patient. If you have any questions please call 206-598-4780.
						<br />
						<br />
						<br><font size=-1>CC: UMWC Medical Records (U<%=objRS2("HospitalNum")%>)
						<br>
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

							<%If objRS1("PhysicianID")<>Cint(Request.Form("txtMDID")) then%>

							<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<br>
						<%	End If
							objRS1.MoveNext
							Loop%>

						<%'Close and dereference database objects
						    objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing%> 
						<p style="page-break-before: always">
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td width="70%"><font size=+1><i>Liver Transplant Services </i></font></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
						</tr>
						</table>
						<br />
						<br />
						<br />
						<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br />
						<br />
						To:	Healthcare providers for Solid Organ Transplant (SOT) patients
                        <br />
                        <br />
From:	UWMC SOT ID Program (Erika Lease, MD, Ajit Limaye, MD, Elizabeth Ann Misch, MD, Robert Rakita, MD, John Scott, MD)
<br />
<br />
Re:	Vaccinations for patients who have received a transplant or who have severe organ disease and are potential candidates for transplant
<br />
<br />
Provision of vaccines is a critical part of preventing infections in the transplant population. In addition to the usual vaccines (annual influenza, updated Tdap), there are several immunizations that are of particular importance for this patient group. 
<ol><li>Pneumococcal vaccines: Updated guidelines now recommend use of both pneumococcal conjugate vaccine (Prevnar 13; PCV13) in addition to our previously used pneumococcal polysaccharide vaccine (Pneumovax; PPSV23) to maximize the protective effect. Unfortunately, the resultant vaccination schedule is complex, and is dependent on prior vaccine use and the need for certain time intervals between different vaccines. We have created a pneumococcal vaccination algorithm to help in the implementation of these recommendations, which is outlined on the attached flowchart. 
Key points are: 
<br />a.	Determine if a prior pneumonia vaccine has been given, and if so, when.
<br />b.	If no pneumonia vaccine has been given, the series should start with PCV13.
<br />c.	If PPSV23 has been given previously, one should wait over 1 year after that to give PCV13.
<br />d.	After PCV13 has been given, administer PPSV23 over 8 weeks after the PCV13, and also over 5 years after any prior PPSV23.</li>
<li>Shingrix (zoster) Vaccine: Because of the increased risk of zoster/shingles after transplant, we recommend that all transplant candidates over 50 years old, without other contraindications and who have previously had chicken pox (VZV seropositive) receive Shingrix. Shingrix vaccine is a two dose series given at 0 & 2-6 months prior to transplant. Shingrix can be given to those who have previously received Zostavax (at least two months after Zostavax).  If a patient has a history of shingles, it is recommended to wait until the acute episode is resolved before givIng Shingrix. It is important to give the vaccine prior to transplant since it is NOT recommended to give post-transplant at this time. Shingrix is formulated with a potent adjuvant, which likely explains the relatively high rate of vaccine-related side effects (pain at injection site, systemic symptoms). 
<li>Hepatitis vaccines: Response rate to hepatitis vaccination is much lower in this population. For patients who are not immune to Hepatitis B (e.g. those with anti-HBsurface <10, regardless of anti-HBcore result), we recommend use of Twinrix (combined Hepatitis A/Hepatitis B vaccine) at a double dose (2 ml) given at the usual schedule of 0, 1 month, and 6 months. This vaccine should be used even in patients who are Hepatitis A immune. Patients should have a hepatitis B surface antibody level checked about 1 month after the last vaccine in the series. 
</ol>
<p>For post-transplant patients, we recommend waiting until at least 6 months post-transplant (or post- anti-lymphocyte antibody therapy (ATG)) to commence or resume the vaccine schedule. All live vaccines (e.g. MMR, varivax) are contraindicated in immunosuppressed post-transplant patients.
Please let us know if you have any questions about vaccinations.
			<%	
						
					objRS.Close
					Set objRS = Nothing
					
					objREmploy.Close
					Set objREmploy = Nothing

				'Close and dereference database objects

                    objRS3.Close
					Set objRS3 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing
					
					
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
