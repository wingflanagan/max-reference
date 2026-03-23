<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim UNOSStatus,Comments
					Dim sql

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set objRS = oConn.Execute("SELECT * FROM max_adm.HeartCommitteeConf WHERE ConfID = " & Request.QueryString("Conf"))

					sql = "SELECT w.*,d.*,e.EmployFName,e.EmployLName,a.Name" & _
					" FROM max_adm.HeartCommitteeConf c," & _
					" WorkupHeart w left join HeartEmployees e ON w.NurseCoordID = e.EmployeeID" & _
					"               left join HeartAttendings a ON w.SurgeonUPIN = a.UPIN," & _
					" PatientDemographic d" & _
					" WHERE c.ConfID = " & Request.QueryString("Conf") & _
					" AND c.ReferralID = w.ReferralID" & _
					" AND w.PatientID = d.PatientID"
					Set objRS2 = oConn.Execute(sql)

				      If not objRS.EOF Then
						If Request.Form("Action") = "Update" Then
						  letterHead()
						  If objRS("Decision")="Denied" Then
						    denied1()
							If objRS("ReasonCancer") then%>
							<br><%=Request.Form("txtCancerComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonCardiac") then%>
							<br><%=Request.Form("txtCardiacComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonETOH") then%>
							<br><%=Request.Form("txtETOHComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonFin") then%>
							<br><%=Request.Form("txtFinComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonHomeSupport") then%>
							<br><%=Request.Form("txtHomeSupportComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonDrug") then%>
							<br><%=Request.Form("txtDrugComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonMedCommodities") then%>
							<br><%=Request.Form("txtMedCommoditiesComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonHepatology") then%>
							<br><%=Request.Form("txtHepatologyComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonNonCompl") then%>
							<br><%=Request.Form("txtNonComplComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonPsychSo") then%>
							<br><%=Request.Form("txtPsychSoComments")%>
							<br>
							<%end If%>
							<%If objRS("ReasonSmoking") then%>
							<br><%=Request.Form("txtSmokingComments")%>
							<br>
							<%end If%>
							<%If Len(Request.Form("txtOtherComments"))>0 then%>
							<br><%=Replace(Request.Form("txtOtherComments"),vbCrLf,"<BR>")%>
							<br>
							<%end If
							denied2()
						elseif objRS("Decision")="Deferred" then
						deferred1()
						%>
						<br>
						<%If objRS("ReasonSmoking") then%>
						<br><%=Request.Form("txtSmokingComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonCardiac") then%>
						<br><%=Request.Form("txtCardiacComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonETOH") then%>
						<br><%=Request.Form("txtETOHComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonFin") then%>
						<br><%=Request.Form("txtFinComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonHomeSupport") then%>
						<br><%=Request.Form("txtHomeSupportComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonNutrition") then%>
						<br><%=Request.Form("txtNutritionComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonWeight") then%>
						<br><%=Request.Form("txtWeightComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonPsychSo") then%>
						<br><%=Request.Form("txtPsychSoComments")%>
						<br>
						<%end If%>
						<%If objRS("ReasonUpdateLabs") then%>
						<br><%=Request.Form("txtUpdateLabsComments")%>
						<br>
						<%end If%>
						<%If Len(Request.Form("txtDentalComments"))>0 then%>
						<br><%=Request.Form("txtDentalComments")%>
						<br>
						<%end If%>
						<%If Len(Request.Form("txtOtherComments"))>0 then%>
						<br><%=Replace(Request.Form("txtOtherComments"),vbCrLf,"<BR>")%>
						<br>
						<%end If
						deferred2()
				elseif objRS("Decision")="Approved" then
						approved()
				elseif objRS("Decision")="Approved Pending" then
						approvedPending1()
						If objRS("PendingHLA") then%>
						<br><%=Request.Form("txtHLAComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingUpdLab") then%>
						<br><%=Request.Form("txtUpdLabComments")%>
						<br>
						<%End If%>
						<%If objRS("Pending6minWalk") then%>
						<br><%=Request.Form("txt6minWalkComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingPFTs") then%>
						<br><%=Request.Form("txtPFTsComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingLowBMI") then%>
						<br><%=Request.Form("txtLowBMIComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingHighBMI") then%>
						<br><%=Request.Form("txtHighBMIComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingCarePlan") then%>
						<br><%=Request.Form("txtCarePlanComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingAdvDirective") then%>
						<br><%=Request.Form("txtAdvDirectiveComments")%>
						<br>
						<%End If%>
						<%If objRS("PendingIns") then%>
						<br><%=Request.Form("txtInsComments")%>
						<br>
						<%End If%>
						<%If Len(Request.Form("txtOtherComments"))>0 then%>
						<br><%=Replace(Request.Form("txtOtherComments"),vbCrLf,"<BR>")%>
						<br>
						<%end If%>
						<br>While awaiting transplant, the committee also recommends the following:
						<br>
						<br>1. It is essential that the transplant team is kept up-to-date regarding your current medical condition. You should attend regular follow-up appointments with your UWMC cardiologist, Dr. <%=objRS2("Name")%>, approximately every <%=Request.Form("txtCulverMonth")%> months. If your condition changes between appointments, please contact the transplant team promptly so that an appointment can be scheduled for you within an appropriate timeframe.
						<br>
						<%If Len(Request.Form("txtOtherPending"))>0 then%>
						<br><%=Replace(Request.Form("txtOtherPending"),vbCrLf,"<BR>")%>	<br>
						<%end If
						approvedPending2()
						End If
						letterFooter()
						Else
						letterHead()
						%>
						<form action="committeeLetter.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay >
						<input type="hidden" name="Action" value="Update" >
						<br>
						<%if objRS("Decision")="Denied" then
						    denied1()
							If objRS("ReasonCancer") then%>
							<br><textarea rows=3 cols=100 name="txtCancerComments" >- You have a history of cancer that precludes you from being considered for heart transplant. Depending upon the type of cancer, patients are required to be cancer-free for a period of 2-5 years before they can pursue heart transplant.</textarea>
							<%end If%>
							<%If objRS("ReasonCardiac") then%>
							<br><textarea rows=2 cols=100 name="txtCardiacComments" >- Your cardiac evaluation has revealed risk that outweighs the potential benefit of transplant. The selection committee has determined that transplant is not an appropriate option for you.</textarea>
							<%end If%>
							<%If objRS("ReasonETOH") then%>
							<br><textarea rows=2 cols=100 name="txtETOHComments" >- You have been unable to remain abstinent from alcohol, which is a requirement for heart transplant. For this reason, we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If objRS("ReasonFin") then%>
							<br><textarea rows=3 cols=100 name="txtFinComments" >- It is critical that patients have sufficient insurance coverage, and the financial resources to pursue transplant. Unfortunately, we have determined that your financial resources are not sufficient, and we are unable to offer transplant to you.</textarea>
							<%end If%>
							<%If objRS("ReasonHomeSupport") then%>
							<br><textarea rows=4 cols=100 name="txtHomeSupportComments" >- Sufficient caregiver support is a requirement for heart transplant. Heart transplant recipients need 24/7 caregivers for approximately three months after surgery. In addition, this caregiver(s) must be available to stay with you in the Seattle area during this time. Unfortunately, you have been unable to identify appropriate caregivers for the post-operative period.</textarea>
							<%end If%>
							<%If objRS("ReasonDrug") then%>
							<br><textarea rows=3 cols=100 name="txtDrugComments" >- Transplant recipients are required to remain abstinent from drug use for at least 6 months prior to transplant consideration. Unfortunately, you have been unable to remain free from drug use, and we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If objRS("ReasonMedCommodities") then%>
							<br><textarea rows=2 cols=100 name="txtMedCommoditiesComments" >- Your transplant evaluation has revealed multiple co-morbidities, which, in combination, preclude you from transplant candidacy. These include: <%if  objRS("ReasonAge") then  response.Write"advanced age, "%><%if  objRS("ReasonOsteo") then  response.Write"osteoporosis, "%><%if  objRS("ReasonRenal") then  response.Write"renal unsufficiency, "%></textarea>
							<%end If%>
							<%If objRS("ReasonHepatology") then%>
							<br><textarea rows=3 cols=100 name="txtHepatologyComments" >- Your liver biopsy has revealed advanced liver disease, which is a contraindication to heart transplant. Unfortunately we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If objRS("ReasonNonCompl") then%>
							<br><textarea rows=4 cols=100 name="txtNonComplComments" >- Transplant requires lifetime adherence to a complex medical regimen. You have demonstrated non-compliance with your medical management, and for this reason, we are unable to offer transplant to you.</textarea>
							<%end If%>
							<%If objRS("ReasonPsychSo") then%>
							<br><textarea rows=4 cols=100 name="txtPsychSoComments" >- Transplant is a very stressful experience, and coping with this process can be difficult. The Heart Transplant Recipient Selection Committee has determined that your psychiatric issues are likely to have a negative impact on a transplant outcome. For this reason, we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<%If objRS("ReasonSmoking") then%>
							<br><textarea rows=3 cols=100 name="txtSmokingComments" >- Transplant recipients are required to remain abstinent from tobacco use for at least 6 months prior to transplant consideration. Unfortunately, you have been unable to remain free from tobacco use, and we are unable to offer transplant as a treatment option.</textarea>
							<%end If%>
							<br><textarea rows=2 cols=100 name="txtOtherComments" ><%=objRS("OtherReason")%></textarea>
							<%
							denied2()
						elseif objRS("Decision")="Deferred" then
						deferred1()
						If objRS("ReasonSmoking") then%>
							<br><textarea rows=3 cols=100 name="txtSmokingComments" >- Please remain abstinent from tobacco from this point forward. You will be subjected to random nicotine testing by your referring physician. Heart transplant patients must be tobacco free for 6 consecutive months prior to consideration for transplant listing.</textarea>
						<%end If%>
						<%If objRS("ReasonCardiac") then%>
							<br><textarea rows=3 cols=100 name="txtCardiacComments" >- In order to more completely evaluate your cardiac health, we will make arrangements to obtain further testing. Further recommendations regarding your transplant candidacy will be made depending upon the results of this testing.</textarea>
						<%end If%>
						<%If objRS("ReasonETOH") then%>
							<br><textarea rows=10 cols=100 name="txtETOHComments" >- In keeping with the established screening process utilized for all pre-heart transplant patients, the committee has identified concerns that your previous and current use of alcohol may have adverse effects on your long-term outcome after transplant. We recommended that you complete the following steps:
							a. Obtain a thorough assessment at a state certified chemical dependency treatment center in your area. Please consult your insurance provider and/or the UWMC heart transplant social worker for referral to a center.
							b. Follow through with all recommendations of the certified chemical dependency treatment center.
							c. Remain abstinent from the use of alcohol from this point forward.</textarea>
						<%end If%>
						<%If objRS("ReasonFin") then%>
							<br><textarea rows=2 cols=100 name="txtFinComments" >- Please obtain insurance sufficient to pursue transplant. You can work together with the Financial Services department to define these acceptable levels of insurance and financial resources.</textarea>
						<%end If%>
						<%If objRS("ReasonHomeSupport") then%>
							<br><textarea rows=3 cols=100 name="txtHomeSupportComments" >- Please identify a caregiver(s) who can provide full-time caregiver support during your post-operative period. The heart transplant social worker will work closely with you to determine the suitability of your caregiver(s).</textarea>
						<%end If%>
						<%If objRS("ReasonNutrition") then%>
							<br><textarea rows=4 cols=100 name="txtNutritionComments" >- Successful transplant is dependent upon many factors, including a patient's nutritional status. Your body weight is currently below your minimum allowable weight. Please continue to have monthly follow-up with a dietician in order to promote your overall health. Your minimum allowable weight for transplant is <%=Left(objRS("MinAllowWeight"),4)%>Kg.</textarea>
						<%end If%>
						<%If objRS("ReasonWeight") then%>
							<br><textarea rows=3 cols=100 name="txtWeightComments" >- Please continue weight loss efforts toward your ideal body weight. Your maximum allowable weight for transplant is <%=Left(objRS("MaxAllowWeight"),4)%>Kg. Please continue to have monthly follow-up with a dietician in order to promote your overall health.</textarea>
						<%end If%>
						<%If objRS("ReasonPsychSo") then%>
							<br><textarea rows=3 cols=100 name="txtPsychSoComments" >- Transplant is a very stressful process, and many patients benefit from ongoing counseling to assist with coping with this difficult time. Please continue to participate in regularly scheduled counseling.</textarea>
						<%end If%>
						<%If objRS("ReasonUpdateLabs") then%>
							<br><textarea rows=3 cols=100 name="txtUpdateLabsComments" >- Dr. Pullman's office will make arrangements for you to repeat a 24 hour urine collection, to recheck your creatinine clearance (an indication of kidney function).
							Dr. Pullman's office will make arrangements for you to update the following lab studies: room air ABG, CBC, Comprehensive metabolic panel.</textarea>
						<%end If%>
						<br><textarea rows=2 cols=100 name="txtOtherComments" ><%=objRS("OtherReason")%></textarea>
						<%
						deferred2()
						elseif objRS("Decision")="Approved" then
						approved()
						elseif objRS("Decision")="Approved Pending" then
						approvedPending1()
						If objRS("PendingHLA") then%>
						<br><textarea rows=1 cols=100 name="txtHLAComments" ID="Textarea1">- We will schedule you for a blood draw to obtain the sample needed for HLA testing and crossmatch testing.</textarea>
						<%End If%>
						<%If objRS("PendingUpdLab") then%>
						<br><textarea rows=1 cols=100 name="txtUpdLabComments" ID="Textarea2">- We will schedule you for a lab draw to update some of your lab studies.</textarea>
						<%End If%>
						<%If objRS("Pending6minWalk") then%>
						<br><textarea rows=1 cols=100 name="txt6minWalkComments" ID="Textarea3">- We will schedule you for a six minute walk test.</textarea>
						<%End If%>
						<%If objRS("PendingPFTs") then%>
						<br><textarea rows=1 cols=100 name="txtPFTsComments" ID="Textarea4">- We will schedule you for updated pulmonary function studies.</textarea>
						<%End If%>
						<%If objRS("PendingLowBMI") then%>
						<br><textarea rows=5 cols=100 name="txtLowBMIComments" ID="Textarea5">- Continue with your efforts to gain weight toward your ideal body weight <%if len(objRS("IdealBodyWeight"))>0 then response.Write Round(objRS("IdealBodyWeight")*2.2)&"lbs"%>. The minimum allowable weight for you to be placed on the waiting list is <%if Len(objRS("MinAllowWeight"))>0 then response.write Round(objRS("MinAllowWeight")*2.2)&"lbs"%>. Please maintain regular follow-up with the transplant dietician and follow through with her recommendations.</textarea>
						<%End If%>
						<%If objRS("PendingHighBMI") then%>
						<br><textarea rows=5 cols=100 name="txtHighBMIComments" ID="Textarea6">- Continue with your efforts to lose weight toward your ideal body weight <%If Len(objRS("IdealBodyWeight"))>0 then response.Write Round(objRS("IdealBodyWeight")*2.2)&"lbs"%>. The maximum allowable weight for you to be placed on the waiting list is <%if Len(objRS("MaxAllowWeight"))>0 then response.write Round(objRS("MaxAllowWeight")*2.2)&"lbs"%>. Please maintain regular follow-up with the transplant dietician and follow through with her recommendations.</textarea>
						<%End If%>
						<%If objRS("PendingCarePlan") then%>
						<br><textarea rows=11 cols=100 name="txtcareplanComments" >- Please complete and return your Pre and Post-Operative Care Plan and Advance Directive and Durable Power of Attorney. Follow the outline on the handout provided to you in your meeting with our social worker. Your plan should identify primary caregivers who will be responsible for your care before and after the transplant. Your caregivers will need to participate in teaching sessions, escort you to multiple medical appointments before and after the transplant, and provide you with continuous caregiver support in the Seattle area after discharge from the hospital. Your plan should also address transportation before and after the transplant. If you live farther than a 3-hour drive from UWMC, you may need to outline an air transportation plan. In addition, if you have not already done so, please return a copy of the Patient Acknowledgment and Selection Criteria. These signed forms must all be returned to our office before your can be placed on the waiting list for transplant.</textarea>
						<%End If%>
						<%If objRS("PendingAdvDirective") then%>
						<br><textarea rows=1 cols=100 name="txtAdvDirectiveComments" >- Complete and return your Advance Directive and Duable Power of Attorney for Health.</textarea>
						<%End If%>
						<%If objRS("PendingIns") then%>
						<br><textarea rows=1 cols=100 name="txtInsComments" >- We will request insurance authorization from your insurance company.</textarea>
						<%End If%>
						<br><textarea rows=2 cols=100 name="txtOtherComments" ><%=objRS("ItemsPending")%></textarea>

						<br>
						<br>While awaiting transplant, the committee also recommends the following:
						<br>
						<br>1. It is essential that the transplant team is kept up-to-date regarding your current medical condition. You should attend regular follow-up appointments with your UWMC cardiologist, Dr. <%=objRS2("Name")%>, approximately every <input type=text name="txtCulverMonth"  size=4 value="3" > months. If your condition changes between appointments, please contact the transplant team promptly so that an appointment can be scheduled for you within an appropriate timeframe.
						<br>
						<br><textarea rows=2 cols=100 name="txtOtherPending" ID="Textarea7"></textarea>
						<br>
						<%
						approvedPending2()
						End If
						letterFooter()
						%>
						<br><br><input type=submit name=btnSubmit value="Print Preview" >
						</form>
				<%End If

				End If

				Sub letterHead()
				  %>
						<table>
						<tr><td width="65%"></td>
						<td align=center><img src="../images/UWMedHeart.gif"><br><br>
						1959 NE Pacific Street, Box 356171<br>
						Seattle, Washington 98195-6171<br>
						Phone 206-598-8181 Fax 206-598-7923</td>
						</tr>
						</table><br><br>

						<%=Date%><br><br>
						<br><%=objRS2("FirstName")&" "& objRS2("LastName")%>
						<br><%=objRS2("Address")&" "&objRS2("Address2")%>
						<br><%=objRS2("City")&", "&objRS2("State")&"  "&objRS2("Zip")&" "&objRS2("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS2("Gender")="M" then Response.write "Mr. " else if objRS2("Gender")="F" then Response.Write "Ms. "%> <%=objRS2("LastName")%>,
						<br>
				  <%
				End Sub

				Sub approved()
				  sql = "SELECT w.UNOSStatus,w.Comments" & _
				  " FROM HeartWaitList w" & _
				  " WHERE w.ReferralID = " & objRS2("ReferralID") & _
				  " AND w.StopDate is null" & _
				  " AND w.StartDate = (SELECT max(w1.StartDate) FROM HeartWaitList w1 WHERE w.ReferralID = w1.ReferralID)"
				  Set objRS3 = oConn.Execute(sql)
				  If Not objRS3.EOF Then
					 UNOSStatus = objRS3(0)
					 Comments = objRS3(1)
				  End If
				  objRS3.Close
				  Set objRS3 = Nothing
				  %>
						<br>On behalf of the University of Washington Cardiac Transplant Program, it is my pleasure to inform you that you have been approved as a candidate for cardiac transplant. You were officially registered on the United Network for Organ Sharing (UNOS) Patient Waiting List as a <%=UNOSStatus%> candidate on <%=objRS("Committee")%>. You are considered a <%=UNOSStatus%> candidate because of <%=Comments%>. If your status changes, we will let you know.<br>
						<br>We cannot guarantee how long the waiting period for an organ will be. This can make the wait an emotionally stressful time. We encourage you to try to carry on with your life as normally as possible. Some patients find it helpful to participate in the Heart Transplant Support Group, which takes place the second Thursday of each month at the University of Washington Medical Center. When you are able, please consider attending this meeting. There is also a support group for caregivers on the fourth Thursday of each month. The cardiac transplant social worker, Miko Mergens, can also provide resources and information to help you through the waiting period. Additionally, you should continue to attend any regularly scheduled appointments.<br>
						<br>Please notify the Cardiac Transplant office if any of the following information changes:<br><br>
						<li>Your telephone number (either home or mobile) changes
						<li>Your mailing and/or home address changes
						<li>Your medications change
						<li>Your insurance changes
						<li>You become ill or require hospitalization
						<li>You receive a blood transfusion
						<li>You are planning to travel, especially if you are going out of the area<br>
						<br>If you wish to seek listing at another center offering transplant services, please be aware that you are free to do so. This will not affect your listing with the University of Washington Medical Center, nor will it affect the waiting time you have already accrued with our center. You may speak to any of your providers about referrals to alternate transplant centers if you choose. An informational insert from UNOS is included with this letter about multiple listing. There is also a brief notice from UNOS about the resources and services that they provide to transplant candidates, recipients and families. If you have access to the internet, you can also find information about the transplant process at the UNOS website (www.unos.org).<br>
						<br>Please feel free to contact any of the Cardiac Transplant team members at 206-598-8181 if you have any questions or we can assist you in any way.
				  <%
				End Sub

				Sub approvedPending1()
				  %>
						<br>This letter is to inform you that your case was reviewed by the University of Washington’s cardiac transplant selection committee on <%=objRS("Committee")%>. Based on our selection criteria, it was decided to pursue a complete evaluation for heart transplant candidacy. Before we can put your name on the waiting list of active candidates, the following items need to be completed:<br>
				  <%
				End Sub

				Sub approvedPending2()
				  %>
						<br>Once these items have been completed, we can move toward listing you for heart transplant. Please be aware that there may be additional items that arise during the course of completing your evaluation. If you have any questions, please feel free to contact the heart transplant office at 206-598-8181.<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). This letter describes the services, resources and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
				  <%
				End Sub

				Sub deferred1()
				  %>
				  		<br>This letter is to inform you that your case was presented to the Cardiac Transplant Selection Committee on <%=objRS("Committee")%>. Based on the program's selection criteria, it was determined that you are not a transplant candidate at this time.<br>
						<br>If you would like to pursue cardiac transplant candidacy in the future, you must comply with the following recommendations:
				  <%
				End Sub

				Sub deferred2()
				  %>
				  		<br>Please know that there are other transplant centers in the United States that are available to you. If you would like us to provide a referral, or to send your medical records to another transplant facility, please let us know.<br>
						<br>We recommend that you continue to see your primary care provider for regular health maintenance visits. You should also see your cardiologist for follow-up on your heart disease.  Please do not hesitate to contact the heart transplant office with any questions or concerns at 206-598-8181.<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). This letter describes the services, resources and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
				  <%
				End Sub

				Sub denied1()
				  %>
						<br>This letter is to inform you that your case was presented to the Cardiac Transplant Selection Committee on <%=objRS("Committee")%>. Based on the program’s selection criteria, it was determined that you are unfortunately not a heart transplant candidate at the University of Washington Medical Center. The following issues were identified that prevent your listing with our center:<br>
				  <%
				End Sub

				Sub denied2()
				  %>
						<br>Please know that there are other transplant centers in the United States that are available to you. If you would like us to provide a referral, or to send your medical records to another transplant facility, please let us know.<br>
						<br>We recommend that you continue to see your primary care provider for regular health maintenance visits. You should also see your cardiologist for follow-up on your heart disease.  Please do not hesitate to contact the heart transplant office with any questions or concerns at 206-598-8181.<br>
						<br>Attached is a letter from the United Network for Organ Sharing (UNOS). This letter describes the services, resources and information offered to patients by UNOS and the Organ Procurement and Transplantation Network.
				  <%
				End Sub

				Sub letterFooter()
				  If objRS("Decision") = "Approved" Then
				  		%>
						<br><br>Thank you,<br><br><br>
						<br>Erin K. Wilson
						<br>Program Coordinator
						<%
				  Else
				  		%>
						<br><br>Yours truly,<br><br><br>
						<%
							Set objRS1 = oConn.Execute("SELECT b.* FROM Providers a,Physicians b" & _
							" WHERE a.PatientID = " & Request.QueryString("ID") & _
							" AND a.Inactive = 0" & _
							" AND a.Referring = 0" & _
							" AND a.PhysicianID = b.PhysicianID" & _
							" ORDER BY isnull(a.Attending,0) desc")
							If Not objRS1.EOF Then%>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%objRS1.MoveNext
							End If
							objRS1.Close
							Set objRS1 = Nothing
				  End If
				  Response.Write "<br>Cardiac Transplant Service"
				End Sub

				objRS.Close
				Set objRS = Nothing
				oConn.Close
				Set oConn = Nothing
				%>
				</p>
	</body>
</html>