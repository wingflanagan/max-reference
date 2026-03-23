<%
					Option Explicit
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterLungPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from qPhysicians where PatientID ="&objRS("PatientID")&"  order by Referring desc, PhysicianID desc ", Oconn, 1, 3
					%>
					    <html><body bgcolor=white style='font:10pt Arial'>
						<table style='font:10pt Arial' cellpadding=1 cellspacing=0>
						<tr valign=top><td width='65%'><%=FormatDateTime(Date,1)%></td><td width='35%'><img src=UWMedicine.gif></td></tr>
						<tr><td></td><td><b>Department of Surgery</b></td></tr>
						<tr><td></td><td><b>Lung Transplant Program</td></tr>
						<tr valign=top><td></td><td>University of Washington Medical Center
						<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195
						<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>
						<br>
						<br>Dear Dr. <%=objRS1("LName")%>:
						</p>Thank you for being a valued referring provider to  the University of Washington Lung Transplant Program.  We appreciate the opportunities we have had to provide care for our mutual patients both pre- and post-transplant.  As such, I am writing to share with you that we are currently undergoing an improvement project focusing on the lung transplant referral process.   We find that referrals can be submitted with high variability  in the information included, which can delay the ability of our team to make an initial assessment of a patient’s appropriateness for consideration lung transplant due to the need to request additional records.  We are hoping to streamline the lung transplant referral process by requesting that specific information be included with the initial referral in order to expedite referral processing and allow for more time for direct interactions with patients and referring providers.
						</p>In addition, we are in the process of improving our UW Lung Transplant Program website where the referral form will be found in the future, as well as helpful information for both patients and referring providers including our “What to Expect” patient education handout that broadly discusses the lung transplant process (included).  Our hope is the information provided on the website will allow referring providers and patients to feel more informed as they move into the lung transplant referral and evaluation process.
						</p>As always, please do not hesitate to contact us with questions, concerns, or other thoughts.  We would greatly appreciate your feedback on the new referral process, and ultimately the new website, as we want to make sure we are providing the most helpful information and best service possible.  We will keep in touch regarding any updates to the referral process as well as regarding the new website to be launched later this year.
						<br>
						<br>
						</p>Thank you so much for your time.
						<br>
						<br>
						<br>
						</p>Erika D. Lease, MD
						<br>Medical Director
						<br>UW Lung Transplant Program
						<br>edlease@uw.edu
						</body></html>
					<%
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					oConn.Close
					Set oConn = Nothing
					%>