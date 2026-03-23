<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html><body bgcolor=white style="font:10pt Arial">
<%Dim rs,conn_max,Title,Address,htm
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT MRN='U'+Replace(d.HospitalNum,'-',''),d.*" & _
" FROM PatientDemographic d" & _
" WHERE d.PatientID = " & Request("ID"))
If Request("Action") = "Send" Then
    saveNote rs("MRN"),Request("note"),"TRANO^flex","Transplant Services",Date,"","","","","",""
    Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
    Response.Write Request("note")
    Response.End
End If%>
<form action="CovidPreTxInfoLetter.asp?ID=<%=Request("ID")%>" method=post>
<%
If rs("Gender")="M" Then
	Title = "Mr."
ElseIf rs("Gender")="F" Then
	Title = "Ms."
Else
    Title = ""
End If
If Len(rs("Address2")) > 0 Then
  	Address = rs("Address") & ", " & rs("Address2")
Else
  	Address = rs("Address")
End If
htm = "<div style='font:10pt Arial;width:670px'>"
htm = htm & "<table style='font:10pt Arial' cellpadding=1 cellspacing=0>"
htm = htm & "<tr valign=top><td width='55%'>"&FormatDateTime(Date,1)&"</td><td width='45%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
htm = htm & "<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr><tr></tr>"
htm = htm & "<tr><td></td><td><b>Pre-Lung Transplant Program</b>"
htm = htm & "<br>University of Washington Medical Center"
htm = htm & "<br>1959 NE Pacific Street, Box 356175"
htm = htm & "<br>Seattle, WA 98195"
htm = htm & "<br>Phone: (206) 598-5277<br>Fax: (206) 598-3425"
htm = htm & "</td></tr></table>"
htm = htm & "<br>"&rs("FirstName") & " " & rs("LastName")
htm = htm & "<br>"&rs("Address")
If Len(rs("Address2")) > 0 Then htm = htm & "<br>"&rs("Address2")
htm = htm & "<br>"&rs("City")&", "&rs("State")&"  "&rs("Zip")
htm = htm & "<br><br>Dear "&Title&" "&rs("LastName")&","
htm = htm & "<br><br>We understand this is a difficult time as we all deal with the COVID-19 pandemic and its impact on our lives.  We are reaching out to provide you with answers to some common questions about transplant during the pandemic.  We hope to help you understand what we are doing and how things have changed to keep transplants as safe as possible." & _
"<br><br><li>Is UW still performing lung transplants?" & _
"<br>o<span style=padding-left:10px></span>Yes, while things can change at any time, we are still performing lung transplants.  Our highest priority is everyone's safety. If at any time we feel performing lung transplants is not safe, or if we are not able to perform lung transplants for another reason, we will notify you immediately." & _
"<br><br><li>What are the concerns for organ transplantation with SARS-CoV-2/COVID-19?" & _
"<br>o<span style=padding-left:10px></span>SARS-CoV-2 (the virus) and COVID-19 (the disease) create unique challenges for organ transplantation.  There is a lot we do not understand about the virus, but there is concern that the immune-suppressing medications required after transplant surgery could lead to worse infection/disease and complications.  As we learn more about how people can have the virus and not have symptoms (asymptomatic infection), we want to make sure a recipient does not have the virus at the time of transplant, while also doing our best to prevent the recipient from catching the virus from a donor." & _
"<br><br><li>Do I still have to come to clinic to update my pre-transplant tests?" & _
"<br>o<span style=padding-left:10px></span>As much as possible we are trying not to have patients come to the hospital for clinics visits if we can.  We recently have been cleared to do telehealth visits (video visits over the computer or phone) so we can keep in touch about how you are doing.  We will contact you to schedule a telehealth visit and give you instructions.  We will only have you update your pre-transplant tests if you are getting much sicker and we think a test will significantly increase your lung allocation score (LAS)." & _
"<br><br><li>How are donors being screened/tested?" & _
"<br>o<span style=padding-left:10px></span>Currently we are only accepting donors who have been tested and found to be negative for SARS-CoV-2/COVID-19.  Our local organ procurement organization (OPO), Life Center Northwest, is testing all lung donors with a nose swab and also a sample from the lungs to be sure the donor does not have asymptomatic infection with SARS-CoV-2.  Other OPOs have variable practices but many are trying, when available, to test all donors for SARS-CoV-2/COVID-19.  Due to the unknown rates of asymptomatic SARS-CoV-2 infection, we have decided not to accept donors who have not been tested and found to be negative." & _
"<br><br><li>What happens if I am called for transplant?" & _
"<br>o<span style=padding-left:10px></span>If you are called for a potential transplant, the coordinator will ask you questions about symptoms of a viral infection.  In addition, all people called in to the hospital for a possible transplant will have testing with a nose swab for the SARS-CoV-2 virus.  If a test is positive, even if you do not have symptoms, we will not be able to do the transplant and will talk about when it would be safe for you to have a transplant in the future.  You must be honest about any symptoms you may have, both for your sake and the sake of others." & _
"<br>o<span style=padding-left:10px></span>If you are called in for a transplant, your family member/caregiver will not be able to be with you at the hospital at first until your SARS-CoV-2/COVID-19 test is negative.  If the test is negative and we are able to do the transplant surgery, one family member/caregiver will probably be able to be with you for 1 to 2 hours prior to the surgery.  Once you go for surgery, there will not be a place for your family member/caregiver to wait in the hospital as the waiting rooms are closed to visitors.  The operating room staff will get the contact information for your family member/caregiver so they can give updates during the surgery." & _
"<br><br><li>What will happen after the transplant?" & _
"<br>o<span style=padding-left:10px></span>UW Medicine currently has very strict visitor restrictions in order to prevent the spread of SARS-CoV-2/COVID-19 throughout the hospital.  After your transplant surgery, one family member/caregiver will probably be able to see you shortly after you arrive to the intensive care unit (ICU).  We encourage your family member/caregiver to call the ICU before coming to the hospital to make sure there are not reasons they would not be able to visit at that time." & _
"<br>o<span style=padding-left:10px></span>While you are in the ICU, one family member/caregiver may be able to visit. If a visitor is allowed, they can only arrive and leave the ICU once per day.  Visitors will not be able to use the ICU waiting/family rooms and will not be able to leave to go to the cafeteria, etc.  There may be reasons at any time that the ICU will not allow visitors - your family member/caregiver should call the ICU before coming to the hospital to make sure they will still be allowed to visit." & _
"<br>o<span style=padding-left:10px></span>Once you are well enough to leave the ICU and go to the regular floor, one family member/caregiver will be able to visit in order to participate in post-transplant teaching such as learning about your medications, etc.  The family member/caregiver will only be allowed to arrive and leave the unit once per day." & _
"<br><br><li>What can I do to help the team?" & _
"<br>o<span style=padding-left:10px></span>You can help by making sure to let us know as soon as possible if you are feeling sick in any way.  It will be better if we can help you get tested for SARS-CoV-2/COVID-19 or other infections right away and not wait until we are calling you for a possible transplant." & _
"<br>o<span style=padding-left:10px></span>If you have concerns about having a transplant at this time, please call us as soon as possible to talk about it so we can answer any questions you have and help you make the best decision for yourself.  It is better to have this discussion right away and not wait until we are calling you for a possible transplant.  We want to make sure we can support you as best as possible during this difficult time.  If you do not feel comfortable proceeding with a transplant surgery at this time, we can make you inactive on the transplant waiting list." & _
"<br><br><li>Where can I get more information?" & _
"<br>o<span style=padding-left:10px></span>We encourage you to get up-to-date information about COVID-19 in your area from your local health department website.  The websites for King County (Seattle area) and Washington state are below but every state and county will have information specific to that area.  We have also included the website for UW Medicine which is updated as new information is available.  Finally, the United Network of Sharing (UNOS) has information specific to organ transplantation." & _
"<br>-<span style=padding-left:10px></span>King County Health Department (Seattle area): https://www.kingcounty.gov/depts/health/communicable-diseases/disease-control/novel-coronavirus.aspx" & _
"<br>-<span style=padding-left:10px></span>Washington State Health Department: https://www.doh.wa.gov/emergencies/coronavirus" & _
"<br>-<span style=padding-left:10px></span>Centers for Disease Control (CDC): https://www.cdc.gov/coronavirus/2019-nCoV/index.html" & _
"<br>-<span style=padding-left:10px></span>UW Medicine: https://www.uwmedicine.org/coronavirus" & _
"<br>-<span style=padding-left:10px></span>UNOS: https://www.unos.org" & _
"<br><br>Please do not hesitate to contact our office with any questions or concerns.  The pre-transplant office number is (206) 598-5277." & _
"<br><br>Thank you and stay well," & _
"<br><br>Erika D. Lease, MD, FCCP" & _
"<br>Medical Director, UW Lung Transplant Program" & _
"<br><br>CC: UW Medicine Medical Records (" & rs("MRN") & ")</div>"
Response.Write htm
If Request("Action") = "Print" Then%>
	<p style="page-break-before:always">
	<input type=hidden name=Action value=Send>
	<input type=hidden name=note value="<%=htm%>">
	<input type=submit name=btnSubmit value="Send to ORCA"></form>
<%Else%>
	<input type="hidden" name="Action" value="Print">
	<input type=submit name=btnSubmit value='Print Preview'></form>
<%End If
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</body></html>