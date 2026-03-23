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
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim UserRS
					Dim FullAccess
					Dim SpecimenFound
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					
					
	
	If Request.Form("Action") = "Question"	then	
	                    
	                 adCmdText = 1
	                'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					

					strSQL = strSQL & " InterestedInResearch = '"& Cstr(Request.Form("txtInterestedInResearch")) & "'"
					strSQL = strSQL & ", InterestedInResearchBy = '"&Date&" by "&UserRS("UserName")&"'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
	
	End If		

			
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
			%>
    <tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			
	<%



' *******************************************************************************************************
' * Step2: Display the  message for unauthorized users 
' *******************************************************************************************************
					strSQL = "Select TalkDate, TalkToWhom, ContactForResearch from PreTxClinical Where PatientID = "&Request.QueryString("ID")&" order by TalkDate desc "
					Set objRS= Server.CreateObject("ADODB.Recordset")
					objRS.Open strSQL, Oconn, 1, 3
					
					If Len(objRS("ContactForResearch"))>0 then%>
                    <i>Question answered on Surgeon Talk of Dr. <%=objRS("TalkToWhom") %> on <%=objRS("TalkDate") %></i>
					<br /><b>- Please contact me for research opportunities?</b>
							<input type=radio  <% If objRS("ContactForResearch")="1" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
							<input type=radio  <% If objRS("ContactForResearch")="0" Then Response.Write "CHECKED"%> ID="Radio2"> No
							<input type=radio  <% If objRS("ContactForResearch")="Undecided" Then Response.Write "CHECKED"%> ID="Radio11"> Undecided
							
					
					<br />
					<%end if 
					
					objRS.Close
                    Set objRS = Nothing
                    
                    
                    
                    strSQL = "Select InterestedInResearch, InterestedInResearchBy from PatientDemographic Where PatientID = "&Request.QueryString("ID")&"  "
					Set objRS= Server.CreateObject("ADODB.Recordset")
					objRS.Open strSQL, Oconn, 1, 3%>
					<Form Method="post" Action="Research.asp?ID=<%=Request.QueryString("ID")%>" name=frmDisplay>
					<%if len(objRS("InterestedInResearchBy"))>0 then %>		
					<i>Question entered on <%=objRS("InterestedInResearchBy") %></i>
                    <%end if %>
					<br /><b>- Patient is willing to be contacted/interested in participating in clinical research?</b>
					        <br /><input type=radio name=txtInterestedInResearch value="Yes" <% If objRS("InterestedInResearch")="Yes" Then Response.Write "CHECKED"%> ID="Radio3"> Yes
							<input type=radio name=txtInterestedInResearch value="No" <% If objRS("InterestedInResearch")="No" Then Response.Write "CHECKED"%> ID="Radio4"> No
							<input type=radio name=txtInterestedInResearch value="Undecided" <% If objRS("InterestedInResearch")="Undecided" Then Response.Write "CHECKED"%> ID="Radio5"> Undecided
									
					
                    <br />
                    <%If FullAccess then %>
                    <input type="hidden" name="Action" value="Question">
					<Input  Type="submit" Value="Enter">
					<%end if %>
                    </Form>
<%                  objRS.Close
                    Set objRS = Nothing


        objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing


        UserRS.Close
		Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

