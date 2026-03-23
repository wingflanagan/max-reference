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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim MRN
					MRN=""
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim CommitteeDate
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")

					UserRS.Close
					Set UserRS=Nothing
					%>
			<tr>

				<td valign="top" width="597">

				  <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Kidney/Pancreas Transplant Selection Committee Minutes</b></font></td>
					</tr>
					</table> 
		
		        <table border=0 cellpadding="0" cellspacing="0" width="100%">
								
						 <% Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				            	objRS2.Open "Select Attendings.Name , PatientType, ConfID, MinutesAuthBy, MinutesAuthDate, Workup.PatientID, CommitteeConf.ReferralID, CommitteeConf.Committee,CommitteeConf.Decision, PatientDemographic.Lastname, PatientDemographic.Firstname, PatientDemographic.HospitalNum from CommitteeConf Join Workup ON Workup.ReferralID = CommitteeConf.ReferralID Join Attendings ON Workup.SurgeonUPIN = Attendings.UPIN Join PatientDemographic ON Workup.PatientID = PatientDemographic.PatientID where Organ<>'Intestine' and Organ<>'Liver'  and  MinutesAuthDate is NULL and Committee >= '5/11/2017' and  Committee <= '"&Date()&"' and (Decision='Denied' or Decision='Approved' or Decision='Delisted' or Decision='Deferred-COVID Wait Time' or Decision='Approved-COVID Wait Time') order by Committee, Name, Lastname ", oConn, 1, 3
			                    
			                    Do While Not objRS2.EOF
			                    CommitteeDate = objRS2("Committee")
			                    
			                   
			                    
			                    %>
					    <tr><td><br></td></tr>
						<tr>
							<td colspan="4">Committee Date: <font face="Arial Black"><%= objRS2("Committee")%></font> </td>
						</tr>	
						<tr>
							<td  align="left" colspan="4">
							
							<table border=1 cellpadding="0" cellspacing="0" width="70%">
							    <tr bgcolor="#dbdbdb">
							         <td ><font size="-1">Attending</td>
							        <td ><font size="-1">Patient Name</td>
							        <td ><font size="-1">Decision</td>
							        <td align="center"><font size="-1"></font></td>
							       
							    </tr>
							  
							    <%
							    
							    Do While objRS2("Committee")= CommitteeDate 
							    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")%>
							    <tr><td ><font size="-1"><%=objRS2("Name") %> </td>
							        <td ><font size="-1"><a target=report  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>><%=objRS2("Lastname")&", "&objRS2("Firstname") %></a> </td>
							        <td ><font size="-1"><%=objRS2("Decision") %> </td>
							        <%If Len(objRS2("MinutesAuthDate"))>0 then %>
							        <td align="center"><font size="-2"><i>Authenticated by <%=objRS2("MinutesAuthBy") %> on <%=objRS2("MinutesAuthDate") %></i></td>
							        <%else %>
							        <td align="center">
							        <%if objRS2("PatientType")="Donor" then %>
							        <form target="report" action="../pre-tx/LKDCommitteeSummary.asp?Referral=<%=objRS2("ReferralID")%>&ID=<%=objRS2("PatientID")%>&Conf=<%=objRS2("ConfID")%>" method=post name=frmDisplay >
							        <%else %>
							        <form target="report" action="../pre-tx/KPCommitteeSummary.asp?Referral=<%=objRS2("ReferralID")%>&ID=<%=objRS2("PatientID")%>&Conf=<%=objRS2("ConfID")%>" method=post name=frmDisplay >
							        <%end if %>
							                <%If FullAccess then%>
							                <input type=submit name=btnSubmit value="View Summary Note" >
							                <%end If%>
						        	</form>
							        </td>
							        <%end if %>
							        
							    </tr>
							    <%objRS2.MoveNext
							  	If objRS2.EOF then 
							  	Exit Do
							  	End If						    
							    Loop%>
							    
							    
							</table>
							</td>
							
						</tr>
						<%Loop %>
						
					</table>			
					
					
	
		            <%
		            objRS2.Close
					Set objRS2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
	</td>
	</tr>
	</table>	
	</body>

</html>

