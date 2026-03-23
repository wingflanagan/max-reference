<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim objCmd3
					Dim objRS2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objParm1
					Dim objCmd1
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
					
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1" , oConn, 1, 3%>
						
					
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						
				<%If objRS("Organ")="Liver" then%>
                        <form action="Letter10DaysWarning.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
						<input type="hidden" name="Action" value="Update" ID="Hidden1">
						<input type="hidden" name="txtRefID" value=<%=Request.Form("txtRefID")%> >
						
				        <br />This letter is to inform you that we have made multiple attempts to contact you by phone to reschedule your last clinic visit. Please contact our office within 10 business days if you
				        would like to continue seeing our providers in the Liver Transplant Program.
				        <br />
				        <br />Should we not hear from you within 10 business days, we will have your case reviewed for 
				        <%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtReason"))>0 then response.Write""&Replace(Request.Form("txtReason"),vbCrLf,"<BR>")%>.	
						<%else%>
							<input type=text name=txtReason  size=100 value="possible delisting from the United Network of Organ Sharing, UNOS" />.
						<%end If%>
				        If you have any questions please feel free to contact your coordinator at 
				        <%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtPhone"))>0 then response.Write""&Replace(Request.Form("txtPhone"),vbCrLf,"<BR>")%>.	
						<%else%>
							<input type=text name=txtPhone  size=12 value="206-598-0554" />.
						<%end If%>
						
						<br />
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). It describes the services and information offered to 
						patients by UNOS and the Organ Procurement and Transplantation Network.
						<br>
						
						<br>
						<br>Sincerely,
						<br>
						<br>
						
						<br><b>Liver Transplant Selection Committee</b>
						<br><b>University of Washington Medical Center</b>
						<br><b>Liver Transplant Program</b>
						<br>
						<br />
						<% If not Request.Form("Action") = "Update" Then %>
						<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit2">
						<%end If %>
						</form>
						<font size=-1><i>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time. You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 206-598-8882.
						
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
implantation.</i></font>
						<br />
						<br />
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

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
							Set objCmd1 = Nothing	
							
						%>

						<br><p style="page-break-before: always">
					
<p><font size=+3>UNOS </font><font size=-2><i> Since 1984 -- sharing organs, sharing data, sharing life.</i> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font size=-4><b>www.unos.org</b>
<br />UNITED NETWORK FOR ORGAN SHARING</font>

&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;700 North 4th Street, Richmond, VA 23218
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;P.O. Box 2484, Richmond, VA 23218
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;tel:804-782-4800
<br>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;fax:804-782-4817
							</font>


<br><br />
<font size=+1>The UNOS Toll-free Patient Services Line:<br /> Your Resource for Organ Transplant Information</font>


<br />
<br />If you have a question regarding your own medical care, you always should call your transplant hospital first. However, for general organ transplant-related information, you should call the United Network for Organ Sharing (UNOS) toll-free 
patient services line at <b>1-888-894-6361</b>. <br />Anyone, including potential transplant candidates, candidates, recipients, family members, friends, living donors, and donor family 
members, can call this number to:

<ul>
 <li>Talk about organ donation, living donation, the transplant process, the donation process, and transplant policies.</li>
 <li>Get a free patient information kit with helpful booklets, waiting list and transplant information, and a list of all transplant hospitals.</li>
 <li>Ask questions about the Organ Procurement and Transplantation Network (OPTN) web site (<u>www.optn.transplant.hrsa.org/</u>); the UNOS Web site (<u>www.unos.org/</u>); 
     or the UNOS web site for living donors and transplant recipients (<u>www.transplantliving.org/</u>).</li>
 <li>Learn how UNOS and the OPTN can help you.</li>
 <li>Talk about any concerns that you may have with a transplant hospital.</li>
</ul>
UNOS is a not-for-profit organization that provides the administrative services for the national OPTN under federal contract to the Health Resources and Services Administration (HRSA), an agency under the U.S. Department of Health and Human Services (HHS).
<br />
<br />UNOS and the OPTN are responsible for:

<ul>
 <li>Providing educational material for patients, the public, and professionals.</li>
 <li>Raising awareness of the need for donated organs and tissue.</li>
  <li>Writing organ transplant policy with help from transplant professionals, transplant patients, transplant candidates, donor families, living donors, and the public.</li>
        
 <li>Coordinating organ procurement, matching and placement.</li>
 <li>Collecting information about every organ transplant and donation that occurs in the United States.</li>
 
</ul>

<b>Remember, you should contact your transplant hospital directly if you have questions or concerns about your own medical
care including medical records, work-up progress, and test results.</b>
<br /><br /> UNOS is <i>not</i> your transplant hospital, and staff at UNOS <u>will not</u> be able to transfer you to your transplant hospital, so
keep your transplant hospital's phone number handy. 
<br /><br />However, while you research your transplant needs and learn as much as you can about transplantation and donation, we welcome your call to our 
toll-free patient services line at <b>1-888-894-6361</b>.

<br />
<br />
<font size=-2>UNOS PIL Final Rev 1-21-2014
					
				<%End IF
				'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing
						
						
				End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
