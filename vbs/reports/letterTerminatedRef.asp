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
					Dim objCmd1
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%

	Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from max_adm.qLetterInableContact"
	strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&" order by ReferralDate desc  "
	
	objRS.Open strOpen , Oconn, 1, 3
								
		%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("PtAddress")%>
						<br><%=objRS("PtCity")&", "&objRS("PtState")&"  "&objRS("PtZip")%>
						<br>
						<br />
						<br />
						
						<br />
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>
										
						<br>
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtBox"))>0 then response.Write""&Replace(Request.Form("txtBox"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterTerminatedRef.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							<input type="hidden" name="Action" value="Update" >
							<textarea rows=6 cols=100 name="txtBox" >Thank you for your interest in <%=objRS("Organ")%> transplantation at the University of Washington Medical Center. The <%=objRS("Organ")%> Transplant Team reviewed your case on <%=objRS("Transferred")%> and based on our phone conversation with you, it has come to our attention that you have decided not to pursue transplantation at our center. <b>Your transplant referral has been closed, however, we will welcome a re-referral from your primary care physician if you decide to proceed with this process in the future.</b></textarea>	
							
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<%If objRS("Organ")="Liver" then%>
						<br />
						<br />
						We recommend that you continue to follow-up with your primary care provider with routine office visits and imaging of your <%=objRS("Organ")%> every 6 months. When your primary care physician determines you could benefit from <%=objRS("Organ")%> transplantation, please have him refer you to a local program. You can call our office at any time to have your records sent to another program of your choice.
						<%end if %>
						 <br />
						 <br />If you have any questions please feel free to contact your coordinator at <%=objRS("Phone")%>	.
						<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<b><%=objRS("Organ")%> Transplant Selection Committee
						<br>University of Washington Medical Center
						<br><%=objRS("Organ")%> Transplant Program</b>
						<br />
						
						<br>
						You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 800-826-1121.
						
						<br>
						<br>
						In compliance with UNOS Bylaws, the University of Washington Medical
Center Liver Care Line has established on-call coverage plan which
provides coverage for the liver/kidney transplant programs, including
transplant surgeon and transplant physician support and availability for
365 a year, 24 hours a day, and 7 days a week.  This 24 hour/7 day a week
schedule provides for a transplant surgeon and a transplant physician to
be on the premises within one hour ground transportation time to address
urgent patient issues and facilitate organ acceptance, procurement, and
implantation.</font>
                        <br />
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
							
							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						    objRS1.Open "Select * from qDialysis where (ReferralID =" &objRS("ReferralID")&") ", Oconn, 1, 3
							If not objRS1.EOF then%>		
							<br><br><%=objRS1("Center")%>
							<br><%=objRS1("Address")%>
							<br><%If Len(objRS1("State"))>0 then response.Write objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
							<%End If
							
							objRS1.Close
							Set objRS1 = Nothing%>
							
						
		<br><p style="page-break-before: always">
			
			
				<table>
					<tr><td width="75%"><font size=+4>UNOS </font><font size=-2><i> Since 1984 -- sharing organs, sharing data, sharing life.</i></font>
								<br><font size=-4>UNITED NETWORK FOR ORGAN SHARING</font></td>
						<td width="25%"><font size=-2>700 North 4th Street, Richmond, VA 23218
							<br>P.O. Box 2484, Richmond, VA 23218
							<br>tel:804-782-4800
							<br>fax:804-782-4817
							<br><b>http://unos.org</b>
							</font></td>
					</tr></table>	

<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:15pt'>The UNOS Toll-free Patient Services Line:<br /> Your Resource for Organ Transplant Information<o:p></o:p></span></p>


<p><span style='font-size:9pt'>If you have a question regarding your own medical care, you always should call
your transplant hospital first. However, for general organ transplant-related information, you should call the United Network for Organ Sharing (UNOS) toll-free 
patient services line at <b>1-888-894-6361</b>. <br />Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family 
members, can call this number to:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal :-.5in;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Get a free patient
     information kit with helpful booklets, waiting list and transplant information,
     and a list of all transplant hospitals.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Ask questions about
     the Organ Procurement and Transplantation Network (OPTN) web site (<u>http://optn.transplant.hrsa.gov/</u>); the UNOS Web site (<u>http://unos.org/</u>); 
     or the UNOS web site for living donors and transplant recipients (<u>http://www.transplantliving.org/</u>).<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Learn how UNOS and the OPTN can help you.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l1 level1 lfo2;
     tab-stops:list .5in'><span style='font-size:9pt'>Talk about any concerns that you may have with a transplant hospital.</b><o:p></o:p></span></li>
</ul>
<p ><span style='font-size:9pt'>UNOS is a not-for-profit organization that provides the 
administrative services for the national OPTN under federal contract to the Health Resources and Services Administration (HRSA), an agency under the U.S. Department of Health and Human Services (HHS). <o:p></o:p></span></p>

<p><span style='font-size:9pt'>UNOS and the OPTN are responsible for:<o:p></o:p></span></p>

<ul style='margin-top:0in' type=disc>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Providing educational
     material for patients, the public, and professionals.<o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Raising awareness of the need for donated organs and tissue.<o:p></o:p></span></li>
  <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Writing organ
     transplant policy with help from transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public.<o:p></o:p></span></li>
        
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Coordinating organ procurement, 
     matching and placement. <o:p></o:p></span></li>
 <li class=MsoNormal ;mso-list:l0 level1 lfo1;
     tab-stops:list .5in'><span style='font-size:9pt'>Collecting information about
     every organ transplant and donation that occurs in the United States. <o:p></o:p></span></li>

 
</ul>



<p ><span style='font-size:9pt'><b><i>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical
care including medical records, work-up progress, and test results.</b></i>
<br /><br /> UNOS is <i>not</i> your transplant hospital, and staff at UNOS <u>will not</u> be able to transfer you to your transplant hospital, so
keep your transplant hospital's phone number handy. 
<br /><br />However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our 
toll-free patient services line at <b>1-888-894-6361</b>.<o:p></o:p></span></p>

<br />
<br />
<p class=MsoNormal style='margin-right:-.5in'><span style='font-size:8pt'>UNOS PIL Final Rev 1-21-2014<o:p></o:p></span></p>				
						
<%

'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing		
		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
