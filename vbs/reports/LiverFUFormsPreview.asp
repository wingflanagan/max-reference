<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objCmd1
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
				
<%

	Set objRS = Server.CreateObject("ADODB.Recordset")
	objRS.Open  "Select FUVisits.*,Lastname,PatientType,MiddleName,DOB,Firstname,HospitalNum From FUVisits Join PatientDemographic ON FUVisits.PatientID = PatientDemographic.PatientID where Program in ('Liver', 'Intestine') and (FUVisitForm='Post LTFU Clinic' or FUVisitForm='Post Surgery Clinic') order by VisitDate desc, FUVisitForm desc " , oConn, 1, 3
								
	Do While Not objRS.EOF
	    If Request.Form("txtPrint"&objRS("VisitID"))="1" then
	        If objRS("FUVisitForm")="Post Surgery Clinic" then%>
						
						 <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS("Program")%></font></p></td>
							<td></td>
					</tr>
					</table>
					<hr color="#191995">
					
					<p><center><font face="Arial Black" >Liver Transplant Clinic Follow Up<br />Post Surgery Clinic</font></center></p>
				
				
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
			<tr>
			    <td bgcolor="#dbdbdb" width="40%"><font face="Arial Black">APPOINTMENT TYPE</td>
			    <td bgcolor="#dbdbdb" width="20%"><font face="Arial Black">DAY</td>
			    <td bgcolor="#dbdbdb" width="40%"><font face="Arial Black">LIVER TRANSPLANT SURGEONS</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUPostOpReturn" value=1 <% if objRS("FUPostOpReturn") then Response.Write "CHECKED"%>>Post-Op Return</td>
			    <td><input type=checkbox name="txtFUTuesday" value=1 <% if objRS("FUTuesday") then Response.Write "CHECKED"%>>Tuesday</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Baktha" <% if objRS("FUSurgeon")="Baktha" then Response.Write "CHECKED"%>>Dr. Baktha</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFULTFUReturn" value=1 <% if objRS("FULTFUReturn") then Response.Write "CHECKED"%>>LTFU Return</td>
			    <td><input type=checkbox name="txtFUFriday" value=1 <% if objRS("FUFriday") then Response.Write "CHECKED"%>>Friday</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Kling" <% if objRS("FUSurgeon")="Kling" then Response.Write "CHECKED"%>>Dr. Kling</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUDonorReturn" value=1 <% if objRS("FUDonorReturn") then Response.Write "CHECKED"%>>Donor Return</td>
			    <td bgcolor="#dbdbdb" ><font face="Arial Black">RETURN APPOINT.</td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Rayhill" <% if objRS("FUSurgeon")="Rayhill" then Response.Write "CHECKED"%>>Dr. Rayhill</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUBloodDraw" value=1 <% if objRS("FUBloodDraw") then Response.Write "CHECKED"%>>Blood Draw</td>
			    <td rowspan="5">Date: <input type=text name="txtFUNextAppoint" size=9 value="<%=objRS("FUNextAppoint") %>"><br><br>Time:<input type=text name="txtFUNextAppointTime" size=9 value="<%=objRS("FUNextAppointTime") %>"></td>
			    <td><input type=checkbox name="txtFUSurgeon" value="Reyes" <% if objRS("FUSurgeon")="Reyes" then Response.Write "CHECKED"%>>Dr. Reyes</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtNutrition" value=1 <% if objRS("Nutrition") then Response.Write "CHECKED"%>>Dietitian</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Sibulesky" <% if objRS("FUSurgeon")="Sibulesky" then Response.Write "CHECKED"%>>Dr. Sibulesky</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUPharmacist" value=1 <% if objRS("FUPharmacist") then Response.Write "CHECKED"%>>Pharmacist</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Sturdevant" <% if objRS("FUSurgeon")="Sturdevant" then Response.Write "CHECKED"%>>Dr. Sturdevant</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUNurse" value=1 <% if objRS("FUNurse") then Response.Write "CHECKED"%>>Nurse</td>
			    
			     <td><input type=checkbox name="txtFUSurgeon" value="Dick" <% if objRS("FUSurgeon")="Dick" then Response.Write "CHECKED"%>>Dr. Dick</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUCheckOut" value=1 <% if objRS("FUCheckOut") then Response.Write "CHECKED"%>>Check out</td>
			    
			     <td>Other:<input type=text name="txtFUSurgeonOther" size=25 value="<%=objRS("FUSurgeonOther") %>"></td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUCheckOutHCC" value=1 <% if objRS("FUCheckOutHCC") then Response.Write "CHECKED"%>>Check outw/HCC surveillance</td>
			    <td colspan="2">Additionnal Info:<textarea rows=3 cols=47 name=txtFUAddInfo><%=objRS("FUAddInfo")%></textarea></td>
			    
			</tr>
		    </table>
		    
		    <font face="Arial Black">PC: </font><input type=checkbox name="txtFUinEpic" value=1 <% if objRS("FUinEpic") then Response.Write "CHECKED"%>>in EPIC <input type=checkbox name="txtFUtoTS" value=1 <% if objRS("FUtoTS") then Response.Write "CHECKED"%>>add to TS <input type=checkbox name="txtFUstanding" value=1 <% if objRS("FUstanding") then Response.Write "CHECKED"%>>standing</font>
		     
		    <Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table1">
			<tr>
			    <td bgcolor="#dbdbdb" colspan="3"><font face="Arial Black">RETURN APPT LABS</font> <input type=checkbox name="txtLVOPP" value=1 <% if objRS("LVOPP") then Response.Write "CHECKED"%>>UW</td>
			</tr>
			<tr>
			    <td width="33%"><input type=checkbox name="txtFULVORP" value=1 <% if objRS("FULVORP") then Response.Write "CHECKED"%>>LVORP w/ Diff</td>
			    <td width="33%"><input type=checkbox name="txtFUTac" value=1 <% if objRS("FUTac") then Response.Write "CHECKED"%>>TAC</td>
			    <td width="33%"><input type=checkbox name="txtFUHRisk" value=1 <% if objRS("FUHRisk") then Response.Write "CHECKED"%>>High risk donor</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUUA" value=1 <% if objRS("FUUA") then Response.Write "CHECKED"%>>UA Pr/Cr with reflex UCX</td>
			    <td><input type=checkbox name="txtFUCSA" value=1 <% if objRS("FUCSA") then Response.Write "CHECKED"%>>CSA</td>
			    <td><input type=checkbox name="txtFUCMV" value=1 <% if objRS("FUCMV") then Response.Write "CHECKED"%>>CMV PCR</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFUUCX" value=1 <% if objRS("FUUCX") then Response.Write "CHECKED"%>>UCX only</td>
			    <td><input type=checkbox name="txtFUSirol" value=1 <% if objRS("FUSirol") then Response.Write "CHECKED"%>>Sirolimus</td>
			    <td><input type=checkbox name="txtFUEBV" value=1 <% if objRS("FUEBV") then Response.Write "CHECKED"%>>EBV PCR</td>
			</tr>
			<tr>
			    <td><input type=checkbox name="txtFULipid" value=1 <% if objRS("FULipid") then Response.Write "CHECKED"%>>Lipid Panel</td>
			    <td><input type=checkbox name="txtFUVitD" value=1 <% if objRS("FUVitD") then Response.Write "CHECKED"%>>Vitamin D (25-OH)</td>
			    <td><input type=checkbox name="txtFUPTH" value=1 <% if objRS("FUPTH") then Response.Write "CHECKED"%>>PTH</td>
			</tr>
			<tr>
			    <td colspan="3">Other: <input type=text name="txtFUNextLabs" size=80 value="<%=objRS("FUNextLabs") %>"></td>
			   
			</tr>
			</Table> 
		    <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
			<tr>
			    <td bgcolor="#dbdbdb" colspan="2"><font face="Arial Black">TESTING</font></td>
			</tr>
		    <tr>
			    <td width="50%"> <font face="Arial Black">Biopsy: </font> <input type=checkbox name="txtLiverBx" value=1 <% if objRS("LiverBx") then Response.Write "CHECKED"%>>Liver
			    <br><input type=checkbox name="txtFUBxLabsToday" value=1 <% if objRS("FUBxLabsToday") then Response.Write "CHECKED"%>>Biops labs today <input type=checkbox name="txtFUBxLabsMorning" value=1 <% if objRS("FUBxLabsMorning") then Response.Write "CHECKED"%> />Biopsy labs morning of
			    <br>Date scheduled: <input type=text name="txtLiverBxAppoint" size=20 value="<%=objRS("LiverBxAppoint") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtFULFTs" value=1 <% if objRS("FULFTs") then Response.Write "CHECKED"%>>increased LFTs
			    <br><input type=checkbox name="txtBxProteinuria" value=1 <% if objRS("BxProteinuria") then Response.Write "CHECKED"%>>proteinuria <input type=checkbox name="txtFUDSA" value=1 <% if objRS("FUDSA") then Response.Write "CHECKED"%>>+/new DSA
			    <br>other: <input type=text name="txtLiverBxDetail" size=35 value="<%=objRS("LiverBxDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
		     <tr>
			    <td width="50%"> <font face="Arial Black">US: </font> <input type=checkbox name="txtABDUS" value=1 <% if objRS("ABDUS") then Response.Write "CHECKED"%>>Transplant
			    <br>When: <input type=checkbox name="txtFUUSToday" value=1 <% if objRS("FUUSToday") then Response.Write "CHECKED"%>>Today <input type=checkbox name="txtFUUSNextVisit" value=1 <% if objRS("FUUSNextVisit") then Response.Write "CHECKED"%> />Next Visit <input type=checkbox name="txtFUUSNextAvail" value=1 <% if objRS("FUUSNextAvail") then Response.Write "CHECKED"%> />Next Avail.
			    <br>Date scheduled: <input type=text name="txtUSAppointDate" size=20 value="<%=objRS("USAppointDate") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtFUUSLFTs" value=1 <% if objRS("FUUSLFTs") then Response.Write "CHECKED"%>>increased LFTs <input type=checkbox name="txtFUUSCysts" value=1 <% if objRS("FUUSCysts") then Response.Write "CHECKED"%>>evaluate cysts
			    <br><input type=checkbox name="txtUSProteinuria" value=1 <% if objRS("USProteinuria") then Response.Write "CHECKED"%>>proteinuria
			    <br>other: <input type=text name="txtABDUSDetail" size=35 value="<%=objRS("ABDUSDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td width="50%"> <font face="Arial Black">Radiology: </font> <input type=checkbox name="txtABDCTcontrast" value=1 <% if objRS("ABDCTcontrast") then Response.Write "CHECKED"%>>CT contrast <input type=checkbox name="txtABDCT" value=1 <% if objRS("ABDCT") then Response.Write "CHECKED"%>>CT non-con <input type=checkbox name="txtChestXRay" value=1 <% if objRS("ChestXRay") then Response.Write "CHECKED"%>>CXR
			    <br>When: <input type=checkbox name="txtFURadToday" value=1 <% if objRS("FURadToday") then Response.Write "CHECKED"%>>Today <input type=checkbox name="txtFURadNextVisit" value=1 <% if objRS("FURadNextVisit") then Response.Write "CHECKED"%> />Next Visit <input type=checkbox name="txtFURadNextAvail" value=1 <% if objRS("FURadNextAvail") then Response.Write "CHECKED"%> />Next Avail.
			    <br>Date scheduled: <input type=text name="txtABDCTDetail" size=20 value="<%=objRS("ABDCTDetail") %>">
			    </td>
			    <td width="50%"> other:<input type=text name="txtOtherTestDetail" size=35 value="<%=objRS("OtherTestDetail")%>" >
			    <br>
			    <br>Reason: <input type=text name="txtChestXRayDetail" size=35 value="<%=objRS("ChestXRayDetail")%>" >
			    </td>
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td width="50%"> <font face="Arial Black">Referral: </font> <input type=checkbox name="txtIRConsult" value=1 <% if objRS("IRConsult") then Response.Write "CHECKED"%>>IR <input type=checkbox name="txtTXNeph" value=1 <% if objRS("TXNeph") then Response.Write "CHECKED"%>>Nephrology <input type=checkbox name="txtEndocrineConsult" value=1 <% if objRS("EndocrineConsult") then Response.Write "CHECKED"%>>Endocrine <input type=checkbox name="txtDDC" value=1 <% if objRS("DDC") then Response.Write "CHECKED"%> ID="Checkbox3">DDC
			    <br>Any particular MD: <input type=text name="txtFUReferralMD" size=20 value="<%=objRS("FUReferralMD") %>">
			    <br>Reason: <input type=text name="txtFUReferrals" size=30 value="<%=objRS("FUReferrals") %>">
			    </td>
			    <td width="50%"><input type=checkbox name="txtCardiacConsult" value=1 <% if objRS("CardiacConsult") then Response.Write "CHECKED"%> ID="Checkbox2">Cardiology <input type=checkbox name="txtPsychiatry" value=1 <% if objRS("Psychiatry") then Response.Write "CHECKED"%> ID="Checkbox4">Psychiatry <input type=checkbox name="txtReferralOther" value=1 <% if objRS("ReferralOther") then Response.Write "CHECKED"%> ID="Checkbox1">Other
			    <br>detail: <br ><textarea rows=2 cols=30 name=txtFUAddAppoint><%=objRS("FUAddAppoint")%></textarea>
			    			   
			    </td>
			   
			</tr>
			<tr><td colspan="2"><hr /></td></tr>
			 <tr>
			    <td  colspan="2"> <font face="Arial Black">4-South: </font>
			    <br><input type=checkbox name="txtFUHydration" value=1 <% if objRS("FUHydration") then Response.Write "CHECKED"%>>Hydration/infusion <input type=text name="txtFUHydrationDetail" size=60 value="<%=objRS("FUHydrationDetail") %>">
			    <br><input type=checkbox name="txtFUInfusion" value=1 <% if objRS("FUInfusion") then Response.Write "CHECKED"%>>Iron infusion <input type=text name="txtFUInfusionDetail" size=65 value="<%=objRS("FUInfusionDetail") %>">
			  
			    </td>
			</tr>
		    </Table>  
		     <Table border=1 cellpadding="0" cellspacing="0" width="115%" ID="Table8">
			<tr>
			    <td bgcolor="#dbdbdb"><font face="Arial Black">COMMENT</font></td>
			</tr>
			<tr>
			<td><textarea rows=2 cols=70 name=txtFUComments><%=objRS("FUComments")%></textarea></td>
			</tr>
		   
		    </Table>
		    
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">	
				<tr>
				
				<td align="left">
                </td>  
				<td width="40%" align="right"><i>Last saved by: <%=objRS("LastSavedBy") %></i></td>
			</tr>  
				 </Table> 					
				
					
				<%If Len(objRS("RNReview"))> 0 then 
				  response.write "Nurse Reviewed: "&objRS("RNReview")
				
				End If  %>			
						<br>
				<%If Len(objRS("PCCReview"))> 0 then 
				  response.write "Coord. Reviewed: "&objRS("PCCReview")
				
				End If  %>		
						
						<p style="page-break-before: always">
						
