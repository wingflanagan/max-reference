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
					Dim objCmd3
					Dim oConn
					Dim objRS1
					Dim strValues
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qpagePatientFUVisit"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "VID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("VID")
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					%>
		<Font size=2><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%> U<%=objRS("HospitalNum")%> <br> DOB: <%=objRS("DOB")%>
		<br>Service Date: <%=Date%>
		<br >
		<br ><br ><Font size=3><b><%= objRS("Program")%> Transplant Surgery Clinic</b></Font>			
		<br />		
		<br />	
        <center><p><Font size=3><b>Patient Visit Instructions</b>
        <br>University of Washington Medical Center
        <br >1959 NE Pacific Street
        <br > Seattle WA 98195
        </Font>	</center>
        <br />
        
        <br />
        <p>
		<%if len(objRS("FUNextAppoint"))>0 then response.write "<b>Next Appointment:</b> "&objRS("FUNextAppoint")  %>
		<%if len(objRS("FUNextLabs"))>0 then response.write "<br><br><b>Next Labs:</b> "&objRS("FUNextLabs")  %>
		<%if len(objRS("FUAddAppoint"))>0 then response.write "<br><br><b>Additional Appointment(s):</b> "&objRS("FUAddAppoint")  %>
		<%if objRS("FUTesting") then response.write "<br><br><b>TESTING NEEDED</b>" %>
		<%if objRS("ABDCT") then response.write "<br><b>Abdominal CT</b> "&objRS("ABDCTDetail") %>
		<%if objRS("ABDMRI") then response.write "<br><b>Abdominal MRI</b> "&objRS("ABDMRIDetail") %>
		<%if objRS("ABDUS") then response.write "<br><b>Abdominal US</b> "&objRS("ABDUSDetail") %>
		<%if objRS("AbdUSEnhanced") then response.write "<br><b>Abdominal US Enhanced</b> "&objRS("AbdUSEnhancedDetail") %>
		<%if objRS("AFP") then response.write "<br><b>Alpha-Fetoprotein (AFP) Test</b> "&objRS("AFPDetail") %>
		<%if objRS("Anesthesia") then response.write "<br><b>Anesthesia Consult</b> "&objRS("AnesthesiaDetail") %>
		<%if objRS("CardiacConsult") then response.write "<br><b>Cardiac Consult</b> "&objRS("CardiacConsultDetail") %>
		<%if objRS("CardiacCT") then response.write "<br><b>Cardiac CT</b> "&objRS("CardiacCTDetail") %>
		<%if objRS("CardiacFU") then response.write "<br><b>Cardiac Follow-up</b> "&objRS("CardiacFUDetail") %>
		<%if objRS("CardiacMRI") then response.write "<br><b>Cardiac MRI</b> "&objRS("CardiacMRIDetail") %>
		<%if objRS("ChestCT") then response.write "<br><b>Chest CT</b> "&objRS("ChestCTDetail") %>
		<%if objRS("CarotidDop") then response.write "<br><b>Carotid Doppler</b> "&objRS("CarotidDopDetail") %>
		<%if objRS("ChestXRay") then response.write "<br><b>Chest X-Ray</b> "&objRS("ChestXRayDetail") %>
		<%if objRS("Colon") then response.write "<br><b>Colonoscopy</b> "&objRS("ColonDetail") %>
		<%if objRS("CoronaryAngio") then response.write "<br><b>Coronary Angiogram</b> "&objRS("CoronaryAngioDetail") %>
		<%if objRS("DDC") then response.write "<br><b>DNA Diagnostics Center Testing</b> "&objRS("DDCDetail") %>
		<%if objRS("Dexa") then response.write "<br><b>Dexascan</b> "&objRS("DexaDetail") %>
		<%if objRS("ECHO") then response.write "<br><b>Echocardiogram</b> "&objRS("ECHODetail") %>
		<%if objRS("EKG") then response.write "<br><b>EKG</b> "&objRS("EKGDetail") %>
		<%if objRS("EndocrineConsult") then response.write "<br><b>Endocrine Consult</b> "&objRS("EndocrineConsultDetail") %>
		<%if objRS("ERCP") then response.write "<br><b>ERCP Test</b> "&objRS("ERCPDetail") %>
		<%if objRS("HeadCT") then response.write "<br><b>Head CT</b> "&objRS("HeadCTDetail") %>
		<%if objRS("HeadMRI") then response.write "<br><b>Head MRI</b> "&objRS("HeadMRIDetail") %>
		<%if objRS("Hematology") then response.write "<br><b>Hematology Consult</b> "&objRS("HematologyDetail") %>
		<%if objRS("IDConsult") then response.write "<br><b>Infectious Disease Consult</b> "&objRS("IDConsultDetail") %>
		<%if objRS("Influenza") then response.write "<br><b>Influenza Vaccine</b> "&objRS("InfluenzaDetail") %>
		<%if objRS("IRConsult") then response.write "<br><b>Interventional Radiology Consult</b> "&objRS("IRConsultDetail") %>
		<%if objRS("LVOPP") then response.write "<br><b>LVOPP Blood Testing</b> "&objRS("LVOPPDetail") %>
		<%if objRS("LiverBx") then response.write "<br><b>Liver Biopsy</b> "&objRS("LiverBxDetail") %>
		<%if objRS("Nutrition") then response.write "<br><b>Nutritional Consult</b> "&objRS("NutritionDetail") %>
		<%if objRS("Pulmonary") then response.write "<br><b>Pulmonary Consult</b> "&objRS("PulmonaryDetail") %>
        <%if objRS("RenalConsult") then response.write "<br><b>Renal Consult</b> "&objRS("RenalConsultDetail") %>
        <%if objRS("Rheumatology") then response.write "<br><b>Rheumatology Consult</b> "&objRS("RheumatologyDetail") %>		
		<%if objRS("SCCAOncology") then response.write "<br><b>SCCA Oncology Consult</b> "&objRS("SCCAOncologyDetail") %>
		<%if objRS("StressTest") then response.write "<br><b>Cardiac Stress Test</b> "&objRS("StressTestDetail") %>
		<%if objRS("USTIPS") then response.write "<br><b>US TIPS</b> "&objRS("USTIPSDetail") %>
		<%if objRS("TXNeph") then response.write "<br><b>Transplant Nephrology Consult</b> "&objRS("TXNephDetail") %>
		<%if objRS("Vascular") then response.write "<br><b>Vascular Consult</b> "&objRS("VascularDetail") %>
		<%if objRS("OtherTest") then response.write "<br><b>Other Test</b> "&objRS("OtherTestDetail") %>
		
		<%if len(objRS("FUNewMeds"))>0 then response.write "<br><br><b>New Medication(s):</b> "&objRS("FUNewMeds")  %>
		<%if len(objRS("FUChangeMeds"))>0 then response.write "<br><br><b>Change(s) to Current Medications:</b> "&objRS("FUChangeMeds")  %>
		<%if len(objRS("FUComments"))>0 then response.write "<br><br><b>Other Instructions:</b> "&objRS("FUComments")  %>
		
				<%	

				'Close and dereference database objects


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
