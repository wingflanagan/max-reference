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
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim PersonCounter
					Dim ObjRS
					Dim NewRefTotal
					Dim NewRefDirected
					Dim NewRefSCH
					Dim NewRefLocal
					Dim NewRefNKR
					Dim NotEligTotal
					Dim NotEligDirected
					Dim NotEligSCH
					Dim NotEligLocal
					Dim NotEligNKR
					Dim OnHoldTotal
					Dim OnHoldDirected
					Dim OnHoldSCH
					Dim OnHoldLocal
					Dim OnHoldNKR
					Dim DonatedTotal
					Dim DonatedDirected
					Dim DonatedSCH
					Dim DonatedLocal
					Dim DonatedNKR
					Dim Counter
					Dim ReasonMed
					Dim ReasonHTN
	                Dim ReasonCrossmatch
	                Dim ReasonCADtx
	                Dim ReasonWithdrew
	                Dim ReasonNoResponse
	                Dim ReasonABO

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+1>Living Kidney Donor Volume Statistics between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> as of <%=Date%> </font></center>
						<br>
						<br>
						
						
	
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
objRS1.Open strOpen , Oconn, 1, 3
NewRefTotal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>	
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Directed%' "
objRS1.Open strOpen , Oconn, 1, 3
NewRefDirected = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%SCH%' "
objRS1.Open strOpen , Oconn, 1, 3
NewRefSCH = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Local lab%' "
objRS1.Open strOpen , Oconn, 1, 3
NewRefLocal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "
strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%NKR%' "
objRS1.Open strOpen , Oconn, 1, 3
NewRefNKR = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
objRS1.Open strOpen , Oconn, 1, 3
NotEligTotal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>	
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Directed%' "
objRS1.Open strOpen , Oconn, 1, 3
NotEligDirected = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%SCH%' "
objRS1.Open strOpen , Oconn, 1, 3
NotEligSCH = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Local lab%' "
objRS1.Open strOpen , Oconn, 1, 3
NotEligLocal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%NKR%' "
objRS1.Open strOpen , Oconn, 1, 3
NotEligNKR = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>


<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "
strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"
objRS1.Open strOpen , Oconn, 1, 3
OnHoldTotal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>	
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "
strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"
strOpen = strOpen & " and [Donor Type] like '%Directed%' "
objRS1.Open strOpen , Oconn, 1, 3
OnHoldDirected = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "
strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"
strOpen = strOpen & " and [Donor Type] like '%SCH%' "
objRS1.Open strOpen , Oconn, 1, 3
OnHoldSCH = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "
strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"
strOpen = strOpen & " and [Donor Type] like '%Local lab%' "
objRS1.Open strOpen , Oconn, 1, 3
OnHoldLocal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "
strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"
strOpen = strOpen & " and [Donor Type] like '%NKR%' "
objRS1.Open strOpen , Oconn, 1, 3
OnHoldNKR = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "
strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
objRS1.Open strOpen , Oconn, 1, 3
DonatedTotal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>	
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "
strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Directed%' "
objRS1.Open strOpen , Oconn, 1, 3
DonatedDirected = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "
strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%SCH%' "
objRS1.Open strOpen , Oconn, 1, 3
DonatedSCH = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "
strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%Local lab%' "
objRS1.Open strOpen , Oconn, 1, 3
DonatedLocal = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "
strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"
strOpen = strOpen & " and [Donor Type] like '%NKR%' "
objRS1.Open strOpen , Oconn, 1, 3
DonatedNKR = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>

	<table border=1 cellpadding="0" cellspacing="0" width="50%">
	<tr><td></td>
	    <td>Total</td>
	    <td>Directed</td>
	    <td>SCH</td>
	    <td>Local Labs</td>
	    <td>NKR</td>
	</tr>
	<tr><td># New Referrals</td>
	    <td><%=NewRefTotal%>&nbsp;</td>
	    <td><%=NewRefDirected%>&nbsp;</td>
	    <td><%=NewRefSCH%>&nbsp;</td>
	    <td><%=NewRefLocal%>&nbsp;</td>
	    <td><%=NewRefNKR%>&nbsp;</td>
	</tr>
	
	<tr><td># Not Eligible</td>
	    <td><%=NotEligTotal%>&nbsp;</td>
	    <td><%=NotEligDirected%>&nbsp;</td>
	    <td><%=NotEligSCH%>&nbsp;</td>
	    <td><%=NotEligLocal%>&nbsp;</td>
	    <td><%=NotEligNKR%>&nbsp;</td>
	</tr>
	<tr><td># On Hold</td>
	    <td><%=OnHoldTotal%>&nbsp;</td>
	    <td><%=OnHoldDirected%>&nbsp;</td>
	    <td><%=OnHoldSCH%>&nbsp;</td>
	    <td><%=OnHoldLocal%>&nbsp;</td>
	    <td><%=OnHoldNKR%>&nbsp;</td>
	</tr>
	<tr><td># Donated</td>
	    <td><%=DonatedTotal%>&nbsp;</td>
	    <td><%=DonatedDirected%>&nbsp;</td>
	    <td><%=DonatedSCH%>&nbsp;</td>
	    <td><%=DonatedLocal%>&nbsp;</td>
	    <td><%=DonatedNKR%>&nbsp;</td>
	</tr>
	</table>	
	<br />			
	
	<center><font size=+1>Not Eligible Patients Breakdown between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%></font></center>
						<br>
	