<%		
            elseif objRS("FUVisitForm")="Post LTFU Clinic" then %>
            
                     <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS("Program")%></font></p></td>
							<td></td>
					</tr>
					</table>
					<hr color="#191995">
                    <p><center><font face="Arial Black" size="+1">Liver Transplant Clinic Follow Up<br />Post-OLT Clinic Discharge</font></center></p>
				 
				 
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
			<tr>
			    <td width="50%"><b>Patient Name/ID</b><br><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%>
			        <br>U<%=Replace(objRS("HospitalNum"),"-","")%></td>
			    <td width="50%"><b>Attending Physician:</b>
			    <br><input type=text name="txtFUAttending" size=35 value="<%=objRS("FUAttending") %>"><br><br></td>
			</tr>		
		</Table>		
				
		<center><font face="Arial Black">IMMUNO</font></center>
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
			<tr>
			    <td width="50%"><b>Current:</b>
			        <br><textarea rows=2 cols=35 name=txtFUMeds><%=objRS("FUMeds")%></textarea></td>
			    <td width="50%"><b>Changes:</b>
			    <br><textarea rows=2 cols=35 name=txtFUChangeMeds><%=objRS("FUChangeMeds")%></textarea></td>
			</tr>
			<tr>
			    <td><b>New Prescriptions Sent Today</b>
			     <br><input type=radio name=txtFUMedsSent value="Yes" <% If objRS("FUMedsSent")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUMedsSent value="No" <% If objRS("FUMedsSent")="No" Then Response.Write "CHECKED"%>> No</td>
			    <td><b>Other Rx Info
			     <br><textarea rows=2 cols=35 name=txtFUNewMeds><%=objRS("FUNewMeds")%></textarea></td>
			</tr>		
		</Table>	
		<center><font face="Arial Black">LAB MONITORING</font></center>
		<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
			<tr>
			    <td width="50%"><b>Routine protocol:</b>
			     <input type=radio name=txtFURoutineLab value="Yes" <% If objRS("FURoutineLab")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFURoutineLab value="No" <% If objRS("FURoutineLab")="No" Then Response.Write "CHECKED"%>> No
					 <br><b>Location of Labs:</b>  <input type=radio name=txtFULocationLab value="UW" <% If objRS("FULocationLab")="UW" Then Response.Write "CHECKED"%>> UW/EPIC
					 <input type=radio name=txtFULocationLab value="Local" <% If objRS("FULocationLab")="Local" Then Response.Write "CHECKED"%>> Local Lab</td>
			    <td width="50%"><b>Med Change protocol:
			      <input type=radio name=txtDiscontImmunosuppres value="Yes" <% If objRS("DiscontImmunosuppres")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtDiscontImmunosuppres value="No" <% If objRS("DiscontImmunosuppres")="No" Then Response.Write "CHECKED"%>> No
					 <br><b>Other:</b><textarea rows=2 cols=30 name=txtFUNextLabs><%=objRS("FUNextLabs")%></textarea></td>
			</tr>
			
		<tr>
			    <td width="50%"><b>Next Appointment:</b>
			        <br><input type=checkbox name="txtOtherTest" value=1 <% if objRS("OtherTest") then Response.Write "CHECKED"%>>Non-LTFU Appointment
			        <br><input type=checkbox name="txtFUTesting" value=1 <% if objRS("FUTesting") then Response.Write "CHECKED"%>>Non-LTFU Testing (to be scheduled)
			        <br><input type=checkbox name="txtLVOPP" value=1 <% if objRS("LVOPP") then Response.Write "CHECKED"%>>Annual LTFU without biopsy
			        <br><input type=checkbox name="txtLiverBx" value=1 <% if objRS("LiverBx") then Response.Write "CHECKED"%>>Annual LTFU with biopsy
			        <br><input type=checkbox name="txtFUFibroscan" value=1 <% if objRS("FUFibroscan") then Response.Write "CHECKED"%>>Fibroscan w/next LTFU
			        <br><input type=checkbox name="txtFUSpokane" value=1 <% if objRS("FUSpokane") then Response.Write "CHECKED"%>>Next LTFU in Spokane
			        <br><input type=checkbox name="txtFUPharmacist" value=1 <% if objRS("FUPharmacist") then Response.Write "CHECKED"%>>Pharmacy visit w/next LTFU
			        <br>Indication: <input type=text name="txtFUNextAppoint" size=28 value="<%=objRS("FUNextAppoint") %>">
			        </td>
			    <td width="50%"><b>HCC Surveillance due to explant HCC:</b>
			    <br><input type=radio name=txtFUHCCExplant value="Yes" <% If objRS("FUHCCExplant")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUHCCExplant value="No" <% If objRS("FUHCCExplant")="No" Then Response.Write "CHECKED"%>> No
			    <br>
			    <br><b>HCC Surveillance due to cirrhosis</b>
			    <br>(if ordered by UW)
			    <br><input type=radio name=txtFUHCCCirrhosis value="Yes" <% If objRS("FUHCCCirrhosis")="Yes" Then Response.Write "CHECKED"%>> Yes
					 <input type=radio name=txtFUHCCCirrhosis value="No" <% If objRS("FUHCCCirrhosis")="No" Then Response.Write "CHECKED"%>> No
			    <br>
			    <br><b>Location of imaging:</b>
			    <br><input type=radio name=txtFUImage value="UW" <% If objRS("FUImage")="UW" Then Response.Write "CHECKED"%>> UW
					 <input type=radio name=txtFUImage value="Other" <% If objRS("FUImage")="Other" Then Response.Write "CHECKED"%>> Other: <input type=text name="txtFUImageOther" size=20 value="<%=objRS("FUImageOther") %>">
			    </td>
			</tr>
		<tr>
		    <td></td>
		</tr>
		</Table>	
				<br />		
				 <Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
			<tr>
			    <td ><b>Additional Studies:</b> <i>(Study name, indication, when due)</i>:
			    <br><textarea rows=5 cols=75 name=txtFUComments><%=objRS("FUComments")%></textarea>
			    </td>
			</tr>
					   
		    </Table>
		    
				<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">	
				<tr>
				
				<td align="left">				
                </td>  
				<td width="40%" align="right"><i>Last saved by: <%=objRS("LastSavedBy") %></i></td>
			</tr>  
				 </Table> 					
				
					
					
				<%If Len(objRS("RNReview"))> 0 then 
				  response.write "Nurse Reviewed: "&objRS("RNReview")
				 End if %>			
						<br>
				<%If Len(objRS("PCCReview"))> 0 then 
				  response.write "Coord. Reviewed: "&objRS("PCCReview")
				 End If %>		
								
		<p style="page-break-before: always">
            
            <%End If

      End If							
						
objRS.MoveNext
Loop


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
