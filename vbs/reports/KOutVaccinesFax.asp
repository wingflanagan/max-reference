<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>
<head>
    <meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
    <meta name="generator" content="Adobe GoLive 4">
    <title>MAX Report</title>
    <link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
</head>
<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0"
    leftmargin="0" topmargin="0">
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
					objRS.Open "Select* from qNurseEmail where (PatientID =" & Request.QueryString("ID")&") and Organ<>'Liver' order by ReferralDate desc ", oConn, 1, 3
            
                   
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
					strValues = strValues &", 'Request for immunization testing faxed to outside providers.' "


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
        <table border="0" cellpadding="0" cellspacing="0" width="100%" id="Table1">
            <tr>
                <td width="70%">
                    <font size="+1"><i>Kidney/Pancreas Transplant Services </i></font>
                </td>
                <td width="30%" align="right">
                    <img src="smallUWMC.jpg">
                </td>
            </tr>
        </table>
        <br>
        <br>
        <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
                <td>
                    <hr>
                </td>
                <td>
                    <hr>
                </td>
            </tr>
            <tr>
                <td width="50%">
                    <b>DATE:
                        <%=Date%></b>
                </td>
                <td width="50%">
                    PAGES:
                    <%=Request.Form("txtPages")(1)%>
                    (including this cover)
                </td>
            </tr>
            <tr>
                <td>
                    <hr>
                </td>
                <td>
                    <hr>
                </td>
            </tr>
            <tr>
                <td width="50%">
                    <b>TO:</b>
                </td>
                <td width="50%">
                    <b>FROM:
                </td>
            </tr>
            <tr>
                <td>
                    <font size="+1">
                        <%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %>
                </td>
                <td>
                    <font size="+1">
                        <%if not objRS.EOF then response.write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%>
                </td>
            </tr>
            <tr>
                <td>
                    <font size="+1">
                        <br>
                        NPI:
                        <%=objRS1("NPI")%>
                </td>
                <td>
                    <font size="+1">
                        <br>Pre-Kidney Transplant Coordinator
                </td>
            </tr>
            <tr>
                <td>
                    <hr>
                </td>
                <td>
                    <hr>
                </td>
                <tr>
                    <td>
                        <b>PHONE AND FAX NUMBERS:
                    </td>
                    <td>
                        <b>SENDERS PHONE AND FAX NUMBERS:
                    </td>
                </tr>
            <tr>
                <td>
                    <font size="+1">Telephone:
                        <%=objRS1("Phone")%>
                </td>
                <td>
                    <font size="+1">Telephone:
                        <%=objRS("Phone")%>
                </td>
            </tr>
            <tr>
                <td>
                    <font size="+1">
                        <br>
                        FAX:
                        <%=objRS1("Fax")%>
                </td>
                <td>
                    <font size="+1">
                        <br>FAX: 206-598-2201
                </td>
            </tr>
            <tr>
                <td>
                    <hr>
                </td>
                <td>
                    <hr>
                </td>
            </tr>
        </table>
        <br>
        <font size="+2">Regarding:
            <%=objRS2("Lastname")&", "&objRS2("firstname")%>
            (DOB:
            <%=objRS2("DOB")%>)</font>
        <br>
        <hr>
        <br>
        <br>
        <br>
        <font size="-1">IMPORTANT WARNING: This facsimile is a confidential communication and
            is transmitted for the exclusive use of the person or entity to which it is addressed.
            If you are not the intended recipient you are hereby notified that any disclosure,
            copying or distribution of this information is STRICTLY prohibited. If you have
            received this facsimile communication in error, please notify us immediately by
            telephone and mail that communication to us at our address printed on the top of
            this form or destroy this facsimile.
            <br>
            <br>
            <b>To the extent that</b> Protected Health Information (PHI) is enclosed, please
            be advised that it is being faxed to you after appropriate authorization from the
            individual or under circumstances that do not require authorization. It has been
            disclosed to you from a designated record set whose confidentiality is protected
            by state and federal law. You, the recipient, are expected to maintain this information
            is a safe, secure and confidential manner. In addition, federal regulation (42 CFR
            part 2) prohibit any further disclosure of drug and alcohol abuse treatment information
            except with specific written consent of the person to whom the information pertains
            or the parent or legal guardian of a minor child to whom it pertains, unless otherwise
            permitted by federal law. A general authorization for the release of information
            is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further
            disclosure of sexually transmitted disease information, including HIV/AIDS, without
            specific written consent of the person to whom the information pertains, or the
            parent or legal guardian of a minor child to whom it pertains, unless otherwise
            permitted by state law. A general authorization to release information is NOT sufficient
            for this purpose. A general authorization for the release of information is NOT
            sufficient for this purpose. </font>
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
            <br>
            <%=objRS2("FirstName")&" "& objRS2("LastName")&" "%>
            <%="  DOB: "&objRS2("DOB")%></td>
            <br>
            <br>
            In addition to previously requested outpatient studies and after reviewing the patient's
            serology results, we are requesting these immunizations.
            <br>
            <%Dim HisHer
				        if objRS2("Gender")="F" then HisHer = "her" else if objRS2("Gender")="M" then HisHer = "his"%>
            <ul>
                <%if Request.Form("Checkbox1")="on" then response.write "<br><li><b>Hepatitis A vaccine series (Havrix)</b> - We recommend a dose of Havrix (1440 units/mL) given twice at 0 and 6 months. "%>
                <%if Request.Form("Checkbox12")="on" then response.write "<br><br><li><b>Hepatitis B vaccine series (Heplisav-B)</b> - We recommend a dose of Heplisav-B given at 0 and 1 month. Patients on any type of immunosuppression medication cannot receive this vaccine."%> 
			    <%if Request.Form("Checkbox2")="on" then response.write "<br><br><li><b>Hepatitis B vaccine series (Engerix-B)</b> - We recommend a dose of Engerix-B (20 mcg/mL) given at 0, 1, and 6 months. "%>
                <%if Request.Form("Checkbox3")="on" then response.write "<br><br><li><b>Hepatitis B vaccine (expedited series) (Engerix-B)</b> - This mutual patient has had "&HisHer&" HBV serologies checked at our institution and the titer level is still less than 10. We recommend an accelerated, double-dose of Engerix-B as following: HBV vaccine (40mcg/2mL) at 0, 1, and 3 weeks, followed by booster at 6 months. "%>
                <%if Request.Form("Checkbox4")="on" then response.write "<br><br><li><b>Hepatitis A/B vaccine series (Twinrix)</b> - We recommend a dose of Twinrix (720EL.U/20 mcg/mL) given at 0, 1, and 6 months."%>
                <%if Request.Form("Checkbox5")="on" then response.write "<br><br><li><b>Hepatitis A/B vaccine (non-responder series) (Twinrix)</b> - If the patient has been previously vaccinated and is a non-responder, we recommend a double dose of Twinrix (1440EL.U/40 mcg/2mL) (2x1mL syringe) given at 0-1-6 months."%>
                <%if Request.Form("Checkbox13")="on" then response.write "<br><br><li><b>HPV vaccine</b> - This is required for ages 45 and under. Patients should recieve vaccines per CDC guidelines given at 0, 1-2, and 6 months."%>	
				<%if Request.Form("Checkbox6")="on" then response.write "<br><br><li><b>Tetanus/Diphtheria/Pertussis vaccine (Tdap)</b> - This vaccine is required if the last vaccine was more than 10 years ago, if the vaccine was received within the last 10 years but did not have the Pertussis portion, or if unknown when the last vaccine was received. Give one dose of Tdap vaccine 0.5mL."%>
                <%if Request.Form("Checkbox7")="on" then response.write "<br><br><li><b>Prevnar vaccine</b> - Required if the patient did not have a pneumococcal vaccine within the last year.  If the patient has NEVER had a pneumococcal vaccine, give a Prevnar vaccine followed by a Pneumovax 23, 2 months later.  If the patient has received a Pneumovax in their lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar is given."%>
                <%if Request.Form("Checkbox12")="on" then response.write "<br><br><li><b>Prevnar vaccine</b> - Vaccine was given in our clinic on "&Request.Form("PrevnarDate")&" since the patient has NEVER had a pneumococcal vaccine, please give Pneumovax 23, 2 months later, on the "&Request.Form("NextPrevnarDate")&". "%>
                <%if Request.Form("Checkbox13")="on" then response.write "<br><br><li><b>Prevnar vaccine</b> - Vaccine was given in our clinic on "&Request.Form("PrevnarDate")&". Since the patient has received a Pneumovax in their lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax."%>
                <%if Request.Form("Checkbox8")="on" then response.write "<br><br><li><b>Shingrix (Shingles vaccine)</b> - This is required for ages 50 or older. We recommend doses given at 0 and 2-6 months. Patients on any type of immunosuppression medication cannot receive this vaccine."%>
				<%if Request.Form("Checkbox9")="on" then response.write "<br><br><li><b>MMR (Measles/Mumps/Rubella)</b> - Our mutual patient has had "&HisHer&" Measles, Mumps, Rubella serologies checked at our institution. One or more of these serologies were negative. We recommend to give two doses of MMR vaccine 0.5mL one month apart."%>
                <%if Request.Form("Checkbox10")="on" then response.write "<br><br><li><b>Varivax (VZV vaccine)</b> - Our mutual patient has had "&HisHer&" VZV serology checked at our institution. The VZV results were negative. We recommend the patient to receive Varivax Vaccine as prescribed by the CDC recommendations. Give vaccine now and again in 2 months."%>
                <%if Request.Form("Checkbox11")="on" then response.write "<br><br><li><b>Influenza vaccine</b> - Required annually."%>
            </ul>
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
            <form action="KOutVaccinesFax.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>"
            method="post" name="frmDisplay" id="Form2">
            <input type="hidden" name="Action" value="Checked" id="Hidden1">
            <%Do While Not objRS1.EOF%>
            <table border="0" cellpadding="0" cellspacing="0" width="100%" id="Table2">
                <tr>
                    <td width="70%">
                        <font size="+1"><i>Kidney/Pancreas Transplant Services </i></font>
                    </td>
                    <td width="30%" align="right">
                        <img src="smallUWMC.jpg">
                    </td>
                </tr>
            </table>
            <br>
            <br>
            <table border="0" cellpadding="0" cellspacing="0" width="100%">
                <tr>
                    <td>
                        <hr>
                    </td>
                    <td>
                        <hr>
                    </td>
                </tr>
                <tr>
                    <td width="50%">
                        <b>DATE:
                            <%=Date%></b>
                    </td>
                    <td width="50%">
                        PAGES:
                        <input type="text" name="txtPages" size="5" value="2">
                        (including this cover)
                    </td>
                </tr>
                <tr>
                    <td>
                        <hr>
                    </td>
                    <td>
                        <hr>
                    </td>
                </tr>
                <tr>
                    <td width="50%">
                        <b>TO:</b>
                    </td>
                    <td width="50%">
                        <b>FROM:
                    </td>
                </tr>
                <tr>
                    <td>
                        <font size="+1">
                            <%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %>
                    </td>
                    <td>
                        <font size="+1">
                            <%if not objRS.EOF then response.write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%>
                    </td>
                </tr>
                <tr>
                    <td>
                        <font size="+1">
                            <br>
                            NPI:
                            <%=objRS1("NPI")%>
                    </td>
                    <td>
                        <font size="+1">
                            <br>Pre-Kidney Transplant Coordinator
                    </td>
                </tr>
                <tr>
                    <td>
                        <hr>
                    </td>
                    <td>
                        <hr>
                    </td>
                    <tr>
                        <td>
                            <b>PHONE AND FAX NUMBERS:
                        </td>
                        <td>
                            <b>SENDERS PHONE AND FAX NUMBERS:
                        </td>
                    </tr>
                <tr>
                    <td>
                        <font size="+1">Telephone:
                            <%=objRS1("Phone")%>
                    </td>
                    <td>
                        <font size="+1">Telephone:
                            <%=objRS("Phone")%>
                    </td>
                </tr>
                <tr>
                    <td>
                        <font size="+1">
                            <br>
                            FAX:
                            <%=objRS1("Fax")%>
                    </td>
                    <td>
                        <font size="+1">
                            <br>FAX: 206-598-2201
                    </td>
                </tr>
                <tr>
                    <td>
                        <hr>
                    </td>
                    <td>
                        <hr>
                    </td>
                </tr>
            </table>
            <br>
            <font size="+2">Regarding:
                <%=objRS2("Lastname")&", "&objRS2("firstname")%>
                (DOB:
                <%=objRS2("DOB")%>)</font>
            <br>
            <hr>
            <br>
            <br>
            <br>
            <font size="-1">IMPORTANT WARNING: This facsimile is a confidential communication and
                is transmitted for the exclusive use of the person or entity to which it is addressed.
                If you are not the intended recipient you are hereby notified that any disclosure,
                copying or distribution of this information is STRICTLY prohibited. If you have
                received this facsimile communication in error, please notify us immediately by
                telephone and mail that communication to us at our address printed on the top of
                this form or destroy this facsimile.
                <br>
                <br>
                <b>To the extent that</b> Protected Health Information (PHI) is enclosed, please
                be advised that it is being faxed to you after appropriate authorization from the
                individual or under circumstances that do not require authorization. It has been
                disclosed to you from a designated record set whose confidentiality is protected
                by state and federal law. You, the recipient, are expected to maintain this information
                is a safe, secure and confidential manner. In addition, federal regulation (42 CFR
                part 2) prohibit any further disclosure of drug and alcohol abuse treatment information
                except with specific written consent of the person to whom the information pertains
                or the parent or legal guardian of a minor child to whom it pertains, unless otherwise
                permitted by federal law. A general authorization for the release of information
                is NOT sufficient for this purpose. State law (RCW 70.24.105) prohibits any further
                disclosure of sexually transmitted disease information, including HIV/AIDS, without
                specific written consent of the person to whom the information pertains, or the
                parent or legal guardian of a minor child to whom it pertains, unless otherwise
                permitted by state law. A general authorization to release information is NOT sufficient
                for this purpose. A general authorization for the release of information is NOT
                sufficient for this purpose. </font>
            <p style="page-break-before: always">
                <%objRS1.MoveNext


							Loop%>
                <br>
                <b>REGARDING PATIENT: </b>
                <br>
                <%=objRS2("FirstName")&" "& objRS2("LastName")&" "%>
                <%="  DOB: "&objRS2("DOB")%></td>
                <br>
                <br>
                In addition to previously requested outpatient studies and after reviewing the patient's
                serology results, we are requesting these immunizations.
                <br>
                <ul>
                    <li>
                        <input type="checkbox" name="Checkbox1">Hepatitis A vaccine series (Havrix)
                    - We recommend a dose of Havrix (1440 units/mL) given twice at 0 and 6 months.
                    
                    <li><input type=checkbox  NAME="Checkbox12">Hepatitis B vaccine series (Heplisav-B) - We recommend a dose of Heplisav-B given at 0 and 1 month. Patients on any type of immunosuppression medication cannot receive this vaccine. 
						    
                     <li><input type="checkbox" name="Checkbox2">Hepatitis B vaccine series (Engerix-B)
                    - We recommend a dose of Engerix-B (20 mcg/mL) given at 0, 1, and 6 months.
                    <li>
                        <input type="checkbox" name="Checkbox3">Hepatitis B vaccine (expedited series) (Engerix-B)
                        - This mutual patient has had
                        <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%>
                    HBV serologies checked at our institution and the titer level is still less than
                    10. We recommend an accelerated, double-dose of Engerix-B as following: HBV vaccine
                    (40mcg/2mL) at 0, 1, and 3 weeks, followed by booster at 6 months.
                    <li>
                        <input type="checkbox" name="Checkbox4">Hepatitis A/B vaccine series (Twinrix)
                    - We recommend a dose of Twinrix (720EL.U/20 mcg/mL) given at 0, 1, and 6 months.
                    		
                    <li>
                        <input type="checkbox" name="Checkbox5">Hepatitis A/B vaccine (non-responder
                    series) (Twinrix) - If the patient has been previously vaccinated and is a non-responder,
                    we recommend a double dose of Twinrix (1440EL.U/40 mcg/2mL) (2x1mL syringe) given
                    at 0-1-6 months.
                    <li><input type=checkbox  NAME="Checkbox13">HPV vaccine - This is required for ages 45 and under. Patients should recieve vaccines per CDC guidelines given at 0, 1-2, and 6 months.	
					
                    <li>
                        <input type="checkbox" name="Checkbox6">Tetanus/Diphtheria/Pertussis vaccine
                    (Tdap) - This vaccine is required if the last vaccine was more than 10 years ago,
                    if the vaccine was received within the last 10 years but did not have the Pertussis
                    portion, or if unknown when the last vaccine was received. Give one dose of Tdap
                    vaccine 0.5mL.
                    <li>
                        <input type="checkbox" name="Checkbox7">Prevnar vaccine - Required if the patient
                    did not have a pneumococcal vaccine within the last year. If the patient has NEVER
                    had a pneumococcal vaccine, give a Prevnar vaccine followed by a Pneumovax 23, 2
                    months later. If the patient has received a Pneumovax in their lifetime, please
                    wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar
                    is given.
                    <li>
                        <input type="checkbox" name="Checkbox12">Prevnar vaccine - Vaccine was given in
                        our clinic on
                        <input type="text" name="PrevnarDate" size="10">. Since the patient has NEVER had
                        a pneumococcal vaccine, please give Pneumovax 23, 2 months later, on the
                        <input type="text" name="NextPrevnarDate" size="10">.
                    <li>
                        <input type="checkbox" name="Checkbox13">Prevnar vaccine - Vaccine was given in
                        our clinic on
                        <input type="text" name="PrevnarDate" size="10">. Since the patient has received
                    a Pneumovax in their lifetime, please wait 5 years after the last Pneumovax to administer
                    the next Pneumovax.
                    <li><input type=checkbox  NAME="Checkbox8">Shingrix (Shingles vaccine) - This is required for ages 50 or older. We recommend doses given at 0 and 2-6 months. Patients on any type of immunosuppression medication cannot receive this vaccine.	
							
                    <li>
                        <input type="checkbox" name="Checkbox9">MMR (Measles/Mumps/Rubella) - Our mutual
                        patient has had
                        <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%>
                    Measles, Mumps, Rubella serologies checked at our institution. One or more of these
                    serologies were negative. We recommend to give two doses of MMR vaccine 0.5mL one month apart.
                    <li>
                        <input type="checkbox" name="Checkbox10">Varivax (VZV vaccine) - Our mutual patient
                        has had
                        <%if objRS2("Gender")="F" then response.write "her" else if objRS2("Gender")="M" then response.write "his"%>
                    VZV serology checked at our institution. The VZV results were negative. We recommend
                    the patient to receive Varivax Vaccine as prescribed by the CDC recommendations.
                    Give vaccine now and again in 2 months.
                    <li>
                        <input type="checkbox" name="Checkbox11">Influenza vaccine - Required annually.
                </ul>
                <input type="submit" name="btnSubmit" value="Print Preview" id="Submit1">
                <input type="submit" name="btnSubmit" value="Print Preview and Add Communication"
                    id="Submit2">
            </form>
            <%
				'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
				
				end If %>
            <table border="0" cellpadding="0" cellspacing="0" width="100%" id="Table3">
                <tr>
                    <td width="50%">
                        Please have all test results faxed to 206-598-2201 or mailed to:
                    </td>
                    <td width="50%">
                        UWMC Kidney/Pancreas Transplant Services
                        <br />
                        Attn:
                        <%if not objRS.EOF then response.write objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%>
                        <br>
                        1959 NE Pacific Street
                        <br>
                        Box 356175
                        <br>
                        Seattle, WA 98195
                    </td>
                </tr>
            </table>
            <br>
            Thank you for helping us complete a thorough evaluation of this patient. If you
            have any questions please call
            <%=objRS("Phone")%>
    .
    <p style="page-break-before: always">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" id="Table4">
            <tr>
                <td width="70%">
                    <font size="+1"><i>Kidney/Pancreas Transplant Services </i></font>
                </td>
                <td width="30%" align="right">
                    <img src="smallUWMC.jpg">
                </td>
            </tr>
        </table>
        <br />
        <br />
        <br />
        <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
        <br />
        <br />
        To: Healthcare providers for Solid Organ Transplant (SOT) patients
        <br />
        <br />
        From: UWMC SOT ID Program (Erika Lease, MD, Ajit Limaye, MD, Cynthia E. Fisher,
        MD, Robert Rakita, MD)
        <br />
        <br />
        Re: Vaccinations for patients who have received a transplant or who have severe
        organ disease and are potential candidates for transplant
        <br />
        <br />
        Provision of vaccines is a critical part of preventing infections in the transplant
        population. In addition to the usual vaccines (annual influenza, updated Tdap),
        there are several immunizations that are of particular importance for this patient
        group.
        <ol>
            <li>Pneumococcal vaccines: Updated guidelines now recommend use of both pneumococcal
                conjugate vaccine (Prevnar 13; PCV13) in addition to our previously used pneumococcal
                polysaccharide vaccine (Pneumovax; PPSV23) to maximize the protective effect. Unfortunately,
                the resultant vaccination schedule is complex, and is dependent on prior vaccine
                use and the need for certain time intervals between different vaccines. We have
                created a pneumococcal vaccination algorithm to help in the implementation of these
                recommendations, which is outlined on the attached flowchart. Key points are:
                <br />
                a. Determine if a prior pneumonia vaccine has been given, and if so, when.
                <br />
                b. If no pneumonia vaccine has been given, the series should start with PCV13.
                <br />
                c. If PPSV23 has been given previously, one should wait over 1 year after that to
                give PCV13.
                <br />
                d. After PCV13 has been given, administer PPSV23 over 8 weeks after the PCV13, and
                also over 5 years after any prior PPSV23.</li>
            <li>Shingrix (zoster) Vaccine: Because of the increased risk of zoster/shingles after transplant, we recommend that all transplant candidates over 50 years old, without other contraindications and who have previously had chicken pox (VZV seropositive) receive Shingrix. Shingrix vaccine is a two dose series given at 0 & 2-6 months prior to transplant. Shingrix can be given to those who have previously received Zostavax (at least two months after Zostavax).  If a patient has a history of shingles, it is recommended to wait until the acute episode is resolved before givIng Shingrix. It is important to give the vaccine prior to transplant since it is NOT recommended to give post-transplant at this time. Shingrix is formulated with a potent adjuvant, which likely explains the relatively high rate of vaccine-related side effects (pain at injection site, systemic symptoms).
            <li>
            Hepatitis vaccines: Response rate to hepatitis vaccination is much lower in this
            population. For patients who are not immune to Hepatitis B (e.g. those with anti-HBsurface
            <10, regardless of anti-HBcore result), we recommend use of Twinrix (combined Hepatitis
            A/Hepatitis B vaccine) at a double dose (2 ml) given at the usual schedule of 0,
            1 month, and 6 months. This vaccine should be used even in patients who are Hepatitis
            A immune. Patients should have a hepatitis B surface antibody level checked about
            1 month after the last vaccine in the series.
        </ol>
        <p>
            For post-transplant patients, we recommend waiting until at least 6 months post-transplant
            (or post- anti-lymphocyte antibody therapy (ATG)) to commence or resume the vaccine
            schedule. All live vaccines (e.g. MMR, varivax) are contraindicated in
            immunosuppressed post-transplant patients. Please let us know if you have any questions
            about vaccinations.
            <%	if Request.Form("Checkbox9")="on" then %>
    <p style="page-break-before: always">
        <table border="0" cellpadding="0" cellspacing="0" width="100%" id="Table5">
            <tr>
                <td width="70%">
                </td>
                <td width="30%" align="right">
                    <img src="smallUWMC.jpg">
                </td>
            </tr>
        </table>
        <br>
        <hr>
        <p>
       <br />
         <%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
        <br>
        <br>
        <br />
        <br>
        <%=objRS2("FirstName")&" "& objRS2("LastName")%>
        <br>
        <%=objRS2("Address")&" "&objRS2("Address2")%>
        <br>
        <%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")&" "&objRS2("Zipext")%>
        <br>
        <br>
        <br />
        Dear
        <%If objRS2("Gender")="M" then Response.write "Mr. "%><%if objRS2("Gender")="F" then Response.Write "Ms. "%>
        <%=objRS2("LastName")%>,
        <br>
        <br />Recently your Measles, Mumps, Rubella (MMR) serology was tested at UW. It showed that you are not fully protected against the German measles. We are asking that you get a MMR booster from your local provider or return to UWMC for this vaccine.
        <br />
        <br />
        Because this is a live virus, your transplant status will be on hold for 30 days from the day you receive the vaccine. It is important that you let me know when you have this vaccine so I can track this properly.
        <br />
        <br />
        Please call or email me with any questions.
        <br />
        <br />
        <br />
        Sincerely,
        <br />
        <br />
        <br /><%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe") %>
        <br />Clinical Nurse Coordinator
        <br />Phone: <%=objRS("Phone")%>
        <br />Email: <%=objRS("Email")%>
    
        <%End if
						
					objRS.Close
					Set objRS = Nothing
					
					objREmploy.Close
					Set objREmploy = Nothing

				'Close and dereference database objects

                   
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
