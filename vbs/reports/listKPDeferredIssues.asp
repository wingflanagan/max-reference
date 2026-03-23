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

<%

		Set objRS1 = Server.CreateObject("ADODB.recordset")

If Request.Form("DeferredColor")= "green" then
 
		strOpen = "Select * from max_adm.qKPDeferredIssues where DaysSinceDeferred<=60 order by DaysSinceDeferred "
		objRS1.Open strOpen , Oconn, 1, 3
		
ElseIf  Request.Form("DeferredColor")= "red" then

        strOpen = "Select * from max_adm.qKPDeferredIssues where DaysSinceDeferred>120 order by DaysSinceDeferred "
		objRS1.Open strOpen , Oconn, 1, 3

Else

        strOpen = "Select * from max_adm.qKPDeferredIssues where DaysSinceDeferred between 61 and 120 order by DaysSinceDeferred "
		objRS1.Open strOpen , Oconn, 1, 3

End If		

	

	%>
<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-transplant KP Deferred Patients with Issues as of <%=Date%> </font></center>
						<br>
						
						<br />

<table border=1 cellpadding="0" cellspacing="0" width="100%">

<th><font size=-1>Days Since Deferred</th>
<th><font size=-1>Date Deferred</th>
<th><font size=-1>Organ</th>
<th><font size=-1>PatientName</th>
<th><font size=-1>HospitalNum</th>
<th><font size=-1>Fin Issue</th>
<th><font size=-1>Fin Cleared</th>
<th><font size=-1>Psycho Social Issue</th>
<th><font size=-1>Psycho Social Cleared</th>
<th><font size=-1>Surgeon Visit Issue</th>
<th><font size=-1>Surgeon Visit Cleared</th>
<th><font size=-1>Weight Issue</th>
<th><font size=-1>Weight Cleared</th>
<th><font size=-1>Smoking/Drug Issue</th>
<th><font size=-1>Smoking/Drug Cleared</th>
<th><font size=-1>Investigation Studies Issue</th>
<th><font size=-1>Investigation Studies Cleared</th>
<%
Do while not objRS1.EOF
If Request.Form("DeferredColor")= "green" then
Response.write "<tr bgcolor=#98FB98>"
Elseif Request.Form("DeferredColor")= "red" then
Response.write "<tr bgcolor=#FFB6C1>"
Else
Response.write "<tr bgcolor=#FAFAD2>"
End If
Response.write "<td><font size=-1>"&objRS1("DaysSinceDeferred")& "&nbsp;</td>"
Response.write "<td><font size=-1>"&objRS1("CommDate")& "&nbsp;</td>"
Response.write "<td><font size=-1>"&objRS1("Organ")& "&nbsp;</td>"
Response.write "<td><font size=-1>"&objRS1("LastName")& ", "&objRS1("FirstName")&"&nbsp;</td>"
Response.write "<td><font size=-1>"&objRS1("HospitalNum")& "&nbsp;</td>"
If objRS1("PendingFinClearance") and objRS1("TxClear")="Yes" then Response.write "<td>&nbsp;</td>" else if objRS1("PendingFinClearance") then Response.write "<td><font color=red>Yes</td>" else Response.write "<td>&nbsp;</td>"
Response.write "<td>"&objRS1("TxClear")& "&nbsp;</td>"


'Look at Additional Studies for Social Work completed date
Set objRS = Server.CreateObject("ADODB.recordset")
objRS.Open "Select * from max_adm.qKPDeferredAdditionalStudy where (Study = 'Social Work' or Study='Psych Consult' or Study='Psych') and ReferralID = "&objRS1("ReferralID")&" order by StudyDate asc " , Oconn, 1, 3

IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if ISNULL(objRS("StudyDate")) then Response.write "<td><font color=red>Yes</td>" else Response.write "<td>&nbsp;</td>"
IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if Len(objRS("StudyDate"))>0 then Response.write "<td>Yes</td>" else Response.write "<td>&nbsp;</td>"

objRS.Close
Set objRS = Nothing

