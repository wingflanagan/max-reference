<%Option Explicit%>
<html>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rsPat,sp5
sp5 = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rsPat = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
%>
<form action="LetterStudiesChecklist.asp?ID=<%=Request("ID")%>&fupId=<%=Request("fupId")%>&prov=<%=Request("prov")%>" method=post>
<%If Request("btnSubmit") <> "Print Preview" Then Response.Write "<input type=submit name=btnSubmit value='Print Preview'><br>"%>
<table width=670 cellpadding=0 cellspacing=0 style="font:10pt Arial">
<tr><td align=center><u><b>LUNG TRANSPLANT CHECK-OFF LIST</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td align=center><b>NAME:</b> <%=rsPat("LastName")%>, <%=rsPat("FirstName")%>&nbsp;<%=rsPat("MiddleName")%>&nbsp;&nbsp;&nbsp;<b>DOB:</b> <%=rsPat("DOB")%></td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td align=center>Patient requires the following checked items completed:</td></tr>
<tr><td>&nbsp;</td></tr>
<tr><td><b><input type=checkbox name=chestCT value=1 <%If Request("chestCT") = 1 Then Response.Write "checked"%>> Chest CT (High-Resolution, non-contrast)
<p/><input type=checkbox name=sinusCT value=1 <%If Request("sinusCT") = 1 Then Response.Write "checked"%>> Sinus CT (non-contrast)
<p/><input type=checkbox name=abdCT value=1 <%If Request("abdCT") = 1 Then Response.Write "checked"%>> Abdominal CT (non-contrast) - to evaluate adrenals
<p/><input type=checkbox name=abdUlt value=1 <%If Request("abdUlt") = 1 Then Response.Write "checked"%>> Abdominal Ultrasound
<p/><input type=checkbox name=dexa value=1 <%If Request("dexa") = 1 Then Response.Write "checked"%>> DEXA (Hip and Spine)
<p/><input type=checkbox name=echo value=1 <%If Request("echo") = 1 Then Response.Write "checked"%>> Echocardiogram
<p/><input type=checkbox name=hCath value=1 <%If Request("hCath") = 1 Then Response.Write "checked"%>> Heart Catheterization
<br><%=sp5%><input type=checkbox name=rCath value=1 <%If Request("rCath") = 1 Then Response.Write "checked"%>> Right
<br><%=sp5%><input type=checkbox name=lCath value=1 <%If Request("lCath") = 1 Then Response.Write "checked"%>> Left
<br><%=sp5%><input type=checkbox name=rlCath value=1 <%If Request("rlCath") = 1 Then Response.Write "checked"%>> Right & Left
<p/><input type=checkbox name=colon value=1 <%If Request("colon") = 1 Then Response.Write "checked"%>> Colonoscopy
<p/><input type=checkbox name=urine24 value=1 <%If Request("urine24") = 1 Then Response.Write "checked"%>> 24-hour urine collection for the following tests:
<br><%=sp5%><input type=checkbox name=clear value=1 <%If Request("clear") = 1 Then Response.Write "checked"%>> creatinine clearance
<br><%=sp5%><input type=checkbox name=calcium value=1 <%If Request("calcium") = 1 Then Response.Write "checked"%>> calcium
<br><%=sp5%><input type=checkbox name=protein value=1 <%If Request("protein") = 1 Then Response.Write "checked"%>> protein
<br><%=sp5%><input type=checkbox name=ntel value=1 <%If Request("ntel") = 1 Then Response.Write "checked"%>> N-telopeptide
<br><%=sp5%><input type=checkbox name=serum value=1 <%If Request("serum") = 1 Then Response.Write "checked"%>> serum creatinine
<br><%=sp5%><i>PLEASE NOTE: If these are not ordered correctly, the pt may need to repeat the collection.
<br><%=sp5%>PLEASE call our office if you are unsure about any of the orders.</i>
<p/><input type=checkbox name=mam value=1 <%If Request("mam") = 1 Then Response.Write "checked"%>> Mammogram
<p/><input type=checkbox name=pap value=1 <%If Request("pap") = 1 Then Response.Write "checked"%>> Pap Smear
<p/><input type=checkbox name=hep value=1 <%If Request("hep") = 1 Then Response.Write "checked"%>> Hepatitis Vaccination Series (please see attached letter(s))
<p/>OTHER:
<p/><input type=checkbox name=oth1 value=1 <%If Request("oth1") = 1 Then Response.Write "checked"%>> <input type=text size=80 name=other1 value="<%=Request("other1")%>" style="font:10pt Arial">
<p/><input type=checkbox name=oth2 value=1 <%If Request("oth2") = 1 Then Response.Write "checked"%>> <input type=text size=80 name=other2 value="<%=Request("other2")%>" style="font:10pt Arial">
</td></tr></table>
</form></body></html>
<%
conn_max.Close
Set conn_max = Nothing
%>