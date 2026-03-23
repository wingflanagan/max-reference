<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
					Dim rs,rsf,rsm,rs1,conn_max,MRN,htm,firstRec,organ,organc,organType,idealBMI
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")
					Set rs = conn_max.Execute("EXEC qLungCommittee @IDConf="&Request.QueryString("Conf"))
					If Not rs.EOF Then
  					  Set rsf = conn_max.Execute("SELECT LastName,FirstName" & _
  					  " FROM OtherContacts" & _
  					  " WHERE PatientID = " & rs("PatientID") & _
  					  " AND Relationship = 'Father'")
  					  Set rsm = conn_max.Execute("SELECT LastName,FirstName" & _
  					  " FROM OtherContacts" & _
  					  " WHERE PatientID = " & rs("PatientID") & _
  					  " AND Relationship = 'Mother'")
					  MRN = "U"&Replace(rs("HospitalNum"),"-","")
					  If rs("OrganSubType") = "Heart-Lung" Then
					    organ = "heart/lung"
					    organc = "Lung and Heart/Lung"
					  Else
					    organ = "lung"
					    organc = "Lung"
					  End If
					  If Len(rs("IdealBodyWeight")) > 0 And Len(rs("cmHeight")) > 0 Then idealBMI = CDbl(rs("IdealBodyWeight")/rs("cmHeight")/rs("cmHeight")*10000)
					  If Request.Form("Action") = "Send" Then
					    saveNote MRN,Request("note"),"TRANO^flex","Transplant Services",Date,"","","","","",""
					    Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
					    Response.Write Request("note")
					    Response.End
					  ElseIf Request.Form("Action") = "Print" Then
					    htm = "<html><body bgcolor=white style='font:10pt Arial'>"
						htm = htm & "<table style='font:10pt Arial' cellpadding=1 cellspacing=0>"
						htm = htm & "<tr><td width='65%'></td><td width='35%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
						htm = htm & "<tr><td></td><td><b>Department of Surgery</b></td></tr>"
						htm = htm & "<tr><td></td><td><b>Pre Lung Transplant Program</td></tr>"
						htm = htm & "<tr valign=top><td>"&FormatDateTime(Date,1)&"</td><td>University of Washington Medical Center"
						htm = htm & "<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195"
						htm = htm & "<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>"
  						If Not rsf.EOF Then htm = htm & "<br>"&rsf("FirstName") & " " & rsf("LastName")
  						If Not rsm.EOF Then htm = htm & "<br>"&rsm("FirstName") & " " & rsm("LastName")
						htm = htm & "<br>"&rs("FirstName")&" "&rs("LastName")
						htm = htm & "<br>"&rs("Address")&" "&rs("Address2")
						htm = htm & "<br>"&rs("City")&", "&rs("State")&" "&rs("Zip")&" "&rs("Zipext")
						htm = htm & "<br><br>Dear "
  						If Not rsf.EOF Then
   							If rsm.EOF Then
      							htm = htm & rs("FirstName")&" and Mr. "&rsf("LastName")
    						ElseIf rsf("LastName") = rsm("LastName") Then
      							htm = htm & rs("FirstName")&", Mr. and Mrs. "&rsf("LastName")
    						Else
      							htm = htm & rs("FirstName")&", Mr. "&rsf("LastName")&" and Mrs. "&rsm("LastName")
    						End If
  						ElseIf Not rsm.EOF Then
    						htm = htm & rs("FirstName")&" and Mrs. "&rsm("LastName")
  						Else
							If rs("Gender")="M" Then htm = htm & "Mr. "
							If rs("Gender")="F" Then htm = htm & "Ms. "
							htm = htm & rs("LastName")
						End If
  						htm = htm & ","
						If rs("Decision")="Denied" Then
						    If rs("ReasonCancer") Then
							  htm = htm & "<br><br>"&Request.Form("txtCancerComments")
							End If
							If rs("ReasonCardiac") Then
							  htm = htm & "<br><br>"&Request.Form("txtCardiacComments")
							End If
							If rs("ReasonETOH") Then
							  htm = htm & "<br><br>"&Request.Form("txtETOHComments")
							End If
							If rs("ReasonFin") Then
							  htm = htm & "<br><br>"&Request.Form("txtFinComments")
							End If
							If rs("ReasonHomeSupport") Then
							  htm = htm & "<br><br>"&Request.Form("txtHomeSupportComments")
							End If
							If rs("ReasonDrug") Then
							  htm = htm & "<br><br>"&Request.Form("txtDrugComments")
							End If
							If rs("ReasonMedCommodities") Then
							  htm = htm & "<br><br>"&Request.Form("txtMedCommoditiesComments")
							End If
							If rs("ReasonHepatology") Then
							  htm = htm & "<br><br>"&Request.Form("txtHepatologyComments")
							End If
							If rs("ReasonNonCompl") Then
							  htm = htm & "<br><br>"&Request.Form("txtNonComplComments")
							End If
							If rs("ReasonPsychSo") Then
							  htm = htm & "<br><br>"&Request.Form("txtPsychSoComments")
							End If
							If rs("ReasonSmoking") Then
							  htm = htm & "<br><br>"&Request.Form("txtSmokingComments")
							End If
							If Len(Request.Form("txtOtherComments"))>0 Then
							  htm = htm & "<br><br>"&Replace(Request.Form("txtOtherComments"),vbCrLf,"<BR>")
							End If
							htm = htm & "<br><br>If you would like to schedule an appointment to further discuss the committee's decision, please contact us at 206-598-5277."
						ElseIf rs("Decision") = "Deferred - Evaluation Incomplete/Further Testing Necessary" Then
						    htm = htm & "<br><br>"&Request.Form("txtBody1")
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("pend"&rs1("Study"))) > 0 Then
									htm = htm & "<br><br><li>"&Request("pend"&rs1("Study"))
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							htm = htm & "<br><br>Once the above steps are completed, your case will be re-presented to the committee for further recommendations regarding your evaluation, preparation and candidacy for " & organ & " transplant at UWMC. If you proceed to being placed on the waiting list, the following steps will need to be completed prior to your placement on the waiting list."
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("bef"&rs1("Study"))) > 0 Then
									htm = htm & "<br><br><li>"&Request("bef"&rs1("Study"))
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							htm = htm & "<br><br>During this time and while awaiting transplant, the committee also recommends the following:"
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("rec"&rs1("Study"))) > 0 Then
									htm = htm & "<br><br><li>"&Request("rec"&rs1("Study"))
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							htm = htm & "<br><br>Your case was considered in accordance with the University of Washington " & organc & " Transplant Selection Criteria, which you have been provided with throughout the transplant evaluation process."
							htm = htm & "<br><br>Although you may be listed for transplantation at the University of Washington Medical Center you also have the option to be listed at other centers.  Listing at programs in other regions of the country may change your waiting time.  You may check the UNOS website at www.unos.org to determine the waiting times for different regions of the country.  Listing at programs in other geographic areas may require that you be physically able to travel to these programs for evaluation."
							htm = htm & "<br><br>In compliance with UNOS Bylaws, the University of Washington Medical Center Lung Care Line has established an on-call plan which provides coverage for the " & organ & " transplant program, including transplant surgeon and transplant physician support and availability 365 days a year, 24 hours a day, and 7 days a week.  This 24 hour / 7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour (ground transportation time) to address urgent patient issues and to facilitate organ acceptance, procurement and implantation."
							htm = htm & "<br><br>Attached is the <i>Patient Information Letter</i> from the United Network for Organ Sharing (UNOS).  It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network."
							htm = htm & "<br><br>We recognize that there are many steps in preparing for a " & organ & " transplant and we would like to be available as a resource to you as you move through this process."
							htm = htm & "<br><br>Please contact us at 206-598-5277 if we can assist you or if you would like to speak to any member of the Pre Lung Transplant Team."
						ElseIf rs("Decision") = "Approved Pending" Then
						    htm = htm & "<br><br>"&Request.Form("txtBody1")
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("pend"&rs1("Study"))) > 0 Then
									htm = htm & "<br><br><li>"&Request("pend"&rs1("Study"))
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							firstRec = True
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("bef"&rs1("Study"))) > 0 Then
									If firstRec Then htm = htm & "<br><br>Prior to being placed on the waiting list, the following will also need to be completed."
									htm = htm & "<br><br><li>"&Request("bef"&rs1("Study"))
									firstRec = False
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							htm = htm & "<br><br>While awaiting transplant, the committee recommends the following:"
							Set rs1 = conn_max.Execute("SELECT Study" & _
							" FROM LungStudyCode" & _
							" ORDER BY Study")
							Do While Not rs1.EOF
								If Len(Request("rec"&rs1("Study"))) > 0 Then
									htm = htm & "<br><br><li>"&Request("rec"&rs1("Study"))
								End If
								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing
							htm = htm & "<br><br>Your case was considered in accordance with the University of Washington " & organc & " Transplant Selection Criteria, which you have been provided with throughout the transplant evaluation process."
							htm = htm & "<br><br>Although you may be listed for transplantation at the University of Washington Medical Center you also have the option to be listed at other centers.  Listing at programs in other regions of the country may change your waiting time.  You may check the UNOS website at www.unos.org to determine the waiting times for different regions of the country.  Listing at programs in other geographic areas may require that you be physically able to travel to these programs for evaluation."
							htm = htm & "<br><br>In compliance with UNOS Bylaws, the University of Washington Medical Center Lung Care Line has established an on-call plan which provides coverage for the " & organ & " transplant program, including transplant surgeon and transplant physician support and availability 365 days a year, 24 hours a day, and 7 days a week.  This 24 hour / 7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour (ground transportation time) to address urgent patient issues and to facilitate organ acceptance, procurement and implantation."
							htm = htm & "<br><br>Attached is the <i>Patient Information Letter</i> from the United Network for Organ Sharing (UNOS).  It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network."
							htm = htm & "<br><br>We recognize that there are many steps in preparing for a " & organ & " transplant and we would like to be available as a resource to you as you move through this process."
							htm = htm & "<br><br>Please contact us at 206-598-5277 if we can assist you or if you would like to speak to any member of the Pre Lung Transplant Team."
						End If
						htm = htm & "<br><br>Sincerely,"
						htm = htm & "<br><br><br><br>UW Medicine Lung Transplant Team"
						htm = htm & "<br><br>CC: UW Medicine Medical Records ("&MRN&")"
						Set rs1 = conn_max.Execute("EXEC qProviders @ID="&Request.QueryString("ID"))
						Do While Not rs1.EOF
							htm = htm & "<br><br>"&rs1("FName")&" "&rs1("LName")&", "&rs1("Prefixe")
							If Len(rs1("Address1")) > 0 Then htm = htm & "<br>"&rs1("Address1")
							If Len(rs1("Address2")) > 0 Then htm = htm & "<br>"&rs1("Address2")
							htm = htm & "<br>"&rs1("City")&", "&rs1("State")&" "&rs1("Zip")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						htm = htm & "<br><br>Enclosure."
						htm = Replace(htm,vbCrLf,"<BR>")
						Response.Write htm
						htm = htm & "</body></html>"
						%>
						<p style='page-break-before: always'>
						<form action="committeeLetter.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post>
						<input type=hidden name=Action value=Send>
						<input type=hidden name=note value="<%=htm%>">
						<input type=submit name=btnSubmit value="Send to ORCA">
						</form></body></html>
					  <%Else%>
					    <html><body bgcolor=white style="font:10pt Arial">
						<form action="committeeLetter.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay >
						<input type="hidden" name="Action" value="Print">
						<%
						htm = "<table style='font:10pt Arial' cellpadding=1 cellspacing=0>"
						htm = htm & "<tr><td width='65%'></td><td width='35%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
						htm = htm & "<tr><td></td><td><b>Department of Surgery</b></td></tr>"
						htm = htm & "<tr><td></td><td><b>Pre Lung Transplant Program</td></tr>"
						htm = htm & "<tr valign=top><td>"&FormatDateTime(Date,1)&"</td><td>University of Washington Medical Center"
						htm = htm & "<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195"
						htm = htm & "<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr></table>"
  						If Not rsf.EOF Then htm = htm & "<br>"&rsf("FirstName") & " " & rsf("LastName")
  						If Not rsm.EOF Then htm = htm & "<br>"&rsm("FirstName") & " " & rsm("LastName")
						htm = htm & "<br>"&rs("FirstName")&" "&rs("LastName")
						htm = htm & "<br>"&rs("Address")&" "&rs("Address2")
						htm = htm & "<br>"&rs("City")&", "&rs("State")&" "&rs("Zip")&" "&rs("Zipext")
						htm = htm & "<br><br>Dear "
  						If Not rsf.EOF Then
   							If rsm.EOF Then
      							htm = htm & rs("FirstName")&" and Mr. "&rsf("LastName")
    						ElseIf rsf("LastName") = rsm("LastName") Then
      							htm = htm & rs("FirstName")&", Mr. and Mrs. "&rsf("LastName")
    						Else
      							htm = htm & rs("FirstName")&", Mr. "&rsf("LastName")&" and Mrs. "&rsm("LastName")
    						End If
  						ElseIf Not rsm.EOF Then
    						htm = htm & rs("FirstName")&" and Mrs. "&rsm("LastName")
  						Else
							If rs("Gender")="M" Then htm = htm & "Mr. "
							If rs("Gender")="F" Then htm = htm & "Ms. "
							htm = htm & rs("LastName")
						End If
  						htm = htm & ","
						Response.Write htm
					    %>
						<%if rs("Decision")="Denied" then%>
							<br>
							<%If rs("ReasonCancer") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCancerComments" >You have a history of cancer that precludes you from being considered for <%=organ%> transplant. Depending upon the type of cancer, patients are required to be cancer-free for a period of 2-5 years before they can pursue <%=organ%> transplant.</textarea>
							<%end If%>
							<%If rs("ReasonCardiac") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtCardiacComments" >Your cardiac evaluation has revealed risk that outweighs the potential benefit of transplant. The selection committee has determined that transplant is not an appropriate option for you.</textarea>
							<%end If%>
							<%If rs("ReasonETOH") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtETOHComments" >You have been unable to remain abstinent from alcohol, which is a requirement for <%=organ%> transplant. For this reason, we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If rs("ReasonFin") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtFinComments" >It is critical that patients have sufficient insurance coverage, and the financial resources to pursue transplant. Unfortunately, we have determined that your financial resources are not sufficient, and we are unable to offer transplant to you.</textarea>
							<%end If%>
							<%If rs("ReasonHomeSupport") then%>
							<br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtHomeSupportComments" >Sufficient caregiver support is a requirement for <%=organ%> transplant. Lung transplant recipients need 24/7 caregivers for approximately three months after surgery. In addition, this caregiver(s) must be available to stay with you in the Seattle area during this time. Unfortunately, you have been unable to identify appropriate caregivers for the post-operative period.</textarea>
							<%end If%>
							<%If rs("ReasonDrug") then%>
							<br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtDrugComments" >Transplant recipients are required to remain abstinent from drug use for at least 6 months prior to transplant consideration. Unfortunately, you have been unable to remain free from drug use, and we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If rs("ReasonMedCommodities") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtMedCommoditiesComments" >Your transplant evaluation has revealed multiple co-morbidities, which, in combination, preclude you from transplant candidacy. These include: <%if  rs("ReasonAge") then  response.Write"advanced age, "%><%if  rs("ReasonOsteo") then  response.Write"osteoporosis, "%><%if  rs("ReasonRenal") then  response.Write"renal unsufficiency, "%></textarea>
							<%end If%>
							<%If rs("ReasonHepatology") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtHepatologyComments" >Your liver biopsy has revealed advanced liver disease, which is a contraindication to <%=organ%> transplant. Unfortunately we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If rs("ReasonNonCompl") then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtNonComplComments" >Transplant requires lifetime adherence to a complex medical regimen. You have demonstrated non-compliance with your medical management, and for this reason, we are unable to offer transplant to you.</textarea>
							<%end If%>
							<%If rs("ReasonPsychSo") then%>
							<br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtPsychSoComments" >Transplant is a very stressful experience, and coping with this process can be difficult. The Lung Transplant Recipient Selection Committee has determined that your psychiatric issues are likely to have a negative impact on a transplant outcome. For this reason, we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If rs("ReasonSmoking") then%>
							<br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtSmokingComments" >Transplant recipients are required to remain abstinent from tobacco use for at least 6 months prior to transplant consideration. Unfortunately, you have been unable to remain free from tobacco use, and we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtOtherComments" ><%=rs("OtherReason")%></textarea>

							<br>
							<br>If you would like to schedule an appointment to further discuss the committee's decision, please contact us at 206-598-5277.

						<%elseif rs("Decision")="Deferred - Evaluation Incomplete/Further Testing Necessary" then%>
						<br><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtBody1">Thank you for attending your recent appointments with the University of Washington Medical Center (UWMC) <%=organc%> Transplant Service. Your case was recently presented to the <%=organc%> Transplant Selection Committee. The committee agrees that you are significantly impaired due to ____________________.  This letter reflects the unanimous decision of all members of the UW Medicine <%=organc%> Transplant Recipient Selection Committee.  At this time, the committee has recommended that your placement on the waiting list be deferred.  The committee has outlined the following plan as the next steps in your evaluation and preparation for <%=organ%> transplantation.</textarea>
						<%Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Pending'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="pend<%=rs1("Study")%>"><%=Replace(rs1("CommitteeStmt"),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br><br>Once the above steps are completed, your case will be re-presented to the committee for further recommendations regarding your evaluation, preparation and candidacy for <%=organ%> transplant at UWMC.  If you proceed to being placed on the waiting list, the following steps will need to be completed prior to your placement on the waiting list.<br>
						<%Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Before Listing'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="bef<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="bef<%=rs1("Study")%>"><%=Replace(rs1("CommitteeStmt"),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br><br>During this time and while awaiting transplant, the committee also recommends the following:<br>
						<%Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Recommendations'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="rec<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="rec<%=rs1("Study")%>"><%=Replace(rs1("CommitteeStmt"),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br><br>
						Your case was considered in accordance with the University of Washington <%=organc%> Transplant Selection Criteria, which you have been provided with throughout the transplant evaluation process.
						<br><br>
						Although you may be listed for transplantation at the University of Washington Medical Center you also have the option to be listed at other centers.  Listing at programs in other regions of the country may change your waiting time.  You may check the UNOS website at www.unos.org to determine the waiting times for different regions of the country.  Listing at programs in other geographic areas may require that you be physically able to travel to these programs for evaluation.
						<br><br>
						In compliance with UNOS Bylaws, the University of Washington Medical Center Lung Care Line has established an on-call plan which provides coverage for the <%=organ%> transplant program, including transplant surgeon and transplant physician support and availability 365 days a year, 24 hours a day, and 7 days a week.  This 24 hour / 7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour (ground transportation time) to address urgent patient issues and to facilitate organ acceptance, procurement and implantation.
						<br><br>
						Attached is the <i>Patient Information Letter</i> from the United Network for Organ Sharing (UNOS).  It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
						<br><br>
						We recognize that there are many steps in preparing for a <%=organ%> transplant and we would like to be available as a resource to you as you move through this process.
						<br><br>
						Please contact us at 206-598-5277 if we can assist you or if you would like to speak to any member of the Pre Lung Transplant Team.
					<%elseif rs("Decision")="Approved Pending" Then
						If rs("OrganSubType") = "All" Then
							organType = "either a single or bilateral"
						Else
							organType = "a " & LCase(Replace(rs("OrganSubType"),"-","/"))
						End If%>
						<br><br><textarea style='font:10pt Arial' rows=5 cols=120 name="txtBody1">Thank you for attending your recent appointments with the University of Washington Medical Center (UWMC) <%=organc%> Transplant Service.  Your case was recently presented to the <%=organc%> Transplant Selection Committee.  This letter reflects the unanimous decision of all members of the UW Medicine <%=organc%> Transplant Recipient Selection Committee.  We are pleased to inform you that the committee has recommended that you be placed on the waiting list for <%=organType%> transplant, pending completion and review of the following:</textarea>
						<%Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Pending'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="pend<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="pend<%=rs1("Study")%>"><%=Replace(rs1("CommitteeStmt"),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="pend<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						firstRec = True
						Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Before Listing'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If firstRec Then Response.Write "<br><br>Prior to being placed on the waiting list, the following will also need to be completed.<br>"
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="bef<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="bef<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="bef<%=rs1("Study")%>"><%=Replace(rs1("CommitteeStmt"),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="bef<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							firstRec = False
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br><br>While awaiting transplant, the committee recommends the following:<br>
						<%Set rs1 = conn_max.Execute("SELECT a.Study,a.Facility,b.TextRows,b.CommitteeStmt" & _
						" FROM LungStudyCom a,LungStudyCode b" & _
						" WHERE a.PatientID = " & Request.QueryString("ID") & _
						" AND a.ConfID = " & Request.QueryString("Conf") & _
						" AND a.Section = 'Recommendations'" & _
						" AND a.Study = b.Study" & _
						" ORDER BY a.Study")
						Do While Not rs1.EOF
							If rs1("Facility") = "UWMC" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>">We will schedule a <%=rs1("Study")%> for you at UWMC.  This study is due to be completed __________.  We will review the results and notify you if any additional follow-up is needed.</textarea>
							<%ElseIf rs1("Facility") = "Local" Then%>
								<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>">We will request that your local physician schedule a <%=rs1("Study")%> study for you.  Please call our office to let us know when and where you have had the study completed (206-598-5277).</textarea>
							<%Else
								If rs1("Study") = "Weight Loss" Then%>
						  			<br><textarea style='font:10pt Arial' rows=3 cols=120 name="rec<%=rs1("Study")%>">Continue with your weight loss efforts towards [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)] OR [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>].  Your maximum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MaxAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MaxAllowWeight"),2)%>kg). Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf rs1("Study") = "Weight Gain" Then%>
						  			<br><textarea style='font:10pt Arial' rows=5 cols=120 name="rec<%=rs1("Study")%>">Continue with your weight gain efforts towards [an ideal body mass index <%=Round(idealBMI,2)%> OR goal body mass index <%=Round(rs("goalBMI"),2)%>] OR [your ideal body weight <%=Round(CDbl(rs("IdealBodyWeight")*2.2),2)%>lbs (<%=Round(rs("IdealBodyWeight"),2)%>kg) OR goal body weight <%=Round(rs("goalLbsWeight"),2)%>lbs (<%=Round(rs("goalKgWeight"),2)%>kg)].  While your minimum allowable weight for placement on the waiting list is <%=Round(CDbl(rs("MinAllowWeight")*2.2),2)%>lbs (<%=Round(rs("MinAllowWeight"),2)%>kg), a downward trend towards that weight would need to be reviewed by the Lung Transplant Selection Committee to determine if you are still a candidate for <%=organ%> transplant.  Your current weight is <%=Round(rs("lbsWeight"),2)%>lbs (<%=Round(rs("kgWeight"),2)%>kg).</textarea>
								<%ElseIf Len(rs1("CommitteeStmt")) > 0 Then%>
									<br><textarea style='font:10pt Arial' rows=<%=rs1("TextRows")%> cols=120 name="rec<%=rs1("Study")%>"><%=Replace(Replace(rs1("CommitteeStmt"),"Lung",organc),"<br>",vbCrLf)%></textarea>
								<%Else%>
									<br><textarea style='font:10pt Arial' rows=2 cols=120 name="rec<%=rs1("Study")%>"><%=rs1("Study")%></textarea>
								<%End If
							End If
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br><br>
						Your case was considered in accordance with the University of Washington <%=organc%> Transplant Selection Criteria, which you have been provided with throughout the transplant evaluation process.
						<br><br>
						Although you may be listed for transplantation at the University of Washington Medical Center you also have the option to be listed at other centers.  Listing at programs in other regions of the country may change your waiting time.  You may check the UNOS website at www.unos.org to determine the waiting times for different regions of the country.  Listing at programs in other geographic areas may require that you be physically able to travel to these programs for evaluation.
						<br><br>
						In compliance with UNOS Bylaws, the University of Washington Medical Center Lung Care Line has established an on-call plan which provides coverage for the <%=organ%> transplant program, including transplant surgeon and transplant physician support and availability 365 days a year, 24 hours a day, and 7 days a week.  This 24 hour / 7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour (ground transportation time) to address urgent patient issues and to facilitate organ acceptance, procurement and implantation.
						<br><br>
						Attached is the <i>Patient Information Letter</i> from the United Network for Organ Sharing (UNOS).  It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
						<br><br>
						We recognize that there are many steps in preparing for a <%=organ%> transplant and we would like to be available as a resource to you as you move through this process.
						<br><br>
						Please contact us at 206-598-5277 if we can assist you or if you would like to speak to any member of the Pre Lung Transplant Team.
						<%End If%>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>
						<br>UW Medicine Lung Transplant Team
						<br>
						<br>CC: UW Medicine Medical Records (<%=MRN%>)
						<%
						Set rs1 = conn_max.Execute("EXEC qProviders @ID="&Request.QueryString("ID"))
						Do While Not rs1.EOF
							Response.Write "<br><br>"&rs1("FName")&" "&rs1("LName")&", "&rs1("Prefixe")
							If Len(rs1("Address1")) > 0 Then Response.Write "<br>"&rs1("Address1")
							If Len(rs1("Address2")) > 0 Then Response.Write "<br>"&rs1("Address2")
							Response.Write "<br>"&rs1("City")&", "&rs1("State")&" "&rs1("Zip")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing%>
						<br>
						<br>Enclosure.
						<br>
						<br><input type=submit name=btnSubmit value='Print Preview'></form>
					  <%End If
					  Response.Write "</body></html>"
					  rsf.Close
					  Set rsf = Nothing
					  rsm.Close
					  Set rsm = Nothing
					End If
					rs.Close
					Set rs = Nothing
					conn_max.Close
					Set conn_max = Nothing
%>