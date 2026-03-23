<%
Response.Redirect Session("max2Url")&"rpt/lungWaitList1.aspx?status="&Request("txtStatus")&"&sort="&Request("txtSort")
%>