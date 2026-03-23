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
					Dim Visitdate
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
						<td align = "center"><font color="#191995" size=3><b>Post-Liver Transplant Follow-Up Forms</b></font></td>
					</tr>
					</table> 
					
			 <form target="report"  action="LiverFUFormsPreview.asp" method=post name=frmDisplay>				
					<br><input type=submit name=btnSubmit value="Print Preview">
		
		        <table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						 <% Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				            	objRS2.Open  "Select PCCReview,RNReview,FUVisitForm,VisitID,Lastname,Firstname,FUVisits.PatientID,VisitDate,HospitalNum From FUVisits Join PatientDemographic ON FUVisits.PatientID = PatientDemographic.PatientID where Program in ('Liver', 'Intestine') and (FUVisitForm='Post LTFU Clinic' or FUVisitForm='Post Surgery Clinic') order by VisitDate desc, FUVisitForm desc " , oConn, 1, 3
					
			                    Do While Not objRS2.EOF
			                    VisitDate = objRS2("VisitDate")
			                    
			                 
			                    %>
			                    	
					    <tr><td><br></td></tr>
						<tr>
							<td colspan="4">Appointment Date: <font face="Arial Black"><%= objRS2("VisitDate")%></font></td>
						</tr>	
						<tr>
							<td  align="left" colspan="4">
							
							<table border=1 cellpadding="0" cellspacing="0" width="90%">
							    <tr bgcolor="#dbdbdb">
							        <td ><font size="-1">Patient Name</td>
							        <td align="center"><font size="-1">NC Reviewed</font></td>
							        <td align="center"><font size="-1">Coord. Reviewed</font></td>
							        <td align="center"><font size="-1">Form</td>
							        <td align="center"><font size="-1">Check to<br />Print</td>
							    </tr>
							 
							    <%
							    
							    Do While objRS2("VisitDate")= Visitdate 
							    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")%>
							    
							
							    <tr>
							        <td ><font size="-1"><a target=report  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/summary.asp&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>><%=objRS2("Lastname")&", "&objRS2("Firstname") %></a> </td>
							        <td align="center"><font size="-2"><i><%=objRS2("RNReview")%></i>&nbsp;</td>
							        <td align="center"><font size="-2"><i><%=objRS2("PCCReview")%></i>&nbsp;</td>
                                    <%if objRS2("FUVisitForm")="Post Surgery Clinic" then %>    							       
   							        <td align="center"><font size="-1"><a target=report  href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/visitPostSurgform.asp&VID=<%=objRS2("VisitID")%>&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>>Post Surgery Clinic Form</a> </td>
							       
							        <%elseif objRS2("FUVisitForm")="Post LTFU Clinic" then %>
							        <td align="center"><font size="-1"><a target=report  href=<%=Session("max2Url")%>default.aspx?tab=fup&page=vbs/follow-up/visitLTFUform.asp&VID=<%=objRS2("VisitID")%>&ID=<%=objRS2("PatientID")%>&MRN=<%=MRN%>>Post LTFU Clinic Form</a> </td>
							        
							        <%end if%>
							        <td align="center"><input type=checkbox name="txtPrint<%=objRS2("VisitID")%>" value=1 ></td>
							      
							        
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
			    <br><input type=submit name=btnSubmit value="Print Preview">
				</form>
					 	
					
	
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

