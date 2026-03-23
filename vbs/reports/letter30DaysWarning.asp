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
	strOpen = "Select * from max_adm.qLetterInableContact"
	strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" order by ReferralDate desc  "
	
	objRS.Open strOpen , Oconn, 1, 3
								
		%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("PtAddress")%>
						<br><%=objRS("PtCity")&", "&objRS("PtState")&"  "&objRS("PtZip")%>
						<br>
						<br />
						<br />
						
						<br />
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>
										
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtBox"))>0 then response.Write""&Replace(Request.Form("txtBox"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="Letter30DaysWarning.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=6 cols=100 name="txtBox" >In review of your chart, we noticed that appointments at the University of Washington Medical Center to evaluate your <%=objRS("Organ")%> transplant status have not been scheduled. We have made multiple attempts to reach you by telephone. We are not able to proceed with the evaluation process unless these appointments are scheduled. We ask that you contact your Program Coordinator <%if  objRS("Organ")="Liver" then response.write "Tresa McDaniel, at (206)598-6658 " %>as soon as possible to schedule these appointments.</textarea>	
							
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br />
						<br />
						 If we do not hear from you within 30 days, we will assume you are no longer interested in transplant services and we will withdraw you from our program.
						 <br />
						<br>
						<br>Sincerely yours,
						<br>
						<br>
						<br>
						<b><i><%=objRS("Organ")%> Transplant Services
						<br>University of Washington Medical Center
						<br><%=objRS("Organ")%> Transplant Team</b>
						</i><br />
						
						</font>
                        <br />
						<br>
						<br>
						<br>
						<%if  objRS("Organ")="Liver" then %>
						Tresa McDaniel
						<br />Pre-Liver Transplant Coordinator
						<br />University of Washington Medical Center
						<br />1959 NE Pacific Street
						<br />Box 356175
						<br />Seattle, WA 98195-6175
						<br />Office Phone: 206-598-6658
						<%end if %>
						
		
						
<%

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
