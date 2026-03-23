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
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>


<br><center><font size=+2>Weekly Liver M&M Report</font></center>
						<center><font size=+2>Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%></font></center>
						<br>
						<br>



<%		Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListMMInPtLiver"
		objCmd.CommandType = adCmdStoredProc

		objParm2.Name = "Start"
		objParm2.Type = adText
		objParm2.Size = 50
		objParm2.Direction = adParamInput
		objParm2.Value = Request.Form("txtStart")
		objCmd.Parameters.Append objParm2

		objParm1.Name = "End"
		objParm1.Type = adText
		objParm1.Size = 50
		objParm1.Direction = adParamInput
		objParm1.Value = Request.Form("txtEnd")
		objCmd.Parameters.Append objParm1

		Set objRS1 = objCmd.Execute



	%>

<%Do while NOT objRS1.eof 

Set objRS4 = Server.CreateObject("ADODB.Recordset")
objRS4.Open "Select TxDate, RecipientCat From Transplants Where PatientID="&objRS1("PatientID")&" and LiverType is not NULL order by TxDate desc" , oConn, 1, 3
%>

<table border=0 cellpadding="0" cellspacing="0" width="100%">
<tr>
<td colspan="2"><font ><b>Admit Date:<%=objRS1("AdmitDate")%>&nbsp;</b></td>
<td></td>
<td></td>
</tr>
<tr>
<td colspan="2"><font ><b>Discharge Date:<%=objRS1("DischargeDate")%>&nbsp;</b></td>
<td></td>
<td></td>
</tr>

<tr>
<td width="15%"><font ><b>Patient:</b></td>
<td width="15%"><font><b>Surgeons:</b></td>
<td width="35%"><font ><b>Reason:</b></td>
<td width="35%"><font ><b>Procedures:</b></td>
</tr>
<tr>
<td><font><%=objRS1("HospitalNum")%>&nbsp;</td>
<td><font><%=objRS1("Name")%>&nbsp;</td>
<td><font ><%=objRS1("Reason")&" "&objRS1("Indication")%></td>
<td><font >
<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
objRS2.Open "Select ServiceDate, CPTCodes_1.CPT, CPTCodes.CPT as CPT2 From OtherProc   LEFT OUTER JOIN dbo.CPTCodes ON dbo.OtherProc.Proc2 = dbo.CPTCodes.Code LEFT OUTER JOIN dbo.CPTCodes AS CPTCodes_1 ON dbo.OtherProc.Proc1 = CPTCodes_1.Code Where PatientID="&objRS1("PatientID")&" and (ServiceDate >= '"&objRS1("AdmitDate")&"' and ServiceDate <= '"&Request.Form("txtEnd")&"') order by ServiceDate" , oConn, 1, 3
%>
  <%Do While Not objRS2.EOF%>
			on <%=objRS2("ServiceDate")&": "& objRS2("CPT")&", "&objRS2("CPT2")%><br>
						
						<%objRS2.MoveNext

						Loop

					'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing%>
</td>
</tr>
<tr>
<td><font><%=objRS1("LastName")&", "&objRS1("FirstName")%>&nbsp;</td>
<td><font></td>
<td><font><%If not objRS4.EOF then response.write "Tx Date:"&objRS4("TxDate")%></td>
<td><font ></td>
</tr>
<tr>
<td><font ><%=objRS1("Age")%>&nbsp;yo <%=objRS1("Gender")%></td>
<td><font></td>
<td></td>
<td><font></td>
</tr>
<tr>
<td></td>
<td></td>
<td></td>
<td><font></td>
</tr>


<tr>
<td colspan="2" align=right><font ><b>Clinical Events: </b></td>
<td colspan="2"><font >
<%objRS4.Close
Set objRS4 = Nothing

Set objRS = Server.CreateObject("ADODB.Recordset")
objRS.Open "Select * From Events Where PatientID="&objRS1("PatientID")&" and (EventDate >= '"&objRS1("AdmitDate")&"' or ReportDate >= '"&objRS1("AdmitDate")&"')order by EventDate" , oConn, 1, 3%>

			<%Do While Not objRS.EOF%>
			<br>on <%=objRS("EventDate")&" for "&objRS("Area")&": "& objRS("Type")&" "& objRS("OtherType")&" treated: "&objRS("Treatment")&" "& objRS("OtherTreatment")%>
						<%If Len(objRS("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS("ResolvedDate")%>
						<%If objRS("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>

						<%objRS.MoveNext

						Loop

					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing%>

<%If Len(objRS1("DeathDate"))>0 then response.write" Died on "&objRS1("DeathDate") %>&nbsp;</td>
</tr>
</table>

<hr>
<%objRS1.MoveNext
Response.write "</tr>"
Loop%>

<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					Set objParm1 = Nothing
					Set objCmd = Nothing
					Set objParm2 = Nothing
					oConn.Close
					Set oConn = Nothing%>



</p>
	</body>

</html>
