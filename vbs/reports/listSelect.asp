<%Option Explicit%>
<html>
	<head>
		<title>MAX</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
					<%
					Dim oConn
					Dim objRSNurse

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					%>
					<table border=0 cellpadding="0" cellspacing="0">

						<tr>
							<td><form action="list.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Pre-Transplant"></form></td>
							<td><form action="tests.asp" method=post name=frmDisplay ID="Form4">
									<input style="width:140px" type=submit name=btnSubmit value="Appoint. Scheduled" ID="Submit1"></form></td>
							<td><form action="listTx.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Transplanted"></form></td>
							</tr>
						<tr>
							<td><form action="Conference.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="M&M Reports"></form></td>
							<td><form action="Government.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Government"></form></td>
							<td><form action="Forms.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Forms"></form></td>
							</tr>
							<tr>
                            <td><form action="<%=Session("max2Url")%>rpt/lkd.aspx" method=post>
									<input style="width:140px" type=submit name=btnSubmit value="LKD"></form></td>
							<td><form action="careLine.asp" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Care Line"></form></td>
							
							<td><form action="QA.asp" method=post name=frmDisplay ID="Form6">
									<input style="width:140px" type=submit name=btnSubmit value="QA/CMS" ></form></td>

						</tr>
							<tr>

							<td><form action="Research.asp" method=post name=frmDisplay ID="Form2">
									<input style="width:140px" type=submit name=btnSubmit value="Research" ></form></td>
							<td><form action="Finance.asp" method=post name=frmDisplay ID="Form5">
									<input style="width:140px" type=submit name=btnSubmit value="Financial" ID="Submit2"></form></td>
							<td><form action="../research/Vessellist.asp" method=post name=frmDisplay ID="Form3">
									<input style="width:140px" type=submit name=btnSubmit value="Vessels" ></form></td>		
							</tr>
						<tr><form target="report" action="listReminders.asp" method=post name=frmDisplay ID="Form1">
							<td colspan="3"><b>Reminders for:</b>
						<%Set objRSNurse =  Server.CreateObject("ADODB.Recordset")
							objRSNurse.Open "Select * from Employees where Inactive=0 Order by EmployFName, EmployLName", Oconn, 1, 3
							%>
							<select name=cboNurse ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRSNurse.EOF%>
							<option><%=objRSNurse("EmployFName")&" "&objRSNurse("EmployLName")%></option>
							<%
							objRSNurse.MoveNext
							Loop

							'Close and dereference database objects
							objRSNurse.Close
							Set objRSNurse = Nothing
							%>
							<option value="MaryAndJen">Post Liver Tx</option>
							</select>
							Sort by:<Select name=txtSort ID="Select2">
											<Option>
											<Option value="PatientName">Patient
											<Option value="ReminderDate">Date
											</Select>
							<input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						
						
					</table>
					<%
					oConn.Close
					Set oConn = Nothing%>
	</body>
</html>