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
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim rs
					Dim strSQL
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim objCmd3
					Dim myMail
					Dim PersonCounter
					Dim iReason
					iReason = ""
					PersonCounter = 0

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

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1

Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListLTxClass"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2



		Set objRS1 = objCmd.Execute

	If Request.Form("btnSubmit") = "Email Now" then

        response.write "<font color=red>EMAIL SENT!</font>"

                            Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From="maxsupport@u.washington.edu"
							myMail.Cc="sthager2@u.washington.edu; nenright@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25
							myMail.Configuration.Fields.Update

							myMail.HTMLBody= "Missing Financial Acknowledgement in Tx Regulatory folder for patients: <br>"&Request.Form("txtReason")

						    myMail.To = "kpesce@u.washington.edu; fact_transplant@uw.edu; dianar@u.washington.edu;ajfernan@u.washington.edu"
							'myMail.To = "mpeccoud@uw.edu"

							myMail.Send


							set myMail=nothing
			End If


	If Request.Form("Action") = "UpdateList" Then

				'Set required variables
				adCmdText = 1


				Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & "ClassComment = '"& Cstr(Request.Form("txtClassComment"&objRS1("ReferralID")))&"'"

				'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & objRS1("ReferralID")&") "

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
					objRS1.MoveNext
					Loop

				objRS1.Requery
		End If%>




<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>Transplant Class scheduled on <%=Request.Form("txtStart")%> as of <%=Date%> </font></center>
						<br>
						<br>
	<form action="listLTxClass.asp" method=post name=frmDisplay>
	<input type="hidden" name="txtStart" value=<%=Request.Form("txtStart")%>>
							<input type="hidden" name="Action" value="UpdateList">
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
							<%End IF%>

<table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<th>#</th>
						<th>Picture</th>
						<th  align="center">Patient Name</th>
						<th  align="center">U#</th>
						<th  align="center">Email</th>
						<th  align="center">Patient Status</th>
						<th  align="center">Hep Advocate</th>
						<th align="center">Appointment</th>
						<th  align="center">Appoint. Date</th>
						<th  align="center">Comment</th>

						<%Do While not objRS1.EOF%>
						<%PersonCounter = PersonCounter+1%>
						<TR>
						<td width="5%" align="center"><%=PersonCounter%></td>
						<td align="center">
						<%
            					Set rs = oConn.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&objRS1("PatientID")&" ORDER BY PicSeq desc")
            					If rs.EOF Then
                					Response.Write "<img src=../pictures/"&objRS1("HospitalNum")&".jpg border=0 width=150 height=100>"
                				Else
                				   	Response.Write "<img src=../patient/dispic.asp?ID="&objRS1("PatientID")&"&PicSeq="&rs("PicSeq")&" border=0 width=150 height=100>"
                				End If
					  			rs.Close
					  			Set rs = Nothing
                				%>
                	    &nbsp;</td>
						<TD width="25%" align="center"><%=objRS1("Patient")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("HospitalNum")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("Email")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("PatientStatus")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("Name")%> &nbsp; </TD>
						<TD width="15%" align="center"><%=objRS1("TestName")%> &nbsp; </TD>
						<TD width="10%" align="center"><%=objRS1("DateScheduled")%>&nbsp;</TD>
						<TD width="25%" align="center"><textarea rows=5 cols=40 name=txtClassComment<%=objRS1("ReferralID")%>><%=objRS1("ClassComment")%></textarea></TD>
						</TR>
						<%objRS1.MoveNext

						Loop

						%>
						</table>
<%'For Marie to check on FC Financial Acknowledgmt entered in Regulatory folder
If Session("user_id")="mpeccoud" then
	response.write "List of patients to email the FC<br>"
        Set objRS =  Server.CreateObject("ADODB.Recordset")
        objRS.Open "Select * from max_adm.listPreLClassFC  where DateScheduled>'2/4/2020' and  DateScheduled<='"&Request.Form("txtStart")&"' ", Oconn, 1, 3

		 Do while not objRS.EOF
		  iReason = iReason&objRS("Lastname")&", "&objRS("Firstname")&" U"&Replace(objRS("HospitalNum"),"-","")&"<br>"
        objRS.MoveNext
		Loop
        	    objRS.Close
			  Set objRS = Nothing
	response.write iReason	%>
<input type="hidden" name="txtReason" value="<%=iReason%>">
<input type=submit name=btnSubmit value="Email Now">

<%end if %>

</form>

<%

		    'Close and dereference database objects
                        objRS1.Close
                        Set objRS1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>