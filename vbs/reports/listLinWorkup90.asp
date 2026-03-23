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
					Dim objRSCre
					Dim objRSBili
					Dim objRSNa
					Dim objRSINR
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim Counter
					Dim conn_mind
					Dim valCre
					Dim valBili
					Dim valNa
					Dim valINR
					Dim valMELD
					Dim valColor
					

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Pre-Liver Transplant Patients In-Workup more than 90 Days as of <%=Date%> </font></center>
						
						
						<br /><font size="-1" color="red">in red: HCC diagnosis and MELD over 18</font>
						<br><br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.listLInWorkup90 ORDER BY PatientStatus"
objRS1.Open strOpen , Oconn, 1, 3%>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>RN</th>
<th>Patient Status</th>
<th>Patient  Name</th>
<th>U#</th>
<th>Referral Date</th>
<th>Diagnosis</th>
<th>ABO</th>
<th>UW LabDate</th>
<th>MELD</th>
<th>Workup Start</th>
<th>Days Since Workup</th>
<th>Last Communication</th>

<%Do while not objRS1.EOF
valCre=""
valBili=""
valNa=""
valINR=""
valMELD=""

Set objRSCre = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='CRE' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSBili = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='BIL' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSNa = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode ='NA' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")
Set objRSINR = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  collect_dttm > '"&objRS1("Referraldate")&"' and test_mcode = 'PROINR' and pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"' order by collect_dttm desc ")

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
    If valMELD>40 then
    valMELD = 40
    ENd If
    If valMELD>11 and Len(valNa)>0 then
	valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
	End If
End If
valcolor="black"
If len(valMELD)>0 then
if valMELD>=18 then
valcolor="red"
end if
end if
%>
<tr >
<%if valcolor="red" or Left(objRS1("PrimDx"),4)= "4400" or  Left(objRS1("PrimDx"),4)="4401" or Left(objRS1("PrimDx"),4)="4403" or Left(objRS1("SecDx"),4)= "4400" or  Left(objRS1("SecDx"),4)="4401" or Left(objRS1("SecDx"),4)="4403"  then %>
<td><font color=red><%=Left(objRS1("EmployFName"),1) %><%=Left(objRS1("EmployLName"),1) %></td>
<td><font color=red><%=objRS1("PatientStatus") %></td>
<td><font color=red><%=objRS1("PatientName") %></td>
<td><font color=red><%=objRS1("HospitalNum") %></td>
<td><font color=red><%=objRS1("ReferralDate") %></td>
<td><font color=red><%=objRS1("Diagnosis") %>&nbsp;</td>
<td><font color=red><%=objRS1("ABO") %>&nbsp;</td>
<td><font color=red><%If len(valMELD)>0 then response.write objRSCre("collect_dttm")%>&nbsp;</td>
<td><font color=red><%=valMELD%>&nbsp;</td>
<td><font color=red><%=objRS1("WorkupStart") %></td>
<td><font color=red><%=objRS1("DaySinceWorkup") %></td>
<td><%=objRS1("MaxComDate")&": "& objRS1("Message")&" <i>by "&objRS1("CommFName")&" "&objRS1("CommLName")&"<i>"%>&nbsp;</td>
<%else %>
<td><%=Left(objRS1("EmployFName"),1) %><%=Left(objRS1("EmployLName"),1) %></td>
<td><%=objRS1("PatientStatus") %></td>
<td><%=objRS1("PatientName") %></td>
<td><%=objRS1("HospitalNum") %></td>
<td><%=objRS1("ReferralDate") %></td>
<td><%=objRS1("Diagnosis") %>&nbsp;</td>
<td><%=objRS1("ABO") %>&nbsp;</td>
<td><%If len(valMELD)>0 then response.write objRSCre("collect_dttm")%>&nbsp;</td>
<td><%=valMELD%>&nbsp;</td>
<td><%=objRS1("WorkupStart") %></td>
<td><%=objRS1("DaySinceWorkup") %></td>
<td><%=objRS1("MaxComDate")&": "& objRS1("Message")&" <i>by "&objRS1("CommFName")&" "&objRS1("CommLName")&"<i>"%>&nbsp;</td>
<%end if %>
</tr>
<%
objRSCre.Close
Set objRSCre = Nothing
objRSBili.Close
Set objRSBili = Nothing
objRSNa.Close
Set objRSNa = Nothing
objRSINR.Close
Set objRSINR = Nothing
objRS1.MoveNext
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
