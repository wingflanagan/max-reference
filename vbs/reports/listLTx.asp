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
					Dim adDate
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim YearCounter
					Dim PersonCounter
					Dim TotalCounter
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim objParm1
					Dim ObjRS
					Dim Counter
					Dim LastYear
					Dim objRSHCC
					Dim strSQL

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Dim UserSSN
					Dim ViewSSN
					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = oConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
						If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
							Else
						ViewSSN=FALSE
						End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing

					adCmdStoredProc = 4
					adInteger = 3
					adDate = 7
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>Transplants from 1/1/<%=Request.Form("txtFromYear")%> to <%=Date%> </font></center>

<%YearCounter = Request.Form("txtFromYear")
TotalCounter=0
Do while YearCounter <= 2030
PersonCounter=0		%>
		<%Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		'Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListLTx"
		objCmd.CommandType = adCmdStoredProc

		objParm1.Name = "YearCount"
		objParm1.Type = adInteger
		objParm1.Direction = adParamInput
		objParm1.Value = YearCounter
		objCmd.Parameters.Append objParm1

		'objParm2.Name = "EndDate"
		'objParm2.Type = adDate
		'objParm2.Direction = adParamInput
		'objParm2.Value = "12/31/"&YearCounter
		'objCmd.Parameters.Append objParm2

		Set objRS1 = objCmd.Execute

		If not objRS1.EOF then	%>
			<br>Year: <%=YearCounter%>

			<table border=1 cellpadding="0" cellspacing="0" width="100%">
			<th ><font size=-1>total#</font></th></font>
			<th ><font size=-1>year#</font></th></font>
			<th><font size=-1>PatientName</font></th>
			<th><font size=-1>HospitalNum</font></th>
			<th><font size=-1>SSN#</font></th>
			<th><font size=-1>TxDate</font></th>
			<th><font size=-1>Type</font></th>
			<th><font size=-1>UNOS#</font></th>
			<th><font size=-1>HCC</font></th>
			<th><font size=-1>HighRisk</font></th>
			<th><font size=-1>Brain Death </font></th>
			<th><font size=-1>Asystole</font></th>
			<th><font size=-1>HCVab Donor</font></th>
			<th><font size=-1>HCV NAT Donor</font></th>
			<th><font size=-1>HBVcab Donor</font></th>
			<th><font size=-1>HBVsag Donor</font></th>
			<th><font size=-1>HBVsab Donor</font></th>
			<th><font size=-1>EBV Donor</font></th>
			<th><font size=-1>NC</font></th>
			<%Do while not objRS1.EOF
			
			Set objRSHCC = Server.CreateObject("ADODB.Recordset")
			strSQL = "Select PrimDx, SecDx, HCCIncidental from PreTxLClinical Where ReferralID =" &objRS1("ReferralID")&"  "
			objRSHCC.Open strSQL, oConn,1 , 3
			
			PersonCounter = PersonCounter+1
			TotalCounter = TotalCounter+1
			Response.write "<tr><td><font size=-2>"&TotalCounter&"</font></td>"
			Response.write "<td><font size=-2>"&PersonCounter&"</font></td>"
			Response.write "<td><font size=-2>"&objRS1("PatientName")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("HospitalNum")& "&nbsp;</font></td>"
			If ViewSSN then 
			response.Write "<td><font size=-2>"&objRS1("SSN")& "&nbsp;</font></td>" 
			else 
			response.Write "<td><font size=-2>###-##-"&Right(objRS1("SSN"),4)& "&nbsp;</font></td>"
			End If
			Response.write "<td><font size=-2>"&objRS1("TxDate")& "&nbsp;</font></td>"

			IF objRS1("RecipientCat")="Simultaneous Kidney Liver" then
			Response.write "<td><font size=-2>"&Right(objRS1("LiverType"),5)&" LK</font></td>"
			Else
			Response.write "<td><font size=-2>"&Right(objRS1("LiverType"),5)&" L</font></td>"
			End If
			Response.write "<td><font size=-2>"&objRS1("LCadaverUNOSID")& "&nbsp;</font></td>"
			
			if objRSHCC.EOF then
			    response.Write "<td><font size=-2>&nbsp;</font></td>"
			Else
			    if Left(objRSHCC("PrimDx"),4)= "4400" or  Left(objRSHCC("PrimDx"),4)="4401" or Left(objRSHCC("SecDx"),4)= "4400" or  Left(objRSHCC("SecDx"),4)="4401" then 
			    response.Write "<td><font size=-2>Yes</font></td>"
			    ElseIf objRSHCC("HCCIncidental") then
			    response.Write "<td><font size=-2>Incidental</font></td>"
			    Else
			    response.Write "<td><font size=-2>No</font></td>"
			    End If
			End If
			Response.write "<td><font size=-2>"&objRS1("LHighRiskDonorViral")& "&nbsp;</font></td>"
			If objRS1("BrainDeath")=True then
			Response.write "<td><font size=-2>Yes</font></td>"
			Else
			Response.write "<td><font size=-2>&nbsp;</font></td>"
			End IF
			If objRS1("Asystole")=True then
			Response.write "<td><font size=-2>Yes</font></td>"
			Else
			Response.write "<td><font size=-2>&nbsp;</font></td>"
			End IF
			Response.write "<td><font size=-2>"&objRS1("LHCV")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("LHCVNAT")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("LHBcAbV")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("LHBsAgV")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("LHBsAbV")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("LEBV")& "&nbsp;</font></td>"
			Response.write "<td><font size=-2>"&objRS1("NC")& "&nbsp;</font></td>"
			
			objRSHCC.Close
		    Set objRSHCC = Nothing
		    
			objRS1.MoveNext
			Response.write "</tr>"
			Loop
			%>
			</table>
		<%ENd If
		'Close and dereference database objects
		objRS1.Close
		Set objRS1 = Nothing
		'Set objParm2 = Nothing
		Set objParm1 = Nothing
		Set objCmd = Nothing

		YearCounter=YearCounter+1
Loop

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