<%						
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='Medically ruled out' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonMed = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='Hypertension' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonHTN = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='Positive crossmatch' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonCrossmatch = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and (TransferList ='Recipient had CAD tx' or TransferList ='Recipient had another LD tx' or TransferList ='Recipient denied' or TransferList ='Recipient withdrew' ) "
objRS1.Open strOpen , Oconn, 1, 3
ReasonCADtx = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='Not interested' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonWithdrew = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='No contact/response' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonNoResponse = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "
strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') and TransferList ='ABO incompatibility' "
objRS1.Open strOpen , Oconn, 1, 3
ReasonABO = objRS1.RecordCount
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing
%>	
	
<table border=1 cellpadding="0" cellspacing="0" width="50%">
	<tr><td>Reasons</td>
	    <td>ABO incompatibility</td>
	    <td>Medically ruled out</td>
	    <td>Hypertension</td>
	    <td>Positive crossmatch</td>
	    <td>Recipient</td>
	    <td>Not interested</td>
	    <td>No contact/response</td>
	    
	</tr>
	<tr><td># Not Eligibles</td>
	    <td><%=ReasonABO%>&nbsp;</td>
	    <td><%=ReasonMed%>&nbsp;</td>
	    <td><%=ReasonHTN%>&nbsp;</td>
	    <td><%=ReasonCrossmatch%>&nbsp;</td>
	    <td><%=ReasonCADtx%>&nbsp;</td>
	    <td><%=ReasonWithdrew%>&nbsp;</td>
	    <td><%=ReasonNoResponse%>&nbsp;</td>
	</tr>
</table>	
<br />
		
<center><font size=+1>New Referrals between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%></font></center>
						<br>
					
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from ListReferrals "

strOpen = strOpen & " where PatientType='Donor' and Organ='Kidney' and (ReferralDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

strOpen = strOpen & " Order by ReferralDate "
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>Referral Date</th>
<th>Patient Name</th>
<th>U#</th>
<th>Status</th>
<th>Donor Type</th>
<%
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
Response.write "<tr><td>"&PersonCounter&"</td>"%>
<td><%=objRS1("ReferralDate")%>&nbsp;</td>
<td><a href=<%=Session("max2Url")%>default.aspx?tab=wu&page=vbs/wustatus/workup.asp&Donor=1&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a>&nbsp;</td>
<td><%=objRS1("HospitalNum")%>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%=objRS1("Donor Type")%>&nbsp;</td>

