<%Option Explicit
If Request("process") = 1 Then
	Response.Write "<script language=javascript>" & _
    "function doProcess(){location.replace('IDReviewPreList.asp?select=" & Request("select") & "');}" & _
    "</script>" & _
    "<body onLoad='javascript:doProcess();return false'>" & _
    "<p align=center><font face=arial size=2><b>Please wait...</b></font><br><br>" & _
    "<img src=..\..\images\wait.gif></p>" & _
    "</body>"
    Response.End
End If%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim objRS7
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim patno
					Dim CalculINR
					Dim mind
					Dim conn_mind
					Dim note
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim objRSU
					Dim AuthReviewID
					AuthReviewID=""
					Dim MindRSTest
					DIm objRSTest
					Dim UserRS1
					Dim UserRS
					Dim UserNC
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					 Server.ScriptTimeout = 180

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")


%>

				<td valign="top" width="597">
<%
If Request.Form("Action") = "Save" Then
	If Request.Form("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qIDReviewPreLung  ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update IDReviewPre table
						strSQL = "UPDATE IDReviewPre SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string
						If Request.Form("txtRemovedLung"&objRS1("ReviewID"))=1 then
						strSQL = strSQL & ", RemovedLung = '1'"
						strSQL = strSQL & ", RemovalUserLung = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
						End IF

						If Len(Request.Form("txtComments"&objRS1("ReviewID")))>0 then
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("ReviewID"))))&"'"
						strSQL = strSQL & ", MDReview = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", ReviewDate = '"&Now()&"'"
						End If


						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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

					objRS1.Close
					Set objRS1 = Nothing

	End If

	Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from max_adm.qIDReviewPreLung  ", oConn, 1, 3

					Do While not objRS1.EOF

	                If Request.Form("btnSubmit"&objRS1("ReviewID")) = "Email Now" then

	                'update IDReviewPre table with info
	                    'Start building the SQL string to update IDReviewPre table
						strSQL = "UPDATE IDReviewPre SET "
						'Add the value to the SQL string
						strSQL = strSQL & " NCNotifiedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", DateNCNotified = '"&Now()&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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

					'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into LungCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRS1("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing



					'Email NC and CC user
					        Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="ID Review for U"&Replace(objRS1("HospitalNum"),"-","")
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.HTMLBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(objRS1("HospitalNum"),"-","")&":<br>"&Replace(newstrAnd(objRS1("Comments")),vbcrlf,"<br>")

							If Len(objRS1("Email"))>0 then
							myMail.To=objRS1("Email")
							Else
							myMail.To="edlease@uw.edu,uwlungtx@uw.edu,khoffman@uw.edu"
							End If

							myMail.Send
							set myMail=nothing

 					End if
	                objRS1.MoveNext
	                Loop

        objRS1.Close
		Set objRS1 = Nothing

