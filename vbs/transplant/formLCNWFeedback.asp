<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim objRS2
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objCmd1
					Dim objParm
					Dim note
					Dim UserRS
					Dim objRS4
					Dim patno
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim  objRS3
					Dim strSQL3
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim RecCMV
					RecCMV=" "
					Dim DonorCMV
					DonorCMV=" "

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	               
                    adCmdText = 1
' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "FormLCNWFeedback"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="../reports/SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						
						
						
						
			<%if Len(objRS("LiverType"))>0 then %>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><td><font size=+2>CONFIDENTIAL</font><br><font size=+1>TRANSPLANT SERVICES<br>1959 NE Pacific Street, 
								Box 356175
								 <br>Seattle, WA 98195
								 <br />Fax: <%=UserRS("Fax") %>
								 <br />Phone: <%=UserRS("Phone") %></font></td>
							<td>TO: LIFE CENTER NORTHWEST
							<br />Organ Donation Srvices
							<br />Fax: 425-460-9664
							<br />Phone: 425-201-6563
							<br /><br /><font size=-1>Page 1 of 1</font></td>	 
						</tr>
						</table>
						
						<center><p><b>Recipient Feedback Form For Life Center Northwest</b></center>
				        <p>
				        
						Recovery Date: <u><%=FormatDateTime(objRS("LFlushDateTime"),0) %></u>__ UNOS Number: <u><%=objRS("LCadaverUNOSID") %></u> Transplant Center: <u>WAUW</u>
						<br />
						<br />
						<br /><u>Organ Transplanted:</u> <%=objRS("LiverType") %> Liver
						<br />
						<br />
						<br /><u>Recipient Medical Information:</u>
						<br />
						<br />Recipient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u>_______
						<br />
						<br />Transplant Surgeon: <u><%=objRS("FullName") %></u>______ Date of Transplantation: <u><%=objRS("TxDate") %></u>________
						<br />
						<br />Social Security (last 5 digits): <u><%=Right(objRS("SSN"),6)%></u>____ Age/Sex/Race: <u><%=Int((Date()-objRS("DOB"))/365.25)%> / <%= objRS("Gender")%> / <%= objRS("Race")%></u>
						<br />
						<br />Primary Disease: <u><%=objRS("PrimDx") %></u> # of Previous Transplants: <u><%=objRS("PreviousTx") %></u>______
						<br />
						<br />Post Operative Status Function:  <input type=checkbox >Immediate   <input type=checkbox >Delayed  <input type=text size=20 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Patient's General Condition: <input type=text size=60 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Cold Ischemic Time (hours/minutes): <u><%=objRS("LTotalColdIschemia") %></u>_________________________
						<br />
						<br /><u>Recipient Social Information:</u>
						<br />
						<br />Married: <input type=checkbox >Yes/<input type=checkbox >No  # of Children: <input type=text size=10 style="border: none; border-bottom: 1px solid black">  # of Grandchildren: <input type=text size=10 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Occupation: <input type=text size=30 style="border: none; border-bottom: 1px solid black"> Geographic Area: <u><%=objRS("City")&", "&objRS("State") %></u>__
						<br />
						<br />Hobbies/Social History/Goals post transplant: <input type=text size=40 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Form Completed By: <u><%=UserRS("EmployFName")&" "&UserRS("EmployLName")&", "&UserRS("Prefixe") %></u>________ Date:<u><%=FormatDateTime(Date,0)%></u>___
						<br />
						
						
			<%elseif Len(objRS("KidneyType"))>0 then %>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td><font size=+2>CONFIDENTIAL</font><br><font size=+1>TRANSPLANT SERVICES<br>1959 NE Pacific Street, 
								Box 356174
								 <br>Seattle, WA 98195
								 <br />Fax: <%=UserRS("Fax") %>
								 <br />Phone: <%=UserRS("Phone") %></font></td>
							<td>TO: LIFE CENTER NORTHWEST
							<br />Organ Donation Srvices
							<br />Fax: 425-460-9664
							<br />Phone: 425-201-6563
							<br /><br /><font size=-1>Page 1 of 2</font></td>	 
						</tr>
						</table>
						
						<center><p><b>Recipient Feedback Form For Life Center Northwest</b></center>
				        <p>
				        
						Recovery Date: <u><%=FormatDateTime(objRS("KFlushDateTime"),0) %></u>__ UNOS Number: <u><%=objRS("KCadaverUNOSID")&" "&objRS("KLivingUNOSID") %></u> Transplant Center: <u>WAUW</u>
						<br />
						<br />
						<br /><u>Organ Transplanted:</u> <%=objRS("KidneyType")&" "&objRS("RecipientCat") %> 
						<br />
						<br />
						<br /><u>Recipient Medical Information:</u>
						<br />
						<br />Recipient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u>_______ DOB:<u><%=objRS("DOB") %></u>
						<br />
						<br />Transplant Surgeon: <u><%=objRS("FullName") %></u>______ Date of Transplantation: <u><%=objRS("TxDate")%></u>
						<br />
						<br />Social Security (last 5 digits): <u><%=Right(objRS("SSN"),6)%></u>____ Age/Sex/Race: <u><%=Int((Date()-objRS("DOB"))/365.25)%> / <%= objRS("Gender")%> / <%= objRS("Race")%></u>
						<br />
						<br />Primary Disease: <u><%=objRS("KPrimDx") %></u> # of Previous Transplants: <u><%=objRS("PreviousTx") %></u>______
						<br />
						<br />Post Operative Status Function:  <input type=checkbox >Immediate   <input type=checkbox >Delayed  <input type=text size=20 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Patient's General Condition: <input type=text size=60 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Cold Ischemic Time (hours/minutes): <u>kidney: <%=objRS("KTotalColdIschemia") %><%if len(objRS("PTotalColdIschemia"))>0 then response.write " pancreas: "&objRS("PTotalColdIschemia") %></u>_______________
						<br />
						<br /><u>Recipient Social Information:</u>
						<br />
						<br />Married: <input type=checkbox >Yes/<input type=checkbox >No  # of Children: <input type=text size=10 style="border: none; border-bottom: 1px solid black">  # of Grandchildren: <input type=text size=10 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Occupation: <input type=text size=30 style="border: none; border-bottom: 1px solid black"> Geographic Area: <u><%=objRS("City")&", "&objRS("State") %></u>____
						<br />
						<br />Hobbies/Social History/Goals post transplant: <input type=text size=40 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Form Completed By: ________________________________ Date:<u><%=FormatDateTime(Date,0)%></u>___
						<br />
						
						
					
					
						
			<%elseif Len(objRS("PancreasType"))>0 then %>
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td><font size=+2>CONFIDENTIAL</font><br><font size=+1>TRANSPLANT SERVICES<br>1959 NE Pacific Street, 
								Box 356174
								 <br>Seattle, WA 98195
								 <br />Fax: <%=UserRS("Fax") %>
								 <br />Phone: <%=UserRS("Phone") %></font></td>
							<td>TO: LIFE CENTER NORTHWEST
							<br />Organ Donation Srvices
							<br />Fax: 425-460-9664
							<br />Phone: 425-201-6563
							<br /><br /><font size=-1>Page 1 of 1</font></td>	 
						</tr>
						</table>
						
						<center><p><b>Recipient Feedback Form For Life Center Northwest</b></center>
				        <p>
				        
						Recovery Date: <u><%=FormatDateTime(objRS("PFlushDateTime"),0) %></u>___ UNOS Number: <u><%=objRS("PCadaverUNOSID") %></u> Transplant Center: <u>WAUW</u>
						<br />
						<br />
						<br /><u>Organ Transplanted:</u> <%=objRS("PancreasType") %> Pancreas
						<br />
						<br />
						<br /><u>Recipient Medical Information:</u>
						<br />
						<br />Recipient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u>_______ DOB:<u><%=objRS("DOB") %></u>
						<br />
						<br />Transplant Surgeon: <u><%=objRS("FullName") %></u>______ Date of Transplantation: <u><%=objRS("TxDate")%></u>________
						<br />
						<br />Social Security (last 5 digits): <u><%=Right(objRS("SSN"),6)%></u>____ Age/Sex/Race: <u><%=Int((Date()-objRS("DOB"))/365.25)%> / <%= objRS("Gender")%> / <%= objRS("Race")%></u>
						<br />
						<br />Primary Disease: <u><%=objRS("PPrimDx") %></u> # of Previous Transplants: <u><%=objRS("PreviousTx") %></u>______
						<br />
						<br />Post Operative Status Function:  <input type=checkbox >Immediate   <input type=checkbox >Delayed  <input type=text size=20 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Patient's General Condition: <input type=text size=60 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Cold Ischemic Time (hours/minutes): <u><%=objRS("PTotalColdIschemia") %></u>_________________
						<br />
						<br /><u>Recipient Social Information:</u>
						<br />
						<br />Married: <input type=checkbox >Yes/<input type=checkbox >No  # of Children: <input type=text size=10 style="border: none; border-bottom: 1px solid black">  # of Grandchildren: <input type=text size=10 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Occupation: <input type=text size=30 style="border: none; border-bottom: 1px solid black"> Geographic Area: <u><%=objRS("City")&", "&objRS("State") %></u>__
						<br />
						<br />Hobbies/Social History/Goals post transplant: <input type=text size=40 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br /><input type=text size=90 style="border: none; border-bottom: 1px solid black">
						<br />
						<br />Form Completed By: ________________________________ Date:<u><%=FormatDateTime(Date,0)%>________</u>
						<br />
						
						
						
						
	<%end If %>	
		
        <%if Len(objRS("KidneyType"))>0 then %>
        <br /><p style="page-break-before: always">
        
                   
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table5">
						<tr><td></td>
							<td align="right"><font size=-1>Page 2 of 2</font></td>	 
						</tr>
						</table>
						<center><p><b>A.T.N. RATE EVALUATION FORM</b></center>
				        <p>
						
						Date: <u><%=FormatDateTime(Date,0)%></u>______________
						<br />
						<br />Transplant Center: <u>WAUW</u>____________________
						<br />
						<br />Recipient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u>_______ DOB:<u><%=objRS("DOB") %></u>
						<br />
						<br />UNOS Number: <u><%=objRS("KCadaverUNOSID")&""&objRS("KLivingUNOSID") %></u>____________
						<br />
						<br />Date of Transplant: <u><%=objRS("TxDate") %></u>____________
						<br />
						
						<hr>
					
						<p>1. Was there a need for more than one dialysis treatment, post transplant, for reasons other than hyperkalemia or pulmonary edema?
                        <center><p><input type=checkbox >Yes <input type=checkbox >No</center>
                        <br />
                        <p>
                        <br />2. <input type=text size=10 style="border: none; border-bottom: 1px solid black"> Number post-op day when patient was free of dialysis
                        <br />
                        <br />
                        <br />
                        <br />3. In your estimation, was a delay in kidney allograft function the primary cause for a length of hospitalization that was longer than anticipated?
                        <center> <p><input type=checkbox >Yes <input type=checkbox >No</center>
                        <br />
                        <br />
                        <br />
                        <br />
                        <center><p>Person completing the form ________________________________</center>
                         <br />
                    
                     
 
    <%End If%>
    					
    <br /><input onclick = "window.print();" value="Print" type="button"/>
    <%
				'Close and dereference database objects
					UserRS.Close
					Set UserRS = Nothing

		         					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			        %>
					</p>

	</body>

</html>