<%objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing		%>
<br>
<br>
<center><font size=+1>Not Eligible between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> </font></center>

<br>
<%				
						
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDNotEligible "

strOpen = strOpen & " where (Transferred between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

strOpen = strOpen & " Order by Transferred "
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>Not Eligible Date</th>
<th>Reason</th>
<th>Other Reason</th>
<th>Patient Name</th>
<th>Status</th>
<th>Donor Type</th>
<th>Referral Date</th>
<%
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
Response.write "<tr><td>"&PersonCounter&"</td>"%>
<td><%=objRS1("Transferred")%>&nbsp;</td>
<td><%=objRS1("TransferList")%>&nbsp;</td>
<td><%=objRS1("TransferReason")%>&nbsp;</td>
<td><a href=<%=Session("max2Url")%>default.aspx?tab=wu&page=vbs/wustatus/workup.asp&Donor=1&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%=objRS1("Donor Type")%>&nbsp;</td>
<td><%=objRS1("ReferralDate")%>&nbsp;</td>
<%objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>
<br>
<br>
<center><font size=+1>On Hold between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> </font></center>
<br>

<%				
						
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListLKDOnHold "

strOpen = strOpen & " where (NewReferralOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or IntakeOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or WorkupOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or MedEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"'  or SurgEvalOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  SelectionOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  PreOpOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' or  DonatedOnHold between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"' )"

objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next

Do while not objRS1.EOF
PersonCounter = PersonCounter+1
Response.write "<tr><td>"&PersonCounter&"</td>"%>

<td><a href=<%=Session("max2Url")%>default.aspx?tab=wu&page=vbs/wustatus/workup.asp&Donor=1&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a>&nbsp;</td>
<td><%=objRS1("HospitalNum")%>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%=objRS1("Donor Type")%>&nbsp;</td>
<td><%=objRS1("ReferralDate")%>&nbsp;</td>
<td><%=objRS1("NewReferralOnHold")%>&nbsp;</td>
<td><%=objRS1("IntakeOnHold")%>&nbsp;</td>
<td><%=objRS1("WorkupOnHold")%>&nbsp;</td>
<td><%=objRS1("MedEvalOnHold")%>&nbsp;</td>
<td><%=objRS1("SurgEvalOnHold")%>&nbsp;</td>
<td><%=objRS1("SelectionOnHold")%>&nbsp;</td>
<td><%=objRS1("PreOpOnHold")%>&nbsp;</td>
<td><%=objRS1("DonatedOnHold")%>&nbsp;</td>
<td><%=objRS1("PatientID")%>&nbsp;</td>

<%objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>
<br>
<br>
<center><font size=+1>Nephrectomies between <%=Request.Form("txtStart")%> and <%=Request.Form("txtEnd")%> </font></center>
<br>

<%				
						
Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select * from max_adm.ListNephrectomies "

strOpen = strOpen & " where (OpDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"')"

strOpen = strOpen & " Order by OpDate "
objRS1.Open strOpen , Oconn, 1, 3
PersonCounter=0
	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th >#</th>
<th>Op Date</th>
<th>DaysSinceReferred</th>
<th>TypeOp</th>
<th>Patient Name</th>
<th>Status</th>
<th>Donor Type</th>

<%
Do while not objRS1.EOF
PersonCounter = PersonCounter+1
Response.write "<tr><td>"&PersonCounter&"</td>"%>
<td><%=objRS1("OpDate")%>&nbsp;</td>
<td><%=objRS1("DaysSinceReferred")%>&nbsp;</td>
<td><%=objRS1("TypeOp")%>&nbsp;</td>
<td><a href=<%=Session("max2Url")%>default.aspx?tab=wu&page=vbs/wustatus/workup.asp&Donor=1&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%>><%=objRS1("PatientName")%></a>&nbsp;</td>
<td><%=objRS1("PatientStatus")%>&nbsp;</td>
<td><%=objRS1("Donor Type")%>&nbsp;</td>
<%objRS1.MoveNext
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
