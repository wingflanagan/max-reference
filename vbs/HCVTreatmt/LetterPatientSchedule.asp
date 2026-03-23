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
<%Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from PatientDemographic"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&"  "
	
	objRS.Open strOpen , Oconn, 1, 3
	
				
		
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select * from max_adm.qHCVTreatmtList Where (PatientID =" & Request.QueryString("ID")&") and HCVID =" &Request.Form("txtHCVID")&"  order by InitialDate desc", oConn, 1, 3
					
	%>
	
	
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="../reports/SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						
						<%=FormatDateTime(Date,1)%>
						
						<br />
						<br />
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						
						<br>
						<br />
						<br>RE: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br />DOB: <%=objRS("DOB")%>
						<br />MRN: <%=objRS("HospitalNum")%>
						<br>
						<br>
						<br>This letter is to inform you about the upcoming clinic visit(s) and laboratory test schedule for treatment of Hepatitis C at the University of Washington Medical Center:
						
						<%if Request.Form("Action") = "Checked" Then %>
						             <br /><br />
						              <Table border=1 cellpadding="0" cellspacing="0" width="60%">
						                <tr>
							                <td width="35%" bgcolor="#dbdbdb"><b>Schedule</td>
							                <td align="center" width="20%"><i><b>To be scheduled on</td>   
							                <td  align="center" width="20%"><b>Clinic visit needed</td>
							                <td  align="center" width="15%"><b>Labs needed</td>
							                
							             </tr>
							            
							             <tr> 
							                <td bgcolor="#dbdbdb">Start of Treatment: <%=objRS1("SOTDate")%></td>
							                <td align="center">&nbsp; </td>   
							                <td >&nbsp; </td>   
							                <td >&nbsp; </td> 
							                
							             </tr>
							             <%if Request.Form("CheckboxWeek2")="on" then%>
							              <tr>
							                <td bgcolor="#dbdbdb">Week 2</td>
							                <td align="center"><i><%=DateAdd("ww",2, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"> <%If Len(objRS1("Week2VisitWith"))>0 then response.write objRS1("Week2VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week2Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr>
							              <%end if%>
							               <%if Request.Form("CheckboxWeek4")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 4</td>
							                <td align="center"><i><%=DateAdd("ww",4, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"> <%If Len(objRS1("Week4VisitWith"))>0 then response.write objRS1("Week4VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week4Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr>
							                <%end if%>
							                 <%if Request.Form("CheckboxWeek6")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 6</td>
							                <td align="center"><i><%=DateAdd("ww",6, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"> <%If Len(objRS1("Week6VisitWith"))>0 then response.write objRS1("Week6VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week6Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr>
							                <%end if%>
							              <%if Request.Form("CheckboxWeek8")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 8</td>
							                <td align="center"><i><%=DateAdd("ww",8, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"> <%If Len(objRS1("Week8VisitWith"))>0 then response.write objRS1("Week8VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week8Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   
							             </tr>
							               <%end if%>
							                <%if Request.Form("CheckboxWeek10")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 10</td>
							                <td align="center"><i><%=DateAdd("ww",10, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"> <%If Len(objRS1("Week10VisitWith"))>0 then response.write objRS1("Week10VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week10Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   
							             </tr>
							               <%end if%>
							              <%if Request.Form("CheckboxWeek12")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 12</td>
							                <td align="center"><i><%=DateAdd("ww",12, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week12VisitWith"))>0 then response.write objRS1("Week12VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week12Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							               <%end if%>
							               
							             <%if Request.Form("CheckboxWeek16")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 16</td>
							                <td align="center"><i><%=DateAdd("ww",16, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week16VisitWith"))>0 then response.write objRS1("Week16VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week16Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							               <%end if%>
							                <%if Request.Form("CheckboxWeek18")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 18</td>
							                <td align="center"><i><%=DateAdd("ww",18, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week18VisitWith"))>0 then response.write objRS1("Week18VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week18Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							               <%end if%>
							             <%if Request.Form("CheckboxWeek20")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 20</td>
							                <td align="center"><i><%=DateAdd("ww",20, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week20VisitWith"))>0 then response.write objRS1("Week20VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week20Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							               <%end if%>  
							               
							              <%if Request.Form("CheckboxWeek24")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 24</td>
							                <td align="center"><i><%=DateAdd("ww",24, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week24VisitWith"))>0 then response.write objRS1("Week24VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week24Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <%end if%>
							             
							             <%if Request.Form("CheckboxWeek28")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 28</td>
							                <td align="center"><i><%=DateAdd("ww",28, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week28VisitWith"))>0 then response.write objRS1("Week28VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week28Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <%end if%>
							             
							             
							             <%if Request.Form("CheckboxWeek32")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 32</td>
							                <td align="center"><i><%=DateAdd("ww",32, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week32VisitWith"))>0 then response.write objRS1("Week32VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week32Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <%end if%>
							             
							               <%if Request.Form("CheckboxWeek36")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 36</td>
							                <td align="center"><i><%=DateAdd("ww",36, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week36VisitWith"))>0 then response.write objRS1("Week36VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week36Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							              <%end if%>
							              <%if Request.Form("CheckboxWeek48")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 48</td>
							                <td align="center"><i><%=DateAdd("ww",48, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week48VisitWith"))>0 then response.write objRS1("Week48VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week48Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							              <%end if%>
							              <%if Request.Form("CheckboxEnd")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb"><%If Len(objRS1("EOTDate"))>0 then response.write "" else response.write "Predicted " %>End of Treatment: <%If Len(objRS1("EOTDate"))>0 then response.write objRS1("EOTDate") else response.write objRS1("EOTPredictDate")%></td>
							                <td align="center">&nbsp; </td>   
							                <td >&nbsp; </td>   
							                <td >&nbsp; </td>   
							                </tr>
							               <%end if%>
							                <%if Request.Form("CheckboxSustViralResp12")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Sustain Viral Response-12 weeks</td>
							                <td align="center"><i><%If Len(objRS1("EOTDate"))> 0 then response.write DateAdd("ww",12, objRS1("EOTDate")) else response.write DateAdd("ww",12, objRS1("EOTPredictDate")) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("SVR12VisitWith"))>0 then response.write objRS1("SVR12VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("SVR12Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							                 
							                </tr>
							                <%end if%>
							              <%if Request.Form("CheckboxSustViralResp")="on" then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Sustain Viral Response-24 weeks</td>
							                <td align="center"><i><%If Len(objRS1("EOTDate"))> 0 then response.write DateAdd("ww",24, objRS1("EOTDate")) else response.write DateAdd("ww",24, objRS1("EOTPredictDate")) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("SVRVisitWith"))>0 then response.write objRS1("SVRVisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("SVRLabs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							                 
							                </tr>
							                <%end if%>
							               
						               </Table>
						               <br /> 
						<%else %>
						<form action="LetterPatientSchedule.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Checked" ID="Hidden1">
						
						<Table border=1 cellpadding="0" cellspacing="0" width="60%">
						                <tr><td  align="center" width="10%">Check for letter</td>
							                <td width="35%" bgcolor="#dbdbdb"><b>Schedule</td>
							                <td align="center" width="20%"><i><b>To be scheduled on</td>   
							                <td  align="center" width="20%"><b>Clinic visit needed</td>
							                <td  align="center" width="15%"><b>Labs needed</td>
							                
							             </tr>
							            
							             <tr><td >&nbsp; </td>  
							                <td bgcolor="#dbdbdb">Start of Treatment: <%=objRS1("SOTDate")%></td>
							                <td align="center">&nbsp; </td>   
							                <td >&nbsp; </td>   
							                <td >&nbsp; </td> 
							                
							             </tr>
							              <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek2"></td>
							                <td bgcolor="#dbdbdb">Week 2</td>
							                <td align="center"><i><%=DateAdd("ww",2, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"> <%If Len(objRS1("Week2VisitWith"))>0 then response.write objRS1("Week2VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week2Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek4"></td>
							                <td bgcolor="#dbdbdb">Week 4</td>
							                <td align="center"><i><%=DateAdd("ww",4, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"><%If Len(objRS1("Week4VisitWith"))>0 then response.write objRS1("Week4VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week4Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr>
							              <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek6"></td>
							                <td bgcolor="#dbdbdb">Week 6</td>
							                <td align="center"><i><%=DateAdd("ww",6, objRS1("SOTDate") ) %>&nbsp; </td>
							                <td align="center"><%If Len(objRS1("Week6VisitWith"))>0 then response.write objRS1("Week6VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week6Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>     
							               
							              </tr> 
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek8"></td>
							                <td bgcolor="#dbdbdb">Week 8</td>
							                <td align="center"><i><%=DateAdd("ww",8, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week8VisitWith"))>0 then response.write objRS1("Week8VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week8Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   
							             </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek10"></td>
							                <td bgcolor="#dbdbdb">Week 10</td>
							                <td align="center"><i><%=DateAdd("ww",10, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week10VisitWith"))>0 then response.write objRS1("Week10VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week10Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   
							             </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek12"></td>
							                <td bgcolor="#dbdbdb">Week 12</td>
							                <td align="center"><i><%=DateAdd("ww",12, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week12VisitWith"))>0 then response.write objRS1("Week12VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week12Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek16"></td>
							                <td bgcolor="#dbdbdb">Week 16</td>
							                <td align="center"><i><%=DateAdd("ww",16, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week16VisitWith"))>0 then response.write objRS1("Week16VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week16Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
								          <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek18"></td>
							                <td bgcolor="#dbdbdb">Week 18</td>
							                <td align="center"><i><%=DateAdd("ww",18, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week18VisitWith"))>0 then response.write objRS1("Week18VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week18Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
								            
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek20"></td>
							                <td bgcolor="#dbdbdb">Week 20</td>
							                <td align="center"><i><%=DateAdd("ww",20, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week20VisitWith"))>0 then response.write objRS1("Week20VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week20Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek24"></td>
							                <td bgcolor="#dbdbdb">Week 24</td>
							                <td align="center"><i><%=DateAdd("ww",24, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week24VisitWith"))>0 then response.write objRS1("Week24VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week24Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							            <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek28"></td>
							                <td bgcolor="#dbdbdb">Week 28</td>
							                <td align="center"><i><%=DateAdd("ww",28, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week28VisitWith"))>0 then response.write objRS1("Week28VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week28Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek32"></td>
							                <td bgcolor="#dbdbdb">Week 32</td>
							                <td align="center"><i><%=DateAdd("ww",32, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week32VisitWith"))>0 then response.write objRS1("Week32VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week32Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							              <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek36"></td>
							                <td bgcolor="#dbdbdb">Week 36</td>
							                <td align="center"><i><%=DateAdd("ww",36, objRS1("SOTDate") ) %>&nbsp; </td>   
							                 <td align="center"><%If Len(objRS1("Week36VisitWith"))>0 then response.write objRS1("Week36VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week36Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxWeek48"></td>
							                <td bgcolor="#dbdbdb">Week 48</td>
							                <td align="center"><i><%=DateAdd("ww",48, objRS1("SOTDate") ) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("Week48VisitWith"))>0 then response.write objRS1("Week48VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("Week48Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							            
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxEnd"></td>
							                <td bgcolor="#dbdbdb"><%If Len(objRS1("EOTDate"))>0 then response.write "" else response.write "Predicted " %>End of Treatment: <%If Len(objRS1("EOTDate"))>0 then response.write objRS1("EOTDate") else response.write objRS1("EOTPredictDate") %></td>
							                <td align="center">&nbsp; </td>   
							                <td >&nbsp; </td>   
							                <td >&nbsp; </td>   
							                </tr>
							              <tr><td align="center"><input type=checkbox  NAME="CheckboxSustViralResp12"></td>
							                <td bgcolor="#dbdbdb">Sustain Viral Response-12 weeks</td>
							                <td align="center"><i><%If Len(objRS1("EOTDate"))> 0 then response.write DateAdd("ww",12, objRS1("EOTDate")) else response.write DateAdd("ww",12, objRS1("EOTPredictDate")) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("SVR12VisitWith"))>0 then response.write objRS1("SVR12VisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("SVR12Labs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							              
							                </tr>   
							             <tr><td align="center"><input type=checkbox  NAME="CheckboxSustViralResp"></td>
							                <td bgcolor="#dbdbdb">Sustain Viral Response-24 weeks</td>
							                <td align="center"><i><%If Len(objRS1("EOTDate"))> 0 then response.write DateAdd("ww",24, objRS1("EOTDate")) else response.write DateAdd("ww",24, objRS1("EOTPredictDate")) %>&nbsp; </td>   
							                <td align="center"><%If Len(objRS1("SVRVisitWith"))>0 then response.write objRS1("SVRVisitWith") else response.write "No"%>&nbsp;</td>  
								            <td align="center"><%If Len(objRS1("SVRLabs"))>0 then response.write "Yes" else response.write "No"%>&nbsp;</td>   </tr>
							              
							                </tr>
						               </Table> 
						
								<input type="hidden" name="txtHCVID" value=<%=objRS1("HCVID")%> >
								<input type=submit name=btnSubmit value="Print Preview" >
								</form>
						
						<%end if %>
						
						<b>Our schedules always fill up VERY quickly.</b> Please contact our Program Coordinator, Kendra Harrison at 206-598-8885 to schedule these appointments in Hepatology Clinic.
						<br />
						<br />If you have any questions, please plan to discuss them with me at your next visit or reach me via eCare or telephone at <%if objRS1("ProviderID")="119" then response.write "(206)598-2595"%><%if objRS1("ProviderID")="118" then response.write "(206)598-4781"%>.
						<br>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						<% If objRS1("ProviderID")="119" Then %>
						<br>Marie Hawley, ARNP
						<br>Liver Care Line
						
						<%end if %>
						<% If objRS1("ProviderID")="118" Then %>
						<br>Sean Rossiter, PA-C
						<br>Liver Care Line
						<%end if %>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><center><b><font size=-2>Liver Care Line</font></b>
						<br><font size=-2>1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175, 206-598-8828</font></center>	
						
						
<%objRS1.Close
		Set objRS1 = Nothing


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
		

		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
