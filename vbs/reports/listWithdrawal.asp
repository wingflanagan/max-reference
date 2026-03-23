<%
Option Explicit

If Request("ex") = 1 Then
  Response.ContentType = "application/vnd.ms-excel"
Else
  %>
  <html>
  <head>
  <title>MAX Report</title>
  <link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
  </head>
  <body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
  <%
End If

Dim conn_max,rs,rs2,sql
Dim txtStart
Dim txtEnd
%>
<br><center><font size=+2>UWMC Living Kidney Donor Program</font></center>

<center><font size=+1>Withdrawals and denials for all new referrals between <%=Request("txtStart")%> and <%=Request("txtEnd")%> as of <%=Date%> </font><br/>
<%
If Request("ex") = 1 Then
  Response.Write "</center><br/>"
Else
  Response.Write "<a href=listWithdrawal.asp?ex=1&txtStart="&Request("txtStart")&"&txtEnd="&Request("txtEnd")&"><font color=blue><b>Export to Excel</b></font></a></center><br/>"
End If

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.Open Session("conn_max")

if len(Request.QueryString("ORD"))>0 then

       sql = "select * from max_adm.ListLKDWithdrew" & _
        " where ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'" & _
        " order by "&Request.QueryString("ORD")&" "
        Set rs = conn_max.Execute(sql)

Else

        sql = "select * from max_adm.ListLKDWithdrew" & _
        " where ReferralDate between '"&Request("txtStart")&"' and '"&Request("txtEnd")&"'" & _
        " order by ReferralDate"
        Set rs = conn_max.Execute(sql)

End If


%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th><a href="../reports/listWithdrawal.asp?ORD=PatientName&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>">Patient Name</a></th>
<th><a href="../reports/listWithdrawal.asp?ORD=HospitalNum&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>">U#</a></th>
<th><a href="../reports/listWithdrawal.asp?ORD=ReferralDate&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>">Referral Date</a></th>
<th><a href="../reports/listWithdrawal.asp?ORD=Transferred&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>">Date Not Eligible</a></th>
<th><a href="../reports/listWithdrawal.asp?ORD=TransferList&txtStart=<%=Request("txtStart")%>&txtEnd=<%=Request("txtEnd")%>">Reason</a></th>

<%
Do While Not rs.EOF
  %>
  <tr><td><a target=_blank href=<%=Session("max2Url")%>default.aspx?tab=wu&page=vbs/wustatus/donorIntakeScreen.asp&Donor=1&Referral=<%=rs("ReferralID")%>&ID=<%=rs("PatientID")%>&MRN=U<%=rs("HospitalNum")%>><%=rs("PatientName")%></a></td>
  <td><%=rs("HospitalNum")%></td>
  <td><%=rs("ReferralDate")%></td>
  <td><%=rs("Transferred")%></td>
  <td><%=rs("TransferList")%></td></tr>

 <% rs.MoveNext
Loop
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</table>
<%
If Request("ex") <> 1 Then Response.Write "</body></html>"
%>