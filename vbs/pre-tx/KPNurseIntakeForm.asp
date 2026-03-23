<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
	 <script type="text/javascript">
      var hook = true;
      window.onbeforeunload = function() {
        if (hook) {
          return "Did you print your form?"
        }
      }
      function unhook() {
        hook=false;
      }
    </script>

		
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >
		
					<p>
					<%
					'Declare variables needed
					
					Dim objRS
					Dim strOpen
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set objRS = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from PatientDemographic where PatientID='"&Request.QueryString("ID")&"' "
                    objRS.Open strOpen , oConn, 1, 3
	
					%>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td colspan ="3"><p><font face="Arial Black" color="#191995" size="+1">KP Nurse Coordinator Intake Form</font></td>
						
					</tr>
					<tr ><td colspan ="2"><font face="Arial Black" color="#191995" >University of Washington Transplant Services</font></td>
					     <td align="right">Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
					</tr>
					<tr>
						<td ><p><font face="Arial red" color="red" size="+1">LOW RISK <input  type=checkbox /></font></td>
						<td ><p><font face="Arial red" color="red" size="+1">STANDARD RISK <input  type=checkbox /></font></td>
						<td ><p><font face="Arial red" color="red" size="+1">HIGH RISK <input  type=checkbox /></font></td>
					</tr>
					</table>
				
						<hr color="#191995">
				
			
					<table border=0 cellpadding="0" cellspacing="10" width="100%">
						<tr>
							<td><font size="+1">Full Name: <b><%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%> </font></td>
							<td><font size="+1"><b>U<%=objRS("HospitalNum")%></b> </font></td>
														
						</tr>
						<tr>							
							<td>Email: <%if len(objRS("email"))>0 then response.write objRS("email") else response.write "<input type=text size=30 style='border-top:none; border-right:none; border-left:none;'>"%></td>
							<td>Consent for use: <input type=radio name="consent" >yes <input type=radio name="consent"  >no</td>
						</tr>	
						<tr><td>Home Phone: <%if len(objRS("HomePhone"))>0 then response.write objRS("HomePhone") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						    <td>Cell Phone: <%if len(objRS("CellPhone"))>0 then response.write objRS("CellPhone") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						</tr>
						<tr><td>Work Phone: <%if len(objRS("WorkPhone"))>0 then response.write objRS("WorkPhone") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						    <td>Other Phone: <%if len(objRS("AltPhone"))>0 then response.write objRS("AltPhone") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						</tr>
						<tr>							
							<td>Date of Birth: <%=objRS("DOB")%></td>
							<td>SS Number: <%if len(objRS("SSN"))>0 then response.write objRS("SSN") else response.write "<input type=text size=20 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						</tr>
						<tr>							
							<td colspan="2">Gender: <%=objRS("Gender")%></td>
							
						</tr>
						<tr>							
							<td>Race: <%if len(objRS("Race"))>0 then response.write objRS("Race") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
							<td>Birth Country: <%if len(objRS("HomeCountry"))>0 then response.write objRS("HomeCountry") else response.write "<input type=text size=15 style='border-top:none; border-right:none; border-left:none;'>"%></td>
						</tr>
						
						<tr><td colspan="2">Citizenship: <input  type=checkbox  value=1 <%if objRS("Citizenship")="U.S. Citizen" then response.write "checked" %>>US Citizen <input  type=checkbox  value=1 <%if objRS("Citizenship")="Non-U.S. Citizen/U.S. Resident" then response.write "checked" %>>Resident Alien <input  type=checkbox value=1 <%if objRS("Citizenship")="Non-U.S. Citizen/Non-U.S. Resident" then response.write "checked" %>>Non-Resident Alien</td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr>	
							<td colspan="2"><b>Height: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;" >  Weight: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;">  BMI: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></b></td>
							
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						
						<tr><td colspan="2"><b>Primary Support Person(s):</b><input type=text size=50 style="border-top:none; border-right:none; border-left:none;"></td></tr>
						<tr>							
							<td>Relationship: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Phone Number: <input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><b>Primary Support Person(s):</b><input type=text size=50 style="border-top:none; border-right:none; border-left:none;"></td></tr>
						<tr>							
							<td>Relationship: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Phone Number: <input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td><b>Working for Income:</b>: <input  type=radio name="working" value=1 >yes <input  type=radio name="working" value=1 >no</td>
							<td><input  type=checkbox name="" value=1 >Full Time <input  type=checkbox name="" value=1 >Part Time</td>
						</tr>
						<tr><td ><b>Employer:</b><input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td><input  type=checkbox name="" value=1 >Disabled <input  type=checkbox name="" value=1 >Retired <input  type=checkbox name="" value=1 >Full Time Student <br ><input  type=checkbox name="" value=1 >Choice </td>
						</tr>
						<tr><td colspan="2"><b>Highest Education:</b><input type=text size=50 style="border-top:none; border-right:none; border-left:none;"></td></tr>
						<tr><td colspan="2"><b>Pets/Animals: </b> <input  type=radio name="pets" value=1 >yes <input  type=radio name="pets" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Type: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td></tr>
						<tr><td colspan="2"><b>Source of Water Supply: </b> <input  type=checkbox name="" value=1 >city <input  type=checkbox name="" value=1 >well <input  type=checkbox name="" value=1 >bottled</td></tr>
						<tr><td colspan="2"><b># of Pregnancies: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;">  # of Live Births: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td></tr>
						<tr>							
							<td><b>Primary Care Provider:</b> <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td><b>Mental Health Provider:</b> <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td><b>Dentist:</b> <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>	
						<tr><td colspan="2"><hr /></td></tr>
						<tr><td colspan="2"><b>KIDNEY</b></td></tr>
						<tr>							
							<td>Local Nephrologist: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td>Dialysis: <input  type=radio name="dialysis" value=1 >yes <input  type=radio name="dialysis" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Center: <input type=text size=25 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2">Cause of  kidney Disease: <input type=text size=60 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Kidney Biopsy:<input  type=radio name="biopsy" value=1 >yes <input  type=radio name="biopsy" value=1 >no </td>
						</tr>
						<tr>							
							<td colspan="2"><input  type=checkbox name="" value=1 >Previous Workup <input  type=checkbox name="" value=1 >Previous Transplant Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;">  Location: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>
						    <td colspan="2">Current Multi-listing: <input  type=radio name="multilisting" value=1 >yes <input  type=radio name="multilisting" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Center: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Living Donors: <input  type=radio name="LKD" value=1 >yes <input  type=radio name="LKD" value=1 >no </td>
						</tr>
						</table>
						
						<table border=0 cellpadding="0" cellspacing="10" width="100%">
						<tr><td colspan="2"><b>DIABETES</b></td></tr>
						<tr>							
							<td colspan="2"><input  type=radio name="diabetes" value=1 >yes <input  type=radio name="diabetes" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Year diagnosed: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"> Age diagnosed: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;">  Insulin: <input  type=radio name="insulin" value=1 >yes <input  type=radio name="insulin" value=1 >no</td>
						</tr>
						<tr>							
							<td>Endocrinologist: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Open wounds: <input  type=radio name="wounds" value=1 >yes <input  type=radio name="wounds" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Location: <input type=text size=40 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr><td colspan="2"><b>HEART</b></td></tr>
						<tr>							
							<td>Cardiologist: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Cardiac Hx: <input  type=radio name="cardiac" value=1 >yes <input  type=radio name="cardiac" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Diagnosis: <input type=text size=40 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Cardiac Surgery: <input  type=radio name="surgery" value=1 >yes <input  type=radio name="surgery" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Type: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"> Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">EKG: <input  type=radio name="ekg" value=1 >yes <input  type=radio name="ekg" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Stress Test: <input  type=radio name="stress" value=1 >yes <input  type=radio name="stress" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">ECHO: <input  type=radio name="echo" value=1 >yes <input  type=radio name="echo" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Heart Cath: <input  type=radio name="cath" value=1 >yes <input  type=radio name="cath" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr><td colspan="2"><b>UROLOGY</b></td></tr>
						<tr>							
							<td>Urologist: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr><td colspan="2"><b>CANCER SCREENING</b></td></tr>
						<tr>							
							<td colspan="2">Cancer Hx: <input  type=radio name="cancer" value=1 >yes <input  type=radio name="cancer" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Type of cancer: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"> Year: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td>Oncologist: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>City: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<%if objRS("Gender")="F" then %>
						<tr>							
							<td>Mammogram: <input  type=radio name="mammo" value=1 >yes <input  type=radio name="mammo" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Location: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td>Pap Smear: <input  type=radio name="pap" value=1 >yes <input  type=radio name="pap" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Location: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<%end if %>
						<tr>							
							<td>Colonoscopy: <input  type=radio name="colon" value=1 >yes <input  type=radio name="colon" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Location: <input type=text size=30 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><hr /></td></tr>
						<tr><td colspan="2"><b>OTHER PERTINENT MEDICAL/SURGICAL HISTORY</td></tr>
						<tr>							
							<td colspan="2">Diagnosis/Provider: <input type=text size=40 style="border-top:none; border-right:none; border-left:none;"> Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Diagnosis/Provider: <input type=text size=40 style="border-top:none; border-right:none; border-left:none;"> Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td colspan="2">Diagnosis/Provider: <input type=text size=40 style="border-top:none; border-right:none; border-left:none;"> Date: <input type=text size=10 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr><td colspan="2"><b>Allergies</b></td></tr>
						<tr>							
							<td colspan="2"><input  type=radio name="allergies" value=1 >yes <input  type=radio name="allergies" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Type: <input type=text size=50 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td><b>Marijuana</b>: <input  type=radio name="drug" value=1 >yes <input  type=radio name="drug" value=1 >no</td>
							<td><b>Tobacco</b>: <input  type=radio name="tobac" value=1 >yes <input  type=radio name="tobac" value=1 >no</td>
						</tr>
						<tr><td><b>Family Hx</b></td>
						    <td>Kidney Disease: <input  type=radio name="kdisease" value=1 >yes <input  type=radio name="kdisease" value=1 >no <input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							
							<td>High Blood Pressure: <input  type=radio name="HTN" value=1 >yes <input  type=radio name="HTN" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Heart Disease: <input  type=radio name="Heart" value=1 >yes <input  type=radio name="Heart" value=1 >no &nbsp;&nbsp;&nbsp;<input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						<tr>							
							<td>Cancer: <input  type=radio name="famcancer" value=1 >yes <input  type=radio name="famcancer" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
							<td>Diabetes: <input   type=radio name="famdiabetes" value=1 >yes <input  type=radio name="famdiabetes" value=1 >no &nbsp;&nbsp;&nbsp;&nbsp;<input type=text size=15 style="border-top:none; border-right:none; border-left:none;"></td>
						</tr>
						
						</table>
					      </p> 
					      
                   
				<%	'Close and dereference database objects
                   	objRS.Close
					Set objRS = Nothing
					
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>