End If

			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>Daily Infectious Disease Review</b></font></td>
					</tr>
			</table>
			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "SELECT datediff(mi,LastKPLDate,getdate()) FROM IDReviewPreDate",oConn,1,3%>
			<p><font color="#191995" size=3><b>Lung Pre-Transplant</b></font><br>Labs as of <%=objRS1(0)%> min ago (updates trihourly)</p>
			<%objRS1.Close
			Set objRS1 = Nothing

            if Request.QueryString("ORD")="PT" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewPreLung order by LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="OR" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewPreLung order by MaxOrgan, LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="DA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewPreLung order by CultureDate DESC, LastName ASC" , oConn, 1, 3
             Elseif Request.QueryString("ORD")="SI" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewPreLung order by Site, LastName ASC,CultureDate Asc" , oConn, 1, 3

            Else
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewPreLung order by LastName ASC, CultureDate Asc" , oConn, 1, 3
            End If
			response.write Request.QueryString("id")
			If UserRS1("Job") = "Nurse" Or UserRS1("Job") = "ID Reviewer" Then%>
				<form action="IDReviewPreList.asp" method="post" name="frmUpdate">
				<input type=submit name=btnSubmit value="Save"><br>
				<%If Len(Request("select")) = 0 Then%>
					<br><a href=IDReviewPreList.asp?process=1&select=All>Select All</a>
				<%Else%>
					<br><a href=IDReviewPreList.asp?process=1>Unselect All</a>
				<%End If
			End If%>
			<br>
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-1">Remove</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=inf&page=vbs/lung/patient/IDReviewPreList.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Listed Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=inf&page=vbs/lung/patient/IDReviewPreList.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Collect Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=inf&page=vbs/lung/patient/IDReviewPreList.asp_ORD=DA ><font size="-1">Update Date</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=inf&page=vbs/lung/patient/IDReviewPreList.asp_ORD=SI><font size="-1">Site/Test</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Unit in House</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Reviewed By</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Review Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">&nbsp;</font></th>

		<%If not objRS1.EOF  then
			objRS1.MoveFirst
			Do While not objRS1.EOF
			  If objRS1("Site") = "Culture Sputum, Cystic Fibrosis p" And objRS1("Status") = "P" Then
			    'skip
			  Else
				patno = "U" & Replace(objRS1("HospitalNum"),"-","")
				Set objRS3 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&patno&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
				%>
				<tr>
					<td align="center"><input type=checkbox name="txtRemovedLung<%=objRS1("ReviewID")%>" value=1 <%If Request("select") = "All" Then Response.Write "checked"%>></td>
					<td align="center" width="14%">
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("FirstListed")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("MaxOrgan")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("NurseCoord")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("CollectDate")%></font>&nbsp;</td>
					<td align="center">
					<font size="-2"><a href="https://mindscape.mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_lab+<%=patno%>+0+1+0" target="Mindscape"><%=objRS1("CultureDate")%></a></font></td>
					<td align="center"><font size="-2"><%=objRS1("Site")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=Left(objRS1("Result"),100)%></font>&nbsp;</td>
                    <td align="center"><font size="-2"><%If not objRS3.EOF then response.write objRS3("Unit")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("MDReview")&" "&objRS1("ReviewDate")%></font>&nbsp;</td>
					<%if Len(objRS1("MDReview"))>0 then%>
						<td align="center"><font size="-2"><%=Replace(objRS1("Comments"),vbcrlf,"<br>")%>&nbsp;</font></td>
					<%Else%>
						<td align="center"><font size="-2">
						<textarea rows=3 cols=30 name="txtComments<%=objRS1("ReviewID")%>" ><%=objRS1("Comments")%></textarea></font></td>
					<%End If%>
                     <td><%If Len(objRS1("DateNCNotified"))>0  then%>
							<font color="red">Email sent and you CCed!</font>
						<%Elseif Len(objRS1("Comments"))>0 then%>
							<%if UserRS1("Job")="Nurse" then %>
								<%'if len(objRS1("NurseCoord"))>0 then %>
									<input type=submit name="btnSubmit<%=objRS1("ReviewID")%>" value="Email Now">
								<%'else %>
									<!--a href="mailto:?subject=You have a message in MAX &body=ID Review on <%=Date()%> for patient <%=newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")%>: <%=newstrAnd(objRS1("Comments"))%>">No NC open email</a-->
								<%'end if %>
							<%end if %>
						<%End if%>
						&nbsp;
					</td>
					</tr>
			    <%objRS3.Close
			    Set objRS3 = Nothing
		      End If
		      objRS1.MoveNext
		    Loop
		End If
		objRS1.Close
		Set objRS1 = Nothing%>
				</table>

                    <%if UserRS1("Job")="Nurse" or UserRS1("Job")="ID Reviewer"  then %>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">

					</form>
                    <%end If %>

			<%

					If Len(Request.QueryString("ID"))>0 then
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					End If

					UserRS.Close
					Set UserRS = Nothing

					UserRS1.Close
					Set UserRS1 = Nothing

					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


