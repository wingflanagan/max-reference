<%Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white style='font:10pt Arial'>
<center>
<%
Dim conn_max,rs,MRN,sql,txYears,organ,row,cnt,oddColor,evnColor,bgColor
oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

If Len(Request("txYearBeg")) > 0 And Len(Request("txYearEnd")) > 0 Then
	sql = " AND YEAR(t.TxDate) between " & Request("txYearBeg") & " and " & Request("txYearEnd")
	txYears = "from 1/1/" & Request("txYearBeg") & " to 12/31/" & Request("txYearEnd")
End If
If Len(Request("primDx")) > 0 Then sql = sql & " AND p.PrimDx in ('" & Replace(Request("primDx"),", ","','") & "')"
If Request("patientType") = "Following" Then
	sql = sql & " AND d.LungPatientStatus not like '%Died%'"
ElseIf Request("patientType") = "Died" Then
	sql = sql & " AND d.LungPatientStatus like '%Died%'"
ElseIf Request("patientType") = "VA" Then
	sql = sql & " AND (w.Via = 'VA' OR EXISTS (SELECT * FROM Insurance i WHERE w.PatientID = i.PatientID AND (i.Type like '%Veteran%' OR i.GroupName like '%Veteran%') AND isnull(i.Inactive,0) = 0))"
ElseIf Request("patientType") = "Outside Tx" Then
	sql = sql & " AND d.PatientType = 'Outside Tx'"
ElseIf Request("patientType") = "UW Medicine Tx" Then
	sql = sql & " AND d.PatientType != 'Outside Tx'"
End If
If Request("age") = "Adult" Then
	sql = sql & " AND cast(datediff(day,d.DOB,t.TxDate)/365.25 as int) >= 18"
ElseIf Request("age") = "Pediatric" Then
	sql = sql & " AND cast(datediff(day,d.DOB,t.TxDate)/365.25 as int) < 18"
End If
%>
<p><font size=3><b><%=Request("patientType")%> Lung Transplants <%=txYears%>
<%If Len(Request("primDx")) > 0 Then Response.Write "<br>Dx: "&Request("primDx")%>
</b></font>
<%If Request("ex") <> 1 Then Response.Write "<br><a href='listLungTx.asp?ex=1&txYearBeg="&Request("txYearBeg")&"&txYearEnd="&Request("txYearEnd")&"&primDx="&Request("primDx")&"&patientType="&Request("patientType")&"&age="&Request("age")&"&sortBy="&Request("sortBy")&"'><font size=1 color=blue>Export to Excel</font></a>"%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:9pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD><B>#</TD><TD><B>Name</TD><TD><B>MRN</TD><TD><B>DOB</TD><TD><B>Gender</TD><TD><B>Race</TD><TD><B>Ethnicity</TD><TD><B>Attending</TD><TD><B>Dx</TD>
<TD><B>Organ</TD><TD><B>Listed</TD><TD><B>Tx</TD><TD><B>Attending<BR>Surgeon</TD><TD><B>Type</TD><TD><B>UNOS ID</TD><TD><B>Match ID</TD><TD><B>ABO</TD><TD><B>OPO</TD><TD><B>Death Date</TD></TR>
<%
Set rs = conn_max.Execute("SELECT PatName=d.LastName+', '+d.FirstName+' '+d.MiddleName,MRN='U'+Replace(d.HospitalNum,'-',''),d.*,w.Organ,t.*,lTxDate=tl.TxDate,Surgeon=ta.Name,Attending=wa.Name,p.*,l.FirstListed" & _
" FROM LungTransplants t" & _
" LEFT JOIN LungAttendings ta ON t.Surgeon1ID = ta.UPIN" & _
" LEFT JOIN Transplants tl ON t.PatientID = tl.PatientID AND t.TxDate = tl.TxDate AND EXISTS (SELECT * FROM Workup wl WHERE tl.PatientID = wl.PatientID AND wl.Organ = 'Liver')" & _
",PatientDemographic d" & _
",WorkupLung w LEFT JOIN LungAttendings wa ON w.SurgeonUPIN = wa.UPIN" & _
",PreTxLungClinical p LEFT JOIN max_adm.qLungFirstListed l ON p.ReferralID = l.ReferralID" & _
" WHERE t.PatientID = d.PatientID" & _
" AND d.LastName not like 'Zz%'" & _
" AND t.PatientID = w.PatientID" & _
" AND t.ReferralID = w.ReferralID" & _
" AND w.ReferralID = p.ReferralID" & sql & _
" ORDER BY " & Request("sortBy"))
Do Until rs.EOF
    MRN = rs("MRN")
	If Len(rs("lTxDate")) > 0 Then
		organ = rs("Organ") & "&Liver"
	Else
		organ = rs("Organ")
	End If
    row = "<TD>" & rs("PatName") & "</TD>" & _
    "<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=tx&page=vbs/lung/transplant/logistic.asp&ID=" & rs("PatientID") & "&Referral=" & rs("ReferralID") & "&Tx=" & rs("TxID") & "&MRN=" & MRN & ">" & MRN & "</a></TD>" & _
    "<TD>" & rs("DOB") & "</TD>" & _
    "<TD>" & rs("Gender") & "</TD>" & _
    "<TD>" & rs("Race") & "</TD>" & _
    "<TD>" & rs("Ethnicity") & "</TD>" & _
    "<TD>" & rs("Attending") & "&nbsp;</TD>" & _
    "<TD>" & getDx(rs("PrimDx"),rs("PrimDxSpecify"),rs("iipAIP"),rs("iipBOOP"),rs("iipDIP"),rs("iipIPF"),rs("iipNIP"),rs("iipLIP"),rs("iipRB")) & "&nbsp;</TD>" & _
    "<TD>" & organ & "</TD>" & _
    "<TD>" & rs("FirstListed") & "</TD>" & _
    "<TD>" & rs("TxDate") & "</TD>" & _
    "<TD>" & rs("Surgeon") & "&nbsp;</TD>" & _
    "<TD>" & rs("LungType") & "&nbsp;</TD>" & _
    "<TD>" & rs("LCadaverUNOSID") & "&nbsp;</TD>" & _
    "<TD>" & rs("UNOSMatchID") & "</TD>" & _
    "<TD>" & rs("LABO") & "&nbsp;</TD>" & _
    "<TD>" & rs("LDistance") & "&nbsp;</TD>" & _
    "<TD>" & rs("DeathDate") & "&nbsp;</TD></TR>"
	If Request("patientType") = "Multi-organ" Then
		If InStr(organ,"&") > 0 Then
    		cnt = cnt + 1
			Response.Write "<TR><TD>" & cnt & "</TD>" & row
		End If
	Else
    	cnt = cnt + 1
		Response.Write "<TR bgcolor=" & bgColor & "><TD>" & cnt & "</TD>" & row
    	If bgColor = oddColor Then
    		bgColor = evnColor
    	Else
    		bgColor = oddColor
    	End If
    End If
    rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</table>
</center>
</body>
</html>