'Look at Additional Studies for Tx Surgeon visit completed date
Set objRS = Server.CreateObject("ADODB.recordset")
objRS.Open "Select * from max_adm.qKPDeferredAdditionalStudy where Study = 'Tx Surgeon Visit' and ReferralID = "&objRS1("ReferralID")&" order by StudyDate asc " , Oconn, 1, 3

IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if ISNULL(objRS("StudyDate")) then Response.write "<td><font color=red>Yes</td>" else Response.write "<td>&nbsp;</td>"
IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if Len(objRS("StudyDate"))>0 then Response.write "<td>Yes</td>" else Response.write "<td>&nbsp;</td>"

objRS.Close
Set objRS = Nothing

'Look at Additional Studies for weight issue completed date
Set objRS = Server.CreateObject("ADODB.recordset")
objRS.Open "Select * from max_adm.qKPDeferredAdditionalStudy where CHARINDEX('weight',Other)>0 and ReferralID = "&objRS1("ReferralID")&" order by StudyDate asc " , Oconn, 1, 3

IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if ISNULL(objRS("StudyDate")) then Response.write "<td><font color=red>Yes</td>" else Response.write "<td>&nbsp;</td>"
IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if Len(objRS("StudyDate"))>0 then Response.write "<td>Yes</td>" else Response.write "<td>&nbsp;</td>"

objRS.Close
Set objRS = Nothing

'Look at Additional Studies for Smoking/Drug issue completed date
Set objRS = Server.CreateObject("ADODB.recordset")
objRS.Open "Select * from max_adm.qKPDeferredAdditionalStudy where (Study = 'Stop Smoking' or Study='D&A Assessment') and ReferralID = "&objRS1("ReferralID")&" order by StudyDate asc " , Oconn, 1, 3

IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if ISNULL(objRS("StudyDate")) then Response.write "<td><font color=red>Yes</td>" else Response.write "<td>&nbsp;</td>"
IF objRS.EOF then Response.write "<td>&nbsp;</td>" else if Len(objRS("StudyDate"))>0 then Response.write "<td>Yes</td>" else Response.write "<td>&nbsp;</td>"

objRS.Close
Set objRS = Nothing

'Look at Additional Studies for all study completed date
Set objRS = Server.CreateObject("ADODB.recordset")
objRS.Open "Select * from max_adm.qKPDeferredAdditionalStudy where StudyDate Is NULL and ReferralID = "&objRS1("ReferralID")&"  " , Oconn, 1, 3

IF objRS.EOF then Response.write "<td>&nbsp;</td>" else  Response.write "<td><font color=red>Yes</td>" 
IF objRS.EOF then Response.write "<td>Yes</td>" else  Response.write "<td>&nbsp;</td>" 

objRS.Close
Set objRS = Nothing


objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					
					oConn.Close
					Set oConn = Nothing%>
					    <br />
                        <font size=-1>Fin Issue = checked box "Will be listed when financial clearance" on Tx Comittee screen
						<br />Fin Cleared = checked "Yes/No" for Transplant Benefit Coverage on Insurance screen
						<br />PsychoSocial Issue = "Social Work" or "Psych Consult" appointment needed in Additional Studies screen
						<br />PsychoSocial Cleared = "Social Work" and  "Psych Consult" appointment date completed in Additional Studies screen
						<br />Surgeon Visit Issue = "Tx Surgeon Visit" needed in Additional Studies screen
						<br />Surgeon Visit Cleared = "Tx Surgeon Visit" date completed in Additional Studies screen
						<br />Weight Issue = "weight" is mentionned on Other specify needed in Additional Studies screen
						<br />Weight Cleared = "weight" is mentionned on Other specify and completed in Additional Studies screen
						<br />Smoking/Drug Issue = "Stop smoking" or "D&A Assessment" needed in Additional Studies screen
						<br />Smoking/Drug Cleared = "Stop smoking" and  "D&A Assessment" date completed in Additional Studies screen
						<br />Investigation Studies Issue = any study needed in Additional Studies screen
						<br />Investigation Studies Cleared = all studies date completed in Additional Studies screen
						</font>					
					
					</p>
	</body>

</html>
