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
						
						<br><%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("MDPrefixe"))>0 then response.Write objRS("MDPrefixe") else response.Write "MD"%>
						<%if len(objRS("Address1"))>0 then response.Write "<br>"&objRS("Address1")%>
						<%if len(objRS("Address2"))>0 then response.Write "<br>"&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%>
						<br>
						<br />
						<br />
						<br />RE: <%=objRS("FirstName")&" "& objRS("LastName")&", DOB: "&objRS("DOB")%>
						<br />
						<br />
						<br>Dear <%=objRS("FName")&" "& objRS("LName")%>, <%if Len(objRS("MDPrefixe"))>0 then response.Write objRS("MDPrefixe") else response.Write "MD"%>
						<br>
						<br>
												
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtBox"))>0 then response.Write""&Replace(Request.Form("txtBox"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterInableContact.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=10 cols=80 name="txtBox" wrap="soft">This letter is to inform you that we have terminated the <%=objRS("Organ")%> transplant evaluation on <%=objRS("FirstName")&" "& objRS("LastName")%> due to inability to contact the patient. We have attempted to contact <%If objRS("Gender")="M" then Response.write "him " else if objRS("Gender")="F" then Response.Write "her "%>and spoke with one of <%If objRS("Gender")="M" then Response.write "his " else if objRS("Gender")="F" then Response.Write "her "%>caregivers. The caregiver informed us that they have not had contact and do not know how to get in touch with <%If objRS("Gender")="M" then Response.write "him. " else if objRS("Gender")="F" then Response.Write "her. "%>
						
							</textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br />
						<br />If I may be of further assistance, please do not hesitate to contact me.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "&objRS("EmployLName")&", "%><%=objRS("Prefixe") %>
						<br><%=objRS("Title") %>
						<br>Phone: <%=objRS("Phone") %>
						
						
						
						
<%


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
