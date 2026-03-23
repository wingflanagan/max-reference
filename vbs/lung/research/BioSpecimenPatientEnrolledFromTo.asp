<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim conn_mind,conn_mindh
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim MindRS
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
					Dim sql
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim i
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from dbo.LungBioSpecimenPatientEnrolled"

                        strOpen = strOpen & " where [ConsentV1.1] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or [ConsentV2.0] between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' order by [ConsentV1.1] desc,[ConsentV2.0] desc "

                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Bio Specimen Patient Enrolled</font></center>
						<center><font size=+1>All Patients Enrolled Between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%>  as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>#</th>
<%

PersonCounter = 0
For i = 1 to objRS1.Fields.Count -1%>
<th><a href="../research/BioSpecimenPatientEnrolled.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>
<th>CMV Status</th>

<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td>
<%PersonCounter = PersonCounter+1
response.write PersonCounter%>
</td>
<%For i = 1 to objRS1.Fields.Count -1
Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
next
Response.Write "<td>"&getLabCMV("U"&Replace(objRS1("HospitalNum"),"-",""),objRS1("PatientID"),conn_mind,conn_mindh,oConn)&"&nbsp;</td>"
%>
</td>
</tr>

<%objRS1.MoveNext
Loop%>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing
					conn_mind.Close
		            Set conn_mind = Nothing%>
					</p>
	</body>

</html>