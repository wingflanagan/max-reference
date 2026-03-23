<%
Option Explicit
If Request("ex") = 1 Then Response.ContentType = "application/vnd.ms-excel"
%>
<html>
<head><title>MAX Report</title></head>
<body bgcolor=white>
<center>
<p><font face=arial size=4>UW Medicine Lung Transplant Program<br>
<font size=3><b>Lung Waiting List Review Due <%=Request("dueMY")%></b></font>
<%
Dim conn_max,rs,sql,oddColor,evnColor,bgColor,i,dt,mth,yr,dueMY,dueY,reviewMY,reviewDt

If Request("ex") <> 1 Then Response.Write "<br><a href='listReviewDue.asp?dueMY=" & Request("dueMY") & "&ex=1'><font size=1 color=blue>Export to Excel</font></a>"

oddColor = "#E0FFFF"
evnColor = "white"
bgColor = oddColor
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
%>
</font></p>
<table border=1 CELLPADDING=2 CELLSPACING=0 style='font:10pt Arial'>
<TR bgcolor=lightyellow valign=bottom><TD><B>Name</TD><TD><B>MRN</TD><TD><B>Status</TD><TD ALIGN=CENTER><B>Last<BR>Committee</TD><TD ALIGN=CENTER><B>First Listed</TD><TD ALIGN=CENTER><B>Next Review</TD></TR>
<%
sql = "SELECT distinct d.LastName,d.FirstName,d.MiddleName,d.PatientID,MRN=Replace(d.HospitalNum,'-',''),d.LungPatientStatus,w.ReferralID,CommitteeDt=c.Expr1,f.FirstListed" & _
" FROM PatientDemographic d," & _
" WorkupLung w," & _
" max_adm.qLungLastCommittee c," & _
" max_adm.qLungFirstListed f" & _
" WHERE d.LungPatient = 1" & _
" AND d.LungPatientStatus in ('Active - Lung List','Status 7')" & _
" AND d.LastName not like 'zz%'" & _
" AND d.PatientID = w.PatientID" & _
" AND w.Status = 'Activated'" & _
" AND w.ReferralDate = (SELECT MAX(w1.ReferralDate) FROM WorkupLung w1 WHERE w.PatientID = w1.PatientID)" & _
" AND w.ReferralID = c.ReferralID" & _
" AND c.ReferralID = f.ReferralID" & _
" ORDER BY d.LastName,d.FirstName,d.MiddleName"
dt = Date
For i = 1 to 12
  mth = DatePart("m",dt)
  yr = DatePart("yyyy",dt)
  dt = DateAdd("m",1,dt)
  dueMY = mth&"/"&yr
  If Request("dueMY") = dueMY Or Len(Request("dueMY")) = 0 Then
	dueY = Right(dueMY,4)
	Set rs = conn_max.Execute(sql)
	Do Until rs.EOF
	  reviewMY = DatePart("m",rs("CommitteeDt")) & "/" & dueY
	  reviewDt = CDate(DatePart("m",rs("CommitteeDt")) & "/" & DatePart("d",rs("CommitteeDt")) & "/" & dueY)
	  If reviewMY = dueMY And reviewDt > rs("FirstListed") And reviewDt > rs("CommitteeDt") Then
	    Response.Write "<TR bgcolor=" & bgColor & "><TD>" & rs("LastName") & ", " & rs("FirstName") & " " & rs("MiddleName") & "</TD>" & _
	    "<TD><a target=_blank href=" & Session("max2Url") & "lung/default.aspx?tab=demog&page=vbs/lung/patient/summary.asp&ID=" & rs("PatientID") & "&MRN=U" & rs("MRN") & ">U" & rs("MRN") & "</a></TD>" & _
	    "<TD>" & rs("LungPatientStatus") & "</TD>" & _
	    "<TD ALIGN=CENTER>" & rs("CommitteeDt") & "</TD>" & _
	    "<TD ALIGN=CENTER>" & rs("FirstListed") & "</TD>" & _
	    "<TD ALIGN=CENTER>" & reviewDt & "</TD></TR>"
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
  End If
Next
conn_max.Close
Set conn_max = Nothing
%>
</table>
</center>
</body>
</html>