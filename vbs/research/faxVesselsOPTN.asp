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
					Dim objRS3
					Dim strSQL3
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

<%

Set objCmd = Server.CreateObject("ADODB.command")
		Set objParm1 = Server.CreateObject("ADODB.Parameter")
		Set objParm2 = Server.CreateObject("ADODB.Parameter")
		Set objRS1 = Server.CreateObject("ADODB.recordset")

		Set objCmd.ActiveConnection = oConn
		objCmd.CommandText = "ListVesselStored"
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
<br><center><font size=+3>UNOS</font></center>
<br><center><font size=+1>DATA MANAGEMENT SERVICES</font></center>
<center><font size=+1>700 North 4th Street, Richmond, VA 23219</font></center>
<center><font size=+1>P.O. Box 2484, Richmond, VA  23218</font></center>
<br><center><font size=+2>VESSELS TRANSPLANTATION / DESTRUCTION INFORMATION SHEET FOR </font></center>
<center><font size=+2>OPTN/UNOS ONLY</font></center>
		<center><font size=+2>Date: <%=Date%> </font></center>
						<br>
						<br>
<font size=+1>PLEASE DELIVER TO:  DORA A. ROSAPEPE, Data Quality Specialist
<br>FAX #:	(804) 782-4809
<br><br><table border=0 cellpadding="0" cellspacing="0" width="100%">
<tr><td><font size=+1>FROM: Cheryl Colden</td>
	<td><font size=+1>CENTER: University of Washington Medical Center</td>
</tr>
<tr><td><font size=+1>PHONE: (206) 598-0916</td>
	<td><font size=+1>FAX:  (206) 598-6706</td>
</tr>
</table>
<br></font>
<br><br><font size=+1.5>EXTRA VESSELS RECEIVED &  TRANSPLANTED OR STORED AND DESTROYED:</font>
<br><br>


<table border=0 cellpadding="0" cellspacing="0" width="100%">

<tr><td><font size=+0.5>UNOS DONOR ID</td>
<td><font size=+0.5>RECOVERY/STORED	</td>
<td><font size=+0.5>DESTROYED?	</td>
<td><font size=+0.5>DATE	</td>
<td><font size=+0.5>TRANSPLANTED?</td>
<td><font size=+0.5>RECIPIENT</td>
<td><font size=+0.5>DATE</td>
</tr>
<br>
<%
Do while not objRS1.EOF
Response.write "<tr>"
Response.write "<td><font size=+0.5>"&objRS1("UNOSID")& " (" &objRS1("VesselType")&")</td>"
Response.write "<td><font size=+0.5>"&objRS1("StorageDate")& "&nbsp;</td>"
if Len(objRS1("DiscardDate"))>0 then
Response.write "<td><font size=+0.5>Yes</td>"
Else
Response.write "<td><font size=+0.5>No</td>"
End IF
Response.write "<td><font size=+0.5>"&objRS1("DiscardDate") & "&nbsp;</td>"
if Len(objRS1("UsedDate"))>0 then
Response.write "<td><font size=+0.5>Yes</td>"
Else
Response.write "<td><font size=+0.5>No</td>"
End IF
Response.write "<td><font size=+0.5>"&objRS1("Firstname")&" "&objRS1("Lastname")& "&nbsp;</td>"
Response.write "<td><font size=+0.5>"&objRS1("UsedDate") & "&nbsp;</td>"

objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<br><font size=-1>
IMPORTANT NOTICE: This facsimile transmittal is to be delivered only to the named addressee and may contain material that is confidential, privileged, proprietary or exempt from disclosure under applicable law.  If it is received by anyone other than the named addressee, the recipient should immediately call the sender for instructions as to its disposal.  In no event should such material be read or retained by anyone other than the named addressee, except by authority of the sender
</font>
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