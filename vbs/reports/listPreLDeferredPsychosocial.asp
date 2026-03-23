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
					Dim ValMeldDate
			        Dim valCre
					Dim valBili
					Dim valINR
					Dim valMELD
					Dim valNa
					Dim objRSNa
					Dim objRSCre
					Dim objRSBili
					Dim objRSINR
					Dim strSQL
					Dim ObjRS2
					Dim conn_mind
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim objRSMeld

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
	

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre Liver Patients Deferred in the Last 6 Months for Psychosocial Reasons as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.qDeferredPsychosocial order by Lastname, Firstname"
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next%>

<th>Last MELD</th>
<%
Do while not objRS1.EOF


valCre=""
valBili=""
valNa=""
valINR=""
valMELD=""
ValMeldDate = ""

Set objRSCre = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE result IS NOT NULL and  collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='CRE' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSNa = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE result IS NOT NULL and collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='NA' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSBili = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE result IS NOT NULL and collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='BIL' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSINR = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE result IS NOT NULL and collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode = 'PROINR' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")

If not objRSCre.EOF then
 If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
    valCre=4
 ElseIf objRSCre("result")<1 then 
    valCre = 1
 Elseif objRSCre("result")>4 then 
    valCre = 4
 Else
    valCre= objRSCre("result") 
 End If
 ValMeldDate = objRSCre("collect_dttm") 
End If

If not objRSBili.EOF then
 If objRSBili("result")<1 then 
    valBili = 1
 Else 
    valBili= objRSBili("result") 
 End If
End If

If not objRSNa.EOF then
 If objRSNa("result")<125 then 
    valNa = 125
 ElseIf objRSNa("result")>137 then 
    valNa = 137   
 Else 
    valNa= objRSNa("result") 
 End If
End If


If not objRSINR.EOF then
 If objRSINR("result")<1 then 
    valINR = 1
 Else 
    valINR= objRSINR("result") 
 End If
End If

If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
    
    If valMELD>11 and Len(valNa)>0  then
	valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
	End If
	If valMELD>40 then
    valMELD = 40
    ENd If
	
End If

objRSCre.Close
Set objRSCre = Nothing
objRSBili.Close
Set objRSBili = Nothing
objRSNa.Close
Set objRSNa = Nothing
objRSINR.Close
Set objRSINR = Nothing

					
Response.write "<tr>"
For each ofield in objRS1.Fields
Response.write "<td>"&ofield.value & "&nbsp;</td>"
next%>

<td>
<%=valMELD &" <i>("&FormatDateTime(ValMeldDate,2)&")</i>"%>&nbsp;</td>
<%
objRS1.MoveNext

Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

                      conn_mind.Close
					Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
