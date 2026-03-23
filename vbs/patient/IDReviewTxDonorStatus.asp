<%Option Explicit%>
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
					Dim oConn
					Dim conn_mind
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim UserRS
					Dim FullAccess
					
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					 Server.ScriptTimeout = 180

					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
                    FullAccess= UserRS("FullAccess")
					
%>

				<td valign="top" width="597">
<%

			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>SOT Infectious Disease Review</b></font></td>
					</tr>
			</table>
			
			<p><font color="#191995" size=3><b>CMV Transplant Recipient and Donor Status Report</b></font>
			<form target="report"  action="../ID/listIDReviewCMV.asp" method=post name=frmDisplay>
			<b>Select Transplant Date Range: from Year <input type=text name="txtYearStart" value="2019" size=4 > to Year <input type=text name="txtYearEnd" value="2020" size=4 >
			<br />Organ: <Select name=txtOrgan>
							<Option>Kidney
							<Option>KP
							<Option>Pancreas
							<Option>Liver
							<Option>Heart
							<Option>Lung
						</Select>
			<br />Donor CMV Status: <Select name=txtCMV>
											<Option>NEG
											<Option>POS
											<Option>UNK
									</Select>		
			</b></p>
			<%if FullAccess then %>
            <input type=submit name=btnSubmit value="View" ID="Submit9">
            <%end if %>
            </form>
            
            <hr />
            <p><font color="#191995" size=3><b>EBV Transplant Recipient and Donor Status Report</b></font>
			<form target="report"  action="../ID/listIDReviewEBV.asp" method=post name=frmDisplay>
			<b>Select Transplant Date Range (after 2006): from Year <input type=text name="txtYearStart" value="2019" size=4 > to Year <input type=text name="txtYearEnd" value="2020" size=4 >
			<br />Organ: <Select name=txtOrgan>
							<Option>Kidney
							<Option>KP
							<Option>Pancreas
							<Option>Liver
							<Option>Heart
							<Option>Lung
						</Select>
			<br />Donor EBV Status: <Select name=txtEBV>
											<Option>NEG
											<Option>POS
											<Option>UNK
									</Select>		
			</b></p>
			<%if FullAccess then %>
            <input type=submit name=btnSubmit value="View" ID="Submit1">
            <%end if %>
            </form>

			<%


					UserRS.Close
					Set UserRS = Nothing

					
					oConn.Close
					Set oConn = Nothing

						%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


