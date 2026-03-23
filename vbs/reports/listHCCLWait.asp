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
					Dim objRS3
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>HCC Liver Pre-Transplant Patients List as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListHCCLWait order by NC, PatientStatus, PatientName"
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>NC</th>
<th>PatientName</th>
<th>PatientStatus</th>
<th>Gender</th>
<th>ABO</th>
<th>Age</th>
<th>cmHeight</th>
<th>kgWeiht</th>
<th>Abdominal CT/MRI from Additional Studies</th>
<th>Abdominal CT/MRI from Tests </th>
<%
Do while not objRS1.EOF
Response.write "<tr>"
Response.write "<td>"&objRS1("NC")& "&nbsp;</td>"
Response.write "<td>"&objRS1("PatientName")& "&nbsp;</td>"
Response.write "<td>"&objRS1("PatientStatus")& "&nbsp;</td>"
Response.write "<td>"&objRS1("Gender")& "&nbsp;</td>"
Response.write "<td>"&objRS1("ABO")& "&nbsp;</td>"
Response.write "<td>"&objRS1("Age")& "&nbsp;</td>"
Response.write "<td>"&objRS1("cmHeight")& "&nbsp;</td>"
Response.write "<td>"&objRS1("kgWeight")& "&nbsp;</td>"

Set objRS2 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from AdditionalStudies where ReferralID = '"&objRS1("ReferralID")&"' and (Study ='CT Abdomen' or Study ='MRI' or Study ='Abdominal CT' or Study ='MRI Multi-phase' or Study ='Abdominal CT Multi-phase'  ) order by StudyDate  "
objRS2.Open strOpen , Oconn, 1, 3
If not objRS2.EOF then

Response.write "<td>"
    Do while not objRS2.EOF
    If len(objRS2("StudyDate"))>0 then 
    Response.write objRS2("Study")&" on "&objRS2("StudyDate")&"<br>"
    Else
    Response.write objRS2("Study")&" (no date)<br>"
    End If
    objRS2.MoveNext
    Loop
Response.write "</td>"

Else
 Response.write "<td>&nbsp;</td>"
 
End If 

objRS2.Close
Set objRS2 = Nothing

    Set objRS3 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'Abdom%'  ) order by DateScheduled  "
    objRS3.Open strOpen , Oconn, 1, 3

    If not objRS3.EOF then

        Response.write "<td>"
        Do while not objRS3.EOF
        If len(objRS3("DateScheduled"))>0 then 
        Response.write objRS3("TestName")&" on "&objRS3("DateScheduled")&"<br>"
        Else
        Response.write objRS3("TestName")&" (requested)<br>"
        End If
        objRS3.MoveNext
        Loop
        Response.write "</td>"

    Else
    Response.write "<td>&nbsp;</td>"
    End If
    objRS3.Close
    Set objRS3 = Nothing






objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing


					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
